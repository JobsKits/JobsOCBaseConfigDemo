const q=s=>document.querySelector(s)
const theme=q('#theme')
theme.value=document.documentElement.dataset.mode
theme.onchange=()=>{
  document.documentElement.dataset.mode=theme.value
  try{localStorage.setItem('jobs-component-theme',theme.value)}catch{}
}
const nav=q('nav')
const sections=[...document.querySelectorAll('main>section')]
const links=[...nav.querySelectorAll('a')]
const jump=q('.jump')
const guides=[...document.querySelectorAll('.notes aside')].map(index=>
  [...index.querySelectorAll('a')].map(a=>({a,article:document.getElementById(a.hash.slice(1))})))
function track(){
  const edge=q('header').offsetHeight+105
  for(const items of guides){
    const selected=items.filter(({article})=>article.getBoundingClientRect().top<=edge).at(-1)||items[0]
    for(const item of items) {
      if(item===selected&& !item.a.hasAttribute('aria-current'))item.a.setAttribute('aria-current','location')
      else if(item!==selected)item.a.removeAttribute('aria-current')
    }
  }
  const end=document.documentElement.scrollHeight-innerHeight
  jump.hidden=end<=1
  jump.firstElementChild.disabled=scrollY<=1
  jump.lastElementChild.disabled=scrollY>=end-1
  const current=sections.filter(s=>s.getBoundingClientRect().top<=q('header').offsetHeight+4).at(-1)
  links.forEach(a=>a.classList.toggle('current',!!current&&a.hash==='#'+current.id))
}
jump.firstElementChild.onclick=()=>scrollTo(0,0)
jump.lastElementChild.onclick=()=>scrollTo(0,document.documentElement.scrollHeight)
addEventListener('scroll',track,{passive:true})
new ResizeObserver(()=>{document.documentElement.style.setProperty('--bar',q('header').offsetHeight+'px');track()}).observe(q('header'))
new ResizeObserver(track).observe(document.body)
track()
document.querySelectorAll('.copy').forEach(b=>{
  b.onclick=async()=>{
    const target=b.closest('.code').querySelector('code')
    try{
      await navigator.clipboard.writeText(target.textContent)
      b.textContent='已复制'
    }catch{
      // 部分本地文件页面不开放异步剪贴板，仍允许从临时选区复制。
      const field=document.createElement('textarea')
      field.value=target.textContent
      field.style.cssText='position:fixed;top:0;left:0;opacity:0'
      document.body.append(field)
      field.select()
      let copied=false
      try{copied=document.execCommand('copy')}catch{}
      field.remove()
      b.focus({preventScroll:true})
      if(copied){
        b.textContent='已复制'
        setTimeout(()=>b.textContent='复制',2000)
        return
      }
      target.closest('details').open=true
      const r=document.createRange()
      r.selectNodeContents(target)
      getSelection().removeAllRanges()
      getSelection().addRange(r)
      b.textContent='已选中'
    }
    setTimeout(()=>b.textContent='复制',2000)
  }
})
function chart(box) {
  const viewport=box.querySelector('.viewport'), images=viewport.querySelectorAll('svg')
  const pointers=new Map()
  let scale=1,x=0,y=0
  function render(){
    const limitX=(scale-1)*viewport.clientWidth/2,limitY=(scale-1)*viewport.clientHeight/2
    x=Math.max(-limitX,Math.min(x,limitX))
    y=Math.max(-limitY,Math.min(y,limitY))
    for (const svg of images) svg.style.transform='translate('+x+'px,'+y+'px) scale('+scale+')'
    box.querySelector('output').textContent=Math.round(scale*100)+'%'
  }
  function zoom(k,cx=0,cy=0){
    const ratio=Math.min(8,Math.max(1,scale*k))/scale
    x=cx+(x-cx)*ratio
    y=cy+(y-cy)*ratio
    scale*=ratio
    render()
  }
  const actions=[()=>zoom(.8),()=>zoom(0),()=>zoom(1.25)]
  box.querySelectorAll('.tools button').forEach((b,i)=>b.onclick=actions[i])
  viewport.onkeydown=e=>{
    const action={'-':actions[0],'0':actions[1],'+':actions[2],'=':actions[2],ArrowUp:()=>y+=25,ArrowDown:()=>y-=25,ArrowLeft:()=>x+=25,ArrowRight:()=>x-=25}[e.key]
    if(action){e.preventDefault();action();render()}
  }
  function point(e){
    const r=viewport.getBoundingClientRect()
    return {x:e.clientX-r.left-r.width/2,y:e.clientY-r.top-r.height/2}
  }
  viewport.addEventListener('wheel',e=>{
    e.preventDefault()
    const p=point(e)
    zoom(Math.exp(-e.deltaY*.002),p.x,p.y)
  },{passive:false})
  viewport.onpointerdown=e=>{
    if(e.button===1)e.preventDefault()
    viewport.setPointerCapture(e.pointerId)
    pointers.set(e.pointerId,point(e))
  }
  viewport.onpointermove=e=>{
    const a=pointers.get(e.pointerId)
    if(!a)return
    const b=point(e)
    pointers.set(e.pointerId,b)
    if(pointers.size===2){
      const other=[...pointers.values()].find(p=>p!==b)
      const dist=p=>Math.hypot(p.x-other.x,p.y-other.y)
      zoom(dist(b)/Math.max(1,dist(a)),(a.x+other.x)/2,(a.y+other.y)/2)
      x+=(b.x-a.x)/2;y+=(b.y-a.y)/2
    }else if(e.buttons===4)zoom(Math.exp((a.y-b.y)*.015),a.x,a.y)
    else{x+=b.x-a.x;y+=b.y-a.y}
    render()
  }
  viewport.onlostpointercapture=e=>pointers.delete(e.pointerId)
  new ResizeObserver(render).observe(viewport)
}
document.querySelectorAll('.chart').forEach(chart)
function restore(){
  if (!location.hash)return
  let id
  try{id=decodeURIComponent(location.hash.slice(1))}catch{return}
  const target=document.getElementById(id==='reference'?(q('.topic')?.id||'install'):id)
  if(!target)return
  const folded=target.closest('details')
  if(folded)folded.open=true
  document.documentElement.style.setProperty('--bar',q('header').offsetHeight+'px')
  target.scrollIntoView()
}
addEventListener('load',restore)
addEventListener('hashchange',restore)
