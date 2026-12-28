// 在生成器的离线浏览器中执行。按原文的章节边界搬移节点，不拆开代码、表格和下级说明。
export function organize({html,meta}){
  const root=document.createElement('div')
  root.innerHTML=html
  const {name,version,summary,install,example,storage,note,instruction,graphs,platform}=meta
  const trim=s=>s.replace(/\s+/g,' ').trim()
  const comparable=s=>trim(s).replace(/[。.]$/,'')
  const headings=/^H[1-6]$/
  const prefix=/^\s*(?:[一二三四五六七八九十百零〇]+[、.．]|(?:\d+\.)*\d+(?:[、．)]|\.(?=\s)))\s*/
  const knownText=new Set([summary,storage,note,instruction].map(comparable))
  const seenCode=new Map([[install.trim(),['install','安装到宿主']],[example.trim(),['install','调用示例']],
    ...graphs.map((g,i)=>[g.trim(),['design',i?'关键流程':'架构图']])])
  const aliases=new Map([['前言','top'],['🔚','bottom'],['component-guide','install']])
  const topics={environment:[],install:[],design:[],score:[]}
  const labels={environment:'使用范围',install:'使用方法',design:'设计说明',score:'验证说明'}

  function target(s){
    if(/单元验证|校验|验收|门禁|测试|验证|回归|排查|自检|故障|发布|交付|质量|检查清单/.test(s))return 'score'
    if(/适用|兼容|环境|平台|版本要求|最低版本|系统要求|前置|前提|部署要求|权限|依赖关系|资源说明|支持范围|用途|定位|介绍|简介|核心目标|前言|功能说明|能力范围|功能概述|设计目标|设备要求|注意事项|限制条件|许可|鸣谢/.test(s))return 'environment'
    if(/架构|设计|流程|分层|原理|线程|策略|生命周期|执行顺序|实现|模块|目录|数据流|职责|Core.*Support|源码|结构|持久化|依赖图|时序|机制|状态机|运行脉络|内存|队列/.test(s))return 'design'
    return 'install'
  }

  // 标题使用官网的层级。只清掉前缀，不触碰正文中的步骤号、版本号和代码。
  for(const h of root.querySelectorAll('h1,h2,h3,h4,h5,h6')){
    const n=trim(h.textContent).match(prefix)?.[0]
    if(n){
      let left=n.length
      const walk=document.createTreeWalker(h,NodeFilter.SHOW_TEXT)
      while(left&&walk.nextNode()){
        const t=walk.currentNode
        t.data=t.data.trimStart()
        const count=Math.min(left,t.length)
        t.deleteData(0,count)
        left-=count
      }
    }
  }
  for(const h of root.querySelectorAll('h1,h2,h3,h4,h5,h6')){
    if(h.lastChild?.nodeType===3)h.lastChild.data=h.lastChild.data.trimEnd()
  }
  const blocks=[]
  for(const pre of root.querySelectorAll('pre')){
    const value=pre.textContent.replace(/\n$/,'')
    const duplicate=seenCode.get(value.trim())
    if(duplicate){
      const jump=document.createElement('a')
      jump.className='crosslink'
      jump.textContent='查看'+duplicate[1]+' ↑'
      jump.href='#'+duplicate[0]
      pre.replaceWith(jump)
    }else{
      blocks.push({value,lang:pre.getAttribute('data-lang')||'代码'})
      pre.replaceWith(document.createComment('code-'+blocks.length))
    }
  }
  for(const p of root.querySelectorAll('p,blockquote')){
    if(p.querySelector('[id],pre,table,img')||p.innerHTML.includes('<!--code-'))continue
    const text=comparable(p.textContent)
    if(!text||knownText.has(text)||(name==='BRPickerViewSwift'&&text==='一个面向 iOS 12+ 的 Picker 弹层框架')||/^(?:中文架构入口[：:]\s*架构脉络与关键设计|组件官网|本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻|这份自述用于记录 .+ 在 Jobs 本地 CocoaPods 体系里的职责边界、目录结构、依赖关系和验证方式)$/.test(text))p.remove()
  }
  for(const table of root.querySelectorAll('table')){
    // 清单表中的作者、来源、授权和额外限制仍留在原表。
    if(trim(table.querySelector('th')?.textContent||'')!=='项目')continue
    for(const row of table.querySelectorAll('tbody tr')){
      if(row.cells.length!==2||row.querySelector('[id]'))continue
      const key=trim(row.cells[0].textContent),v=trim(row.cells[1].textContent)
      if((key==='Pod 名称'&&v===name)||(key==='版本'&&v===version)||
          (key==='平台'&&v.toLowerCase()===platform.toLowerCase())||
          (key==='首页'&&v==='组件官网'&&row.querySelector('a[href="#top"]')))row.remove()
    }
  }
  // 去重后才改正文，保留链接、代码、部署目标和实测版本。
  const walker=document.createTreeWalker(root,NodeFilter.SHOW_TEXT)
  while(walker.nextNode()){
    const node=walker.currentNode
    if(node.parentElement.closest('code,pre'))continue
    const link=node.previousSibling
    const prefix=link?.previousSibling
    if(link?.nodeName==='A'&&link.textContent==='iOS'&&prefix?.nodeType===3&&/最低 $/.test(prefix.data)&&/^ [\d.]+/.test(node.data)){
      prefix.data=prefix.data.replace(/最低 $/,'适用 ')
      node.data=node.data.replace(/^ (\d+(?:\.\d+)*)/,' [$1, +∞)')
    }
    node.data=node.data
      .replace(/\b(iOS|macOS|Swift|Xcode) (\d+(?:\.\d+)*)(?:\+(?![\w.])|\s*(?:及以上|或更高|以上))/g,'$1 [$2, +∞)')
      .replace(/最低(?:支持)? iOS (\d+(?:\.\d+)*)/g,'适用 iOS [$1, +∞)')
      .replace(/最低(?:要求|支持声明为) iOS([\d.]+)／([Mm]acOS)([\d.]+)/g,'支持 iOS [$1, +∞)／$2 [$3, +∞)')
      // 跨大版本的说明包含末版的全部小版本。
      .replace(/\biOS (\d+)–(\d+)(?![\d.])/g,(_,start,end)=>'iOS ['+start+', '+(Number(end)+1)+')')
  }
  // 空锚点通常紧挨在源码节标题之前，必须跟随新标题一同移动。
  const parts=[]
  let part={title:'',nodes:[],anchors:[]},pending=[]
  for(const el of [...root.childNodes]){
    if(el.nodeType===3&&!el.textContent.trim())continue
    if(el.nodeType===1&&!trim(el.textContent)&&el.id&&!el.children.length){
      pending.push(el)
      continue
    }
    if(el.nodeType===1&&/^H[12]$/.test(el.tagName)){
      parts.push(part)
      const title=trim(el.textContent).replace(/^🔥\s*/,'')
      part={title,heading:el,nodes:[],anchors:pending}
      pending=[]
    }else{
      part.nodes.push(...pending,el)
      pending=[]
    }
  }
  part.nodes.push(...pending)
  parts.push(part)
  let seq=0
  for(const part of parts){
    const {title,heading,nodes,anchors}=part
    const area=target(title||'前言')
    const id='topic-'+(++seq)
    const implicit=!title||title==='前言'||title===name||title===meta.folder
    const label=implicit?labels[area]:title==='Pod 定位'?'组件信息':title
    const box=document.createElement('article')
    const h=document.createElement('h3')
    box.id=id
    box.className='topic'
    if(heading&&!implicit&&title!=='Pod 定位')h.append(...heading.childNodes)
    else h.textContent=label
    if(heading?.id)anchors.push(heading)
    const ids=[...anchors.map(e=>e.id),...Array.from(h.querySelectorAll('[id]'),e=>e.id)]
    for(const n of nodes){
      if(n.nodeType===1&&headings.test(n.tagName)){
        const child=document.createElement('h'+Math.min(6,Number(n.tagName[1])+1))
        if(n.id)child.id=n.id
        child.append(...n.childNodes)
        box.append(child)
      }else box.append(n)
    }
    if(!trim(box.textContent)&&!box.innerHTML.includes('<!--code-')&&!box.querySelector('a[href]')){
      for(const key of ids)aliases.set(key,area)
      continue
    }
    if(implicit&&topics[area][0]?.implicit){
      const first=topics[area][0].box
      first.append(...box.childNodes)
      for(const key of ids)aliases.set(key,first.id)
      continue
    }
    box.prepend(h)
    for(const key of ids){
      if(!key||[...box.querySelectorAll('[id]')].some(e=>e.id===key))continue
      const anchor=document.createElement('span')
      anchor.id=key
      h.prepend(anchor)
    }
    topics[area].push({id,label,box,implicit})
  }
  const sections={}
  for(const [area,items] of Object.entries(topics)){
    if(!items.length){sections[area]='';continue}
    const group=document.createElement('div')
    group.className='notes'
    const body=document.createElement('div')
    body.className='topics'
    if(items.length>1){
      const index=document.createElement('aside')
      index.setAttribute('aria-label','本节主题')
      for(const {id,label} of items){
        const a=document.createElement('a')
        a.href='#'+id
        a.textContent=label
        index.append(a)
      }
      group.append(index)
    }else group.classList.add('single')
    for(const {box} of items)body.append(box)
    group.append(body)
    for(const link of group.querySelectorAll('a[href^="#doc-"]')){
      const key=link.getAttribute('href').slice(1)
      if(aliases.has(key))link.setAttribute('href','#'+aliases.get(key))
    }
    sections[area]=group.outerHTML
  }
  return {sections,blocks}
}
