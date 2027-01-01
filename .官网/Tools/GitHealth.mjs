// 只在 Windows 运行随包助手。保留业务 stdout 给 JSON、构建清单等调用方。
import { spawnSync } from 'node:child_process'
import { existsSync } from 'node:fs'
import { dirname, join, win32 } from 'node:path'
import { fileURLToPath } from 'node:url'

export function ensureWindowsGit({ probeOnly = false, localOnly = false } = {}) {
  if (process.platform !== 'win32') return 'git'
  const options = { encoding: 'utf8', stdio: ['ignore', 'pipe', 'inherit'] }
  if (localOnly) {
    const probe = spawnSync('git.exe', ['--version'], options)
    if (probe.error || probe.status !== 0 || !/^git version \d+\.\d+\.\d+/.test(probe.stdout)) {
      throw new Error('本机 Git 不可用。只读或离线模式不会下载安装，请先准备 Git for Windows。')
    }
    return 'git.exe'
  }
  const windows = process.env.SystemRoot
  const host = (dir) => join(windows, dir, 'WindowsPowerShell', 'v1.0', 'powershell.exe')
  const shell = existsSync(host('Sysnative')) ? host('Sysnative') : host('System32')
  const args = ['-NoLogo', '-NoProfile', '-NonInteractive']
  const policy = spawnSync(shell, [...args, '-Command',
    "$ErrorActionPreference='Stop'; if ((Get-ExecutionPolicy) -eq 'Restricted' -and -not (Get-ExecutionPolicy -List | Where-Object { $_.ExecutionPolicy -ne 'Undefined' })) { exit 12 }; exit 0"
  ], options)
  if (policy.error) throw policy.error
  if (policy.status === 12) args.push('-ExecutionPolicy', 'RemoteSigned')
  else if (policy.status !== 0) throw new Error('无法核实 PowerShell 执行策略。')
  args.push('-File', fileURLToPath(new URL('./GitHealth.ps1', import.meta.url)))
  if (probeOnly) args.push('-ProbeOnly')
  const result = spawnSync(shell, args, options)
  if (result.error) throw result.error
  if (result.status !== 0) throw new Error('Git for Windows 体检失败，请检查上方错误。')
  const git = result.stdout.trim()
  if (!win32.isAbsolute(git) || /[\r\n\0;]/.test(git) || win32.basename(git).toLowerCase() !== 'git.exe') {
    throw new Error('无法确认 Git for Windows 的可执行路径。')
  }
  process.env.PATH = dirname(git) + ';' + process.env.PATH
  return git
}
