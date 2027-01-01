import * as T from 'three'
import {attachExamples} from './Preview.js'
import {appDoor} from './AppDoor.js'
import {model,clear} from './Scene.js'

function logo(stage) {
  const canvas=stage.querySelector('canvas')
  const fallback=stage.querySelector('.fallback')
  const readout=stage.querySelector('output')
  const action=stage.querySelector('.act')
  let demo=JSON.parse(stage.dataset.demo)
  if(demo.door)return appDoor(stage,demo)
  const wheel=demo.kind==='wheel'
  let n=demo.states.length
  const reduced=matchMedia('(prefers-reduced-motion: reduce)')
  const scene=new T.Scene()
  const group=new T.Group()
  const camera=new T.OrthographicCamera(-4,4,3,-3,.1,50)
  camera.position.z=16
  const sun=new T.DirectionalLight(0xfffbf5,2.35)
  sun.position.set(-4,7,6)
  const fill=new T.DirectionalLight(0xc1daff,1.2)
  fill.position.set(4,-3,3)
  scene.add(group,sun,fill,new T.HemisphereLight(0xffffff,0xb8ceff,1.65))
  let renderer,spin,frame,gesture,visible=true
  let index=0,position=0,target=0,tilt=0
  function draw(){
    frame=0
    if(!visible||!renderer)return
    position=reduced.matches||gesture?target:position+(target-position)*.24
    const base=demo.kind==='database'?.32:wheel?.015:.12
    const side=wheel?-.13:-.18
    group.rotation.x=base
    group.rotation.y=side+tilt
    if(spin)spin(position)
    renderer.render(scene,camera)
    if(!gesture&&(Math.abs(position-target)>.001||Math.abs(tilt)>.001)){
      tilt*=.8
      schedule()
    }
  }
  function schedule(){
    if(!frame&&visible&&renderer)frame=requestAnimationFrame(draw)
  }
  function update(value,confirm=false){
    const last=index
    target=value
    index=((Math.round(value)%n)+n)%n
    const state=demo.states[index]
    fallback.textContent=state.display
    readout.textContent=confirm?(demo.topic==='城市选择'?'byResult → ':'已返回 · ')+state.display:state.result
    action.textContent=state.action
    stage.dataset.state=index
    if(renderer&&!wheel&&last!==index){
      clear(group)
      model(group,demo,index,stage.dataset.color)
      tilt=reduced.matches||slider?0:.16*Math.sign(index-last)
    }
    schedule()
  }
  const clamp=i=>Math.max(0,Math.min(n-1,i))
  const move=amount=>update(Math.round(target)+amount)
  function nearest(value){
    return demo.states.reduce((best,s,i)=>Math.abs(parseInt(s.display)-value)<Math.abs(parseInt(demo.states[best].display)-value)?i:best,0)
  }
  const hints={
    wheel:'上下拖动或滚动选择',progress:'沿进度条拖动',slider:'沿弧线拖动滑块',step:'点按模型上的 − 或 +',
    linked:'点选左侧分类',tabs:'点选栏目或滑动',sources:'点选相册、拍摄或取消',swipe:'向左滑动列表行',refresh:'向下拖动刷新'
  }
  // 通过正交相机把鼠标与触摸位置还原到演示所在平面。
  function hit(e){
    const rect=canvas.getBoundingClientRect()
    const x=((e.clientX-rect.left)/rect.width*2-1)*camera.right
    const y=(1-(e.clientY-rect.top)/rect.height*2)*camera.top
    switch(demo.kind){
      case 'progress':return nearest((x+2.8)/5.6*100)
      case 'slider':{
        const angle=Math.atan2(x,y+.31)
        const value=100*(.5+angle/(2*Math.PI-2.1))
        return nearest(value)
      }
      case 'step':return clamp(index+Math.sign(x))
      case 'tabs':return clamp(Math.floor((x/6+.5)*n))
      case 'linked':return clamp(1-Math.round(y/1.24))
      case 'sources':return 1+Math.max(0,Math.min(2,1-Math.round(y/1.29)))
    }
  }
  const slider=['progress','slider'].includes(demo.kind)

  const activate=()=>wheel?update(Math.round(target),true):move(1)
  stage.querySelector('.prev').onclick=()=>move(-1)
  stage.querySelector('.next').onclick=()=>move(1)
  action.onclick=activate
  canvas.onkeydown=e=>{
    const fn={ArrowDown:()=>move(1),ArrowRight:()=>move(1),ArrowUp:()=>move(-1),ArrowLeft:()=>move(-1),
      Home:()=>update(0),Enter:activate,' ':activate}[e.key]
    if(fn){e.preventDefault();fn()}
  }
  canvas.onpointerdown=e=>{
    if(!e.isPrimary||e.button!==0)return
    gesture={x:e.clientX,y:e.clientY,start:Math.round(target)}
    canvas.setPointerCapture(e.pointerId)
  }
  canvas.onpointermove=e=>{
    if(!gesture||!e.isPrimary)return
    const dx=gesture.x-e.clientX,dy=gesture.y-e.clientY
    if(slider){
      const i=hit(e)
      if(i!==index)update(i)
    }else if(wheel)update(gesture.start+dy/(canvas.clientHeight*.2))
    else if(!reduced.matches){
      tilt=Math.max(-.4,Math.min(.4,-dx/260))
      schedule()
    }
  }
  canvas.onpointerup=e=>{
    if(!gesture||!e.isPrimary)return
    const {x,y,start}=gesture
    gesture=null
    const delta=Math.abs(x-e.clientX)>Math.abs(y-e.clientY)?x-e.clientX:y-e.clientY
    if(slider)return update(hit(e))
    if(Math.abs(delta)<6){
      const i=hit(e)
      if(Number.isInteger(i))return update(i)
      if(!wheel)return activate()
      const row=(e.clientY-canvas.getBoundingClientRect().top)/canvas.clientHeight-.5
      if(Math.abs(row)<.1)return activate()
      return update(start+(row<0?-1:1))
    }
    if(demo.kind==='refresh'&&e.clientY>y)return move(1)
    update(wheel?Math.round(target):start+(delta<0?-1:1))
  }
  canvas.onlostpointercapture=()=>{
    if(gesture){gesture=null;update(Math.round(target))}
  }
  if(wheel){
    let amount=0,last=0
    canvas.addEventListener('wheel',e=>{
      if(e.ctrlKey)return
      e.preventDefault()
      if(e.timeStamp-last>160)amount=0
      last=e.timeStamp
      amount+=e.deltaY*(e.deltaMode?32:1)
      if(Math.abs(amount)>=35){move(Math.sign(amount));amount=0}
    },{passive:false})
  }
  function resize(){
    const ratio=canvas.clientWidth/Math.max(1,canvas.clientHeight)
    const h=Math.max(2.94,4.18/ratio)
    Object.assign(camera,{top:h,bottom:-h,left:-h*ratio,right:h*ratio})
    camera.updateProjectionMatrix()
    renderer.setSize(canvas.clientWidth,canvas.clientHeight,false)
    schedule()
  }
  function available(ok){
    stage.classList.toggle('active',ok)
    stage.querySelector('.readout small').textContent=ok?(hints[demo.kind]||'点按模型或拖动切换'):'使用按钮切换示例'
  }
  function reset(next){
    const rebuild=demo.states!==next.states
    demo=next
    n=demo.states.length
    position=next.start||0
    tilt=0
    if(rebuild&&renderer){
      clear(group)
      spin=model(group,demo,position,stage.dataset.color)
      index=position
    }
    update(position)
  }
  update(0)
  const gl=canvas.getContext('webgl2',{alpha:true,antialias:true})
  if(!gl){available(false);return reset}
  renderer=new T.WebGLRenderer({canvas,context:gl,alpha:true,antialias:true})
  renderer.setPixelRatio(Math.min(devicePixelRatio,2))
  spin=model(group,demo,0,stage.dataset.color)
  let language=document.documentElement.lang
  // 重绘语言相关的纹理，保留滚轮位置、确认结果和当前步骤。
  addEventListener('jobs-site-language',({detail})=>{
    if(language===detail)return
    language=detail
    clear(group)
    spin=model(group,demo,index,stage.dataset.color)
    schedule()
  })
  canvas.addEventListener('webglcontextlost',()=>available(false))
  canvas.addEventListener('webglcontextrestored',()=>{available(true);resize()})
  new ResizeObserver(resize).observe(canvas)
  new IntersectionObserver(([entry])=>{visible=entry.isIntersecting;schedule()}).observe(canvas)
  available(true)
  resize()
  return reset
}

export function start(mountPicker){
  const stage=document.querySelector('.stage')
  if(!stage)return
  const template=stage.cloneNode(true)
  logo(stage)
  attachExamples(template,logo,mountPicker)
}
