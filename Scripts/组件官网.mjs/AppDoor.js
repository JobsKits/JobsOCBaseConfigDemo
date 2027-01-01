import * as T from 'three'
import {RoundedBoxGeometry} from 'three/addons/geometries/RoundedBoxGeometry.js'

const white='#fff', gold='#f1da76', ink='#151623'
const names=['登录','注册','忘记密码']

// 屏幕与表单各占独立的网格。纹理由示例数据绘制，不接受、保存或发送帐号信息。
function surface(width,height,paint){
  const sheet=document.createElement('canvas')
  sheet.width=width*2
  sheet.height=height*2
  const ctx=sheet.getContext('2d')
  ctx.scale(2,2)
  ctx.textBaseline='middle'
  ctx.lineJoin=ctx.lineCap='round'
  function rect(x,y,w,h,r,fill,stroke){
    ctx.beginPath()
    ctx.roundRect(x,y,w,h,r)
    if(fill){ctx.fillStyle=fill;ctx.fill()}
    if(stroke){ctx.strokeStyle=stroke;ctx.lineWidth=1.5;ctx.stroke()}
  }
  function label(text,x,y,size,color=white,weight=500,align='center',maxWidth=width-40){
    ctx.fillStyle=color
    ctx.font=weight+' '+size+'px -apple-system,BlinkMacSystemFont,"PingFang SC",sans-serif'
    ctx.textAlign=align
    ctx.fillText(window.jobsTranslate?.(text)??text,x,y,maxWidth)
  }
  function path(d,color,fill=false,width=2){
    const p=new Path2D(d)
    if(fill){ctx.fillStyle=color;ctx.fill(p)}
    else{ctx.strokeStyle=color;ctx.lineWidth=width;ctx.stroke(p)}
  }
  paint({rect,label,path,ctx})
  return sheet
}

function screen(login,ui,night){
  return surface(344,650,({ctx,rect,label,path})=>{
    const sky=ctx.createLinearGradient(0,0,70,650)
    const colors=ui?['#182d65','#4775ec','#74d9fa','#245ec6']:['#111933','#26266a','#bd6a8f','#efbc85']
    colors.forEach((color,i)=>sky.addColorStop([0,.42,.74,1][i],color))
    rect(0,0,344,650,38,sky)
    ctx.clip()
    // 独立的山景底层和前景表单在切换时形成视差。
    for(let i=0;i<65;i++){
      const x=(i*223.7)%344,y=(i*53.8)%338
      rect(x,y,i%3+1,i%3+1,1.5,'#ffffff73')
    }
    path('M0 490L75 426L110 468L216 385L301 458L344 410V650H0Z','#283775',true)
    path('M0 504L26 477L79 502L150 474L206 529L312 424L344 446V650H0Z','#1a265b',true)
    path('M0 570Q86 497 185 549L344 492V650H0Z','#111c43',true)
    path('M0 577Q127 521 344 556V650H0Z','#192b57',true)
    for(let i=0;i<24;i++)rect((i*87.3)%332,562+(i*23.1)%83,i%7*4+4,1.7,.9,'#dce5ff36')
    if(night)rect(0,0,344,650,38,'#060b2f30')
    label('9:41',48,24,16,white,700)
    rect(123,10,98,28,18,'#070910')
    rect(196,17,12,12,6,'#202443')
    rect(199,19,5,5,3,'#394064')
    for(let i=0;i<4;i++)rect(255+i*5,28-i*3,3.5,4+i*3,1,white)
    path('M279 22Q286 15 293 22M282 25Q286 21 290 25M286 28v.1',white,false,2.5)
    rect(299,19,21,11,3,null,white)
    rect(301,21,16,7,1,white)
    rect(322,22,2,5,1,white)
    rect(120,631,104,5,3,white)
    if(login&&!ui){
      rect(139,58,66,66,17,'#0f142ac9','#d4c577')
      path('M150 84L172 73L194 84L172 95Z',gold,true)
      path('M151 92L172 103L193 92 M151 100L172 111L193 100',gold,false,3)
    }
    if(!ui){
      rect(116,565,112,37,20,'#09112cb0','#f3f5ff91')
      path('M132 584v-1a9 9 0 0 1 18 0v3q0 7-7 7 M132 581v6h3v-6z M150 581v6h-3v-6z',white)
      label('在线客服',188,584,16,white,500,'center',68)
    }
  })
}

const glyphs={
  用户名:'M-4-5a5 5 0 1 0 10 0a5 5 0 1 0-10 0 M-8 9Q-7-3 1 2Q9-3 10 9',
  密码:'M-8-2H8V10H-8ZM-5-2v-4a5 5 0 0 1 10 0v4M0 3v3',
  手机号:'M-6-10H6V10H-6ZM-1 7h2',
  验证码:'M-10-8H10V6H0L-6 10V6H-10ZM-5-3H5M-5 1H2',
  图形验证码:'M0-10L9-7V0Q9 6 0 11Q-9 6-9 0V-7ZM-4 0l3 3 5-6'
}

function fields(mode,variant,rail){
  if(!mode)return ['用户名','密码']
  if(variant==='swiftui')return mode===1?['用户名','验证码','密码','确认密码']:['用户名','验证码','新密码']
  if(mode===2&&variant==='objc')return ['密码','确认密码']
  const rows=mode===1?['用户名','密码','确认密码']:['用户名','手机号','验证码','新密码']
  if(!rail){
    if(mode===1)rows.push('手机号','验证码')
    rows.push('图形验证码')
  }
  return rows
}

function form(mode,variant,rail,night,remember){
  const ui=variant==='swiftui'
  const rows=fields(mode,variant,rail)
  const height=rows.length*51+(mode?203:264)
  const light=ui&&!night
  const fg=light?'#19284a':white, muted=light?'#526481':'#d4daed'
  const accent=ui?(light?'#174bcc':'#86bcff'):gold
  const x=rail&&mode?56:18,w=rail?248:286,c=x+w/2
  const hits=[]
  const image=surface(322,height,({ctx,rect,label,path})=>{
    rect(0,0,322,height,21,light?'#f5f8ff':rail?'#231c32':'#111525')
    if(ui){
      for(const [i,title] of names.entries()){
        const start=16+i*90,width=i===2?110:84
        if(mode===i)rect(start,22,width,42,12,light?'#dbe6ff':'#253551')
        label(title,start+width/2,43,19,i===mode?accent:muted,650)
        hits.push({x:start,y:12,w:width,h:60,target:i})
      }
    }else{
      label(names[mode],c,38,28,fg,700)
      if(rail){
        const start=mode?0:284
        rect(start,0,38,height,13,mode?gold:'#54324c')
        const title=mode?'返回登录':'去注册'
        if(document.documentElement.lang.startsWith('zh')){
          Array.from(title).forEach((char,i)=>label(char,start+19,height/2+27*(i-(title.length-1)/2),21,mode?ink:gold,650))
        }else{
          ctx.save()
          ctx.translate(start+19,height/2)
          ctx.rotate(-Math.PI/2)
          label(title,0,0,21,mode?ink:gold,650,'center',height-30)
          ctx.restore()
        }
        hits.push({x:start,y:0,w:38,h:height,target:mode?0:1})
      }
    }
    for(const [i,field] of rows.entries()){
      const y=98+i*51
      rect(x,y-21,w,42,ui?12:21,light?white:'#ffffff0e',light?'#c8d4ed':'#a1a8bf')
      ctx.save()
      ctx.translate(x+23,y)
      path(glyphs[field]??glyphs.密码,muted)
      ctx.restore()
      let value=field
      if(!mode)value=i?'••••••••':'Jobs'
      if(field==='手机号')value='🇨🇳 +86  手机号'
      label(value,x+45,y+1,19,!mode?fg:muted,500,'left',w-(field.includes('验证码')?155:85))
      if(field.includes('密码')){
        ctx.save()
        ctx.translate(x+w-24,y)
        path('M-11 0Q0-14 11 0Q0 14-11 0ZM-3 0a3 3 0 1 1 6 0a3 3 0 1 1-6 0',muted)
        ctx.restore()
      }else if(field==='验证码')label('获取验证码',x+w-58,y,17,accent,600,'center',98)
      else if(field==='图形验证码'){
        rect(x+w-95,y-15,85,30,5,'#eaf2ff')
        label('J 6 A 2',x+w-53,y,17,'#294594',750)
      }
    }
    let y=98+rows.length*51
    if(!mode){
      if(ui){
        label('记住密码',x,y,18,fg,500,'left')
        rect(x+w-55,y-15,55,30,17,remember?'#13885e':'#a3aab8')
        rect(x+w-(remember?28:52),y-12,24,24,12,white)
      }else{
        rect(x+1,y-10,19,19,5,remember?gold:null,remember?gold:muted)
        if(remember)path('M'+(x+5)+' '+y+'l4 5 7-10',ink)
        label('记住我',x+76,y,18,fg,500,'center',96)
        label('忘记密码',x+w-60,y,18,accent,600,'center',116)
        hits.push({x:c,y:y-24,w:w/2,h:48,target:2})
      }
      hits.push({x,y:y-24,w:ui?w:w/2,h:48,target:'remember'})
      y+=58
    }else y+=6
    rect(x,y-24,w,48,ui?13:24,ui?'#2455d6':rail?'#dc2359':gold)
    const title=mode===2&&!ui?(variant==='objc'?'确认':'重置密码'):names[mode]
    label(title,c,y,22,ui||rail?white:'#422300',700)
    hits.push({x,y:y-24,w,h:48,target:'submit'})
    label(ui?'Jobs荣誉出品':'返回首页',c,y+53,17,ui?muted:fg,600)
    if(!ui)hits.push({x,y:y+28,w,h:48,target:0})
  })
  return {image,hits,height}
}

function sceneFor(stage,canvas,variant){
  const scene=new T.Scene(),phone=new T.Group()
  const camera=new T.OrthographicCamera(-400,400,350,-350,1,2400)
  camera.position.z=1400
  const ray=new T.Raycaster()
  const light=new T.DirectionalLight(0xfffbf5,2.45)
  light.position.set(-3,4,5)
  const rim=new T.DirectionalLight(0xd2dfff,1.8)
  rim.position.set(4,-2,2)
  scene.add(phone,light,rim,new T.HemisphereLight(0xffffff,0xc0cbde,1.5))
  const renderer=new T.WebGLRenderer({canvas,alpha:true,antialias:true})
  renderer.setPixelRatio(Math.min(devicePixelRatio,2))
  const ui=variant==='swiftui'
  function shell(group,w,h,depth,r,color,z,metal=.32){
    const shape=new T.Shape(),x=w/2-r,y=h/2-r
    shape.moveTo(-x,-h/2)
    shape.lineTo(x,-h/2)
    shape.absarc(x,-y,r,-Math.PI/2,0)
    shape.lineTo(w/2,y)
    shape.absarc(x,y,r,0,Math.PI/2)
    shape.lineTo(-x,h/2)
    shape.absarc(-x,y,r,Math.PI/2,Math.PI)
    shape.lineTo(-w/2,-y)
    shape.absarc(-x,-y,r,Math.PI,Math.PI*1.5)
    const geometry=new T.ExtrudeGeometry(shape,{depth,bevelThickness:2,bevelSize:2,bevelSegments:3})
    const body=new T.Mesh(geometry,new T.MeshStandardMaterial({color,metalness:metal,roughness:.33}))
    body.position.z=z-depth
    group.add(body)
  }
  function front(group,image,z){
    const texture=new T.CanvasTexture(image)
    texture.colorSpace=T.SRGBColorSpace
    texture.anisotropy=Math.min(4,renderer.capabilities.getMaxAnisotropy())
    const material=new T.MeshBasicMaterial({map:texture,alphaTest:.5})
    const mesh=new T.Mesh(new T.PlaneGeometry(image.width/2,image.height/2),material)
    mesh.position.z=z
    group.add(mesh)
    return mesh
  }
  shell(phone,370,676,33,51,'#838eac',8,.59)
  shell(phone,361,667,7,46,'#080c19',15)
  for(const [x,y,h] of [[-187,126,49],[-187,63,49],[-187,203,29],[187,64,86]]){
    const button=new T.Mesh(new RoundedBoxGeometry(8,h,15,3,3),
      new T.MeshStandardMaterial({color:'#a2aac0',metalness:.53,roughness:.26}))
    button.position.set(x,y,-6)
    phone.add(button)
  }
  const cards=[]
  let display,space=280,previewScale=.56
  function refresh(index,remember){
    const dark=getComputedStyle(document.documentElement).colorScheme==='dark'
    const rail=index>=3,mode=index%3
    for(const group of [...cards,display]){
      if(!group)continue
      group.removeFromParent()
      group.traverse(o=>{
        o.geometry?.dispose()
        o.material?.map?.dispose()
        o.material?.dispose()
      })
    }
    cards.length=0
    display=front(phone,screen(!mode,ui,dark),18)
    for(const i of [0,1,2]){
      const card=new T.Group()
      const {image,hits,height}=form(i,variant,rail,dark,remember)
      shell(card,321,height-1,9,21,ui&&!dark?'#c3d6f5':'#333654',-3,.16)
      const face=front(card,image,0)
      card.userData={face,hits,height}
      cards.push(card)
      phone.add(card)
    }
  }
  function resize(){
    const {clientWidth:w,clientHeight:h}=canvas
    const span=Math.max(624,716*w/Math.max(1,h))
    previewScale=Math.min(.59,(span/2-218)/332)
    space=Math.min(300,span/2-previewScale*175-8)
    const half=span*h/Math.max(1,w)/2
    Object.assign(camera,{left:-span/2,right:span/2,top:half,bottom:-half})
    camera.updateProjectionMatrix()
    renderer.setSize(w,h,false)
  }
  function pick(event,mode){
    const bounds=canvas.getBoundingClientRect()
    ray.setFromCamera({x:2*(event.clientX-bounds.left)/bounds.width-1,y:1-2*(event.clientY-bounds.top)/bounds.height},camera)
    const [hit]=ray.intersectObjects(cards.map(card=>card.userData.face),false)
    if(!hit)return
    const selected=cards.indexOf(hit.object.parent)
    if(mode!==selected)return selected
    const {hits,height}=cards[mode].userData
    const px=322*hit.uv.x,py=height*(1-hit.uv.y)
    return hits.find(({x,y,w,h})=>px>=x&&px<=x+w&&py>=y&&py<=y+h)?.target
  }
  // 横滑时三个独立平面沿深度交换，侧轨样式则在同一面板上换边。
  function draw(index,offset,drag){
    const mode=index%3,rail=index>=3
    phone.rotation.set(-.015,-.085+drag*.2,0)
    for(const [i,card] of cards.entries()){
      const delta=((i-mode+4)%3)-1
      const shift=ui||rail?delta:delta+offset
      const side=Math.min(1,Math.abs(shift))
      const direction=Math.sign(shift)
      const fading=Math.abs(shift)>1
      card.visible=!fading||Math.abs(shift)<1.5
      const factor=1-side*(1-previewScale)
      const scale=fading?factor*Math.max(0,3-2*Math.abs(shift)):factor
      card.scale.setScalar(scale)
      card.rotation.y=-direction*.37*side
      card.rotation.z=-direction*.045*side
      const lift=Math.sin(side*Math.PI)*104
      const y=card.userData.height>450?26:-8
      card.position.set(direction*space*side,y*(1-side)+side*direction*18,35-side*93+lift)
      if(!delta){
        if(rail)card.position.x+=offset*57
        if(ui)card.position.y+=Math.abs(offset)*22
      }
    }
    renderer.render(scene,camera)
  }
  return {refresh,resize,pick,draw}
}

export function appDoor(stage,demo){
  const canvas=stage.querySelector('canvas')
  const fallback=stage.querySelector('.fallback')
  const action=stage.querySelector('.act')
  const readout=stage.querySelector('output')
  const hint=stage.querySelector('.readout small')
  const reduced=matchMedia('(prefers-reduced-motion: reduce)')
  const ui=demo.door==='swiftui',n=demo.states.length
  const world=canvas.getContext('webgl2',{alpha:true,antialias:true})?sceneFor(stage,canvas,demo.door):null
  let index=0,gesture,remember=false,raf=0,visible=true,offset=0,drag=0
  let available=!!world,modeButton
  stage.dataset.door=demo.door
  function render(){
    raf=0
    if(!visible||!available)return
    if(reduced.matches)offset=drag=0
    world.draw(index,offset,drag)
    if(gesture===undefined&&(Math.abs(offset)>.001||Math.abs(drag)>.001)){
      offset*=.80
      drag*=.72
      schedule()
    }
  }
  function schedule(){
    if(!raf&&visible&&available)raf=requestAnimationFrame(render)
  }
  function refresh(){
    if(!available)return
    world.refresh(index,remember)
    schedule()
  }
  function change(next,animate=true){
    const old=index
    index=(next+n)%n
    const state=demo.states[index]
    stage.dataset.state=index
    if(!available){
      // 无 WebGL 时仍可用外部按钮查看各个表单和两套样式。
      const dark=getComputedStyle(document.documentElement).colorScheme==='dark'
      const {image}=form(index%3,demo.door,index>=3,dark,remember)
      fallback.textContent=''
      fallback.style.cssText='padding:0;background:none;box-shadow:none;display:flex;justify-content:center;height:94%;width:94%;position:absolute'
      image.style.cssText='position:static;visibility:visible;width:100%;height:100%;object-fit:contain;touch-action:auto;cursor:default'
      image.setAttribute('aria-label',state.display)
      fallback.append(image)
    }else{
      fallback.removeAttribute('style')
      fallback.textContent=state.display
    }
    readout.textContent=state.result
    action.textContent=state.action
    canvas.setAttribute('aria-label',state.display+'，左右滑动或方向键切换，回车下一步，Home 复位')
    if(modeButton)modeButton.textContent=index<3?'切换到侧轨':'切换到横滑'
    offset=animate&&!reduced.matches?(index-old+7)%3-1:0
    refresh()
  }
  const next=()=>change(index+1)
  if(!ui){
    modeButton=document.createElement('button')
    modeButton.type='button'
    modeButton.onclick=()=>change(index+3)
    stage.querySelector('.caption').insertBefore(modeButton,stage.querySelector('.caption span'))
  }
  stage.querySelector('.prev').onclick=()=>change(index-1)
  stage.querySelector('.next').onclick=next
  action.onclick=next
  canvas.onkeydown=e=>{
    if(e.key==='Home'){remember=false;change(0,false)}
    else if(['ArrowRight','ArrowDown','Enter',' '].includes(e.key))next()
    else if(['ArrowLeft','ArrowUp'].includes(e.key))change(index-1)
    else return
    e.preventDefault()
  }
  function setAvailable(value){
    available=value
    stage.classList.toggle('active',available)
    hint.textContent=available?'点按卡片或左右滑动':'使用按钮切换示例'
    if(available)world.resize()
    change(index,false)
  }
  setAvailable(available)
  const recolor=()=>available?refresh():change(index,false)
  addEventListener('jobs-site-language',recolor)
  new MutationObserver(recolor).observe(document.documentElement,{attributes:true,attributeFilter:['data-mode']})
  matchMedia('(prefers-color-scheme: dark)').addEventListener('change',recolor)
  const reset=({start=0})=>{remember=false;change(start,false)}
  if(!world)return reset
  function activate(e){
    const hit=world.pick(e,index%3)
    if(hit==='remember'){
      remember=!remember
      readout.textContent=remember?'已勾选，演示不保存凭据':'已取消记住'
      refresh()
    }else if(hit==='submit'){
      readout.textContent=index%3?'请完整填写表单':'模拟回调 · 未发送请求'
    }else if(Number.isInteger(hit))change((index>=3?3:0)+hit)
    else next()
  }
  canvas.onpointerdown=e=>{
    if(!e.isPrimary||e.button!==0)return
    gesture=e.clientX
    canvas.setPointerCapture(e.pointerId)
  }
  canvas.onpointermove=e=>{
    if(!e.isPrimary||gesture===undefined||reduced.matches)return
    drag=Math.max(-1,Math.min(1,(e.clientX-gesture)/130))
    schedule()
  }
  canvas.onpointerup=e=>{
    if(!e.isPrimary||gesture===undefined)return
    const dx=e.clientX-gesture
    gesture=undefined
    if(Math.abs(dx)<8)activate(e)
    else change(index-Math.sign(dx))
    schedule()
  }
  canvas.onlostpointercapture=()=>{gesture=undefined;schedule()}
  canvas.addEventListener('webglcontextlost',e=>{e.preventDefault();setAvailable(false)})
  canvas.addEventListener('webglcontextrestored',()=>setAvailable(true))
  new ResizeObserver(()=>{world.resize();schedule()}).observe(canvas)
  new IntersectionObserver(([entry])=>{visible=entry.isIntersecting;schedule()}).observe(canvas)
  return reset
}
