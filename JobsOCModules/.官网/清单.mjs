import {basename,dirname,join,relative,resolve} from 'node:path'
import {existsSync,readFileSync,readdirSync,realpathSync} from 'node:fs'

export const web=import.meta.dirname
export const base=dirname(web)
export const host=dirname(base)
export const read=file=>readFileSync(file,'utf8')
export const profile=JSON.parse(read(join(web,'工程.json')))
if(profile.platform==='OC'){
  if(!/^[\w./-]+$/.test(profile.branch||''))throw Error('请在工程.json 标明 OC 来源分支')
  profile.name='OC '+profile.branch
}
export const sourceName={local:'本地自建',shared:'共享引用',manual:'手工接入'}
// 只纳入以 Apple 系统组件或框架为主要接口的封装，第三方适配和自绘控件仍按用途归类。
const apiGroup=['系统 API 封装','#578f35','cube','']
const apiPods=new Set([
  'JobsByUIKit','JobsByPDFKit','JobsByPhotosUI','JobsByQuartzCore','JobsByWebKit',
  'JobsSwiftMetalKit','JobsSwiftFoundation','JobsSwiftDSL','JobsByOCPods','JobsOCDSL','JobsMakes',
  'JobsCallKit','JobsOCCallKit','JobsBluetooth','JobsBioKit','JobsLocalNotification',
  'JobsSwiftOpen','JobsOCOpen','JobsGetWindow','JobsScreenCapture','JobsOCKeyboardMgr',
  'JobsListCellContextMenu','JobsOCListCellContextMenu','SYSAlertControllerExtra',
  'JobsCryptoKit','JobsCryptography','JobsSwiftWebSocket','JobsOCRuntimeKits','JobsClass',
  'JobsAudioRecorder','JobsOCAudioRecorder','JobsOCVideoRecorder','JobsSwiftTools'
])

// 计时内核、管理器和靠 JobsTimer 推进的功能归在一起。过滤只顺带用倒计时的表单和录音等组件。
const timerGroup=['Timer 衍生','#be901c','timer','']
const timerPods=new Set([
  'JobsSwiftTimer','JobsOCTimer','JobsSwiftTimerMgr','JobsOCTimerMgr','JobsSwiftTaskCenter',
  'JobsCountdownButton','JobsCountdownBtn','JobsClockView','JobsSwiftSplash','JobsOCSplash',
  'JobsMarqueeView','JobsAvatarHistory','JobsOCAvatarHistory','JobsSwiftUILabelScrolling','JobsOCUILabelScrolling',
  'JobsFuseAnimation','JobsImageRotation','JobsLuckyEnvelopeRain','JobsNetWorkTools'
])

export const groups=[
  ['界面控件','#395bd9','grid','wheel form login calendar step ruler dialog tabs bar notice menu linked tags keyboard captcha swipe adaptive ticker'],
  ['列表与导航','#00988c','list','list windows drawer refresh floating deck'],
  ['媒体与渲染','#8964cf','image','audio video photo portraits avatar rotate grid feed palette ribbon glyph fuse rain tile capture sources'],
  ['数据与网络','#ea8750','database','database transfer transform sheet array document folder scan gantt'],
  ['系统能力','#d05b80','cpu','signal shield lock call gesture orientation network'],
  ['开发工具','#4399ca','code','timer clock progress slider dial'],
  apiGroup,timerGroup
]
const names=[
  /ByUIKit|CountdownBtn|BRPicker|Calendar|Popup|Captcha|Picker|Toast|Stepper|Label|DropDown|Progress|Slider|Button|Marquee|WMZCode|BEMCheckBox|JobsClockView|interactive_geometry|JobsHotLabel|CheckBox/i,
  /EmptyView|PresentTransition|Navigate|Navigator|Navigation|NavBar|TabBar|MessageList|ListCell|Linkage|Menu|Drawer|ViewPush|Comment|Contact|Search|Refresh|advanced_list|refresh_load|List|GestureExtra|CategoryView|JobsOCSplash|JobsSwiftSplash/i,
  /Photo|Media|Image|Camera|Avatar|Capture|Recorder|Playback|Video|Texture|ByQuartz|ByPDF|Metal|Iconfont|Audio|RustOCR|rust_ocr|LoadingImage|AsyncUIKit|Animation|Skeleton|TABAnimated|XYColor/i,
  /BitsMonitor|MonitorNetwoking|Database|MobileDB|mobile_db|ObjectBox|Network|WebSocket|Reachability|Kits?DB|JobsAPIs|Uploading|YTK|Crypto|Model|Excel|ZMJ|Markdown|RichText|StringUtils|TextTools|safe.*value|JobsByWebKit|HTMLDocument|Snowflake/i,
  /Bluetooth|Device|Platform|Jobsl10n|LanMgr|Window|BioKit|Notification|Permission|LocalNotification|Open$|CallKit|Gesture|SecurityPolicy/i,
  /lab_runtime|Debug|Tools|Runtime|DSL|Block|JobsMakes|Class|BaseDefines|OCDefs|Foundation|StandardLibrary|AppIconRibbon|Timer|TaskCenter|Worker|Patch|Defines|RACExtra|OCStability|JobsScale|jobs_getx|jobs_runners|YYKits|^This$/
]
export function classify(name,kind,deps=''){
  if(apiPods.has(name))return groups.indexOf(apiGroup)
  // Swift 进度条使用 JobsSwiftTimer，同名的 OC 组件直接用 CADisplayLink。
  if(timerPods.has(name)||(name==='JobsProgressBar'&&deps.split('、').includes('JobsSwiftTimer')))return groups.indexOf(timerGroup)
  const named=names.findIndex(rule=>rule.test(name))
  const group=named>=0?named:groups.findIndex(x=>x[3].split(' ').includes(kind))
  if(group<0)throw Error('请更新分类 '+name+' · '+kind)
  return group
}
const required=(s,re,file)=>{const value=s.match(re)?.[1];if(!value)throw Error('无法读取 '+file+' '+re);return value}
const field=(text,key,f)=>required(text,new RegExp('^\\s*\\w+\\.'+key+'\\s*=\\s*["\\x27]([^"\\x27]+)','m'),f)
function specAt(dir){
  const specs=readdirSync(dir).filter(x=>profile.pub?x==='pubspec.yaml':x.endsWith('.podspec'))
  if(specs.length!==1)throw Error('清单缺失或不唯一 '+dir)
  const file=join(dir,specs[0])
  const text=read(file)
  if(profile.pub){
    const value=k=>required(text,new RegExp('^'+k+':\\s*["\\x27]?([^\\s"\\x27#]+)','m'),file)
    return {name:value('name'),version:value('version'),file,text}
  }
  return {name:field(text,'name',file),version:field(text,'version',file),file,text}
}

function archived(dir,origin){
  const {name,version}=specAt(dir)
  const file=join(dir,'.官网','index.html')
  const html=read(file)
  const md=read(join(dir,'README.md'))
  const guide=required(md,/<!-- component-guide -->([\s\S]*?)<!-- \/component-guide -->/,dir)
  const title=required(guide,/id="component-guide"><\/span>\*\*(.+?)\*\*/,dir)
  const summary=required(guide,/id="component-guide".+\n\n([^\n]+)/,dir)
  const env=required(guide,/\*\*适用环境\*\*.*?` · `([^`]+)/,dir)
  const deps=required(guide,/\*\*清单依赖\*\*　(.+?)。/,dir)
    .split('、').map(item=>item.trim().replace(/^\[([^\]]+)\]\(.+\)$/,'$1')).join('、')
  const score=Number(required(guide,/接入就绪度 (\d+)\/100/,dir))
  const kind=required(html,/data-demo="\{&quot;kind&quot;:&quot;(\w+)&quot;/,file)
  if(!existsSync(join(dir,'.官网','Site.js'))||!existsSync(join(dir,'AGENTS.md'))||
    !guide.includes('`'+name+' '+version+'`')||!html.includes('<title>'+name+'</title>')||
    !html.includes('class="total">'+score+'<')||!html.includes('·　v'+version+'<'))
    throw Error(name+' 清单、子站和 README 不一致，请先同步组件')
  return {ohos:profile.pub&&existsSync(join(dir,'pubspec.ohos.yaml')),name,version,title,summary,env,score,kind,origin,group:classify(name,kind,deps),
    deps:deps.startsWith('清单未')?'':deps,href:relative(web,file)}
}

function manual(dir,dependency,install,lock){
  const {name,version,file,text}=specAt(dir)
  const info=profile.manual?.[name]
  if(!info||!info.demo)throw Error('缺少手工包说明 '+name)
  const ios=required(text,/(?:ios_deployment_target|\.ios\.deployment_target|\.platform)\s*=\s*(?::ios,\s*)?["']([\d.]+)/,file)
  const locked=lock.split('\n').some(line=>line.startsWith('  - '+dependency+' ('+version+')')||line.startsWith('  - '+name+' ('+version+')'))
  const detail=join(web,'接入',name+'.html')
  const readme=join(dir,'README.md')
  return {...info,name,version,origin:'manual',group:classify(name,info.demo.kind),install,dependency,locked,
    env:'iOS '+ios+' 及以上',href:relative(web,detail),spec:relative(dirname(detail),file),
    readme:existsSync(readme)?relative(dirname(detail),readme):null}
}

export function inventory(){
  const result=[]
  const root=realpathSync(base)
  const declared=new Set()
  const deps=profile.pub?'':read(join(host,'Podfile.deps'))
  const lockFile=join(host,'Podfile.lock')
  const lock=profile.pub||!existsSync(lockFile)?'':read(lockFile)
  // 仅接受明确的本地路径，忽略被注释的历史依赖，子规格以真实目录去重。
  for(const line of deps.split('\n')){
    const match=line.match(/^\s*pod\s+['"]([^'"]+)['"].*?:path\s*=>\s*['"]([^'"]*JobsOCModules\/[^'"]+)['"]/)
    if(!match)continue
    const [,dependency,path]=match
    const dir=realpathSync(resolve(host,path))
    if(declared.has(dir))continue
    declared.add(dir)
    if(basename(dirname(dir)).startsWith('ManualBy')){
      if(dirname(dirname(dir))!==root)throw Error('请核对手工包位置 '+path)
      result.push(manual(dir,dependency,line.split('#')[0].trim(),lock))
    }else if(dirname(dir)!==root){
      const row=archived(dir,'shared')
      if(row.name!==dependency.split('/')[0])throw Error('共享声明与清单不符 '+dependency)
      result.push(row)
    }
  }
  for(const entry of readdirSync(base,{withFileTypes:true})){
    if(!entry.isDirectory()||entry.name.startsWith('ManualBy')||!entry.name.endsWith(profile.pub?'ByPub':'@Pods'))continue
    const dir=join(base,entry.name)
    // 迁移后留下的空目录不是 Pod。若重新放入源码或清单则要求补齐官网。
    if(profile.ignoreEmptyDirs&&!readdirSync(dir,{recursive:true,withFileTypes:true}).some(f=>f.isFile()&&!f.name.startsWith('.')))continue
    result.push(archived(dir,'local'))
  }
  const names=new Set()
  for(const item of result){
    if(names.has(item.name))throw Error('重复组件 '+item.name)
    names.add(item.name)
  }
  if(!result.length)throw Error('未发现有效组件')
  return result.sort((a,b)=>a.name.localeCompare(b.name,'en',{numeric:true}))
}
