#Requires -Version 5.1
param([switch]$ProbeOnly)

# 只在已选 Git 业务中体检，按官方稳定版补装或升级 Git for Windows。
function Invoke-JobsWindowsGitHealth {
    param([switch]$ProbeOnly)
    if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) { return }
    $ErrorActionPreference = 'Stop'
    $PSNativeCommandUseErrorActionPreference = $false
    $ProgressPreference = 'SilentlyContinue'
    # 版本号第四段为 Windows 打包修订号，不能只比较 Git 主版本。
    function Read-JobsGitVersion([string]$Exe) {
        try {
            $line = & $Exe --version 2>$null
            if ($LASTEXITCODE -eq 0 -and [string]$line -match '^git version (\d+\.\d+\.\d+)\.windows\.(\d+)\s*$') {
                return [version]($Matches[1] + '.' + $Matches[2])
            }
        } catch [Management.Automation.PipelineStoppedException] { throw }
        catch { return $null }
    }
    # 优先保留已有 PATH 和动态代理，另查安装器登记位置及未刷新到本进程的标准目录。
    function Find-JobsWindowsGit([version]$Minimum) {
        $paths = @(Get-Command git.exe -All -CommandType Application -ErrorAction SilentlyContinue |
            ForEach-Object { $_.Source })
        foreach ($key in 'HKCU:\Software\GitForWindows','HKLM:\Software\GitForWindows') {
            $root = Get-ItemPropertyValue -LiteralPath $key -Name InstallPath -ErrorAction SilentlyContinue
            if ($root) { $paths += [IO.Path]::Combine($root,'cmd','git.exe') }
        }
        foreach ($base in $env:ProgramW6432,$env:ProgramFiles,$env:LOCALAPPDATA) {
            if (-not $base) { continue }
            $sub = if ($base -eq $env:LOCALAPPDATA) { 'Programs\Git\cmd\git.exe' } else { 'Git\cmd\git.exe' }
            $paths += [IO.Path]::Combine($base,$sub)
        }
        $seen = @{}
        foreach ($exe in $paths) {
            if ($seen[$exe] -or -not [IO.Path]::IsPathRooted($exe) -or -not [IO.File]::Exists($exe)) { continue }
            $seen[$exe] = $true
            $version = Read-JobsGitVersion $exe
            if ($version -and $version -ge $Minimum) {
                return [pscustomobject]@{ Path = $exe; Version = $version }
            }
        }
    }
    # 同一发行页只允许对应架构的唯一正式安装器，校验后持有只读句柄直至安装结束。
    function Install-JobsWindowsGit($Release, [version]$Target) {
        $arch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
        $suffix = switch ($arch) {
            'AMD64' { '64-bit' }
            'ARM64' { 'arm64' }
            default { throw "Git for Windows 未支持此架构 $arch。" }
        }
        $number = if ($Target.Revision -eq 1) { $Target.ToString(3) } else { $Target.ToString() }
        $name = "Git-$number-$suffix.exe"
        $url = 'https://github.com/git-for-windows/git/releases/download/' + $Release.tag_name + '/' + $name
        $assets = @($Release.assets | Where-Object { $_.name -ceq $name })
        if ($assets.Count -ne 1 -or $assets[0].browser_download_url -cne $url -or
            $assets[0].size -le 0 -or $assets[0].digest -cnotmatch '^sha256:[a-f0-9]{64}$') {
            throw "Git for Windows 官方安装包或 SHA-256 无法核实，已停止。$name"
        }
        $file = [IO.Path]::Combine([IO.Path]::GetTempPath(),('JobsGit-' + [guid]::NewGuid().ToString('N') + '.exe'))
        Write-Host "Git for Windows 安装或升级至 $Target，使用官方安装器默认位置及已有配置。$url"
        try {
            Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $file -TimeoutSec 300
            $stream = [IO.File]::Open($file,'Open','Read','Read')
            try {
                if ($stream.Length -ne $assets[0].size -or
                    ('sha256:' + (Get-FileHash -InputStream $stream -Algorithm SHA256).Hash) -ine $assets[0].digest) {
                    throw 'Git for Windows 安装包大小或 SHA-256 不符。'
                }
                $options = @('/VERYSILENT','/SUPPRESSMSGBOXES','/NORESTART','/NOCLOSEAPPLICATIONS','/SP-')
                $setup = Start-Process -FilePath $file -ArgumentList $options -PassThru -Wait
                if ($setup.ExitCode -ne 0) { throw "Git for Windows 安装失败，退出码 $($setup.ExitCode)。" }
            } finally { $stream.Dispose() }
        } finally { [IO.File]::Delete($file) }
    }
    $mutex = [Threading.Mutex]::new($false, 'Local\Jobs.GitForWindows.Health')
    $locked = $false
    $tls = [Net.ServicePointManager]::SecurityProtocol
    try {
        try { $locked = $mutex.WaitOne(300000) }
        catch [Threading.AbandonedMutexException] { $locked = $true }
        if (-not $locked) { throw '等待另一项 Git 安装超时，请稍后重试。' }
        $git = Find-JobsWindowsGit ([version]'0.0')
        $release = $null
        $target = [AppDomain]::CurrentDomain.GetData('Jobs.GitForWindows.StableVersion')
        if (-not $target -or -not $git -or $git.Version -lt $target) {
            if ($PSVersionTable.PSVersion.Major -le 5) {
                [Net.ServicePointManager]::SecurityProtocol = $tls -bor [Net.SecurityProtocolType]::Tls12
            }
            try {
                $release = Invoke-RestMethod -UseBasicParsing -TimeoutSec 15 -Uri 'https://api.github.com/repos/git-for-windows/git/releases/latest'
            } catch [Management.Automation.PipelineStoppedException] { throw }
            catch {
                if (-not $git -or ($target -and $git.Version -lt $target)) {
                    throw ('无法获取 Git for Windows 官方稳定版，未继续。' + $_.Exception.Message)
                }
                Write-Warning "未能联网核实 Git 最新版，本次沿用可运行版本 $($git.Version)。"
            }
            if (-not $release -and -not $git) { throw '未取得 Git for Windows 正式版本信息。' }
            if ($release) {
                if ($release.draft -or $release.prerelease -or $release.tag_name -cnotmatch '^v(\d+\.\d+\.\d+)\.windows\.(\d+)$') {
                    throw '无法识别 Git for Windows 官方稳定版。'
                }
                $target = [version]($Matches[1] + '.' + $Matches[2])
                [AppDomain]::CurrentDomain.SetData('Jobs.GitForWindows.StableVersion', $target)
            }
        }
        if ($target -and (-not $git -or $git.Version -lt $target)) {
            $git = Find-JobsWindowsGit $target
            if (-not $git) {
                if ($ProbeOnly) {
                    $needed = [InvalidOperationException]::new("需要安装或升级 Git for Windows 至 $target。")
                    $needed.Data['JobsGitInstallRequired'] = $true
                    throw $needed
                }
                Install-JobsWindowsGit $release $target
                $git = Find-JobsWindowsGit $target
            }
        }
        if (-not $git) { throw "未找到可运行的 Git for Windows $target，请检查安装权限及 PATH。" }
        $current = Get-Command git -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        if (-not $current -or $current.Source -ine $git.Path) {
            $env:Path = [IO.Path]::GetDirectoryName($git.Path) + ';' + $env:Path
        }
        $active = Get-Command git -CommandType Application | Select-Object -First 1
        if ($active.Source -ine $git.Path -or (Read-JobsGitVersion $active.Source) -ne $git.Version) {
            throw '当前进程的 git.exe 复检失败，已停止。'
        }
    } finally {
        if ($PSVersionTable.PSVersion.Major -le 5) { [Net.ServicePointManager]::SecurityProtocol = $tls }
        if ($locked) { $mutex.ReleaseMutex() }
        $mutex.Dispose()
    }
}
# 只有执行该助手才做体检。调用者只读取已验证的 exe 路径。
if ($MyInvocation.InvocationName -ne '.') {
    $ErrorActionPreference = 'Stop'
    [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
    try {
        Invoke-JobsWindowsGitHealth -ProbeOnly:$ProbeOnly *>&1 |
            ForEach-Object { [Console]::Error.WriteLine([string]$_) }
        $exe = Get-Command git.exe -CommandType Application -ErrorAction Stop | Select-Object -First 1
        [Console]::Out.WriteLine($exe.Source)
    } catch {
        [Console]::Error.WriteLine($_.Exception.Message)
        exit 1
    }
}
