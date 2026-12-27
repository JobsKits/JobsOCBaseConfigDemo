const one=s=>document.querySelector(s)
const all=s=>Array.from(document.querySelectorAll(s))
const root=document.documentElement
const theme=one('#theme')
theme.value=root.dataset.mode
theme.onchange=()=>{
  root.dataset.mode=theme.value
  try{localStorage.setItem('jobs-component-theme',theme.value)}catch{}
}
const topBar=one('header')
const jump=one('.jump')
const links=all('nav a')
function track(){
  const end=root.scrollHeight-innerHeight
  jump.hidden=end<=1
  jump.firstElementChild.disabled=scrollY<1
  jump.lastElementChild.disabled=scrollY>=end-1
  const current=links.filter(a=>one(a.hash).getBoundingClientRect().top<=topBar.offsetHeight+3).at(-1)
  links.forEach(a=>a.classList.toggle('current',a===(scrollY>=end-1?links.at(-1):current||links[0])))
}
const measure=new ResizeObserver(()=>{
  root.style.setProperty('--top',topBar.offsetHeight+'px')
  track()
})
measure.observe(document.body)
measure.observe(topBar)
root.style.setProperty('--top',topBar.offsetHeight+'px')
jump.firstElementChild.onclick=()=>scrollTo(0,0)
jump.lastElementChild.onclick=()=>scrollTo(0,root.scrollHeight)
addEventListener('scroll',track,{passive:true})
addEventListener('load',()=>{
  if(links.some(a=>a.hash===location.hash))one(location.hash).scrollIntoView()
  track()
})
track()
for(const button of all('.copy')){
  button.onclick=async()=>{
    const code=button.closest('.code').querySelector('code')
    let ok=false
    try{await navigator.clipboard.writeText(code.textContent);ok=true}catch{
      const field=document.createElement('textarea')
      field.style.cssText='position:fixed;top:0;opacity:0'
      field.value=code.textContent
      document.body.append(field)
      field.select()
      try{ok=document.execCommand('copy')}catch{}
      field.remove()
      button.focus({preventScroll:true})
    }
    if(!ok){
      code.closest('details').open=true
      const r=document.createRange()
      r.selectNodeContents(code)
      getSelection().removeAllRanges()
      getSelection().addRange(r)
    }
    button.textContent=ok?'已复制':'已选中'
    setTimeout(()=>button.textContent='复制',1800)
  }
}

function directory(){
  const items=one('#items'),query=one('#query'),sort=one('#sort'),origin=one('#origin')
  const cards=all('.card').map((el,index)=>({el,index,search:(el.textContent+' '+el.dataset.deps).toLowerCase()}))
  let group=''
  const keys=all('.key').map(el=>({
    el,id:el.dataset.group,label:el.childNodes[1].textContent,n:+el.querySelector('b').textContent,color:el.style.getPropertyValue('--color')
  }))
  let highlight=()=>{}
  function show(id=group){
    const focus=keys.find(s=>s.id===id)
    one('.center strong').textContent=focus?.n??cards.length
    one('.center span').textContent=focus?.label??'全部组件'
    keys.forEach(k=>k.el.classList.toggle('hover',k===focus))
    highlight(id)
  }
  function apply(){
    const active=origin?.value||''
    const terms=query.value.trim().toLowerCase().split(/\s+/)
    let n=0
    const fragment=document.createDocumentFragment()
    const mode=sort.value
    cards.sort((a,b)=>mode==='desc'?b.index-a.index:mode==='score'?b.el.dataset.score-a.el.dataset.score||a.index-b.index:a.index-b.index)
    for(const {el,search} of cards){
      el.hidden=!!((group&&group!==el.dataset.group)||(active&&active!==el.dataset.source)||!terms.every(t=>search.includes(t)||el.textContent.toLowerCase().includes(t)))
      if(!el.hidden)n++
      fragment.append(el)
    }
    items.append(fragment)
    one('#count').textContent=n===cards.length?String(n):n+' / '+cards.length
    one('#clear').hidden=!group&&!active&&!query.value
    one('.empty').hidden=n!==0
    all('button[data-group]').forEach(btn=>btn.setAttribute('aria-pressed',String(btn.dataset.group===group)))
    show()
    track()
  }
  function choose(id,scroll=false){
    group=group===id?'':id
    apply()
    if(scroll||one('#directory').getBoundingClientRect().top<topBar.offsetHeight-3)one('#directory').scrollIntoView()
  }
  for(const btn of all('button[data-group]')){
    btn.onclick=()=>choose(btn.dataset.group,btn.classList.contains('key'))
    if(btn.classList.contains('key')){
      btn.onpointerenter=()=>show(btn.dataset.group)
      btn.onpointerleave=()=>show()
      btn.onfocus=()=>show(btn.dataset.group)
      btn.onblur=()=>show()
    }
  }
  // 分类 ID 和原文索引保持稳定。切换语言后同时匹配当前可见译文。
  addEventListener('jobs-site-language',()=>{if(query.value)apply()})
  query.oninput=refresh
  function refresh(){
    apply()
    if(one('#directory').getBoundingClientRect().top<topBar.offsetHeight-3)one('#directory').scrollIntoView()
  }
  sort.onchange=refresh
  if(origin)origin.onchange=refresh
  one('#reset').onclick=one('#clear').onclick=()=>{
    query.value=''
    if(origin)origin.value=''
    group=''
    refresh()
    query.focus({preventScroll:true})
  }
  for(const mode of all('.modes button')){
    mode.onclick=()=>{
      items.dataset.view=mode.dataset.view
      all('.modes button').forEach(b=>b.setAttribute('aria-pressed',String(b===mode)))
      one('#directory').scrollIntoView()
    }
  }
  let end=0
  const slices=keys.map(k=>{
    const start=end
    end+=k.n/cards.length
    return {...k,start,end}
  })
  one('.flat').style.background='conic-gradient('+slices.map(s=>s.color+' '+s.start*100+'% '+s.end*100+'%').join(',')+')'
  if(window.CatalogThree){
    try{highlight=chart(window.CatalogThree,slices,show,id=>choose(id,true))}catch{one('.donut').classList.remove('ready')}
  }
  apply()
}

// 弧长取自该工程的组件数。图例和立体扇区操作同一组分类，键盘可使用图例。
function chart(T,slices,show,choose){
  const donut=one('.donut'),canvas=donut.querySelector('canvas')
  const gl=canvas.getContext('webgl2',{alpha:true,antialias:true})
  if(!gl)return ()=>{}
  const renderer=new T.WebGLRenderer({canvas,context:gl,alpha:true,antialias:true})
  renderer.setPixelRatio(Math.min(devicePixelRatio,2))
  const scene=new T.Scene(),camera=new T.OrthographicCamera(-4,4,3,-3,.1,50)
  camera.position.z=16
  const group=new T.Group()
  group.rotation.x=-.54
  group.position.y=.05
  const sun=new T.DirectionalLight(0xfffdff,2.12)
  sun.position.set(-4,7,9)
  const rim=new T.DirectionalLight(0xbacafc,1.5)
  rim.position.set(5,1,4)
  scene.add(group,sun,rim,new T.HemisphereLight(0xffffff,0xc1d0ec,1.38))
  const tau=Math.PI*2
  const meshes=slices.map(s=>{
    const cut=Math.min(.033,(s.end-s.start)*.24)
    const start=tau*(.25-s.end)+cut,end=tau*(.25-s.start)-cut
    const path=new T.Shape()
    path.absarc(0,0,3.05,start,end,false)
    path.absarc(0,0,1.99,end,start,true)
    path.closePath()
    const geometry=new T.ExtrudeGeometry(path,{depth:.52,bevelSize:.053,bevelThickness:.062,bevelSegments:4,curveSegments:64})
    const mesh=new T.Mesh(geometry,new T.MeshStandardMaterial({color:s.color,metalness:.07,roughness:.39}))
    mesh.userData={id:s.id,angle:(start+end)/2}
    mesh.position.z=-.26
    group.add(mesh)
    return mesh
  })
  const reduce=matchMedia('(prefers-reduced-motion: reduce)')
  let visible=true,frame=0,focus=''
  function paint(){
    frame=0
    if(!visible)return
    let moving=false
    for(const m of meshes){
      const selected=m.userData.id===focus
      const dz=(selected?.16:-.26)-m.position.z
      moving||=Math.abs(dz)>.001
      m.position.z+=reduce.matches?dz:dz*.27
      const gap=.025+(m.position.z+.26)*.36
      m.position.x=gap*Math.cos(m.userData.angle)
      m.position.y=gap*Math.sin(m.userData.angle)
    }
    renderer.render(scene,camera)
    if(moving&&!reduce.matches)schedule()
  }
  function schedule(){if(!frame&&visible)frame=requestAnimationFrame(paint)}
  function resize(){
    const w=canvas.clientWidth,h=canvas.clientHeight
    if(!w||!h)return
    const r=w/h
    const top=Math.max(3.24,3.55/r)
    Object.assign(camera,{top,bottom:-top,right:r*top,left:-r*top})
    camera.updateProjectionMatrix()
    renderer.setSize(w,h,false)
    schedule()
  }
  const ray=new T.Raycaster(),point=new T.Vector2()
  function hit(e){
    const r=canvas.getBoundingClientRect()
    point.set(2*(e.clientX-r.left)/r.width-1,1-2*(e.clientY-r.top)/r.height)
    ray.setFromCamera(point,camera)
    return ray.intersectObjects(meshes,false)[0]?.object.userData.id
  }
  canvas.onpointermove=e=>{
    if(e.pointerType==='touch')return
    const id=hit(e)
    canvas.style.cursor=id===undefined?'default':'pointer'
    show(id)
  }
  canvas.onpointerleave=()=>show()
  canvas.onclick=e=>{const id=hit(e);if(id!==undefined)choose(id)}
  new ResizeObserver(resize).observe(donut)
  new IntersectionObserver(([e])=>{visible=e.isIntersecting;schedule()}).observe(donut)
  canvas.addEventListener('webglcontextlost',()=>donut.classList.remove('ready'))
  canvas.addEventListener('webglcontextrestored',()=>{donut.classList.add('ready');resize()})
  donut.classList.add('ready')
  resize()
  return id=>{if(id!==focus){focus=id;schedule()}}
}
if(one('#items'))directory()
