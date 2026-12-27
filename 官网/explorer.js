const $ = id => document.getElementById(id)
const words = {
  workspaceBuild:["工作区构建","Xcode workspace"],
  batchBuild:["一键构建","One-command build"],
  nativeBuild:["原生 Bazel","Native Bazel"],
  quickMode:["默认先安装 OCR、准备 Pods，再用一次工作区构建导出 App 和全部组件。依赖已就绪时，--quick 只构建 App。","Install OCR and prepare Pods, then export the app and all components in one workspace build. With dependencies ready, --quick builds only the app."],
  nativeMode: ["两种视图写入同一份 JobsOCBazel.xcodeproj。xcodeproj 聚焦头像示例，xcodeproj_all 展示全部原生组件和测试。原生构建无需 Pods 或 OCR。完整 App 用原工作区构建。","Both views write JobsOCBazel.xcodeproj. Choose xcodeproj for the avatar demo or xcodeproj_all for all native components and tests. Neither needs Pods or OCR. Build the full app in the original workspace."],
  mermaidSource:["查看 Mermaid 源码","View Mermaid source"],
  quickCommands:["工程根目录","From project root"],
  componentCommands:["组件与宿主","Components & app"],
  nativeCommands:["原生库与测试","Native libraries & tests"],
  cacheScope:["构建缓存","Build cache"],
  cacheNote:["CI 按分支、平台和工具链复用原生库的 Bazel 磁盘缓存。只有主仓向 main 或 byPods 推送时才写入。工作区构建沿用本机 DerivedData。","CI reuses the native Bazel disk cache by branch, platform and toolchain. Only pushes to main or byPods in the source repository save it. Workspace builds use local DerivedData."],
  workspaceMode:["用 Xcode 打开原工作区。自建组件由 CocoaPods 管理，也提供独立 SPM 包和 JobsAllPods 汇总入口。","Open the workspace in Xcode. Components are local CocoaPods libraries, with individual SPM packages and the JobsAllPods aggregate."],
  lede:["沿着组件间的调用关系，查看本地 Pod 的依赖、使用方和锁定版本。","Explore local Pods, their consumers and locked versions."],hook:["pod install 或 pod update 成功退出后读取最终锁文件。跳过、只读和失败路径保留上一版。","After pod install or pod update succeeds. Skipped, read-only and failed runs preserve the last snapshot."],
  graph:['依赖图谱','Dependencies'],sources:['数据来源','Sources'],catalog:['组件目录','Components'],
  system:['跟随系统','System'],day:['白天','Light'],night:['黑夜','Dark'],auto:['自动','Auto'],
  theme:['主题','Theme'],language:['语言','Language'],declared:['声明','Declared'],resolved:['锁定','Resolved'],
  copy:['复制节点','Copy node'],copied:['已复制','Copied'],search:['搜索包名或版本','Search package or version'],
  all:['全部节点','All nodes'],local:['内部节点','Internal'],other:['其他节点','Other nodes'],
  direct:['直接引入','Direct'],indirect:['传递依赖','Transitive'],scope:['筛选节点','Filter nodes'],
  nodes:['个节点','nodes'],edges:['条关系','edges'],none:['没有匹配的节点','No results'],
  uses:['依赖项','Requires'],used:['使用方','Used by'],deep:['含间接关系','Include indirect'],
  hint:['拖动旋转 · 点击节点切换','Drag to rotate · Select a node'],empty:['没有记录到这类关系','No links of this type recorded'],
  missing:['请加载当前工程的 官网/Dependencies/graph.json','Open this project’s 官网/Dependencies/graph.json'],
  basis:['清单与范围','Scope'],verify:['只读核对','Verify'],trigger:['更新时机','Updates'],docs:['工程资料','Project'],
  noLock:['没有完整锁图，仅展示清单声明。','No complete lock graph available. Showing declarations only.'],
  first:['回到顶部','Top'],last:['到达底部','Bottom'],out:['缩小','Zoom out'],in:['放大','Zoom in'],reset:['复位','Reset'],
  map:['直连关系预览，左右方向键旋转，加减号缩放，Home 复位','Direct neighbors. Arrow keys rotate, + and − zoom, Home resets.'],
  details:['最多展示六个直连节点，完整关系列于图下。','Up to six direct neighbors. See the full list below.']
}
const t = key => words[key][document.documentElement.lang==='en'?1:0]
let data, graph, internal, current, mode='declared', side='down', links, matches, selected, copyTimer
const scene = createScene($('map'),name=>choose(name,true))
function badge(node) {
  return graph.versions?.[node] || ''
}
function fit() {
  const el = document.querySelector('h1')
  el.style.fontSize=''
  for(let step=0;step<4 && el.scrollWidth>el.clientWidth;step++) {
    el.style.fontSize=(parseFloat(getComputedStyle(el).fontSize)*el.clientWidth/el.scrollWidth-.65)+'px'
  }
}
function limits() {
  const max = document.documentElement.scrollHeight - innerHeight
  $('jump').hidden=max<=1
  $('first').disabled=scrollY<=1
  $('last').disabled=scrollY>=max-1
}
function translate() {
  document.querySelectorAll('[data-t]').forEach(el=>el.textContent=t(el.dataset.t))
  for (const key of ['language','theme','map','scope','search','first','last','in','out','reset']) {
    $(key).setAttribute('aria-label', t(key))
    $(key).title=t(key)
  }
  $('search').placeholder=t('search')
  document.querySelector('.legend').title=t('details')
  if (graph) refresh()
  fit()
  limits()
}
function setMode(next) {
  mode=next
  graph = next==='resolved' ? data.resolved : data
  internal = new Set(graph.internal || data.internal)
  links = new Map(graph.nodes.map(name=>[name,{up:[],down:[]}]))
  for (const [from,to] of graph.edges) {
    links.get(from).down.push(to)
    links.get(to).up.push(from)
  }
  if (!links.has(current)) {
    const score = name => {
      const {up,down} = links.get(name)
      return (internal.has(name)?5:0) + (up.length && down.length ? 8 : 0) + Math.min(6,up.length+down.length)
    }
    current = graph.nodes.reduce((a,b)=>score(a)>=score(b)?a:b)
  }
  $('scope').value='all'
  $('search').value=''
  $('scope').querySelector('[value=direct]').hidden = !graph.direct
  $('scope').querySelector('[value=indirect]').hidden = !graph.direct || next!=='resolved'
  side = links.get(current).down.length ? 'down':'up'
  refresh()
}
function refresh() {
  $('resolved').hidden = !data.resolved
  for (const key of ['declared','resolved']) $(key).setAttribute('aria-pressed',String(mode===key))
  $('stats').textContent = `${graph.nodes.length} ${t('nodes')}  ·  ${graph.edges.length} ${t('edges')}`
  $('notes').textContent = [...(data.notes||[]),...(!data.resolved?[t('noLock')]:[])].join(' ')
  filter()
  describe()
}
function button(name) {
  const b = document.createElement('button')
  b.textContent=name
  b.title = [name,badge(name)].filter(Boolean).join(' · ')
  b.onclick=()=>choose(name,true)
  return b
}
function filter() {
  if(!graph) return
  const q = $('search').value.trim().toLowerCase()
  const scope = $('scope').value
  const direct = new Set(graph.direct)
  matches = graph.nodes.filter(name=>{
    if (scope==='local'&&!internal.has(name) || scope==='other'&&internal.has(name)) return false
    if (scope==='direct'&&!direct.has(name)) return false
    if (scope==='indirect'&&(direct.has(name)||!links.get(name).up.length)) return false
    return !q || (name+' '+badge(name)).toLowerCase().includes(q)
  })
  $('total').textContent=matches.length
  selected = null
  const list=$('results')
  list.replaceChildren(...matches.map(name=>{
    const b=button(name)
    b.textContent=''
    const span=document.createElement('span')
    span.textContent=name
    b.append(span)
    if(internal.has(name)) b.className='local'
    if(name===current) { b.setAttribute('aria-current','true');selected=b }
    const small=document.createElement('small')
    small.textContent=links.get(name).down.length+' ↗'
    b.append(small)
    b.onclick=()=>choose(name,false,b)
    return b
  }))
  list.scrollTop=0
  if (selected && !q) {
    list.scrollTop=selected.getBoundingClientRect().top-list.getBoundingClientRect().top-list.clientHeight/2+selected.offsetHeight/2
  }
  if (!matches.length) list.textContent=t('none')
}
function choose(name,fromChart,b) {
  current=name
  if (!links.get(name)[side].length) side=side==='up'?'down':'up'
  if(fromChart) {
    if (!matches.includes(name)) {
      $('search').value=''
      $('scope').value='all'
      filter()
    }
    b=$('results').children[matches.indexOf(name)]
    if(b) {
      const box=$('results').getBoundingClientRect()
      $('results').scrollTop+=b.getBoundingClientRect().top-box.top-box.height/2+b.offsetHeight/2
    }
  }
  selected?.removeAttribute('aria-current')
  selected=b
  selected?.setAttribute('aria-current','true')
  describe()
}
function related(dir) {
  const seen=new Set([current])
  for (const name of seen) {
    for (const item of links.get(name)[dir]) seen.add(item)
    if (!$('deep').checked) break
  }
  seen.delete(current)
  return [...seen]
}
function showLinks() {
  for(const key of ['down','up']) {
    const list=related(key)
    $(key).textContent=t(key==='down'?'uses':'used')+'  '+list.length
    $(key).setAttribute('aria-pressed',String(side===key))
    if(side===key) {
      $('related').replaceChildren(...list.map(button))
      if(!list.length) $('related').textContent=t('empty')
      $('related').scrollTop=0
    }
  }
}
function describe() {
  clearTimeout(copyTimer)
  $('copy').textContent=t('copy')
  $('name').textContent=current
  const type=internal.has(current)?'local':'other'
  const spec=data.specs?.find(row=>row.name===current)
  $('meta').textContent=[t(type),badge(current)].filter(Boolean).join(' · ')
  if (spec?.path) {
    const a = document.createElement('a')
    a.href = 'https://github.com/JobsKits/JobsOCBaseConfigDemo/blob/byPods/'+spec.path.split('/').map(encodeURIComponent).join('/')
    a.textContent = spec.path+' ↗'
    a.target='_blank'
    a.rel='noopener noreferrer'
    $('meta').append(' · ',a)
  }
  const {down,up}=links.get(current)
  const list=[{name:current}]
  for(let i=0;i<6;i++) for(const [kind,name] of [['up',up[i]],['down',down[i]]]) {
    if(name && list.length<7 && !list.some(item=>item.name===name)) list.push({kind,name})
  }
  scene(list)
  showLinks()
}
function start(value) {
  if(value?.schemaVersion!==1 || !value.nodes?.length || !Array.isArray(value.internal)) throw Error('Unsupported graph')
  for(const group of [value,value.resolved].filter(Boolean)) {
    const nodes=new Set(group.nodes)
    if (!nodes.size || nodes.size!==group.nodes.length || !group.nodes.every(n=>typeof n==='string') ||
        !group.edges.every(([a,b])=>nodes.has(a)&&nodes.has(b))) throw Error('Invalid edges')
  }
  data=value
  $('notice').hidden=true
  setMode('declared')
  limits()
}
$('copy').onclick=async()=>{
  if(!graph) return
  const raw=JSON.stringify({name:current,mode,version:badge(current),...links.get(current)},null,2)
  try { await navigator.clipboard.writeText(raw) }
  catch { window.prompt(t('copy'),raw);return }
  $('copy').textContent=t('copied')
  clearTimeout(copyTimer)
  copyTimer=setTimeout(()=>$('copy').textContent=t('copy'),1600)
}
for(const key of ['language','theme']) {
  $(key).value=prefs.state[key]
  $(key).onchange=()=>{prefs.set(key,$(key).value);translate()}
}
for(const key of ['declared','resolved']) $(key).onclick=()=>{if(data && (key==='declared'||data.resolved)) setMode(key)}
for(const key of ['down','up']) $(key).onclick=()=>{if(graph) {side=key;showLinks()}}
$('deep').onchange=()=>{if(graph)showLinks()}
$('scope').onchange=filter
$('search').oninput=filter
$('search').onkeydown=e=>{if(e.key==='Enter') $('results').querySelector('button')?.click()}
$('first').onclick=()=>scrollTo(0,0)
$('last').onclick=()=>scrollTo(0,document.documentElement.scrollHeight)
window.addEventListener('languagechange',()=>{prefs.apply();translate()})
window.addEventListener('scroll',limits,{passive:true})
new ResizeObserver(()=>{fit();limits()}).observe(document.body)
$('load').onchange=async e=>{
  try { start(JSON.parse(await e.target.files[0].text())) }
  catch { $('notice').hidden=false }
}
translate()
async function load() {
  if(location.protocol!=='file:') {
    const response=await fetch('./Dependencies/graph.json',{cache:'no-cache'})
    if(!response.ok) throw Error('Missing graph')
    return start(await response.json())
  }
  await new Promise((resolve,reject)=>{
    const script=document.createElement('script')
    script.src='./Dependencies/offline.js'
    script.onload=resolve
    script.onerror=reject
    document.head.append(script)
  })
  start(window.JobsGraph)
}
load().catch(()=>{$('notice').hidden=false})
