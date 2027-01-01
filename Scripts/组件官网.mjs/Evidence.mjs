import {createHash} from 'node:crypto'
import {existsSync,readFileSync,readdirSync,lstatSync} from 'node:fs'
import {basename,dirname,join} from 'node:path'
import {demoFor} from './Demos.mjs'

const excluded=new Set(['Pods','node_modules','build','DerivedData','.官网','PodsManual','vendor','ThirdParty'])
const source=/\.(swift|mm?|c|cc|cpp|h|hpp|metal|dart|podspec|rb|sh|zsh|rs|kt|java|strings|xib|storyboard)$|^pubspec(?:\.ohos)?\.yaml$/
export function fingerprint(dir,hostTests=[]){
  const hash=createHash('sha256')
  function add(key,file){
    hash.update(key+'\0')
    hash.update(createHash('sha256').update(readFileSync(file)).digest())
  }
  function walk(relative){
    const current=join(dir,relative)
    for(const name of readdirSync(current).sort()){
      if(name.startsWith('.')||excluded.has(name)||/^ManualBy/.test(name)||name.endsWith('.xcframework'))continue
      const file=join(current,name)
      const entry=lstatSync(file)
      if(entry.isDirectory())walk(join(relative,name))
      else if(entry.isFile()&&source.test(name))add(join(relative,name),file)
    }
  }
  walk('')
  const allowed=[
    /^test\/[\w/-]+\.dart$/,
    /^Podfile(?:\.deps|\.lock)?$/,
    /^JobsOCModules\/\.官网\/验证\/(?:复验消费方\.rb|用例\/\w+\/\w+\.swift\.txt)$/,
    /^JobsByPubs\/\.官网\/联验\/(?:验证\.mjs|组件联验\.dart)$/,
    /^JobsOCModules\/BRPickerView(?:Swift|Extra)@Pods\/\.官网\/验证\/(?:Verify\.rb|PickerHost\.(?:m|swift)\.in|PickerUITests\.swift\.in)$/
  ]
  for(const name of hostTests){
    if(!allowed.some(pattern=>pattern.test(name))||name.split('/').some(n=>!n||n==='.'||n==='..'))throw Error('宿主测试路径不合法 '+name)
    const file=join(dirname(dirname(dir)),name)
    if(!existsSync(file)||!lstatSync(file).isFile())return null
    add('host/'+name,file)
  }
  return hash.digest('hex')
}

function pending(m) {
  const checks=[
    [/^BRPicker/, '滚轮滑动后确认与取消的回调'],
    [/Bluetooth/, '真机连接、断开及外设应答'],
    [/AudioRecorder/, '真机麦克风授权、录音与系统中断'],
    [/VoicePlayback/, '真机音频路由与播放中断'],
    [/VideoRecorder/, '真机摄像头权限与录制回放'],
    [/CallKit/, '真机来电、接听与音频会话切换'],
    [/BioKit/, '真机生物识别授权与取消'],
    [/Photo|MediaSource|media_source/, '真机相册权限与取消返回'],
    [/RustOCR|_ocr/, '真机离线引擎对实际图片的识别'],
    [/MobileDB|mobile_db/, '产品宿主内原生写入、重开与重复投递'],
    [/DeviceGuard/, '不同实际设备上的检测信号与误报'],
    [/Capture/, '真机截屏通知与前后台切换'],
    [/Notification/, '真机授权及后台通知送达'],
    [/WebSocket|Networking|JobsAPIs/, '宿主断网、重连及超时恢复'],
    [/MetalKit/, '真机 GPU 上的采样与深度测试'],
    [/AppIconRibbon/, '归档后安装包的实际图标']
  ]
  const scenario=checks.find(([pattern])=>pattern.test(m.name))?.[1]
  if(scenario)return scenario
  const steps=Array.from(m.graphs[1].matchAll(/\["([^"]+)"\]/g),item=>item[1])
  return steps.length>=4?'宿主流程「'+steps.slice(-2).join(' → ')+'」':'应用内的「'+demoFor(m).topic+'」完整流程'
}

export function validation(dir,m){
  const file=join(dir,'.官网','验证记录.json')
  const record=existsSync(file)?JSON.parse(readFileSync(file,'utf8')):null
  if(!record||record.package!==basename(dir)||!record.digest||record.digest!==fingerprint(dir,record.hostTests)){
    return {historical:record?.package===basename(dir),rows:[['验证记录',0,30,'当前版本没有匹配的运行证据。',record?'源码、清单或测试有变化，请重新验证。':'请在本包执行针对性检查并登记结果。']]}
  }
  const {runs,integration}=record
  if(!runs?.length||!runs.every(r=>r.date&&r.environment&&r.scope&&r.command&&
      [r.passed,r.failed,r.skipped].every(v=>Number.isInteger(v)&&v>=0)))throw Error('验证记录缺少必要字段')
  const actions=runs.filter(r=>r.kind!=='语法解析')
  const parse=actions.length===0
  const passed=actions.reduce((n,r)=>n+r.passed,0)
  const failed=runs.reduce((n,r)=>n+r.failed,0)
  const skipped=runs.reduce((n,r)=>n+r.skipped,0)
  const ran=passed+failed
  const base=runs.some(r=>r.passed>0)?5:0
  const points=base+(ran&&passed?Math.floor(15*passed/ran)+(failed+skipped===0?5:0):0)
  const label=runs.map(r=>r.date+' · '+r.environment+'。'+r.kind+' 通过 '+r.passed+
    (r.kind==='语法解析'?' 份源码':' 项')+'，失败 '+r.failed+'，跳过 '+r.skipped+'。'+r.scope).join(' ')
  const gap=parse?'本地副本没有独立测试入口，尚未编译或运行。':
    failed+skipped?('需复核 '+failed+' 项失败、'+skipped+' 项跳过。'):''
  const confirmed=integration?.passed===true&&integration.environment&&integration.date&&integration.scope
  return {record,rows:[
    [parse?'源码检查':'自动化验证',points,25,label,gap],
    ['应用联验',confirmed?5:0,5,confirmed?integration.date+' · '+integration.environment+'。'+integration.scope:'',confirmed?'':'待验证'+pending(m)+'。']
  ]}
}
