// 复用依赖图的 Three.js。用场景矩阵投影可聚焦的 DOM，屏内的输入、选择与滚动交给浏览器。
(() => {
  const T = window.CatalogThree || window.THREE || window.Three
  const {routes, mount} = window.JobsPhone
  const index = new Map(routes.map(item => [item.id, item]))
  const groups = new Map(routes.map(item => [item.group, item]))
  const locale = () => document.documentElement.lang
  const appearance = () => ({lang:locale(), dark:document.documentElement.dataset.theme === 'night'})
  const title = item => item.titles?.[locale()] || item.title
  const group = item => item.groups?.[locale()] || item.group
  const previews = JSON.parse($('overview').dataset.previews).map((id,i) => ({
    ...index.get(id), image:'Reel/' + (i+1) + '.jpg'
  }))
  const lab = $('lab')
  const list = $('route-results')
  const search = $('route-search')
  const filter = $('route-group')
  const repo = document.querySelector('.actions a[href^="https:"]').href
  let linking = false
  let current = '', active, queryResults, hero, player
  const clamp = (v,min,max) => Math.max(min, Math.min(max,v))

  function device(slot, onRoute) {
    const top = slot === 'hero'
    const root = $(top ? 'stage' : 'device')
    root.append($('phone-template').content.cloneNode(true))
    const stage = root.querySelector('.projection')
    const model = root.querySelector('.handset')
    for (let depth = 1; depth <= 9; depth++) {
      const edge = document.createElement("div")
      edge.className = "phone-edge"
      edge.style.setProperty("--depth", depth)
      model.prepend(edge)
    }
    const screen = root.querySelector('.phone-app')
    const scene = T && new T.Scene()
    const body = T && new T.Group()
    const glass = T && new T.Group()
    if (scene) {
      scene.add(body)
      body.add(glass)
      // 面板坐标原点是应用内容区的左上角，下方手势和屏幕使用同一个投影。
      glass.position.set(-195, -410, 0)
    }
    let scale, pitch, yaw, roll, drag
    const perspective = 2000
    function draw() {
      if (!stage.clientWidth || !stage.clientHeight) return
      scale = Math.min((stage.clientWidth-12)/(top && stage.clientWidth > 370 ? 535 : 440), (stage.clientHeight-12)/926)
      stage.style.perspective = perspective * scale + 'px'
      let transform = 'scale(' + scale + ')'
      if (scene) {
        body.rotation.set(pitch, yaw, roll, 'YXZ')
        body.scale.setScalar(scale)
        scene.updateMatrixWorld(true)
        transform = 'matrix3d(' + body.matrixWorld.elements.join(',') + ')'
      }
      model.style.transform = transform
    }
    function point(event) {
      const rect = stage.getBoundingClientRect()
      const x = event.clientX - rect.left - rect.width/2
      const y = event.clientY - rect.top - rect.height/2
      if (!glass) return {x:x/scale+195, y:y/scale+410}
      // 求屏幕平面与视线的交点，避免倾斜后直接按外接矩形换算导致手势偏移。
      const m = glass.matrixWorld.elements
      const k = perspective * scale
      const a = m[0] + x*m[2]/k, b = m[4] + x*m[6]/k
      const c = m[1] + y*m[2]/k, d = m[5] + y*m[6]/k
      const u = x*(1-m[14]/k) - m[12], v = y*(1-m[14]/k) - m[13]
      return {x:(d*u-b*v)/(a*d-b*c), y:(a*v-c*u)/(a*d-b*c)}
    }
    function reset() {
      pitch = yaw = roll = 0
      draw()
    }
    reset()
    if (top && innerWidth >= 800) {
      pitch = -.07
      yaw = -.24
      roll = .065
      draw()
    }
    new ResizeObserver(draw).observe(stage)
    stage.addEventListener('pointerdown', event => {
      if (!body || event.button || !event.isPrimary || event.target.closest('.phone-app')) return
      drag = {x:event.clientX,y:event.clientY,id:event.pointerId,pitch,yaw}
      stage.setPointerCapture(event.pointerId)
    })
    stage.addEventListener('pointermove', event => {
      if (drag?.id !== event.pointerId) return
      yaw = clamp(drag.yaw + (event.clientX-drag.x)/220,-.92,.92)
      pitch = clamp(drag.pitch - (event.clientY-drag.y)/360,-.46,.46)
      draw()
    })
    stage.addEventListener('lostpointercapture', event => {
      if (drag?.id === event.pointerId) drag = null
    })
    stage.addEventListener('keydown', event => {
      if (event.target !== stage) return
      switch (event.key) {
        case 'Home': reset(); break
        case 'ArrowLeft': yaw = clamp(yaw-.14,-.92,.92); break
        case 'ArrowRight': yaw = clamp(yaw+.14,-.92,.92); break
        case 'ArrowDown': pitch = clamp(pitch+.1,-.46,.46); break
        case 'ArrowUp': pitch = clamp(pitch-.1,-.46,.46); break
        default: return
      }
      event.preventDefault()
      draw()
    })
    root.querySelector('[data-tool=angle]').onclick = reset
    const change = id => {
      root.dataset.demo = id || ''
      onRoute?.(id || '')
    }
    const controller = mount(screen, {slot, point, onRoute:change, ...appearance()})
    root.querySelector('[data-tool=back]').onclick = () => controller.back()
    root.querySelector('[data-tool=home]').onclick = () => controller.home()
    return controller
  }

  function describe() {
    const item = index.get(current)
    $('demo-mode').textContent = t(item?.limited ? 'labLimited' : 'labMode')
    $('demo-more').textContent = item ? t('labMore') : t('labDemos')
    $('demo-name').textContent = item ? title(item) : t('labHome')
    $('demo-group').textContent = item ? group(item) : document.querySelector('h1').textContent
    $('demo-id').textContent = item?.id || ''
    const source = $('demo-source')
    source.hidden = !item?.source
    if (item?.source) {
      source.href = repo + '/blob/' + lab.dataset.branch + '/' + item.source.split('/').map(encodeURIComponent).join('/')
      source.title = item.source
    }
    const siblings = item
      ? routes.filter(other => other.group === item.group && other !== item)
      : previews
    $('demo-nearby').replaceChildren(...siblings.slice(0,5).map(other => routeButton(other, false)))
    $('demo-more').hidden = !siblings.length
  }
  function select(id) {
    current = id
    lab.dataset.demo = id
    active?.removeAttribute('aria-current')
    active = [...list.children].find(button => button.dataset.route === id)
    if (active) {
      active.setAttribute('aria-current','true')
      if (matchMedia('(min-width:761px)').matches) {
        const pos = active.offsetTop
        if (pos < list.scrollTop || pos+active.offsetHeight > list.scrollTop+list.clientHeight) {
          list.scrollTop = pos - 40
        }
      } else if (active.offsetLeft < list.scrollLeft || active.offsetLeft+active.offsetWidth > list.scrollLeft+list.clientWidth) {
        list.scrollLeft = active.offsetLeft
      }
    }
    describe()
    // 直接访问 #lab/路由 时也能返回。上方设备不写地址、不触发锚点滚动。
    if (!player || linking && !id) return
    linking = false
    if (/^#lab(?:\/|$)/.test(location.hash) && id && index.has(id)) {
      history.replaceState(history.state,'','#lab/' + encodeURIComponent(id))
    } else if (location.hash.startsWith('#lab/') && player && !id) {
      history.replaceState(history.state,'','#lab')
    }
  }
  function routeButton(item, details) {
    const btn = document.createElement('button')
    btn.dataset.route = item.id
    btn.textContent = title(item)
    if (details) {
      const code = document.createElement('small')
      code.textContent = item.id
      btn.append(code)
    }
    btn.title = group(item) + ' · ' + title(item)
    btn.onclick = () => player.open(item.id)
    return btn
  }
  function renderList(keepPosition = false) {
    const term = search.value.trim().toLowerCase()
    const scroll = keepPosition ? list.scrollTop : 0
    const left = keepPosition ? list.scrollLeft : 0
    queryResults = routes.filter(item => (!filter.value || filter.value === item.group) &&
      [title(item), group(item), item.id, item.title, item.group, item.source].join(' ').toLowerCase().includes(term))
    $('route-total').textContent = queryResults.length
    list.replaceChildren(...queryResults.map(item => routeButton(item,true)))
    if (!queryResults.length) list.textContent = t('labEmpty')
    active = [...list.children].find(button => button.dataset.route === current)
    active?.setAttribute('aria-current','true')
    list.scrollTop = scroll
    list.scrollLeft = left
  }
  function translate() {
    const old = filter.value
    filter.replaceChildren(new Option(t('labGroup'),''), ...[...groups].map(([value,item]) => new Option(group(item),value)))
    filter.value = old
    filter.setAttribute('aria-label', t('labGroup'))
    search.setAttribute('aria-label', t('labSearch'))
    search.placeholder = t('labSearch')
    $('lab-intro').textContent = t('labIntro').replace('{n}',routes.length)

    for (const node of document.querySelectorAll('.phone-tools [data-t]')) {
      node.textContent = t(node.dataset.t)
    }
    for (const node of document.querySelectorAll('.projection, .phone-tools > button')) {
      const description = t(node.dataset.label)
      if (node.matches('button')) node.title = description
      node.setAttribute('aria-label',description)
    }
    translateReel(locale())
    renderList(true)
    describe()
  }
  function followLink() {
    linking = false
    if (!location.hash.startsWith('#lab/')) return
    let id
    try { id = decodeURIComponent(location.hash.slice(5)) } catch { return }
    if (!index.has(id)) return
    linking = true
    player.open(id)
    lab.scrollIntoView({block:'start'})
  }
  hero = device('hero')
  player = device('lab',select)
  const translateReel = mountReel(document.querySelector('.reel'), previews, id => hero.open(id))
  $('demo-total').textContent = routes.length
  $('group-total').textContent = groups.size
  search.oninput = filter.onchange = () => renderList()
  search.onkeydown = event => {
    if (event.key === 'Enter' && queryResults.length && !event.isComposing) player.open(queryResults[0].id)
    if (event.key === 'ArrowDown') list.querySelector('button')?.focus()
  }
  list.onkeydown = event => {
    if (!['ArrowDown','ArrowUp'].includes(event.key)) return
    event.preventDefault()
    const next = event.key === 'ArrowDown' ? event.target.nextElementSibling : event.target.previousElementSibling
    next?.focus()
  }
  function tick() {
    const now = new Date().toTimeString().slice(0,5)
    if (!document.hidden) document.querySelectorAll('.phone-time').forEach(node => node.textContent = now)
  }
  tick()
  setInterval(tick, 15000)
  document.addEventListener('visibilitychange', tick)
  window.addEventListener('site-language',translate)
  new MutationObserver(() => {
    hero.update(appearance())
    player.update(appearance())
  }).observe(document.documentElement, {attributes:true,attributeFilter:['lang','data-theme']})
  translate()
  followLink()
  window.addEventListener('hashchange',followLink)
})()
