import * as T from 'three'
import {RoundedBoxGeometry} from 'three/addons/geometries/RoundedBoxGeometry.js'

const ink='#182951', ice='#d8e8ff', paper='#f7fbff', mint='#33d7bc', gold='#ffc252', red='#ef5549'
const colors=['#2857dc','#00877b','#7051be', '#bf451f']
const pi=Math.PI

// 每次切换释放上一组几何体和文字纹理，拖动滚轮只改变节点的角度。
export function clear(group) {
  group.traverse(node=>{
    node.geometry?.dispose()
    node.material?.map?.dispose()
    node.material?.dispose()
  })
  group.clear()
}

export function model(group, {kind,states,topic}, index, accent) {
  const active=states[index].display
  const fraction=kind==='progress'?parseFloat(active)/100:index/(states.length-1)
  function mesh(shape,color,x,y,z,parent=group) {
    const material=new T.MeshStandardMaterial({color,metalness:.09,roughness:.39})
    const item=new T.Mesh(shape,material)
    item.position.set(x,y,z)
    parent.add(item)
    return item
  }
  function box(x,y,z,w,h,d,c,r=.12,parent) {
    return mesh(new RoundedBoxGeometry(w,h,d,3,r),c,x,y,z,parent)
  }
  function dot(x,y,z,r,c,d=.2) {
    const item=mesh(new T.CylinderGeometry(r,r,d,72),c,x,y,z)
    item.rotation.x=pi/2
    return item
  }
  function line(x1,y1,x2,y2,z,c,width=.12) {
    const item=box((x1+x2)/2,(y1+y2)/2,z,Math.hypot(x2-x1,y2-y1)+width,width,width,c)
    item.rotation.z=Math.atan2(y2-y1,x2-x1)
  }
  function arc(x,y,z,r,color,start=0,angle=2*pi,width=.08) {
    const item=mesh(new T.TorusGeometry(r,width,12,96,angle),color,x,y,z)
    item.rotation.z=start
    return item
  }
  function label(text,x,y,z,size=.58,c='#ffffff',limit=5,parent=group) {
    const canvas=document.createElement('canvas')
    const ctx=canvas.getContext('2d')
    const font='600 112px -apple-system, "PingFang SC", system-ui, sans-serif'
    // 模型的数值计算和分支仍使用示例原值，只翻译画布文字。
    const caption=window.jobsTranslate?.(text)??text
    ctx.font=font
    canvas.width=Math.ceil(ctx.measureText(caption).width)+24
    canvas.height=160
    ctx.font=font
    ctx.textBaseline='middle'
    ctx.fillStyle=c
    ctx.fillText(caption,12,82)
    const texture=new T.CanvasTexture(canvas)
    texture.colorSpace=T.SRGBColorSpace
    texture.anisotropy=4
    const scale=Math.min(limit/canvas.width,size/112)
    const plane=new T.Mesh(new T.PlaneGeometry(canvas.width*scale,160*scale),
      new T.MeshBasicMaterial({map:texture,transparent:true,depthWrite:false}))
    parent.add(plane)
    plane.position.set(x,y,z)
    return plane
  }
  function badge(text=active,y=-1.64,c=accent,w=4.5) {
    box(0,y,.72,w,.9,.29,c,.14)
    label(text,0,y,.88,.48,'white',w-.26)
  }
  function panel(w=6.5,h=4.55,c=paper) {
    box(0,0,-.1,w,h,.5,c,.23)
  }
  function lines(x,y,w,n=3) {
    for(let i=0;i<n;i++)box(x-(i%2)*w*.1,y-i*.48,.27,w*(1-(i%2)*.2),.16,.13,i?ice:ink)
  }
  function triangle(x,y,z,size,c,angle=0) {
    const shape=new T.Shape()
    shape.moveTo(size,0)
    shape.lineTo(-size*.56,size*.86)
    shape.lineTo(-size*.56,-size*.86)
    shape.closePath()
    mesh(new T.ExtrudeGeometry(shape,{depth:.09,bevelEnabled:false}),c,x,y,z).rotation.z=angle
  }
  if(kind==='wheel'){
    const step=pi/6
    const drum=new T.Group()
    group.add(drum)
    // 文字和选中底色分属同一滚筒切面，按半行位置吸附到相邻项。
    const center=mesh(new T.CylinderGeometry(2.32,2.32,5.92,96),ink,0,0,0,drum)
    center.rotation.z=pi/2
    const faces=[]
    for(let i=0;i<12;i++){
      const face=new T.Group()
      drum.add(face)
      face.rotation.x=i*step
      const plate=box(0,0,2.34,5.8,1.24,.24,ice,.115,face)
      const title=label(states[i%states.length].display,0,0,2.48,.66,'white',4.35,face)
      for(const sign of [-1,1])box(sign*2.54,0,2.47,.26,.058,.04,mint,.02,face)
      faces.push({plate,title})
    }
    for(const sign of [-1,1]){
      const cap=mesh(new T.CylinderGeometry(2.45,2.45,.25,96),accent,sign*3.05,0,0,drum)
      cap.rotation.z=pi/2
      const rim=mesh(new T.CylinderGeometry(2.14,2.14,.15,96),ink,sign*3.23,0,0,drum)
      rim.rotation.z=pi/2
      for(let n=0;n<48;n++){
        const a=n*pi/24
        box(sign*3.05,Math.sin(a)*2.45,Math.cos(a)*2.45,.19,.048,.036,ice,.018,drum).rotation.x=-a
      }
      triangle(sign*3.62,0,1.85,.25,accent,sign<0?0:pi)
    }
    return position=>{
      drum.rotation.x=-position*step
      faces.forEach(({plate,title},i)=>{
        const delta=Math.abs(Math.cos((i-position)*step/2))
        const selected=delta>Math.cos(step/4)
        const strength=Math.max(0,Math.cos((i-position)*step))
        plate.material.color.set(selected?accent:ice).lerp(new T.Color(paper),selected?0:strength)
        title.material.opacity=Math.max(0,Math.min(1,(strength-.52)*3))
        title.material.color.set(selected?'#ffffff':ink).lerp(new T.Color(ice),selected?0:1-strength**1.6)
      })
    }
  }

  switch(kind){
    case 'audio':
    case 'network':
    case 'signal': {
      const wave=kind==='audio'
      panel(7.3,4.1,ink)
      const count=wave?29:9
      for(let i=0;i<count;i++){
        const h=wave?.16+Math.abs(1.72*Math.sin(i*.61)*Math.cos(i*1.52+.29)):
          kind==='network'?.42+1.7*Math.abs(Math.sin((index+2)*i*.67+.24)):.28+i*.24
        const filled=i/(count-1)<=fraction
        box((i-(count-1)/2)*6/count,wave?.62:h/2-.43,.38,wave?.123:.46,h,.33,filled?mint:'#6988ce')
      }
      label(active,0,-1.22,.27,.73)
      break
    }
    case 'database':
      for(let n=0;n<3;n++){
        const y=n*1.21-1.32
        mesh(new T.CylinderGeometry(2.15,2.15,1.06,100),[ink,accent,ice][n],0,y,0)
        dot(-.68,y,2.12,.09,index===n?gold:mint)
        dot(-.36,y,2.2,.09,mint)
      }
      box(1.76,-.61,2.32,3.52,1.04,.23,paper)
      label(active,1.76,-.61,2.46,.47,ink,3.21)
      break
    case 'tags':{
      panel()
      const tags=topic==='热词布局'?['相机','摄影','旅行','咖啡','音乐节','自然','滑雪']:['收款','支出','退款','提现','消费','转账','其他']
      label(active,0,1.45,.34,.55,ink)
      tags.slice(0,index?7:3).forEach((text,i)=>{
        const x=(i%3-1)*1.88,y=.52-Math.floor(i/3)*.91
        box(x,y,.31,1.7,.72,.26,i===index?accent:ice)
        label(text,x,y,.46,.38,i===index?'white':ink)
      })
      break
    }
    case 'floating':
      panel()
      lines(-.62,1.55,3.49,5)
      dot(index===2?2.48:0,index===2?-.94:0,.62,.62,index?accent:ink)
      label('?',index===2?2.48:0,index===2?-.94:0,.76,.7)
      break
    case 'gesture': {
      panel(4.6,4.6,ink)
      const path=[[-1.26,1.26],[0,0],[1.26,1.26]]
      for(let n=0;n<index;n++)line(...path[n],...path[n+1],.44,mint)
      for(const x of [-1.26,0,1.26])for(const y of [-1.26,0,1.26])
        dot(x,y,.44,.24,path.slice(0,index+1).some(([a,b])=>a===x&&b===y)?mint:paper)
      break
    }
    case 'scan': case 'capture': case 'document': case 'folder':{
      if(kind==='folder'){
        box(-1.57,1.64,-.46,2.5,1,.4,accent)
        box(0,0,-.44,6,3.82,.48,accent)
      }
      panel(4.3,4.98)
      if(kind==='document')box(-2,0,.2,.22,4.65,.12,accent)
      lines(.04,1.75,3.12,2)
      label(active,0,.12,.37,.72,accent,3.6)
      lines(.04,-1.1,3.12,2)
      if(kind==='folder')box(0,-1.18,.51,6,2,.35,gold).rotation.x=-.22
      if(kind==='scan'||kind==='capture'){
        for(const x of [-2.7,2.7])for(const y of [-1.21,1.21]){
          line(x,y,x*.77,y,.46,accent)
          line(x,y,x,y*.56,.46,accent)
        }
        line(-2.49,.9-1.73*fraction,2.49,.9-1.73*fraction,.52,mint,.08)
      }
      break
    }
    case 'step': case 'ticker': case 'captcha': case 'transform':
      panel(7,2.62,kind==='captcha'?paper:ink)
      if(kind==='step')for(const x of [-2.32,2.32]){
        box(x,0,.4,1.56,1.6,.5,accent,.24)
        label(x<0?'−':'+',x,0,.68,1)
      }
      if(kind==='captcha'){
        line(-2.95,-.56,2.95,.44,.32,mint,.05)
        line(-2.95,.72,2.95,-.68,.32,gold,.04)
      }
      label(active,0,0,.46,1.11,kind==='captcha'?accent:'white',5.97)
      if(kind==='transform'){
        states.forEach((v,i)=>{
          const x=(i-(states.length-1)/2)*2.2
          box(x,-1.93,.1,2.01,.88,.34,i===index?accent:ice)
          label(v.display,x,-1.93,.31,.37,i===index?'white':ink,1.82)
        })
      }
      break
    case 'shield': case 'lock':
      if(kind==='lock'){
        const locked=topic==='私密相册验证'?index===0:index===1
        const x=locked?0:.62
        arc(x,locked?.73:1.04,0,1.14,ink,0,pi,.21)
        for(const side of [-1,1])line(x+side*1.14,locked?.73:1.04,x+side*1.14,!locked&&side===1?.86:.13,0,ink,.43)
        box(0,-.62,0,4.39,2.72,.93,accent,.39)
        label(active,0,-.62,.49,.74)
      }else{
        const path=new T.Shape()
        path.moveTo(0,2.32)
        path.lineTo(2,1.52)
        path.bezierCurveTo(2,-.46,2,-1.3,0,-2.32)
        path.bezierCurveTo(-2,-1.3,-2,-.46,-2,1.52)
        path.closePath()
        mesh(new T.ExtrudeGeometry(path,{depth:.39,bevelSize:.12,bevelThickness:.12}),accent,0,0,-.11)
        label(active,0,.1,.57,.69,'white',3.44)
      }
      break
    case 'progress':{
      panel(7.68,2.91,ink)
      const x=fraction*5.6-2.8
      box(0,-.42,.32,5.8,.21,.19,'#62769b')
      if(index)box((x-2.8)/2,-.42,.45,x+2.8,.21,.19,mint)
      dot(x,-.42,.57,.29,paper)
      box(x,.57,.41,1.61,.84,.36,accent)
      label(active,x,.57,.62,.43)
      break
    }
    case 'slider':{
      const start=-pi/2+1.05, span=pi*2-2.1
      const angle=start+span*(1-parseInt(active)/100)
      arc(0,-.31,.21,2.37,ink,start,span,.21)
      if(index)arc(0,-.31,.22,2.37,mint,angle,span*parseInt(active)/100,.23)
      dot(2.37*Math.cos(angle),2.37*Math.sin(angle)-.31,.38,.4,accent,.46)
      dot(0,-.31,.23,1.45,ink)
      label(active,0,-.31,.38,.76)
      break
    }
    case 'dial': case 'timer': case 'clock': {
      const clock=kind==='clock'
      const pct=active.endsWith('%')?parseFloat(active)/100:fraction
      dot(0,0,0,2.39,ink,.52)
      arc(0,0,.34,2.09,'#485c89',0,2*pi,.116)
      if(!clock&&pct>0)arc(0,0,.35,2.09,mint,pi/2-pct*2*pi,pct*2*pi,.135)
      for(let i=0;i<60;i++){
        const a=i*pi/30
        const r=i%5===0?1.57:1.73
        line(r*Math.cos(a),r*Math.sin(a),1.8*Math.cos(a),1.8*Math.sin(a),.38,ice,.035)
      }
      if(clock){
        const time=topic==='指针时钟'?[10,8]:[9,0]
        const second=Math.min(index,2)*pi/30
        if(topic==='指针时钟')line(0,0,1.57*Math.sin(second),1.57*Math.cos(second),.54,gold,.044)
        for(const [r,n] of [[.8,(time[0]||0)*5+(time[1]||0)/12],[1.38,time[1]||0]]){
          line(0,0,r*Math.sin(n*pi/30),r*Math.cos(n*pi/30),.48,mint)
        }
      }else dot(2.09*Math.sin(pct*2*pi),2.09*Math.cos(pct*2*pi),.56,.18,gold)
      label(active,0,clock?-.83:0,.69,clock?.38:.79,'white',3)
      break
    }
    case 'transfer':{
      const n=states.length
      const gap=Math.min(2.49,6/(n-1))
      const x=i=>(i-(n-1)/2)*gap
      line(x(0),0,x(n-1),0,0,ink,.18)
      if(index)line(x(0),0,x(index),0,.08,mint,.2)
      states.forEach((s,i)=>{
        dot(x(i),0,.23,i===index?.68:.47,i===index?accent:ink,.54)
        label(String(i+1),x(i),0,.54,.48)
        box(x(i),-1.26,.24,gap-.08,.76,.24,ice)
        label(s.display,x(i),-1.26,.45,.4,ink,gap-.16)
      })
      box(x(index),1.35,0,1.37,.84,.48,mint)
      line(x(index)-.53,1.62,x(index),1.26,.26,ink,.055)
      line(x(index)+.53,1.62,x(index),1.26,.26,ink,.055)
      break
    }
    case 'refresh': case 'fuse':
      panel(5.8,4.62)
      if(kind==='refresh'){
        lines(0,-.92,4.24,2)
        label(active,0,-.12,.34,.41,ink)
      }
      for(const side of [-1,1]){
        const y=kind==='refresh'?.97:0
        mesh(new T.SphereGeometry(.52,48,24),side===1?accent:mint,side*(index===1?1.33:.31),y,.52)
      }
      if(kind==='fuse')badge()
      break
    case 'rain':
      for(let i=0;i<5;i++){
        const x=(i-2)*1.31,y=Math.sin(i*2+index)*1.23+.42
        box(x,y,.03,1.18,1.71,.28,red).rotation.z=Math.cos(i)*.18
        dot(x,y,.29,.32,gold)
      }
      badge()
      break
    case 'avatar': case 'call': case 'glyph': case 'ribbon': case 'tile': case 'palette':
      if(kind==='avatar'||kind==='call'){
        dot(0,.44,0,2.13,colors[index%3],.42)
        label(kind==='call'?'☎':active,0,.44,.26,1.72)
        if(kind==='call')badge(active,-1.81,index===1?'#008270':red)
      }else{
        const round=kind==='tile'&&!index?.01:.47
        if(kind==='tile'&&index===2)box(.24,-.27,-.41,4.2,4.15,.31,ink,round)
        {
          box(0,0,0,4.22,4.22,.98,kind==='palette'?(index?ink:paper):topic==='图层渐显'?[ice,'#748bc0',accent][index]:accent,round)
          if(kind==='ribbon'){
            label('✦',0,0,.54,2.41)
            {
              box(.94,.95,.64,3.27,.76,.19,[ink,red,'#007259'][index]).rotation.z=-pi/4
              label(active,.94,.95,.76,.4).rotation.z=-pi/4
            }
          }else label(active,0,0,.54,kind==='glyph'?2.3:.86,kind==='palette'&&!index?ink:'white',3.72)
        }
      }
      break
    case 'ruler':{
      const w=6+fraction*1.02
      box(0,0,0,w,2,.54,gold)
      for(let i=-14;i<=14;i++)box(i*(w-.5)/28,.73,.31,.042,i%5?.33:.55,.08,ink)
      label(active,0,-.32,.33,.72,ink)
      break
    }
    case 'grid': case 'calendar': case 'sheet':{
      const grid=kind==='grid', cal=kind==='calendar'
      const cols=cal?7:3,rows=3
      panel(cal?7:5.56,4.78)
      for(let i=0;i<rows*cols;i++){
        const x=(i%cols-(cols-1)/2)*(cal?.9:1.62),y=(1-Math.floor(i/cols))*1.07-.47
        if(topic==='每周首日'&&index&&i<6)continue
        const day=topic==='每周首日'&&index?i-5:i+1
        const chosen=cal?(topic==='每周首日'?day===1:topic==='起止日期'?index>0&&i<(index===1?1:7):parseInt(active)===i+1):
          grid?(active.startsWith('选中')&&i<index):[0,2,8][index]===i
        const z=chosen?.49:.28
        if(grid&&active==='已移除'&&i===8)continue
        box(x,y,z,cal?.79:1.46,.93,.24,chosen?accent:grid&&active!=='加载中'?colors[(i+index)%4]:ice)
        if(grid){
          if(chosen)label('✓',x,y,z+.14,.53)
          else if(active!=='加载中'){
            if(active==='视频'||(active==='混选'&&i%2)){
              triangle(x,y,z+.17,.33,paper)
              continue
            }
            dot(x-.36,y+.16,z+.13,.108,gold,.04)
            triangle(x+.12,y-.09,z+.14,.32,paper,pi/2)
          }
        }else label(cal?String(day):'ABC'[i%3]+(1+Math.floor(i/3)),x,y,z+.14,.37,chosen?'white':ink)
      }
      label(active,0,1.62,.31,.56,ink)
      break
    }
    case 'orientation':
      line(-1.75,0,1.65,0,0,accent,.45)
      triangle(-1.62,0,0,1.17,accent,pi)
      group.rotation.z=index*pi/2
      break
    case 'photo': case 'rotate': case 'video':{
      panel(4.46,3.42,accent)
      if(kind!=='photo'||index===1){
        dot(-1.33,.74,.29,.42,gold)
        triangle(.67,-.29,.32,1.29,mint,pi/2)
        triangle(-.67,-.56,.53,.89,paper,pi/2)
      }else label(index?'×':'…',0,0,.36,1.45)
      if(kind==='video'){
        dot(0,0,.66,.69,ink)
        if(index===1&&topic==='短视频录制')dot(0,0,.86,.32,red)
        else triangle(.03,0,.92,.38,paper)
      }
      if(kind==='rotate')group.rotation.z=-index*pi/2
      else badge(active,-1.88)
      break
    }
    case 'linked': case 'tabs': case 'sources':{
      panel()
      if(kind==='linked'){
        states.forEach((s,i)=>{
          box(-1.99,1.24-i*1.24,.41,2.04,.97,.33,index===i?accent:ice)
          label(s.display,-1.99,1.24-i*1.24,.61,.49,index===i?'white':ink)
        })
        states[index].result.split(' · ').forEach((item,i)=>{
          dot(.03,.78-i*1.56,.39,.32,colors[(index+i)%3])
          label(item,1.52,.78-i*1.56,.4,.56,ink)
        })
      }else if(kind==='sources'){
        for(let i=1;i<4;i++){
          const y=2.61-i*1.29
          box(0,y,.33,5.6,1.04,.23,index===i?accent:ice)
          label(states[i].display,0,y,.49,.53,index===i?'white':ink)
        }
      }else{
        const count=states.length
        const y=topic==='按钮与分页'?-1.51:1.51
        states.forEach((s,i)=>{
          const x=(i-(count-1)/2)*5.98/count
          label(s.display,x,y,.33,.48,i===index?accent:ink)
          if(index===i)box(x,y-.42,.33,1.22,.091,.12,accent)
        })
        dot(-1.96,y<0?.59:-.59,.31,.67,colors[index])
        lines(.99,y<0?1:-.11,3.13)
      }
      break
    }
    case 'adaptive': case 'login':{
      panel(5.66,4.84)
      if(kind==='adaptive'){
        label(active,0,1.52,.23,.56,ink)
        label('通知',-1.32,.38,.23,.48,ink)
        const c=index===1?'#685297':index===2?'#15834f':ink
        box(1.35,.38,.39,1.45,.85,.71,c,.34)
        dot(index===0?1.08:1.63,.38,.79,.31,paper)
        box(0,-1.23,.47,4.2,1,.8,c,index===1?.4:.13)
        label(index?'继续':'.ui',0,-1.23,.92,.51)
      }else{
        for(let i=0;i<2;i++){
          const y=1.33-i*1.19
          box(0,y,.32,4.85,.91,.19,ice)
          label(i?(index?'验证码':'••••••'):(index?'手机号':'帐号'),-1.25,y,.45,.44,ink,1.83)
        }
        badge(active,-1.29)
      }
      break
    }
    case 'gantt':
      panel()
      for(let x=-2;x<=2;x++)line(x,-1.83,x,1.83,.17,ice,.06)
      for(let row=0;row<3;row++)box(row-1,1.2-row*1.2,.3,3.11,.83,.27,row===1?accent:ice)
      if(index)label(active,0,0,.46,.51)
      if(index===2)box(-1.42,0,.51,.17,.76,.21,gold)
      break
    case 'portraits':
      for(let i=2;i>=0;i--){
        const x=i===0?0:i===1?2.08:-2.08
        dot(x,i?-.44:.26,i?-.26:.17,i?1.22:1.85,colors[(i+index)%3],.41)
        label(states[(i+index)%3].display,x,i?-.44:.26,i?-.031:.41,i?.69:1.49)
      }
      break
    case 'drawer':{
      panel(5.55,4.44,ink)
      for(let i=0;i<3;i++)label(['消息','联系人','设置'][i],-1.72,1.23-i*1.15,.2,.42)
      const x=index?1.24:0
      box(x,0,.47,index?3.26:5.61,4.42,.48,paper,.2)
      label('主页',x,1.35,.74,.54,ink)
      for(let i=0;i<4;i++)box(x,.36-i*.55,.77,index?2.47:4.52,.21,.12,i?ice:accent)
      break
    }
    case 'array':
      for(let i=1;i<=3;i++){
        const x=2.38*(i-2)
        box(x,0,0,2.1,1.72,.61,i<=index?accent:ice)
        label(i<=index?states[i].display:'+',x,0,.34,.48,i<=index?'white':ink)
        label('['+(i-1)+']',x,-1.44,.1,.38,accent)
      }
      break
    case 'deck': case 'windows':
      for(let i=2;i>=0;i--){
        const x=(1-i)*.52,y=(i-1)*.57,z=-i*.43
        box(x,y,z,5.69,3.4,.41,kind==='deck'?colors[(index+i)%3]:i?ice:accent,.21)
        if(!i){
          dot(x-2.03,y+.93,z+.26,.31,gold)
          label(active,x,y,z+.26,.71)
          for(let n=0;n<4;n++)box(x-1.79+n*1.18,y-1,z+.25,.74,.12,.08,ice)
        }
      }
      break
    case 'dialog':{
      panel(6.2,4.36,ink)
      const sheet=topic==='半屏转场'
      const y=sheet?index*.36-1.8:0
      box(0,y,.42,5.65,sheet?2.09:3.38,.46,paper,.22)
      label(active,0,y+(sheet?0:.52),.68,.58,ink)
      if(!sheet)for(const side of [-1,1]){
        box(side*1.33,-.83,.79,2.41,.89,.26,side<0?ice:accent)
        label(side<0?'取消':'确定',side*1.33,-.83,.95,.42,side<0?ink:'white')
      }
      break
    }
    case 'keyboard': case 'form': case 'menu':
    case 'bar': case 'notice': case 'list': case 'feed': case 'swipe': {
      panel()
      const tabs=['bar','notice'].includes(kind)
      const form=['keyboard','form'].includes(kind)
      if(form){
        lines(0,1.46,4.8,2)
        if(kind==='keyboard'&&index){
          for(let i=0;i<18;i++)box((i%9-4)*.6,-.83-Math.floor(i/9)*.61,.34,.51,.49,.27,ink)
        }
        badge(active,kind==='keyboard'&&index?.21:-.97,active==='已禁用'?'#586b83':accent)
      }else if(tabs){
        lines(0,.15,4.91,4)
        badge(active,kind==='notice'&&index?-.36:1.33,accent,5.92)
      }else{
        if(kind==='feed'&&!index&&active==='暂无内容'){
          box(0,.42,.44,1.9,1.32,.41,ice)
          line(-.84,.87,0,.33,.71,ink,.065)
          line(.84,.87,0,.33,.71,ink,.065)
          label(active,0,-1.08,.31,.55,ink)
          break
        }
        for(let i=0;i<3;i++){
          const y=1.31-i*1.31,x=kind==='swipe'&&index===1&&i===0?-1.18:0
          if(!i&&x)box(2.25,y,.32,1.12,1,.24,red)
          if(!i&&kind!=='feed') {
            box(x,y,.52,5.61,1.09,.38,accent)
            label(active,x,y,.74,.47)
          }else{
            const skeleton=kind==='feed'&&!index
            dot(-2.17,y,.37,.4,skeleton?ice:colors[(i+index)%3])
            if(skeleton)box(.55,y,.37,3.92,.41,.18,ice)
            else lines(.44,y+.22,3.65,2)
          }
        }
      }
      break
    }
    default: throw Error('未实现的模型 '+kind)
  }
}
