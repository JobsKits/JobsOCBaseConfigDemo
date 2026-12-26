// 只读取示例里的字面量。原生代码、网络请求和设备权限均不在网页执行。
function playback(base, code) {
  const {kind,topic}=base
  const state=(display,action,result)=>({display,action,result})
  const scene=(states,start=0)=>({...base,states,start})
  if(kind==='ribbon'){
    const configurations=Array.from(code.matchAll(/^([A-Z]+)_TEXT=(.+)$/gm),m=>state(m[2].trim(),'切换配置',m[1]+' · 图标绶带'))
    if(configurations.length>1)return scene(configurations)
  }
  if(kind==='step'){
    const match=code.match(/(?:configureWithValue:|configure\(value:)\s*(\d+),?\s+minimumValue:\s*@?(\d+),?\s+maximumValue:\s*@?(\d+)/)
    if(match){
      const [,value,min,max]=match.map(Number)
      if(min<=value&&value<=max&&max>min&&max-min<=100){
        const states=Array.from({length:max-min+1},(_,i)=>state(String(min+i),i===max-min?'回到下限':'增加一项',(code.includes('print(stepper.value)')?'print(stepper.value) → ':'当前值 ')+(min+i)+' · 范围 '+min+' – '+max))
        return scene(states,value-min)
      }
    }
  }
  if(kind==='progress'||kind==='dial'){
    const value=code.match(/\.byProgress\(([\d.]+)\)/)?.[1]
    const pct=value?Math.round(Number(value)*100):Number(code.match(/updateProgressText\(@"[^"]*?(\d+)%/)?.[1])
    if(pct>=0&&pct<=100){
      const stops=[...new Set([0,25,50,75,100,pct])].sort((a,b)=>a-b)
      return scene(stops.map(x=>state(x+'%',x===100?'重新开始':'推进进度',topic+' · '+x+'%')),stops.indexOf(pct))
    }
  }
  if(kind==='linked'){
    const labels=Array.from(code.matchAll(/MenuItem\(title:\s*"([^"]+)"/g),m=>m[1])
    if(labels.length>1&&labels.length<=3){
      const selected=Number(code.match(/selectMenu\(at:\s*(\d+)/)?.[1]||0)
      return scene(labels.map((s,i)=>state(s,'切换栏目',s+'内容 · 索引 '+i)),Math.min(labels.length-1,selected))
    }
  }
  if(kind==='timer'){
    const from=Number(code.match(/(?:byJobsCountdownDuration\(|\.down\(from:\s*|byStartTime\()(\d+)/)?.[1])
    if(from>=2&&from<=86400){
      const end=topic==='验证码冷却'?'重发':'结束'
      const stops=[...new Set([from,Math.floor(from/2),Math.min(10,Math.ceil(from/4))])].sort((a,b)=>b-a)
      return scene([state('就绪','开始倒计时','倒计时 '+from+' 秒'),...stops.map((x,i)=>
        state(x+' s',stops[i+1]?'快进 '+(x-stops[i+1])+' 秒':'快进到期','剩余 '+x+' 秒')),
        state(end,'复位',end==='重发'?'按钮重新可用':'计时已结束')])
    }
    const message=code.match(/\bprint\("([^"\\]{1,30})"\)/)?.[1]
    if(message&&topic==='定时任务'){
      const delay=Number(code.match(/\.after\((?:JobsPeriod\(|\.second\s*\*\s*)(\d+)\)/)?.[1])
      if(delay)return scene([state(delay+' s','快进到期','等待 '+delay+' 秒'),state('完成','再试一次','print → '+message)])
      return scene(base.states.map((v,i)=>i===1||i===2?{...v,result:'print → '+message}:v))
    }
  }
  if(kind==='ticker'){
    const content=code.match(/(?:\.text\s*=\s*@?|\.byText\(@?)"([^"\\\n]{6,})"/)?.[1]
    if(content){
      const text=Array.from(content+' · '+content)
      return scene([0,4,8].map((offset,i)=>state(text.slice(offset,offset+7).join(''),i===2?'从头播放':'继续滚动',content)))
    }
  }
  if(topic==='字母索引'){
    const names=code.match(/\bnames\s*=\s*@?\[([^\]]+)\]/)?.[1]
    if(names){
      const labels=Array.from(names.matchAll(/"([^"]+)"/g),m=>m[1])
      if(labels.length>1&&labels.length<=3)return scene(labels.map(name=>state(name,'选择下一位','已选联系人 · '+name)))
    }
    if(code.includes('jobsContactAvatarGlyph')){
      const checks=Array.from(code.matchAll(/jobsContactAvatarGlyph\('([^']*)'\)\s*==\s*'([^']+)'/g),m=>state(m[2],'切换姓名',(m[1].trim()||'空姓名')+' → '+m[2]))
      if(checks.length>1)return scene(checks)
    }
  }
  if(topic==='类型检查'&&code.includes('safeGet<int>')&&code.includes("'count': '8'")){
    return scene([state('"8"','检查类型','count 的值是字符串'),state('String','使用默认值','期望 int，类型不匹配'),state('0','重新取值','safeGet<int> → 0')])
  }
  if(kind==='ticker'){
    const labels=Array.from(code.matchAll(/\.byTitle\(@?"([^"]+)"/g),m=>m[1])
    if(labels.length>=2)return scene(labels.slice(0,12).map((label,i)=>state(label,'下一条','第 '+(i+1)+' 条公告 · '+label)))
  }
  if(topic==='语言切换'&&code.includes('"首页"')){
    return scene([state('首页','切换英语','简体中文 · 示例译文'),state('Home','切换越南语','English · 示例译文'),
      state('Trang chủ','切换中文','Tiếng Việt · 示例译文')],code.includes('switchTo("vi")')?2:0)
  }
  if(kind==='calendar'&&/firstWeekday\s*=\s*2/.test(code))return {...base,start:1}
  if(base.door){
    const page=/\.(?:register|signUp)\b/.test(code)?1:/\.(?:forgot|forget|reset)\w*/i.test(code)?2:0
    return {...base,start:page+(base.states.length===6&&/sideRail|railConfig/.test(code)?3:0)}
  }
  return base
}

// 每页共用一个对话框。首次打开才创建场景，离开视口时沿用首屏的暂停机制。
export function attachExamples(template,logo,mountPicker){
  const base=JSON.parse(template.dataset.demo)
  const dialog=document.createElement('dialog')
  dialog.className='preview'
  dialog.setAttribute('aria-labelledby','preview-title')
  dialog.innerHTML='<div class="preview-head"><div><small></small><strong id="preview-title"></strong></div><button type="button" aria-label="关闭体验" autofocus>×</button></div><div class="preview-content"></div><p class="preview-note">网页模拟 · 不运行原生代码或访问设备</p>'
  document.body.append(dialog)
  const root=dialog.querySelector('.preview-content')
  const title=dialog.querySelector('strong')
  const close=dialog.querySelector('button')
  let reset,dispose
  close.onclick=()=>dialog.close()
  dialog.addEventListener('close',()=>{
    if(dialog.open)return
    dispose?.()
    dispose=null
    if(!reset)root.replaceChildren()
  })
  dialog.addEventListener('click',e=>{
    if(e.target!==dialog)return
    const rect=dialog.getBoundingClientRect()
    if(e.clientX<rect.left||e.clientX>rect.right||e.clientY<rect.top||e.clientY>rect.bottom)dialog.close()
  })
  let heading=''
  for(const el of document.querySelectorAll('main :is(h3,h4,h5,h6,.code)')){
    if(!el.classList.contains('code')){
      heading=el.textContent.trim()
      continue
    }
    const lang=el.querySelector('summary').textContent.trim()
    const mainCall=el.matches('#install > .columns > div:last-child .code')
    if(!mainCall&&!/^(?:swift|objc|objective-c|dart)$/i.test(lang))continue
    const code=el.querySelector('code').textContent
    const label=heading||base.topic
    const start=document.createElement('button')
    start.type='button'
    start.className='try-example'
    start.textContent='体验调用'
    start.setAttribute('aria-haspopup','dialog')
    start.setAttribute('aria-label','体验调用 · '+label)
    const tools=document.createElement('div')
    tools.className='example-tools'
    tools.append(start,el.querySelector('.copy'))
    el.append(tools)
    start.onclick=()=>{
      const picker=mountPicker&&base.topic==='城市选择'&&/\bBR(?:String|SystemDate|Date)Picker\s*\(/.test(code)
      dialog.querySelector('small').textContent=document.querySelector('.brand').textContent.trim()
      title.textContent=label==='调用示例'?base.topic:label
      dialog.showModal()
      dialog.scrollTop=0
      if(picker){
        dispose=mountPicker(root,code)
      }else{
        if(!reset){
          root.append(template)
          reset=logo(template)
        }
        reset(playback(base,code))
        const caption=template.querySelector('figcaption')
        const same=title.textContent===base.topic
        if(base.door){
          caption.firstChild.textContent=same?'表单样式 ':base.topic+' '
        }else caption.style.display=same?'none':''
      }
    }
  }
}
