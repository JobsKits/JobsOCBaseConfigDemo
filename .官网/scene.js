// 从组件目录复用 Three.js。用投影后的 DOM 标签保留键盘操作及无 WebGL 回退。
function createScene(map, select) {
  const canvas = map.querySelector('canvas')
  const labels = map.querySelector('#labels')
  const paths = map.querySelector('#edges')
  const T = window.CatalogThree || window.THREE || window.Three
  let renderer, camera, scene, shape, visible = false, lost = false
  const models = [], materials = []
  let nodes = [], angle = 0, zoom = 1, frame, drag, pinch
  const pointers = new Map()
  function init() {
    if (!T || !canvas.getContext('webgl2',{alpha:true,antialias:true})) return
    renderer = new T.WebGLRenderer({canvas, alpha:true, antialias:true})
    renderer.setPixelRatio(Math.min(devicePixelRatio,2))
    scene = new T.Scene()
    camera = new T.OrthographicCamera(-1,1,1,-1,1,1600)
    camera.position.z = 800
    scene.add(new T.HemisphereLight(0xffffff,0xbad9ed,2))
    const light = new T.DirectionalLight(0xffffff,2.4)
    light.position.set(-2,6,4)
    scene.add(light)
    const outline = new T.Shape()
    outline.moveTo(-.7,-1)
    for (const [x,y,u,v,s,t] of [[.7,-1,1,-1,1,-.7],[1,.7,1,1,.7,1],[-.7,1,-1,1,-1,.7],[-1,-.7,-1,-1,-.7,-1]]) {
      outline.lineTo(x,y)
      outline.quadraticCurveTo(u,v,s,t)
    }
    shape = new T.ExtrudeGeometry(outline,{depth:.23,bevelSize:.046,bevelThickness:.05,bevelSegments:4})
    shape.center()
    for (const color of [0x007d74,0x0cc4a4,0x51e5bd,0x5363c7,0x99acff,0x68c5bc]) {
      materials.push(new T.MeshStandardMaterial({color,roughness:.33,metalness:.09}))
    }
    for (let i=0;i<7;i++) {
      const group = new T.Group()
      group.rotation.x = .55
      const stack = new T.Group()
      stack.rotation.x = -Math.PI / 2
      for (let k=0;k<3;k++) {
        const piece = new T.Mesh(shape,materials[k])
        piece.position.z = (k-1)*.5
        stack.add(piece)
      }
      group.add(stack)
      scene.add(group)
      models.push(group)
    }
  }
  try { init() } catch { renderer = null }
  const clamp = (value,min,max) => Math.max(min,Math.min(max,value))
  function update() {
    if (!visible || !nodes.length) return
    const w = map.clientWidth, h = map.clientHeight
    if (!w || !h) return
    const active = renderer && !lost
    canvas.hidden = !active
    if (active) {
      renderer.setSize(w,h,false)
      Object.assign(camera,{left:-w/2,right:w/2,top:h/2,bottom:-h/2})
      camera.updateProjectionMatrix()
      models.forEach(model => model.visible=false)
    }
    const compact = w < 520
    const count = Math.min(nodes.length-1,compact ? 4 : 6)
    let curves = ''
    nodes.forEach(({name,kind},i) => {
      const button = labels.children[i]
      button.hidden = i>count
      if (button.hidden) return
      const a = angle + (i-1)*Math.PI*2/count + (count%2 ? 0 : Math.PI/count)
      const x = i ? Math.cos(a)*w*.34*zoom : 0
      const y = i ? Math.sin(a)*h*.31*zoom : 0
      const size = (i ? (compact ? 11 : 18) : (compact ? 22 : 36))*zoom
      const z = i ? Math.sin(a)*70 : 120
      const px = w/2 + x, py = h/2 - 10 + y
      if (active) {
        const group = models[i]
        group.visible = true
        group.scale.setScalar(size)
        group.position.set(x,10-y,z)
        const stack = group.children[0]
        stack.rotation.z = Math.PI/4 - angle
        stack.children.forEach((piece,k) => {
          piece.visible = !i || k>0
          piece.material = materials[!i ? k : kind==='up' ? k+2 : k===1 ? 0 : 5]
        })
      }
      if (i) {
        const color = kind==='up' ? 'var(--blue)' : 'var(--key)'
        const sign = kind==='up' ? -1 : 1
        const point = (x1,y1) => `${w/2+x1},${h/2-10+y1}`
        const u = Math.atan2(y,x)
        const tip = point(x*.61,y*.61)
        const wing = d => point(x*.61 - 8*sign*Math.cos(u+d), y*.61 - 8*sign*Math.sin(u+d))
        curves += `<path stroke="${color}" opacity=".53" d="M${point(0,0)} L${point(x,y)} M${wing(.49)} L${tip} L${wing(-.49)}"/>`
      }
      button.style.left = clamp(px,button.offsetWidth/2+5,w-button.offsetWidth/2-5)+'px'
      button.style.top = clamp(py+(active?size*1.37:-12),32,h-64)+'px'
      button.title = name
    })
    paths.innerHTML = curves
    if (active) renderer.render(scene,camera)
  }
  function draw() {
    cancelAnimationFrame(frame)
    frame = requestAnimationFrame(update)
  }
  function scale(value) { zoom = clamp(value,.65,1.36); draw() }
  function reset() { angle=0; zoom=1; draw() }
  document.getElementById('in').onclick = () => scale(zoom+.1)
  document.getElementById('out').onclick = () => scale(zoom-.1)
  document.getElementById('reset').onclick = reset
  function distance() {
    const [a,b] = pointers.values()
    return Math.max(1,Math.hypot(b.clientX-a.clientX,b.clientY-a.clientY))
  }
  map.onpointerdown = e => {
    if (e.button || e.target.closest('button')) return
    map.setPointerCapture(e.pointerId)
    pointers.set(e.pointerId,e)
    drag = {x:e.clientX,y:e.clientY,angle}
    if (pointers.size===2) pinch = distance()/zoom
  }
  map.onpointermove = e => {
    if (!pointers.has(e.pointerId)) return
    pointers.set(e.pointerId,e)
    if (pointers.size===2) return scale(distance()/pinch)
    if (drag && pointers.size===1) {
      angle = drag.angle+(e.clientX-drag.x+(e.clientY-drag.y)*.4)/150
      draw()
    }
  }
  map.onpointerup = map.onpointercancel = map.onlostpointercapture = e => {
    if (!pointers.delete(e.pointerId)) return
    if (drag && e.type==='pointerup' && Math.hypot(e.clientX-drag.x,e.clientY-drag.y)<5) {
      const box = map.getBoundingClientRect()
      const i = models.findIndex(m => m.visible && Math.hypot(e.clientX-box.left-box.width/2-m.position.x,e.clientY-box.top-box.height/2+m.position.y) < m.scale.x*1.6)
      if (i>0) select(nodes[i].name)
    }
    drag = null
  }
  map.onkeydown = e => {
    if (e.key==='Home' || e.key==='0') reset()
    else if (['+','=','-'].includes(e.key)) scale(zoom+(e.key==='-'?-.1:.1))
    else if (['ArrowLeft','ArrowRight'].includes(e.key)) {angle += e.key==='ArrowLeft'?-.18:.18;draw()}
    else return
    e.preventDefault()
  }
  canvas.addEventListener('webglcontextlost',e=>{e.preventDefault();lost=true;draw()})
  canvas.addEventListener('webglcontextrestored',()=>{lost=false;draw()})
  new ResizeObserver(draw).observe(map)
  new IntersectionObserver(([entry]) => {visible=entry.isIntersecting;draw()}).observe(map)
  return list => {
    nodes = list
    labels.replaceChildren(...nodes.map(({name},i)=>{
      const b = document.createElement('button')
      b.textContent = name
      if (!i) b.className = 'main'
      b.onclick = () => i ? select(name) : reset()
      return b
    }))
    draw()
  }
}
