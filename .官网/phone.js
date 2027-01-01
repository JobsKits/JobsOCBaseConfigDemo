// 两处设备各自维护导航栈和手势。仅在同一设备再次进入时取回演示偏好。
(() => {
  'use strict'
  const {platform, routes, labels, searchTerms} = window.JobsPhoneData
  const swiftUI = platform === 'SwiftUI'
  const flutter = platform === 'Flutter'
  const oc = platform === 'OC'
  for (const row of routes) {
    row.titles = labels[row.title]
    row.groups = labels[row.group]
  }
  const byId = new Map(routes.map(entry => [entry.id, entry]))
  // 与本分支 Localizable.strings 中的按键、暂停、继续、长按提示一致。
  const cornerLabels = {
    'zh-CN':['按','已暂停旋转 & 计时','继续旋转 & 计时','长按了悬浮按钮'],
    'zh-TW':['按','已暫停旋轉 & 計時','繼續旋轉 & 計時','長按了懸浮按鈕'],
    bo:['མནན།','འཁོར་སྐྱོད་དང་དུས་ཚོད་རྩིས་པ་མཚམས་བཞག་ཟིན།','འཁོར་སྐྱོད་དང་དུས་ཚོད་རྩིས་པ་མུ་མཐུད།','གཡོ་འགུལ་མཐེབ་གཞོང་ཡུན་རིང་མནན་ཟིན།'],
    en:['Press','Rotation and timer paused','Resume rotation and timer','Floating button long-pressed'],
    ja:['押す','回転とタイマーを一時停止しました','回転とタイマーを再開','フローティングボタンを長押ししました'],
    fr:['Appuyer','Rotation et timing en pause','Reprendre la rotation et le chronomètre','Appui long sur le bouton flottant'],
    es:['Pulsar','Rotación y temporizador en pausa','Reanudar rotación y temporizador','Se mantuvo pulsado el botón flotante'],
    de:['Drücken','Rotation und Timer pausiert','Rotation und Timer fortsetzen','Schwebende Schaltfläche lange gedrückt'],
    ru:['Нажать','Вращение и таймер приостановлены','Продолжить вращение и таймер','Удержана плавающая кнопка'],
    ko:['누르기','회전과 타이머를 일시 중지했습니다','회전과 타이머 재개','플로팅 버튼을 길게 눌렀습니다']
  }
  // 本地合成一次 47 ms 点击音，不依赖原生包的 Sound.wav。
  function pressSound() {
    if (!window.AudioContext) return
    try {
      const audio = new AudioContext()
      const click = audio.createOscillator()
      const gain = audio.createGain()
      const start = audio.currentTime
      click.frequency.setValueAtTime(900, start)
      click.frequency.exponentialRampToValueAtTime(240, start + .04)
      gain.gain.setValueAtTime(.07, start)
      gain.gain.exponentialRampToValueAtTime(.0001, start + .047)
      click.connect(gain).connect(audio.destination)
      click.onended = () => audio.close()
      click.start(start)
      click.stop(start + .047)
    } catch { /* 音频不可用时仍可翻到列表首尾。 */ }
  }
  const escape = str => String(str ?? '').replace(/[&<>"']/g, s => ({
    '&':'&amp;', '<':'&lt;', '>':'&gt;', '"':'&quot;', "'":'&#39;'
  })[s])
  const icon = (key, size = 23) => {
    const paths = {
      menu:'M7 6h14M7 12h14M7 18h14M3 6h.5M3 12h.5M3 18h.5',
      more:'M2 12a10 10 0 1 0 20 0 10 10 0 1 0-20 0M7 12h.4M12 12h.4M17 12h.4',
      back:'m15 4-8 8 8 8', next:'m9 5 7 7-7 7', down:'m5 9 7 7 7-7',
      search:'M3 10a7 7 0 1 0 14 0 7 7 0 1 0-14 0M15 15l6 6',
      database:'M4 6c0-5 16-5 16 0S4 11 4 6v12c0 5 16 5 16 0V6M4 12c0 5 16 5 16 0',
      controls:'M4 5h8m4 0h4M4 12h4m4 0h8M4 19h8m4 0h4M12 3h4v4h-4zm-4 7h4v4H8zm4 7h4v4h-4z',
      keyboard:'M2 5h20v14H2zM5 9h1m3 0h1m3 0h1m3 0h1M5 12h1m3 0h1m3 0h1m3 0h1M8 16h8',
      gauge:'M3 18a10 10 0 1 1 18 0zM12 15l5-6M6 11h.2M9 8h.2M13 7h.2',
      message:'M2 5h20v14H2zM2 6l10 8L22 6',
      grid:'M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z',
      clock:'M2 12a10 10 0 1 0 20 0 10 10 0 1 0-20 0M12 5v7l5 2',
      wave:'M3 11v3M7 7v10M11 2v20M15 6v12M19 10v4M22 11v2',
      hand:'M5 13l4 3V6a2 2 0 0 1 4 0v6q1-2 3-1l4 2v5l-3 4h-7l-7-7q-1-2 2-2M5 9a6 6 0 1 1 12 0',
      code:'m8 6-6 6 6 6m8-12 6 6-6 6M14 3l-4 18',
      star:'m12 2 3 6 7 1-5 5 1 7-6-3-6 3 1-7-5-5 7-1z',
      reorder:'M4 8h16M4 12h16M4 16h16'
    }
    return '<svg width="' + size + '" height="' + size + '" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="' + paths[key] + '"/></svg>'
  }
  function mount(root, {onRoute = () => {}, lang, dark, slot, point}) {
    const key = 'jobs.web.' + platform + '.byPods.' + slot + '.'
    const read = (name, fallback) => {
      try { return JSON.parse(localStorage.getItem(key + name)) ?? fallback } catch { return fallback }
    }
    const save = (name, value) => {
      try { localStorage.setItem(key + name, JSON.stringify(value)) } catch {}
    }
    const t = word => labels[word]?.[lang] || word
    const tr = word => escape(t(word))
    const action = (id, text, css = '', attrs = '') =>
      '<button type="button" class="' + css + '" data-act="' + escape(id) + '" ' + attrs + '>' + text + '</button>'
    const named = title => 'aria-label="' + tr(title) + '"'
    const find = selector => root.querySelector(selector)
    const list = selector => [...root.querySelectorAll(selector)]
    const settings = {clock:true, collapse:true, follow:true, mode:0, format12:false, remember:true, ...read('prefs', {})}
    const groupOf = item => item.groupOverrides?.[lang] || item.group
    const loadOrder = () => {
      const groups = [...new Set(routes.map(groupOf))]
      const preferred = read('order', [])
      return [...new Set([...preferred.filter(item => groups.includes(item)), ...groups])].sort((a,b) => Number(a === '其他') - Number(b === '其他'))
    }
    let order = loadOrder()
    const expanded = new Set([order[0]])
    const remember = () => {
      save('prefs', settings)
      save('order', settings.remember ? order : [])
      save('pinned', settings.remember ? pinned : [])
    }
    let recent = read('recent', []).filter(id => byId.has(id)).slice(0, 30)
    let pinned = read('pinned', []).filter(id => byId.has(id))
    const histories = {history:read('history', []), demoHistory:read('demoHistory', [])}
    const timePosition = {left:swiftUI ? 274 : 8, top:swiftUI ? 692 : 58}
    let stack = [{id:'', scroll:0}]
    let idle = true, last = -Infinity, tick, dispose, pointer, runtime
    // 与 ViewController_1 生命周期一致，两个手机的角落按钮互不影响，也不写入偏好。
    const corners = {edge:null, spin:null}
    let atBottom = false, paused = false, fuseConsumedUntil = 0, heldButton, toastTimer, spinTimer
    let spinSince = document.hidden ? null : performance.now(), accumulated = 0
    const elapsed = () => accumulated + (spinSince === null ? 0 : performance.now() - spinSince)
    const cornerText = index => (cornerLabels[lang] || cornerLabels['zh-CN'])[index]
    const reduceMotion = () => matchMedia('(prefers-reduced-motion: reduce)').matches
    const top = () => stack.at(-1)
    const visible = new IntersectionObserver(([item]) => {
      idle = !item.isIntersecting
      if (!idle) refresh()
    })
    visible.observe(root)
    root.dataset.app = platform
    const theme = () => {
      root.dataset.appearance = (settings.mode ? settings.mode === 2 : dark) ? 'dark' : 'light'
    }
    const page = () => find('.jp-body')
    const report = () => onRoute(byId.has(top().id) ? top().id : '')
    function keepPosition() {
      top().scroll = page()?.scrollTop ?? 0
      if (top().id === 'search') top().q = find('input')?.value || ''
    }
    function go(id, data = {}) {
      keepPosition()
      if (byId.has(id)) {
        recent = [id, ...recent.filter(old => old !== id)].slice(0, 30)
        save('recent', recent)
      }
      stack.push({id, scroll:0, ...data})
      render()
    }
    function back() {
      if (runtime?.active) return runtime.send('back')
      if (find('.jp-overlay')) return dismiss()
      if (stack.length === 1) return
      const previous = stack.pop()
      if (byId.has(previous.id) && !top().id && settings.collapse && !flutter) {
        expanded.clear()
        top().scroll = 0
      }
      render()
    }
    function home() {
      if (runtime?.active) return runtime.send('home')
      stack = [{id:'', scroll:0}]
      render()
    }
    function open(id) {
      if (!id) return home()
      if (!byId.has(id)) return
      if (runtime?.active) return runtime.send('open', id)
      if (top().id) stack = stack.slice(0, 1)
      else keepPosition()
      const initial = stack[0].scroll
      go(id)
      stack[0].scroll = initial
    }
    const clockText = (date, zone) => date.toLocaleTimeString('en-GB', {
      timeZone:zone, hour12:settings.format12, hour:'2-digit', minute:'2-digit', second:'2-digit'
    })
    function refresh() {
      if (runtime?.active || idle || document.hidden || !root.isConnected) return
      const date = new Date()
      for (const item of list('[data-zone]')) item.textContent = clockText(date, item.dataset.zone || undefined)
      tick?.(date.getTime())
    }
    const interval = setInterval(() => {
      if (!root.isConnected) {
        visible.disconnect()
        clearInterval(interval)
        clearTimeout(spinTimer)
        clearTimeout(toastTimer)
        document.removeEventListener('visibilitychange', syncSpin)
        runtime?.close()
        dispose?.()
      } else refresh()
    }, 500)
    const savePreference = () => { remember(); theme() }
    const card = (heading, content) => '<div class="jp-cap">' + tr(heading) + '</div><div class="jp-card">' + content + '</div>'
    const note = message => '<div class="jp-note">' + message + '</div>'
    const pair = (name, value) => '<div class="jp-pair"><span>' + name + '</span>' + value + '</div>'
    const nav = (title, main) => '<div class="jp-bar">' +
      action(main ? 'drawer' : 'back', icon(main ? 'menu' : 'back'), 'jp-bar-btn', named(main ? '菜单' : '返回')) +
      '<strong>' + (main ? '<img alt="" src="Phone/icon.png">' : '') + tr(title) +
      (main ? '<small>Jobs' + platform + 'BaseConfigDemo</small>' : '') + '</strong>' +
      (main ? action('more',icon('more'),'jp-bar-btn',named('更多')) : '') + '</div>'
    const symbol = id => ({
      textImage:'格式', buttonMenu:icon('hand'), inputFields:icon('keyboard'), controlValues:icon('controls'),
      pickers:icon('grid'), voicePlayback:icon('wave'), progressGauge:icon('gauge'), listForm:icon('menu'),
      messageList:icon('message'), timer:icon('clock')
    })[id] || icon(byId.get(id).group === '数据库' ? 'database' : 'code')
    function resultText(text, pattern) {
      if (!pattern) return tr(text)
      const value = t(text).normalize()
      let output = '', start = 0
      for (const hit of value.matchAll(pattern)) {
        output += escape(value.slice(start, hit.index)) + '<mark>' + escape(hit[0]) + '</mark>'
        start = hit.index + hit[0].length
      }
      return output + escape(value.slice(start))
    }
    function row(item, grid = false, pattern) {
      const sub = item.subtitle && !grid && (swiftUI || oc || item.section)
      return '<div class="jp-entry">' + action('open:' + item.id,
        '<span class="jp-symbol">' + symbol(item.id) + '</span><span class="jp-copy">' + resultText(item.title, pattern) +
        (item.debug && !pattern ? ' · Debug' : '') + (sub ? '<small>' + resultText(item.subtitle, pattern) + '</small>' : '') + '</span>' +
        (grid ? '' : icon('next', 17)), 'jp-link', 'data-id="' + escape(item.id) + '"') +
        (swiftUI || grid ? '' : action('pin:' + item.id, icon('star', 16), 'jp-pin', named(pinned.includes(item.id) ? '取消置顶' : '置顶') + ' aria-pressed="' + pinned.includes(item.id) + '"')) +
        '</div>'
    }
    const section = (title, rows) => '<div class="jp-card">' + rows.map(item => row(item)).join('') + '</div>'
    // 搜索包含置顶项，但仍归在原组。编号按首页可见组计算，完全置顶的组沿用 1。
    function mainRows(pattern) {
      const sections = new Map(order.map(group => [group, []]))
      for (const item of routes) sections.get(groupOf(item)).push(item)
      const home = order.filter(group => sections.get(group).some(item => !pinned.includes(item.id)))
      if (pinned.length) {
        home.unshift('置顶')
        sections.set('置顶', pinned.map(id => byId.get(id)))
      }
      return (pattern ? order : home).map(group => {
        const items = sections.get(group).filter(item => pattern
          ? [t(item.title), t(item.subtitle), item.id].some(value => value.normalize().search(pattern) !== -1)
          : group === '置顶' || !pinned.includes(item.id))
        if (!items.length) return ''
        const number = home.indexOf(group) + 1 || 1
        const shown = pattern ? !top().folded?.has(group) : expanded.has(group)
        const heading = '<span class="jp-grab">' + number + '</span><span class="jp-copy"><b>' + tr(group) + '</b>' +
          '<small>' + items.length + ' Demo · ' + tr(shown ? '已展开' : '点击展开') + '</small></span>' +
          '<b>(' + items.length + ')</b>' + icon(shown ? 'down' : 'next', 18)
        return '<div class="jp-card" data-group="' + escape(group) + '">' +
          action('fold:' + group, heading, 'jp-group', 'aria-expanded="' + shown + '"') +
          (shown ? items.map(item => row(item, false, pattern)).join('') : '') + '</div>'
      }).join('')
    }
    function controls() {
      const clock = settings.clock ? action('clock', tr('当前时间') + '<span data-zone></span>', 'jp-clock',
        'style="left:' + timePosition.left + 'px;top:' + timePosition.top + 'px" ' + named('世界时钟')) : ''
      const ring = '<svg aria-hidden="true" viewBox="0 0 50 50"><circle cx="25" cy="25" r="22"/>' +
        '<circle cx="25" cy="25" r="22" pathLength="100"/></svg>'
      return clock + action('edge','<span>' + escape(cornerText(0)) + '</span>' + ring, 'jp-edge',
        'aria-pressed="' + atBottom + '"') +
        action('spin','<span style="animation-delay:-' + elapsed() % 1000 + 'ms"></span>', 'jp-spin',
          named(paused ? '开始' : '暂停')) + '<div role="status" class="jp-corner-toast"></div>'
    }
    function showCornerToast(index) {
      const toast = find('.jp-corner-toast')
      if (!toast) return
      clearTimeout(toastTimer)
      toast.textContent = cornerText(index)
      toastTimer = setTimeout(() => { toast.textContent = '' }, 1600)
    }
    function updateSeconds() {
      clearTimeout(spinTimer)
      const label = find('.jp-spin span')
      if (!label || !root.isConnected) return
      const ms = elapsed()
      const value = String(Math.floor(ms / 1000))
      label.textContent = value
      label.style.fontSize = Math.min(22, 68 / value.length) + 'px'
      if (spinSince !== null) spinTimer = setTimeout(updateSeconds, Math.ceil(1000 - ms % 1000))
    }
    function syncSpin() {
      accumulated = elapsed()
      spinSince = paused || document.hidden ? null : performance.now()
      const spin = find('.jp-spin')
      if (spin) {
        spin.classList.toggle('jp-paused', spinSince === null)
        spin.setAttribute('aria-label', t(paused ? '开始' : '暂停'))
      }
      updateSeconds()
    }
    document.addEventListener('visibilitychange', syncSpin)
    function restoreCorners() {
      const label = find('.jp-edge span')
      if (!label) return
      if (label.offsetWidth > 44) label.style.fontSize = (16 * 44 / label.offsetWidth) + 'px'
      for (const [name,position] of Object.entries(corners)) {
        if (position) find('.jp-' + name).style.inset = position
      }
      syncSpin()
    }
    function dismiss() {
      find('.jp-overlay')?.remove()
      find('.jp-layer')?.classList.remove('jp-push')
    }
    function overlay(content, type) {
      dismiss()
      root.insertAdjacentHTML('beforeend', '<div class="jp-overlay" data-overlay="' + type + '">' +
        action('dismiss', '', 'jp-veil', named('取消')) + '<div role="dialog" class="jp-' + type + '">' + content + '</div></div>')
    }
    const dialog = (message, actions = action('dismiss', tr('确定'))) => overlay('<div>' + message + '</div>' + actions, 'dialog')
    function menu(drawer) {
      if (drawer) {
        overlay('<img src="Phone/icon.png" alt=""><b>Jobs ' + platform + '</b>' +
          (flutter ? action('home', icon('grid') + tr('全部')) : '') +
          (oc ? action('profile',icon('hand') + tr('用户信息')) + action('log',icon('code') + tr('崩溃日志')) : '') +
          action('recent', icon('clock') + tr('最近使用')) + action('settings',icon('controls') + tr('设置')) +
          (flutter ? action('old',icon('grid') + tr('既有界面示例')) + action('splash', icon('next') + tr('开屏演示')) :
            action('about', icon('code') + tr('关于'))), 'drawer')
        if (settings.follow) find('.jp-layer').classList.add('jp-push')
      } else {
        overlay(action('search', icon('search') + tr('搜索 Demo')) +
          action('expand', icon(expanded.size ? 'next' : 'down') + tr(expanded.size ? '全部收缩' : '全部展开')) +
          action('settings', icon('controls') + tr('设置')), 'popup')
      }
    }
    const inSearchDemo = () => top().id === 'JobsOCSearcherDemoVC'
    const historyKey = () => inSearchDemo() ? 'demoHistory' : 'history'
    function setHistory(items) {
      histories[historyKey()] = items
      save(historyKey(), items)
    }
    function recordQuery() {
      const term = top().q?.trim()
      if (term) setHistory([term, ...histories[historyKey()].filter(item => item !== term)].slice(0,20))
    }
    function emptySearch(hasQuery) {
      const title = hasQuery ? (inSearchDemo() ? '没有匹配结果' : '没有匹配的 Demo') : '暂无搜索历史'
      const message = hasQuery ? '试试其他关键词，或清空后查看搜索历史。' :
        (inSearchDemo() ? '输入关键词开始搜索。' : '输入关键词，查找 Demo。')
      return action('reset-query', icon('search', 42) + '<b>' + tr(title) + '</b><small>' + tr(message) + '</small>' +
        (hasQuery ? '<span>' + tr('清空关键词') + '</span>' : ''), 'jp-empty')
    }
    function search() {
      const term = top().q?.trim() || ''
      if (!term) {
        const history = histories[historyKey()]
        const suggestions = inSearchDemo() ? card('搜索推荐', '<div class="jp-terms">' +
          searchTerms.map(([word]) => action('query:' + word, escape(word))).join('') + '</div>') : ''
        if (!history.length) return suggestions + emptySearch(false)
        return suggestions + '<div class="jp-cap jp-history">' + tr('搜索历史') + action('clear',tr('清空')) +
          '</div><div class="jp-card">' + history.map((query,index) =>
            '<div class="jp-entry">' + action('query:' + query, escape(query), 'jp-link') +
            action('delete-history:' + index, '×', 'jp-delete', named('删除') + ' title="' + escape(query) + '"') + '</div>'
          ).join('') + '</div>'
      }
      // 匹配和高亮用同一字面量，避免把用户输入或 HTML 实体当作模式。
      const text = inSearchDemo() ? term.normalize('NFD').replace(/\p{M}/gu,'') : term.normalize()
      if (!text) return emptySearch(true)
      const pattern = new RegExp(text.replace(/[.*+?^$(){}|[\]\\]/g, '\\$&'), 'giu')
      if (!inSearchDemo()) return mainRows(pattern) || emptySearch(true)
      const matches = searchTerms.filter(([word]) => word.search(pattern) !== -1)
      return matches.length ? '<div class="jp-card">' + matches.map(([word, detail]) =>
        action('term:' + word, '<span class="jp-copy"><b>' + resultText(word,pattern) + '</b><small>' +
          resultText(detail,pattern) + '</small></span>' + (top().selected === word ? '✓' : ''), 'jp-link')
      ).join('') + '</div>' : emptySearch(true)
    }
    function searchForm() {
      const placeholder = inSearchDemo() ? '请输入搜索关键词' : '输入关键词搜索 Demo'
      return '<div class="jp-search"><input type="search" autocomplete="off" enterkeyhint="search" ' + named(placeholder) +
        ' placeholder="' + tr(placeholder) + '" value="' + escape(top().q) + '">' +
        action(inSearchDemo() ? 'reset-query' : 'back', tr('取消')) + '</div><div class="jp-results">' + search() + '</div>'
    }
    function setQuery(value) {
      const input = find('.jp-search input')
      const changed = value.trim() !== (top().q || '').trim()
      input.value = top().q = value
      if (changed) {
        top().folded = new Set()
        top().selected = null
        page().scrollTop = 0
        find('.jp-results').innerHTML = search()
      }
    }
    function settingsView() {
      const toggle = (flag, name) => action('switch:' + flag, tr(name) + '<i></i>', 'jp-switch',
        'role="switch" aria-checked="' + !!settings[flag] + '"')
      return card('设置', action('mode', tr('主题切换') + '<b>' + tr(['跟随系统','白天','黑夜'][settings.mode]) + '</b>', 'jp-switch') +
        toggle('clock', flutter ? '悬浮时间按钮' : '悬浮时间') + toggle('follow', '侧滑菜单') +
        (flutter ? toggle('remember', '记住列表布局') : toggle('collapse','返回首页时收缩分组')))
    }
    function clockView() {
      const zones = ['Asia/Shanghai','Asia/Tokyo','Europe/London','Europe/Paris','America/New_York','Australia/Sydney']
      return action('format', settings.format12 ? '12 h' : '24 h', 'jp-main') +
        card('当前时间', '<strong class="jp-time" data-zone></strong>') +
        card('世界时钟', zones.map(zone => pair(escape(new Intl.DateTimeFormat(lang, {
          timeZone:zone, timeZoneName:'longGeneric'}).formatToParts().find(part => part.type === 'timeZoneName')?.value || zone) +
          '<small>' + zone + '</small>', '<b data-zone="' + zone + '"></b>')).join(''))
    }
    // 所有样本只保留在当前页面。离开后不再计时，也不触发真实设备和网络操作。
    function example(item) {
      const {id, title} = item
      const s = top().values ||= {}
      const children = routes.filter(row => row.parent === id)
      const match = expression => expression.test(id + ' ' + title)
      const btn = (name, label) => action('demo:' + name, tr(label), 'jp-main')
      const line = (name, value, type = 'text', attr = '') => '<input type="' + type +
        '" data-field="' + escape(name) + '" value="' + escape(s[name] ?? value) + '" ' + named(name) + ' ' + attr + '>'
      const range = (name, value, max = 100) => line(name, value, 'range', 'min="0" max="' + max + '"')
      const stepper = (name, initial, min, max) => {
        s[name] ??= initial
        return pair(tr(name), '<strong>' + s[name] + '</strong>' + action('step:-' + name, '−', 'jp-step', s[name] <= min ? 'disabled' : '') +
          action('step:+' + name, '＋', 'jp-step', s[name] >= max ? 'disabled' : ''))
      }
      const output = () => '<output aria-live="polite">' + escape(s.message) + '</output>'
      const segmented = (name, choices) => '<div class="jp-segments">' + choices.map((word, index) =>
        action('pick:' + name + ':' + index, tr(word), '', 'aria-pressed="' + (index === (s[name] || 0)) + '"')).join('') + '</div>'
      if (children.length) return section('',children)
      if (id === 'JobsScrollViewVC') {
        return '<div class="jp-drag-demo"><b>JobsScrollViewVC</b>' + note('拖拽绿色区域，上滑释放会吸附到最高点，下滑释放会回到底部初始位置。') +
          '<div>最高点</div>' + action('demo:snap', '按住绿色区域上下拖动<br>上滑吸顶，下滑回到底部', 'jp-snapping',
            'style="top:' + (s.raised ? 120 : 445) + 'px"') + '<div>最低点</div></div>'
      }
      if (id === 'JobsQRCodeDemoVC' || id === 'parity-barcode') {
        // 固定示例取自 JobsQRCodeDemoVC，点阵由 Core Image 的 QR / Code128 生成器导出。
        const content = ['https://jobs.dev/hello','https://www.google.com','JOBS-2025-10-18']
        const patterns = ["0000000000000000000000000000000/0111111100000000111110100101000/0100000100011011101001010100100/0101110101011001101011111101100/0101110101011010011111101010000/0101110101000100000001111111100/0100000100101100101111000110010/0111111100000100001111010100100/0000000001010111110101000110110/0101110101011001000111111111000/0100000000110111000101011010110/0100000111100000101100011010000/0111100001111111100111111110110/0100111101100010000110000011010/0000001010001011111110000110110/0001010101010110001100001000000/0100000011010000011011110110110/0101100100110000001110101001110/0010101000010010001011110010100/0001011100110101111001110100000/0011101001011100001000111110010/0001110101001010110110111001110/0000000001010100010011000000000/0111111101010101010101011111110/0100000101000011010101010000010/0101110100101010010011010111010/0101110100001101101010010111010/0101110101111000000111010111010/0100000101110001101110010000010/0111111101010110110101011111110/0000000000000000000000000000000","0000000000000000000000000000000/0111111100100001000111111000100/0100000100011100100001100110100/0101110101001110000101001001010/0101110101110001000110000111100/0101110100010100010001111111010/0100000100110000110101000100000/0111111101100100110111010101100/0000000001001010001011000110110/0011001101001001000101111111110/0001101010111010101010110111010/0100100100011110011101010111000/0000001000100101101001001001000/0101000111101010101101101110100/0010001010101110010011110110010/0010000100010110001011101110110/0001100010001011101010011011010/0000010110001110100111101001110/0000100011100000100011001000010/0110001101011001110000010010100/0101110001001111111000110111010/0001100111000011000010110100000/0000000001000100001110000000000/0111111101010101010101011111110/0100000100110100000011010000010/0101110101110000101010010111010/0101110100110001011111010111010/0101110100101111000101010111010/0100000100110011100111010000010/0111111100001100110101011111110/0000000000000000000000000000000","0000000000110100100001011011100010001110110100010110001101110100010011011100110011100101001110110011001110010110111001001001101110010011100110100111011001001101110010011100110111010011001001101000011000111010110000000000"]
        return patterns.map((value,i)=>{
          const rows = value.split('/')
          const path = rows.map((bits, y)=>[...bits.matchAll(/1+/g)].map(hit =>
            'M' + hit.index + ' ' + y + 'h' + hit[0].length + 'v1h-' + hit[0].length + 'z').join('')).join('')
          const matrix = '<svg class="jp-qr" width="100%" height="' + (i === 2 ? 85 : 180) + '" viewBox="0 0 ' + rows[0].length + ' ' +
            rows.length + '" preserveAspectRatio="' + (i === 2 ? 'none' : 'xMidYMid meet') + '" shape-rendering="crispEdges" aria-hidden="true"><path d="' +
            path + '" fill="black"/></svg>'
          return card(['二维码','带中心 Logo 的二维码','Code128 条形码'][i],action('select:' + content[i],
            matrix + (i === 1 ? '<b>J</b>' : '') + escape(content[i]), 'jp-qr-code'))
        }).join('')
      }
      if (id === 'JobsCNIDDemoVC' || id === 'parity-cnid') {
        return card('身份证校验 Demo', note('只使用虚构样本，请勿输入本人证件号。') +
          line('示例号码','','text','autocomplete="off" maxlength="18"') + btn('fillID','填入示例') + btn('checkID','校验') + output())
      }
      if (id === 'JobsOCMarkdownDocumentsDemoVC') {
        return card('Markdown', line('筛选','','text','placeholder="按标题或工程相对路径搜索"') +
          '<div class="jp-docs">' + item.documents.map(([path,heading]) =>
            '<details><summary>' + escape(path) + '</summary><strong>' + escape(heading) + '</strong></details>').join('') + '</div>') +
          note('工程文档目录节选 · 只展示已公开标题')
      }
      if (id === 'PicToStrStoreVC' || id === 'parity-image-store') {
        return card('图片 ⇄ 字符串', '<img src="Phone/icon.png" class="jp-brand" alt="Jobs">' +
          btn('encode','Base64') + btn('decode','还原') + '<pre class="jp-scroll-code">' + escape(s.encoded || '') + '</pre>' +
          (s.decoded ? '<img class="jp-brand" src="' + escape(s.decoded) + '" alt="Jobs">' : ''))
      }
      if (id === 'HotRefreshVC' || id === 'parity-patch') {
        return card('热更新演示', '<div class="jp-patch" data-patched="' + !!s.patch + '">' +
          (s.patch ? 'Runtime Patch 已生效' : 'iOS 热更新 Demo') + '</div>' + btn('patch','重新演示热更新') + btn('reset','重置')) +
          note('仅在网页切换两套界面，不加载外部补丁。')
      }
      if (id === 'AppIconSwitchingVC' || id === 'platform-icons') {
        return card(title,'<img class="jp-brand" style="filter:hue-rotate(' + (s.appearance || 0) * 112 +
          'deg)" src="Phone/icon.png" alt="Jobs">' + segmented('appearance',['默认图标','A','B'])) +
          note('网页图标配色预览 · 系统图标切换需真机')
      }
      if (id === 'DynamicViewTestVC' || id === 'JobsZFPlayerDemoListVC') {
        const gif = id === 'DynamicViewTestVC'
        const url = s.media && URL.createObjectURL(s.media)
        if (url) dispose = () => URL.revokeObjectURL(url)
        return card(title,(gif ? '' : segmented('video',['播放效果 1','播放效果 2'])) +
          '<label>' + (gif ? 'GIF' : 'MP4 / WebM') + '<input type="file" data-media accept="' + (gif ? 'image/gif' : 'video/mp4,video/webm') + '"></label>' +
          (url ? (gif ? '<img class="jp-media" alt="GIF" src="' + escape(url) + '">' :
            '<video controls playsinline muted class="jp-media" style="object-fit:' + (s.video ? 'cover' : 'contain') + '" src="' + escape(url) + '"></video>') : '')) +
          note('仅在本机预览所选文件，离开后释放。')
      }
      if (id === 'CXBVC') {
        return card(title,'<div class="jp-sizing" style="--scale:' + ((s['尺寸'] ?? 100) / 100) + '"><i></i><i></i></div>' + range('尺寸',100))
      }
      if (id === 'ProtocolKitVC' || id === 'parity-protocols') {
        return card('Objective-C 协议扩展','<p>登记默认实现 → 命中协议类 → 动态补 Method</p>' +
          '<details><summary>实现思路</summary><p>@defs(Protocol) 注册协议默认实现，按需解析实例和类方法。</p></details>' +
          '<details open><summary>典型写法</summary><pre>@protocol Forkable &lt;NSObject&gt;\n@optional\n- (void)fork;\n@end\n\n@defs(Forkable)\n- (void)fork {\n    JobsLog(@"default implementation");\n}\n@end</pre></details>') +
          note('与宿主一样展示协议示例，不执行动态注入。')
      }
      if (id === 'JobsBridgeDemoVC') {
        return '<iframe class="jp-local jp-bridge" src="./Phone/Bridge.html" title="Unity · Web · Flutter"></iframe>'
      }
      if (!flutter && (id === 'jobsRemoteKits' || id === 'JobsRemoteDemoVC')) {
        return '<iframe class="jp-local" src="./Phone/Remote.html" title="JobsRemoteKits" sandbox="allow-scripts"></iframe>'
      }
      if (id === 'pdfPreview' || id === 'JobsSwiftParityPDFDemoVC') {
        // PDF 由访客本人在本机选择，离开页面立即释放对象地址。
        const url = s.document && URL.createObjectURL(s.document)
        if (url) dispose = () => URL.revokeObjectURL(url)
        return '<label>PDF<input type="file" data-pdf accept="application/pdf"></label>' +
          (url ? '<iframe class="jp-local" title="PDF" src="' + escape(url) + '"></iframe>' :
            note('文件只在本机预览 · 使用浏览器内置 PDF 阅读器'))
      }
      if (id === 'rustOCR' || id === 'JobsRustOCRDemoVC' || id === 'rust-ocr') {
        return card('Rust OCR',segmented('sample',['中文','English','123']) +
          '<div class="jp-ocr">' + ['离线文字识别','Jobs OCR 2026<br>Offline text recognition','2026-11-17'][s.sample || 0] +
          '</div>' + btn('ocr','样本结果') + btn('reset','重置')) +
          card('识别结果',output()) + note('固定测试样本，仅回放已知文本。网页不执行 Rust 推理。')
      }
      if (id === 'debugPanel' || id === 'JobsDebugPanelDemoVC' || id === 'parity-debug') {
        return card('当前网络环境',segmented('env',['DEV','TEST','PROD']) + btn('request','重新请求当前环境') +
          '<pre>' + escape(s.message || '本地演示数据') + '</pre>') + note('本地样本 · 不发起真实请求')
      }
      if (match(/task-dependencies|TaskCenter/i) || id === 'YTKNetworkStudyVC') {
        const chain = id !== 'YTKNetworkStudyVC'
        tick = time => {
          if (!s.run) return
          const step = Math.max(0,Math.floor((time - s.run) / 650))
          for (const [i,cell] of list('[data-task]').entries()) cell.textContent = i < step || (s.parallel && step) ? '✓' : i === step ? '…' : '○'
          if (step >= 3) s.run = 0
        }
        return card(title,['A','B','C'].map((name,i)=>pair(i === 2 && chain ? '汇总任务' : 'Task ' + name, '<b data-task>○</b>')).join('') +
          btn('chain',chain ? '执行依赖任务链' : '链式请求') + (chain ? '' : btn('parallel','并发请求')) + btn('reset','重置')) +
          note('A → B → ' + (chain ? '汇总任务' : 'C · 本地样本'))
      }
      if (id === 'JobsOCSceneDelegateDemoVC' || id === 'platform-scenes') {
        s.scenes ||= [0,0]
        return card('Scene',segmented('scene',s.scenes.map((v,i)=>'#' + (i + 1))) + '<div class="jp-digits">' +
          s.scenes[s.scene || 0] + '</div>' + btn('sceneCount','＋') + btn('sceneAdd','新建') + btn('sceneClose','关闭'))
      }
      if (id === 'JobsBluetoothDemoVC' || id === 'platform-bluetooth') {
        return card('BLE · Mock', btn('scan','扫描') + btn('reset','停止') +
          (s.scanned ? ['A','B','C'].map((name,i)=>action('ble:' + name,'Mock ' + name + ' · −' + (42 + i*11) + ' dBm', 'jp-link')).join('') : '') +
          (s.device ? btn('bleNotify','Notify · ' + s.device) + output() : '')) + note('模拟设备 · 未访问系统蓝牙')
      }
      if (id === 'JobsScreenshotTipsDemoVC' || id === 'JobsScreenshotProtectionDemoVC') {
        return card('Tips', '<div class="jp-ocr">' + (s.hide ? '•••• ••••' : 'Jobs 2026') + '</div>' +
          btn('hide',s.hide ? '临时关闭保护' : '隐藏示例区域') + btn('previewShot','预览画面') + output()) +
          note('效果对比 · 不阻止浏览器或系统截屏')
      }
      if (id === 'JobsLinkageMenuViewDemoVC' || id === 'legacy-linked-tabs') {
        const tabs = ['A','B','C','D']
        return '<div class="jp-linked"><div>' + tabs.map((name,i)=>action('pick:linked:' + i,name,'jp-link')).join('') +
          '</div><div>' + Array.from({length:18},(_,i) => pair(tabs[s.linked || 0] + ' · ' + (i+1),icon('star'))).join('') + '</div></div>'
      }
      if (match(/Keyboard|键盘/i)) {
        return card(title,Array.from({length:12},(_,i) => line('Field ' + (i+1),'','text','placeholder="Field ' + (i+1) + '"')).join(''))
      }
      if (id === 'JobsPostVC' || id === 'CtrlClipboardCueVC') {
        return card(title,line('正文','Hello Jobs') + btn('copyLocal',id === 'JobsPostVC' ? '保存':'复制') +
          btn('pasteLocal',id === 'JobsPostVC' ? '恢复':'粘贴') + output()) +
          note('仅此示例内有效 · 不读取系统剪贴板')
      }
      if (id === 'WidgetVC' || id === 'platform-widget') {
        return card(title, segmented('widget',['小号','中号','大号']) +
          '<div class="jp-widget jp-w' + (s.widget || 0) + '"><span>Jobs</span><b>' + (s.count || 0) +
          ' / 12</b><progress value="' + (s.count || 0) + '" max="12"></progress></div>' + btn('progress','＋') + btn('reset','重置'))
      }
      if (id === 'LandscapeSwitchVC' || id === 'legacy-orientation') {
        return card(title,segmented('orientation',['竖屏','横屏']) + '<div class="jp-orientation" style="aspect-ratio:' +
          (s.orientation ? '2/1' : '1/2') + '">Jobs</div>') + note('仅改变示例布局')
      }
      if (id === 'JobsAsyncUIKitDemoVC') {
        return card(title,action('open:JobsOCNumberStepperDemoVC','控件全配置','jp-link') +
          action('open:JobsSwiftParityMomentsPreviewDemoVC','朋友圈','jp-link'))
      }
      if (id === 'LocalNotificationsVC') {
        return card(title,btn('notify','出推送通知') + output()) + note('页内通知 · 不注册系统推送')
      }
      if (id === 'CompressStrVC' || id === 'parity-compression') {
        return card('字符串压缩',line('原始字符串','这是一个需要压缩的字符串') + btn('compress','开始压缩') +
          btn('decompress','开始解压') + output()) + note('Web · gzip / Base64')
      }
      if (id === 'RandomTestVC' || id === 'parity-random') {
        return card(title,'<div class="jp-digits">' + (s.random ?? '—') + '</div>' + btn('randomNumber','刷新'))
      }
      if (id === 'JobsWalletVC') {
        const cards = s.cards ||= []
        return card('卡片展开动效',segmented('wallet',['单选展开','独立展开']) +
          ['A','B','C','D'].map((label,i)=>action('wallet:' + i, label,'jp-wallet','style="--h:' + (172+45*i) +
            ';--size:' + (cards.includes(i) ? 130:52) + 'px"')).join('') + btn('reset','收起'))
      }
      if (id === 'TransparentRegionVC' || id === 'TestIrregularViewTestVC' || id === 'ui-parity-11') {
        return card(title, '<div class="jp-cut">' + action('demo:count',String(s.count || 0),'jp-shape') + '</div>' +
          range('圆角',18,50))
      }
      if (id === 'JobsSphereDemoVC' || id === 'extra-sphere') {
        return card(title,'<div class="jp-globe">' + ['Jobs','Demo','iOS','UI','Flutter','Web','3D','Swift','OC','API','UIKit','View'].map((name,i)=>
          action('select:' + name,name,'jp-tag','style="--angle:' + (i * 30) + 'deg;--height:' + ((i%5) * 34 + 54) + 'px"')).join('') + '</div>' +
          range('角度',s['角度'] || 0,360) + output())
      }
      if (id === 'MasonryVC') {
        return card(title,segmented('layout',['位置移动','尺寸变化','对齐切换']) +
          '<div class="jp-motion" style="--p:' + (s['进度'] || 0) + '"><b style="' +
          (s.layout === 1 ? 'transform:scale(calc(1 + var(--p)*.01));margin:auto' :
            s.layout === 2 ? 'transform:translateY(calc(var(--p)*1.4px - 70px));margin:auto' :
            'transform:translateX(calc(var(--p)*1.6px))') + '">Jobs</b></div>' + range('进度',0))
      }
      if (id === 'JobsMosaicDemoListVC') {
        return card(title,'<canvas class="jp-pixel" width="290" height="290"></canvas>' +
          range('像素',40) + btn('reset','重置'))
      }
      if (id === 'JobsSwiftParitySnowflakeDemoVC' || id === 'snowflake') {
        return card('Snowflake ID',stepper('数据中心 ID',1,0,31) + stepper('机器 ID',1,0,31) +
          btn('snow','生成 Snowflake ID') + output()) + note('本地示例 · 不保证跨设备唯一')
      }
      if (id === 'JobsMicroPWADemoVC' || id === 'parity-pwa') {
        return card('PWA',pair('Service Worker', navigator.serviceWorker?.controller ? 'Active':'—') +
          pair('Cache API', 'caches' in window ? '✓':'—') + btn('pwa','刷新') + output())
      }
      if (id === 'JobsMicroPlatformDemoVC' || id === 'parity-mpaas') {
        const modules = routes.filter(r => /Bridge|白名单|沙箱|多开|PWA/.test(r.title))
        return card('mPaaS · manifest',modules.map(entry=>row(entry)).join(''))
      }
      if (id === 'JobsOCNumberStepperDemoVC') {
        return note('减号 + 整数输入框 + 加号。到达已设置的边界时，对应按钮会自动禁用。') +
          [['不设置边界',0,null,null],['仅设置下限',4,4,null],['仅设置上限',8,null,8],['同时设置上下限',6,4,8]]
            .map(([name,initial,min,max]) => {
              const number = s[name] ??= initial
              return card(name, '<small>minimumValue = ' + (min ?? 'nil') + '，maximumValue = ' + (max ?? 'nil') + '</small>' +
                '<div class="jp-pair">' + action('step:-' + name,'−','jp-step',min !== null && number <= min ? 'disabled' : '') +
                line(name,number,'number','data-number step="1" min="' + (min ?? '') + '" max="' + (max ?? '') + '"') +
                action('step:+' + name,'＋','jp-step',max !== null && number >= max ? 'disabled' : '') + '</div>' +
                '<small>当前值 · ' + number + '</small>')
            }).join('')
      }
      if (id === 'JobsSysProgressDemoVC') {
        const duration = [3,6,10][s.duration || 0]
        tick = now => {
          const remaining = s.end ? Math.max(0,(s.end - now)/1000) : duration
          const n = Math.round((s.reverse ? remaining / duration : 1 - remaining / duration) * 100)
          find('progress').value = n
          find('output').textContent = !s.end ? '选择时长后开始系统进度条倒计时' :
            remaining > 0 ? '剩余 ' + remaining.toFixed(1) + ' 秒 / 进度 ' + n + '%' : '倒计时完成'
          const running = !!s.end && remaining > 0
          for (const control of list('.jp-segments button,[data-act="demo:system"]')) control.disabled = running
          find('[data-act="demo:system"]').textContent = running ? '运行中' : t('开始')
        }
        return card('系统进度条',output() + '<progress class="jp-system" max="100"></progress>' +
          segmented('duration',['3s','6s','10s']) + btn('direction',s.reverse ? '倒向':'正向') + btn('system','开始') + btn('reset','重置')) +
          note('UIProgressView · JobsOCTimer')
      }
      if (id === 'JobsProgressDemoVC') {
        const n = Number(s['自定义进度'] ?? 35)
        tick = now => {
          if (!s.autoplay) return
          const input = find('input[type=range]')
          input.value = Math.min(100,n + Math.floor((now - s.autoplay) / 90))
          input.dispatchEvent(new Event('input',{bubbles:true}))
          if (input.value === '100') { s.autoplay = 0; rerender() }
        }
        return card('进度值 + 前进方向','<progress dir="' + (s.reverse ? 'rtl' : 'ltr') + '" max="100" value="' + n + '"></progress>' +
          range('自定义进度',n) + line('百分比',n,'number','min="0" max="100"') +
          btn('direction', s.reverse ? '倒向' : '正向') + btn('autoProgress',s.autoplay ? '停止自动' : '自动进度') + btn('reset','重置'))
      }
      if (id === 'JobsSwiftParityDashboardDemoVC' || id === 'ui-parity-6') {
        const n = s['完成度'] ?? 68
        return card('仪表盘','<div class="jp-dial jp-meter" style="--amount:' + n + '%"><b>' + n + '%</b></div>' +
          btn('random','刷新仪表盘数据'))
      }
      if (id === 'JobsMicroAppDemoVC') {
        return card('微应用 / Native-JS Bridge',btn('host','getHostInfo') + btn('forbid','forbidden') +
          line('draft',s.draft || '你好') + btn('draft','保存草稿') + btn('invalid','错误草稿参数') + btn('reset','重新加载业务包')) +
          card('Native → JS','<pre>' + escape(s.message || '{ "command": "getHostInfo" }') + '</pre>')
      }
      if (id === 'parity-micro-bridge') {
        return card('JavaScript → Native',segmented('api',['echo','storage.get','storage.set']) +
          line('key','draft') + line('payload','Hello Jobs') + btn('invoke','Bridge · invoke')) +
          card('Native → JavaScript','<pre>' + escape(s.message || '{ "method": "echo" }') + '</pre>')
      }
      if (id === 'JobsOCGraphicCaptchaDemoVC') {
        const alphabet = ['ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz','0123456789','验证码汉字图形输入','驗證碼漢字圖形輸入'][s.alphabet || 0]
        s.challenge ||= Array.from({length:s['长度'] || 4},()=>alphabet[Math.floor(Math.random()*alphabet.length)]).join('')
        return card('图形验证码',segmented('alphabet',['ABC','abc','123','简体','繁體']) + stepper('长度',4,1,9) +
          '<div class="jp-challenge">' + s.challenge + '</div>' + line('输入图形验证码','','text','autocomplete="off"') +
          btn('refresh','刷新') + btn('verify','校验') + output())
      }
      if (id === 'JobsSettingGestureVC' || id === 'parallel-pattern-unlock') {
        return card('手势解锁',segmented('gesture',['设置/重置','解锁']) +
          note('仅使用演示手势 · 离开页面即清除') +
          '<div class="jp-pattern">' + Array.from({length:9},(_,i)=>action('dot:' + i,'', '', 'aria-label="' + (i+1) + '" aria-pressed="' + !!s.dots?.includes(i) + '"')).join('') + '</div>' +
          btn('confirmPattern','确定') + btn('reset','清除/重来') + output())
      }
      if (id === 'JobsTimerDemoListVC') {
        return card('Timer', [['正计时','JobsTimer 正计时控制：每一秒 tick 都显示 toast'],['倒计时按钮','UIButton+JobsTimer：验证码按钮自己进入倒计时'],
          ['CoreText UILabel 文字滚动','连续跑马灯、左右往返、富文本与动态切换文案']].map(([label,detail],index) =>
          action('timerList:' + index,'<span>' + label + '<small>' + detail + '</small></span>' + icon('next'),'jp-link')).join(''))
      }
      if (/mobile.?db/i.test(id)) {
        const account = s.account ? 'B' : 'A'
        const db = s['db' + account] ||= {rows:0, pending:0}
        return card('JobsMobileDB · ' + account, segmented('account',['A','B']) +
          pair('Records','<b>' + db.rows + '</b>') + pair('Pending','<b>' + db.pending + '</b>') +
          btn('dbSeed','填充 1000 条消息') + btn('dbSend','发送') + btn('dbReopen','重新打开') + btn('dbAck','ACK') +
          btn('dbRollback','回滚') + btn('dbReset','重置') + output()) + note('浏览器内存样本 · 不运行设备基准测试')
      }
      if (id === 'JobsSwiftParityThrottleDebounceDemoVC' || match(/防抖|节流/i)) {
        tick = time => {
          if (s.deadline && time >= s.deadline) {
            s.calls = (s.calls || 0) + 1
            s.deadline = 0
            rerender()
          }
        }
        return card(title,segmented('strategy',['节流','防抖']) + pair('Tap',String(s.taps || 0)) + pair('Callback',String(s.calls || 0)) +
          btn('tap','连续点击') + btn('reset','重置'))
      }
      if (id === 'JobsSideDrawerDemoVC' || match(/侧滑菜单|侧栏|Drawer/i)) {
        return card(title,segmented('drawerSide',['左','右']) + segmented('drawerMode',['跟随','固定']) + btn('drawerDemo','打开菜单'))
      }
      if (match(/Calendar|日历|日期选择/i)) {
        return card(title, line('日期',new Date().toISOString().slice(0,10),'date') + btn('date','确定') + output())
      }
      if (id === 'JobsOCSearcherDemoVC') {
        return searchForm()
      }
      if (id === 'LotteryVC' || match(/转盘|抽奖/i)) {
        return card(title,'<div class="jp-wheel" style="--angle:' + (s.angle || 0) + 'deg">' +
          Array.from({length:8},(_,i)=>'<b style="--i:' + i + '">' + (i + 1) + '</b>').join('') +
          '</div>' + btn('wheel','开始') + output())
      }
      if (id === 'JobsOCSkeletonViewDemoVC' || match(/骨架|skeleton/i)) {
        return card(title,segmented('skeleton',['Skeleton','Shimmer','Pulse']) +
          Array.from({length:5},(_,i)=>s.loaded ? pair('Jobs ' + (i + 1),icon('star')) :
            '<div class="jp-skeleton jp-s' + (s.skeleton || 0) + '"></div>').join('') + btn('loaded',s.loaded ? '重置' : '加载'))
      }
      if (id === 'JobsSwiftParityControlEventsDemoVC' || id === 'CustomBtnVC' || match(/点击事件|按钮点击|点击计数/)) {
        return card(title,btn('count','Tap · ' + (s.count || 0)) + btn('reset','重置') + '<pre>UIControl.Event.touchUpInside</pre>')
      }
      if (id === 'JobsOCRefresherDemoVC' || id === 'JobsDouyinRefreshDemoVC' || match(/刷新|加载更多/)) {
        return card(title,btn('refreshRows','刷新') + Array.from({length:s.items || 5},(_,i) =>
          pair('Item ' + ((s.page || 0)*5 + i + 1),icon('next'))).join('') + btn('moreRows','加载更多'))
      }
      if (id === 'JobsOCExcelDemoVC' || id === 'ExcelVC' || match(/Excel|表格冻结/i)) {
        return card(title,segmented('freeze',['无冻结','冻结首列','冻结首行']) +
          '<div class="jp-table jp-f' + (s.freeze || 0) + '">' + Array.from({length:21}, (_,r) =>
            '<div>' + Array.from({length:10},(_,c) => '<span>' + (c ? String.fromCharCode(c + 64) : '') + (r || '') + '</span>').join('') +
            '</div>').join('') + '</div>')
      }
      if (id === 'externalURL' || id === 'asyncLinkShare' || id === 'JobsSwiftParityOpenDemoVC') {
        return card(title,line('URL','https://developer.apple.com/','url') + btn('url','URL') + output() +
          (s.url ? '<a href="' + escape(s.url) + '" target="_blank" rel="noopener noreferrer">' + escape(s.url) + ' ↗</a>' : ''))
      }
      if (id === 'appJump' || id === 'JobsOCAppSwitchDemoVC' || id === 'inter-app-launch') {
        return card(title,['OC','Swift','SwiftUI','Flutter'].filter(name=>name !== platform).map(name =>
          action('select:' + name, 'Jobs' + name + 'BaseConfigDemo' + icon('next'),'jp-link')).join('')) +
          note('仅演示选择目标，设备跳转需运行原生工程')
      }
      if (id === 'textImage') return card('Text', '<strong>系统文本</strong><p>SwiftUI 的 Text 可以组合字体、颜色、行距、对齐方式和动态类型。</p>' +
        '<strong class="jp-gradient">渐变文字</strong>') + card('Label', pair('Label = SF Symbol + Text', icon('code')) +
        pair('多色图标','<span class="jp-big">♥</span>') + pair('层级图标',icon('grid',35))) +
        card('Image', '<img class="jp-brand" src="Phone/icon.png" alt="SwiftUI">')
      if (id === 'buttonMenu') return card('Button 样式',btn('count','普通按钮 · ' + (s.count || 0)) + btn('count','胶囊按钮') +
        btn('reset','重置')) + card('Menu',segmented('menu',['收藏','稍后看','已归档'])) +
        card('ControlGroup',segmented('play',['停止','播放','暂停']) + pair('播放状态', ['停止','播放','暂停'][s.play || 0]))
      if (id === 'inputFields') return card('单行输入', line('用户名','Jobs')) + card('SecureField',
        line('密码','','password','autocomplete="new-password" placeholder="仅使用示例值"')) +
        card('TextEditor','<textarea data-field="笔记" aria-label="TextEditor">' + escape(s['笔记'] ?? '这里可以输入多行文本。') + '</textarea>')
      if (id === 'controlValues' || match(/Stepper|步进器|数量加减|Slider|滑块控件/i)) return card('开关',
        action('demo:toggle','启用功能<i></i>', 'jp-switch','role="switch" aria-checked="' + !s.off + '"')) +
        card('滑杆',range('音量',55) + pair('当前音量','<b data-output="音量">' + (s['音量'] ?? 55) + '%</b>')) +
        card('步进器',stepper('数量',3,1,20))
      if (id === 'pickers' || match(/选择器|DatePicker|PickerView/)) {
        return card('Picker',segmented('mode',['预览','编辑','导出']) + '<div class="jp-picker">' +
          ['苹果','橙子','香蕉','葡萄'].map((fruit,i)=>action('pick:fruit:' + i, tr(fruit), '', 'aria-pressed="' + (i === (s.fruit || 0)) + '"')).join('') +
          '</div>') + card('DatePicker',line('日期时间',new Date().toISOString().slice(0,10),'date')) +
          card('ColorPicker',pair('主题色',line('颜色','#1176f0','color')))
      }
      if (match(/progress|进度|仪表盘|gauge/i)) {
        const n = Number(s['完成度'] ?? 42)
        return card('ProgressView',pair('下载进度','<b data-output="完成度">' + n + '%</b>') +
          '<progress max="100" value="' + n + '"></progress>') + card('Gauge',
          '<div class="jp-dial" style="--amount:' + n + '%"><b data-output="完成度">' + n + '%</b></div>' +
          note('拖动圆环调整完成度') + range('完成度',n))
      }
      if (id === 'countdown-button' || match(/倒计时|Countdown/i)) {
        const remaining = () => Math.max(s['结束秒数'],Math.ceil((s.end - Date.now()) / 1000))
        tick = () => {
          const node = find('[data-act="demo:sendCode"]')
          if (!node || !s.end) return
          node.disabled = remaining() > s['结束秒数']
          node.textContent = node.disabled ? (s['前缀'] ?? '倒计时') + ' ' + remaining() + ' ' +
             (s['后缀'] ?? '秒后再次发送验证码') : '获取验证码'
        }
        return card('倒计时',line('前缀','倒计时') + line('后缀','秒后再次发送验证码') +
          stepper('起始秒数',7,0,3600) + stepper('结束秒数',0,0,3600)) + btn('sendCode','获取验证码') + output()
      }
      if (match(/timer|计时|秒表|clock/i)) {
        const elapsed = () => (s.elapsed || 0) + (s.start ? Date.now() - s.start : 0)
        tick = () => {
          const node = find('.jp-digits')
          if (node) node.textContent = [3600,60,1].map((d,i) => String(Math.floor(elapsed() / 1000 / d) % (i ? 60 : 100)).padStart(2,'0')).join(':')
        }
        return card('正计时已用时','<div class="jp-digits">00:00:00</div>' + btn('timer',s.start ? '暂停' : '开始') +
          btn('reset','重置')) + (id === 'JobsTimerDemoListVC' ? btn('countdown','倒计时按钮') : '')
      }
      if (id === 'jobsMobileDB' || match(/JobsMobileDB|jobs-mobile-db|SQLite|FMDB|Realm|Core ?Data|WCDB|ObjectBox|数据库/i)) {
        const db = /mobile.?db/i.test(id)
        const rows = s.records ||= []
        return card(db ? 'JobsMobileDB · Outbox' : title,
          line('内容','','text','placeholder="' + (db ? 'Message' : 'Name') + '" maxlength="80"') +
          (db ? '' : line('年龄',18,'number','min="0" max="150"')) + btn('insert',db ? 'Send' : '添加') +
          btn('seed','点我填充示例数据') + output()) +
          card('Records · ' + rows.length, rows.map((record,i) => pair(escape(record.name) + '<small>' + escape(record.status) + '</small>',
            action('record:' + i, db ? 'ACK' : tr('修改')) + action('remove:' + i,tr('删除')))).join('') || note('∅'))
      }
      if (match(/handwriting|手写板|手势解锁|SettingGesture|签名|涂鸦/i)) {
        return card(title, '<canvas class="jp-pad" width="648" height="648" aria-label="' + tr(title) + '"></canvas>' +
          btn('reset','清空手写板') + btn('undo','撤销') + btn('savePad','保存'))
      }
      if (match(/滑动解锁|slide(?:to|.)?unlock/i)) return card(title,
        '<div class="jp-lock">' + (s['解锁'] >= 98 ? '✓' : '⚿') + '</div>' +
        range('解锁', s['解锁'] || 0) + btn('reset','重置'))
      if (match(/长按点赞|礼物双槽|点赞|红包雨|连击|点赞按钮|礼物/i)) {
        const gift = /礼物/.test(title)
        return '<div class="jp-celebrate"><strong>' + (gift ? '✦' : '♥') + '</strong><b>× ' + (s.count || 0) +
          '</b></div>' + btn('count', gift ? '送礼物' : '点赞') + btn('reset','重置')
      }
      if (match(/多账户|多开|沙箱|sandbox|隔离/i)) {
        const user = s.user ? 'B' : 'A'
        return card('Session',segmented('user',['A','B']) + line('value' + user,'Hello ' + user) +
          btn('store','保存')) + card('Namespace · ' + user,escape(s['saved' + user] || '∅'))
      }
      if (match(/Socket|聊天|留言|消息|JobsIM|评论|ack|发送弹幕/i) && !match(/Playback|语音/i)) {
        return card(title, '<div class="jp-chat">' + (s.chats || ['Hello Jobs']).map((line,i) =>
          action('removeChat:' + i,escape(line))).join('') + '</div>' +
          line('消息','','text','autocomplete="off" placeholder="Message"') + btn('send','发送'))
      }
      if (id === 'alertDialog' || id === 'presentation' || match(/弹窗|toast|alert|动作确认|弹框/i)) {
        const pop = id === 'presentation'
        return card(title, pop ? ['Sheet','Popover','FullScreenCover'].map(style => btn('show-' + style, '显示 ' + style)).join('')
          : btn('show-Alert','显示普通 Alert') + btn('show-ConfirmationDialog','显示操作确认')) + output()
      }
      if (match(/计数|状态管理|provider|riverpod|bloc|GetX|数字滚动|数字跳动|NumberLabel/i)) {
        return card(title, '<div class="jp-digits">' + (s.count || 0) + '</div>' + btn('count','＋') + btn('subtract','−') + btn('reset','重置'))
      }
      if (match(/布局|layout|grid|九宫格|GridView|朋友圈|moments|头像|相册/i)) {
        const n = s.size || 3
        return card(title, '<div class="jp-art" style="--cols:' + n + '">' +
          Array.from({length:s.tiles ?? 9},(_,i)=>action('image:' + i, '<span>' + (i + 1) + '</span>','',
            'style="--h:' + ((i * 39 + 187) % 360) + '"')).join('') + '</div>' +
          btn('cols',n === 3 ? '2 × 2' : '3 × 3') + btn('addTile','添加') + btn('lessTile','删除'))
      }
      if (match(/tabPage|tabbar|分页|轮播|carousel|跑马灯|卡片|分段|category|segment|PageView|Tab页/i)) {
        const index = s.slide || 0
        return card(title, '<div class="jp-slide" style="--h:' + (index * 85 + 175) + '">' + icon(['clock','star','grid','gauge'][index],85) +
          '<strong>0' + (index + 1) + '</strong></div>' + segmented('slide',['1','2','3','4']) + btn('next','›'))
      }
      if (match(/animation|动效|动画|过渡|rotation|旋转|翻页|spinner|转盘|transition|平移|缩放/i)) {
        return card(title, '<div class="jp-motion" style="--p:' + (s['进度'] ?? 20) + '"><b>Jobs</b></div>' +
          range('进度',20) + btn('move','Animation') + btn('reset','重置'))
      }
      if (match(/联系人|Contact|CountryCode/i)) {
        const entries = ['Alice','Bella','Charlie','Daniel','Eva','Frank','Grace','Han','Ian','Jobs','Kate','Leo','Mia','Nora','Olivia','Peter','Quinn','Rose','Sam','Tina','Uma','Violet','Will','Xavier','Yuki','Zoe']
        return '<div class="jp-alphabet">' + entries.map(name => action('index:' + name, name[0])).join('') + '</div>' +
          entries.map(name => card(name[0],action('select:' + name,name,'jp-link'))).join('')
      }
      if (match(/appDoor|登录|注册|用户|个人资料|Profile|表单|form/i)) {
        return card(title, segmented('account',['登录','注册','忘记密码']) + line('用户名','Jobs') +
          line('密码','','password','autocomplete="new-password" placeholder="仅使用示例值"') + btn('validate','确定')) + output()
      }
      if (match(/audio|voice|语音|播放|录音/i)) {
        tick = () => {
          if (!s.playing) return
          const slider = find('input')
          slider.value = s['位置'] = Math.min(60, (s['位置'] || 0) + (s.speed + 1 || 1) * .5)
          if (s['位置'] === 60) { s.playing = false; render() }
        }
        return card(title, '<div class="jp-wave">' + Array.from({length:38}, (_,i)=>'<i style="height:' + (17 + 53 * Math.abs(Math.sin(i * .47))) + 'px"></i>').join('') +
          '</div>' + range('位置',0,60) + segmented('speed',['1×','2×','3×']) + btn('play',s.playing ? '暂停' : '播放') + btn('reset','重置')) + note('波形与进度演示 · 无音频')
      }
      if (match(/disclosure|展开|折叠|树形|菜单|下拉|dropdown|listform|cell|表格|listview|列表/i)) {
        return card(title, ['A','B','C','D','E'].map((label,i) =>
          '<details><summary>' + label + '　' + tr(title) + '</summary>' +
          [1,2,3].map(n=>action('select:' + label + n,label + ' · ' + n,'jp-link')).join('') + '</details>').join('')) + output()
      }
      if (match(/导航|Navigation|Push|转场|页面切换|转向/i)) {
        return card(title, segmented('direction',['上','下','左','右']) + range('进度',65) + btn('push','Push →') + btn('back','← Pop'))
      }
      if (match(/traitChange|主题|暗黑|风格|明暗|字体|字号|文字|Text|Label|文本/i)) {
        return card(title,line('文本','Jobs ' + platform) + range('字号',28,50) +
          '<p class="jp-sample" style="font-size:' + Math.max(12, s['字号'] || 28) + 'px">' + escape(s['文本'] ?? 'Jobs ' + platform) + '</p>' + btn('appearance','主题切换'))
      }
      item.limited = true
      // 专属硬件与未映射的原生页面保留真实入口和同组导航，不伪造执行结果。
      const related = routes.filter(row => row.group === item.group && row.id !== id && !row.parent).slice(0,5)
      return card(title, '<div class="jp-source">' + symbol(id) + '<strong>' + tr(item.subtitle || item.section || item.group) +
        '</strong><code>' + escape(item.source) + '</code></div>') +
        note(lang.startsWith('zh') ? '此项需在原工程运行。网页仅提供目录和源码位置。' : 'Open this demo in the app. The web preview shows its source path and directory.') +
        (related.length ? card(item.group,related.map(r => row(r)).join('')) : '')
    }
    function checkDigit(number) {
      const weights = [7,9,10,5,8,4,2,1,6,3,7,9,10,5,8,4,2]
      return '10X98765432'[weights.reduce((sum,w,i) => sum + w * Number(number[i]),0) % 11]
    }
    function runDemo(command, value) {
      const s = top().values
      const data = byId.get(top().id) || (top().child && {id:top().child})
      if (!s || !data) return
      if (command === 'timerList') return go('timerChild',{name:['正计时','倒计时按钮','CoreText UILabel 文字滚动'][value],child:['timer','countdown-button','marquee'][value]})
      if (command === 'dot') {
        patternPoint(value)
        return
      }
      if (command === 'ble') { s.device = value; s.message = 'Mock ' + value; rerender(); return }
      if (command === 'wallet') {
        const n = Number(value)
        s.cards = s.cards.includes(n) ? s.cards.filter(i => i !== n) : s.wallet ? [...s.cards,n] : [n]
        rerender()
        return
      }
      if (command === 'step') {
        const name = value.slice(1)
        s[name] += value[0] === '+' ? 1 : -1
        if (name === '长度') delete s.challenge
      } else if (command === 'pick') {
        const [name,index] = value.split(':')
        s[name] = Number(index)
        if (name === 'sample' || name === 'env') s.message = ''
        if (name === 'wallet') s.cards = []
        if (name === 'alphabet') delete s.challenge
        if (name === 'duration') s.end = 0
      } else if (command === 'remove') s.records.splice(Number(value), 1)
      else if (command === 'removeChat') s.chats?.splice(Number(value), 1)
      else if (command === 'record') {
        const record = s.records[value]
        if (/mobile.?db/i.test(data.id)) record.status = 'ACK'
        else {
          s['内容'] = record.name
          s['年龄'] = record.status
          s.edit = Number(value)
        }
      } else if (command === 'image') {
        return dialog('<div class="jp-slide" style="--h:' + ((value * 39 + 187) % 360) + '"><strong>' + (Number(value) + 1) + '</strong></div>')
      } else if (command === 'select') {
        s.message = value
        return dialog(escape(value))
      } else if (command === 'index') {
        page().scrollTop = list('.jp-cap').find(e => e.textContent === value[0])?.offsetTop || 0
        return
      } else if (command === 'demo') {
        switch (value) {
          case 'snap': s.raised = !s.raised; break
          case 'fillID': s['示例号码'] = '11010119000101001' + checkDigit('11010119000101001'); s.message = '已填入示例号码'; break
          case 'checkID': {
            let code = (s['示例号码'] || '').trim().toUpperCase()
            if (/^\d{15}$/.test(code)) {
              code = code.slice(0,6) + '19' + code.slice(6)
              code += checkDigit(code)
            }
            const day = code.slice(6,10) + '-' + code.slice(10,12) + '-' + code.slice(12,14)
            const date = new Date(day)
            const valid = /^\d{17}[0-9X]$/.test(code) && !isNaN(date) && date <= new Date() && date.toISOString().startsWith(day) &&
              checkDigit(code.slice(0,17)) === code.at(-1) && code.slice(14,17) !== '000' && !code.startsWith('00')
            s.message = valid ? '日期与校验位通过' : '校验失败'
            break
          }
          case 'patch': s.patch = true; break
          case 'encode': {
            s.encoded = data.iconBase64
            s.decoded = ''
            break
          }
          case 'decode':
            if (s.encoded) s.decoded = 'data:image/png;base64,' + s.encoded
            break
          case 'ocr': s.message = ['离线文字识别','Jobs OCR 2026 · Offline text recognition','2026-11-17'][s.sample || 0]; break
          case 'request': s.message = JSON.stringify({env:['DEV','TEST','PROD'][s.env || 0],type:'local'},null,2); break
          case 'chain': case 'parallel': s.run = Date.now(); s.parallel = value === 'parallel'; break
          case 'sceneAdd': if (s.scenes.length < 6) s.scene = s.scenes.push(0) - 1; break
          case 'sceneClose': if (s.scenes.length > 1) s.scenes.splice(s.scene || 0,1); s.scene = 0; break
          case 'sceneCount': s.scenes[s.scene || 0]++; break
          case 'scan': s.scanned = true; break
          case 'bleNotify': s.message = 'Mock ' + s.device + ' · ' + new Date().toLocaleTimeString(); break
          case 'hide': s.hide = !s.hide; break
          case 'previewShot': return dialog(s.hide ? '•••• ••••' : 'Jobs 2026')
          case 'copyLocal': s.saved = s['正文'] ?? 'Hello Jobs'; s.message = '✓'; break
          case 'pasteLocal': s['正文'] = s.saved || ''; break
          case 'progress': s.count = ((s.count || 0) + 1) % 13; break
          case 'notify': return dialog('Jobs · ' + t('本地推送通知'))
          case 'compress': case 'decompress': {
            const source = s['原始字符串'] ?? '这是一个需要压缩的字符串'
            const output = find('output')
            if (!window.CompressionStream || !window.DecompressionStream) { output.textContent = 'gzip —'; return }
            if (value === 'decompress' && !s.zip) return
            const stream = value === 'compress' ? new Blob([source]).stream().pipeThrough(new CompressionStream('gzip'))
              : new Blob([s.zip]).stream().pipeThrough(new DecompressionStream('gzip'))
            new Response(stream).arrayBuffer().then(buffer => {
              if (value === 'compress') {
                s.zip = new Uint8Array(buffer)
                output.textContent = btoa(String.fromCharCode(...s.zip))
              } else output.textContent = new TextDecoder().decode(buffer)
            }).catch(()=>{output.textContent = 'gzip —'})
            return
          }
          case 'randomNumber': s.random = Math.floor(Math.random()*10000); break
          case 'snow':
            s.message = String((BigInt(Date.now() - 1577836800000) << 22n) |
              (BigInt(s['数据中心 ID']) << 17n) | (BigInt(s['机器 ID']) << 12n) | BigInt(s.seq = ((s.seq || 0) + 1) % 4096))
            break
          case 'pwa': s.message = new Date().toLocaleTimeString(lang); break
          case 'system': s.end = Date.now() + [3000,6000,10000][s.duration || 0]; break
          case 'direction':
            s.reverse = !s.reverse
            if (data.id === 'JobsSysProgressDemoVC') s.end = 0
            break
          case 'random': s['完成度'] = Math.round(Math.random() * 100); break
          case 'autoProgress': s.autoplay = s.autoplay ? 0 : Date.now(); break
          case 'host': case 'forbid': case 'invalid': case 'draft': {
            const command = value === 'host' ? 'getHostInfo' : value === 'forbid' ? 'forbidden' : 'saveDraft'
            const text = s.draft ?? '你好'
            const n = [...new Intl.Segmenter(lang).segment(text)].length
            const ok = value === 'host' || (value === 'draft' && n > 0 && n <= 140)
            if (value === 'draft' && ok) s.savedDraft = text
            const result = value === 'host' ? 'Jobs iOS 宿主 / API v1 · Web' : ok ? '保存成功 · microapp' :
              value === 'forbid' ? '已拒绝：能力不在白名单' : '已拒绝：草稿必须为 1–140 字文本。'
            s.message = JSON.stringify({id:String(s.request = (s.request || 0) + 1),command,ok,result},null,2)
            break
          }
          case 'refresh': delete s.challenge; s['输入图形验证码'] = ''; s.message = '已刷新'; break
          case 'verify': s.message = s.challenge === s['输入图形验证码'] ? '校验通过' : '校验失败'; break
          case 'confirmPattern': {
            const dots = (s.dots || []).join()
            if (s.gesture) s.message = s.password ? s.password === dots ? '解锁成功' : '手势错误' : '请先设置手势'
            else if (!s.dots || s.dots.length < 4) s.message = '至少 4 个点'
            else if (!s.pending) { s.pending = dots; s.message = '请再绘制一次进行确认' }
            else {
              if (s.pending === dots) { s.password = dots; s.gesture = 1; s.message = '设置成功，现在可以用它解锁了' }
              else s.message = '两次不一致，请重新设置'
              s.pending = ''
            }
            s.dots = []
            break
          }
          case 'dbSeed': case 'dbSend': case 'dbReopen': case 'dbAck': case 'dbRollback': case 'dbReset': {
            const db = s[s.account ? 'dbB':'dbA']
            if (value === 'dbReset' && !s.confirm) { s.message = '再次点按以清空当前账户示例'; s.confirm = true; break }
            s.confirm = false
            if (value === 'dbSeed') Object.assign(db,{rows:1000,pending:0})
            if (value === 'dbReset') Object.assign(db,{rows:0,pending:0})
            if (value === 'dbSend' && db.rows === 1000) { db.rows++; db.pending++ }
            if (value === 'dbAck') db.pending = 0
            s.message = value.slice(2) + ' · ' + db.rows
            break
          }
          case 'tap':
            s.taps = (s.taps || 0) + 1
            if (s.strategy) s.deadline = Date.now() + 1000
            else if (!s.last || Date.now() - s.last > 1000) {
              s.calls = (s.calls || 0) + 1
              s.last = Date.now()
            }
            break
          case 'drawerDemo':
            overlay(action('dismiss',tr('返回')),'drawer')
            if (s.drawerSide) find('.jp-drawer').style.left = '50%'
            if (!s.drawerMode) find('.jp-layer').classList.add('jp-push')
            return
          case 'date': s.message = s['日期'] || new Date().toISOString().slice(0,10); break
          case 'wheel': {
            const result = Math.floor(Math.random() * 8)
            s.angle = 1080 - 45 * result
            const node = find('.jp-wheel')
            node.style.transition = 'none'
            node.style.setProperty('--angle','0deg')
            requestAnimationFrame(() => requestAnimationFrame(() => {
              node.style.transition = ''
              node.style.setProperty('--angle',s.angle + 'deg')
            }))
            find('output').textContent = String(result + 1)
            return
          }
          case 'loaded': s.loaded = !s.loaded; break
          case 'refreshRows': s.items = 5; s.page = (s.page || 0) + 1; break
          case 'moreRows': s.items = Math.min(100,(s.items || 5) + 5); break
          case 'url':
            try {
              const safe = new URL(s.URL ?? 'https://developer.apple.com/')
              if (!['https:', 'http:'].includes(safe.protocol) || safe.username || safe.password) throw Error()
              s.url = safe.href
              s.message = safe.hostname
            } catch { s.url = ''; s.message = 'HTTP / HTTPS' }
            break
          case 'count': s.count = (s.count || 0) + 1; break
          case 'subtract': s.count = (s.count || 0) - 1; break
          case 'toggle': s.off = !s.off; break
          case 'reset': top().values = {}; break
          case 'timer':
            if (s.start) {
              s.elapsed = (s.elapsed || 0) + Date.now() - s.start
              s.start = null
            } else s.start = Date.now()
            break
          case 'sendCode':
            if (s['起始秒数'] <= s['结束秒数']) s.message = '起始秒数需大于结束秒数'
            else {
              s.end = Date.now() + s['起始秒数'] * 1000
              s.message = ''
            }
            break
          case 'insert': {
            const name = s['内容']?.trim()
            if (!name) { s.message = '请输入内容'; break }
            const status = /mobile.?db/i.test(data.id) ? 'Pending' : s['年龄'] || '18'
            s.records[s.edit ?? s.records.length] = {name,status}
            delete s.edit
            s.message = s['内容'] = ''
            break
          }
          case 'seed':
            s.records = ['Jobs','Alex','Cathy'].map((name,i) => ({
              name, status:/mobile.?db/i.test(data.id) ? 'Pending' : 20 + i
            }))
            delete s.edit
            break
          case 'send':
            if (s['消息']?.trim()) {
              s.chats ||= ['Hello Jobs']
              s.chats.push(s['消息'].trim())
              s['消息'] = ''
            }
            break
          case 'invoke': {
            const storage = s.storage ||= new Map()
            const name = s.key || 'draft'
            const content = s.payload ?? 'Hello Jobs'
            if (s.api === 2) storage.set(name, content)
            s.message = JSON.stringify({method:['echo','storage.get','storage.set'][s.api || 0],
              result:s.api === 1 ? storage.get(name) ?? null : content},null,2)
            break
          }
          case 'store': {
            const user = s.user ? 'B' : 'A'
            s['saved' + user] = s['value' + user] ?? 'Hello ' + user
            break
          }
          case 'countdown': return go('countdown')
          case 'next': s.slide = ((s.slide || 0) + 1) % 4; break
          case 'addTile': s.tiles = Math.min(18,(s.tiles ?? 9) + 1); break
          case 'lessTile': s.tiles = Math.max(0,(s.tiles ?? 9) - 1); break
          case 'cols': s.size = s.size === 2 ? 3 : 2; break
          case 'move': s['进度'] = s['进度'] === 100 ? 0 : 100; break
          case 'play':
            if (s['位置'] === 60) s['位置'] = 0
            s.playing = !s.playing
            break
          case 'validate':
            s.message = (s['密码'] || '').length < 4 ? '示例密码至少 4 位' : '✓ · ' + (s['用户名'] ?? 'Jobs')
            break
          case 'savePad': {
            const link = document.createElement('a')
            link.download = 'JobsHandwriting.png'
            link.href = find('.jp-pad').toDataURL()
            link.click()
            return
          }
          case 'undo': s.strokes?.pop(); break
          case 'push': return go('pushed',{name:data.title})
          case 'back': return back()
          case 'appearance': settings.mode = (settings.mode + 1) % 3; savePreference(); break
          default:
            if (value.startsWith('show-')) {
              const mode = value.slice(5)
              return overlay('<strong>' + mode + '</strong>' + action('dismiss',tr('取消')) + action('dismiss',tr('确定')),
                ({Sheet:'sheet',FullScreenCover:'full'})[mode] || 'dialog')
            }
        }
      }
      rerender()
    }
    // 仅接收本示例帧的有限消息。文件预览使用不透明来源，仍核对发送窗口。
    function connectBridge(frame) {
      const target = location.protocol === 'file:' ? '*' : location.origin
      let count = 0
      const receive = event => {
        if (event.source !== frame.contentWindow || event.origin !== (target === '*' ? 'null' : location.origin) ||
            typeof event.data !== 'string' || event.data.length > 28) return
        const match = /^jobs:([1-9][0-9]{0,8}):(web|unity|flutter):(click|reply)$/.exec(event.data)
        if (match) event.source.postMessage('jobs:ack:' + match[1] + ':' + ++count, target)
      }
      const update = () => frame.contentWindow.postMessage('jobs:appearance:' + lang + ':' + root.dataset.appearance, target)
      window.addEventListener('message', receive)
      frame.addEventListener('load', update)
      return {
        update,
        close() {
          window.removeEventListener('message', receive)
          frame.removeEventListener('load', update)
        }
      }
    }
    let bridgeSession
    function rerender() { keepPosition(); render() }
    function render() {
      if (pointer?.type === 'corner') finishCorner(pointer)
      clearTimeout(spinTimer)
      tick = undefined
      dispose?.()
      dispose = undefined
      theme()
      const state = top()
      const item = byId.get(state.id) || (state.child && {id:state.child,title:state.name})
      const pageTitle = {
        '':'功能实验室', clock:'世界时钟', settings:'设置', recent:'最近使用', search:'搜索',
        database:'数据库', about:'关于', sub:state.name, profile:'用户信息', log:'崩溃日志', countdown:'倒计时按钮',
        splash:'开屏演示', pushed:state.name
      }[state.id] || item?.title
      let body
      if (item) body = example(item)
      else switch (state.id) {
        case '': body = mainRows(); break
        case 'database': body = section('', routes.filter(r => r.group === '数据库')); break
        case 'sub': body = section('',routes.filter(r => r.section === state.name && !r.parent)); break
        case 'search': body = searchForm(); break
        case 'recent': body = recent.length ? section('',recent.map(id => byId.get(id))) : note(tr('尚无浏览记录')); break
        case 'settings': body = settingsView(); break
        case 'clock': body = clockView(); break
        case 'countdown': body = action('localTimer','7 s','jp-main'); break
        case 'pushed': body = card(state.name,action('back','← Pop','jp-main')); break
        case 'about': case 'profile': case 'splash': case 'log':
          body = '<div class="jp-about"><img src="Phone/icon.png" alt=""><b>Jobs' + platform +
            'BaseConfigDemo</b>' + (state.id === 'log' ? note('∅') : note(routes.length + ' Demo')) + '</div>'
          break
      }
      find('.jp-layer')?.remove()
      dismiss()
      const header = state.id === 'search' ? '' : nav(pageTitle,!state.id)
      root.insertAdjacentHTML('afterbegin','<div class="jp-layer">' + header +
        '<div class="jp-body" tabindex="0">' + body + '</div>' + (state.id ? '' : controls()) + '</div>')
      const bridge = find('.jp-bridge')
      if (bridge) {
        bridgeSession = connectBridge(bridge)
        dispose = () => {
          bridgeSession.close()
          bridgeSession = undefined
        }
      }
      page().scrollTop = state.scroll
      if (!state.id) restoreCorners()
      if (find('.jp-pad')) draw()
      if (find('.jp-pixel')) pixels()
      if (find('.jp-globe')) find('.jp-globe').style.setProperty('--turn',(state.values['角度'] || 0) + 'deg')
      refresh()
      report()
    }
    root.addEventListener('click', e => {
      const button = e.target.closest('button[data-act]')
      if (!button || !root.contains(button) || button.disabled) return
      if (heldButton === button && e.detail) return
      const [command,...tail] = button.dataset.act.split(':')
      const value = tail.join(':')
      if (command === 'clock' && performance.now() - last < 350) return
      if (command === 'fold' && performance.now() - last < 350) return
      if (!button.closest('.jp-overlay')) dismiss()
      switch (command) {
        case 'drawer': case 'more': return menu(command === 'drawer')
        case 'dismiss': return dismiss()
        case 'home': return home()
        case 'back': return back()
        case 'search': case 'old':
          go('search')
          find('input').focus({preventScroll:true})
          return
        case 'clock': case 'settings': case 'about': case 'profile': case 'log':
        case 'recent': case 'database': case 'splash': return go(command)
        case 'sub': return go('sub',{name:value})
        case 'mode': settings.mode = (settings.mode + 1) % 3; break
        case 'switch': settings[value] = !settings[value]; break
        case 'format': settings.format12 = !settings.format12; break
        case 'expand':
          if (expanded.size) expanded.clear()
          else for (const group of order) if (group !== '数据库' || !swiftUI) expanded.add(group)
          break
        case 'fold':
          if (top().id === 'search') {
            const folded = top().folded ||= new Set()
            if (folded.has(value)) folded.delete(value)
            else folded.add(value)
            return rerender()
          }
          if (expanded.has(value)) expanded.delete(value)
          else expanded.add(value)
          break
        case 'open':
          if (top().id === 'search') recordQuery()
          return go(value)
        case 'pin':
          if (pinned.includes(value)) pinned = pinned.filter(id => id !== value)
          else { pinned.unshift(value); expanded.add('置顶') }
          if (!pinned.length) expanded.delete('置顶')
          break
        case 'edge':
          if (performance.now() < fuseConsumedUntil) return
          pressSound()
          atBottom = !atBottom
          button.setAttribute('aria-pressed', String(atBottom))
          page().scrollTo({top:atBottom ? page().scrollHeight : 0, behavior:reduceMotion() ? 'instant' : 'smooth'})
          return
        case 'spin':
          paused = !paused
          syncSpin()
          showCornerToast(paused ? 1 : 2)
          if (!reduceMotion()) button.animate([{transform:'scale(1)'},{transform:'scale(1.08)',offset:.31},{transform:'scale(1)'}],260)
          return
        case 'localTimer': {
          const start = Date.now()
          button.disabled = true
          tick = now => {
            const seconds = Math.ceil(7 - (now - start) / 1000)
            button.textContent = (seconds > 0 ? seconds : 7) + ' s'
            if (seconds <= 0) { button.disabled = false; tick = undefined }
          }
          return
        }
        case 'query': case 'reset-query':
          setQuery(value)
          if (!button.closest('.jp-search')) find('.jp-search input').focus({preventScroll:true})
          return
        case 'term':
          top().selected = value
          recordQuery()
          return rerender()
        case 'delete-history':
          setHistory(histories[historyKey()].filter((_, index) => index !== Number(value)))
          return rerender()
        case 'clear':
          return dialog(tr('搜索历史'), action('clear-history',tr('清空')) + action('dismiss',tr('取消')))
        case 'clear-history':
          setHistory([])
          return rerender()
        default: return runDemo(command, value)
      }
      savePreference()
      rerender()
    })
    root.addEventListener('compositionend', e => {
      if (e.target.matches('.jp-search input')) setQuery(e.target.value)
    })
    root.addEventListener('input', e => {
      const field = e.target
      if (field.matches('.jp-search input')) {
        if (!e.isComposing) setQuery(field.value)
        return
      }
      const name = field.dataset.field
      if (!name) return
      const value = top().values[name] = field.type === 'range' ? Number(field.value) : field.value
      for (const node of list('[data-output]')) if (node.dataset.output === name) node.textContent = value + '%'
      if (name === '自定义进度' || name === '百分比') {
        const n = Math.max(0,Math.min(100,Number(value)))
        if (e.isTrusted) top().values.autoplay = 0
        top().values['自定义进度'] = top().values['百分比'] = n
        find('progress').value = n
        find('input[type=range]').value = n
        if (name !== '百分比') find('input[type=number]').value = n
      }
      if (name === '筛选') {
        for (const node of list('.jp-docs details')) node.hidden = !node.textContent.toLowerCase().includes(value.toLowerCase())
      }
      if (name === '尺寸') find('.jp-sizing').style.setProperty('--scale',value / 100)
      if (name === '角度') find('.jp-globe').style.setProperty('--turn',value + 'deg')
      if (name === '圆角') find('.jp-shape').style.setProperty('--round',value + '%')
      if (name === '像素') pixels()
      if (name === '完成度') {
        find('.jp-dial').style.setProperty('--amount', value + '%')
        find('progress').value = value
      }
      if (name === '解锁') find('.jp-lock').textContent = value >= 98 ? '✓' : '⚿'
      if (name === '进度') find('.jp-motion')?.style.setProperty('--p',value)
      if (name === '字号') find('.jp-sample').style.fontSize = Math.max(12,value) + 'px'
      if (name === '文本') find('.jp-sample').textContent = value
    })
    root.addEventListener('change', e => {
      if (e.target.matches('input[data-media]')) {
        const file = e.target.files[0]
        if (file && e.target.accept.split(',').includes(file.type)) { top().values.media = file; rerender() }
        return
      }
      if (e.target.matches('input[data-pdf]')) {
        const file = e.target.files[0]
        if (file?.type === 'application/pdf') { top().values.document = file; rerender() }
        return
      }
      if (e.target.matches('input[data-number]')) {
        const input = e.target
        const n = Math.trunc(Number(input.value))
        top().values[input.dataset.field] = Math.max(Number(input.min || -1e6),Math.min(Number(input.max || 1e6),n))
        rerender()
      }
    })
    root.addEventListener('keydown', e => {
      if (e.isComposing || e.keyCode === 229) return
      if (e.key === 'Escape') { e.preventDefault(); e.stopPropagation(); back() }
      if (e.key === 'Enter' && e.target.matches('.jp-search input')) {
        e.preventDefault()
        setQuery(e.target.value.trim())
        recordQuery()
        e.target.blur()
        return
      }
      if (top().id === 'search') return
      if (e.altKey && e.target.matches('.jp-group') && ['ArrowDown','ArrowUp'].includes(e.key)) {
        e.stopPropagation()
        e.preventDefault()
        const name = e.target.parentElement.dataset.group
        const i = order.indexOf(name)
        const j = i + (e.key === 'ArrowDown' ? 1 : -1)
        if (i >= 0 && order[j] && order[i] !== '其他' && order[j] !== '其他') {
          order.splice(j,0,...order.splice(i,1))
          remember()
          rerender()
          list('.jp-group').find(button => button.parentElement.dataset.group === name)?.focus({preventScroll:true})
        }
      }
    })
    function pixels() {
      const canvas = find('.jp-pixel')
      const size = Math.max(4,100 - (top().values['像素'] ?? 40))
      const img = new Image()
      img.onload = () => {
        const ctx = canvas.getContext('2d')
        ctx.imageSmoothingEnabled = false
        ctx.clearRect(0,0,290,290)
        ctx.drawImage(img,0,0,size,size)
        ctx.drawImage(canvas,0,0,size,size,0,0,290,290)
      }
      img.src = 'Phone/icon.png'
    }
    function draw() {
      const ctx = find('.jp-pad').getContext('2d')
      ctx.setTransform(2,0,0,2,0,0)
      ctx.clearRect(0,0,324,324)
      ctx.lineWidth = 4
      ctx.strokeStyle = '#0a78e3'
      ctx.lineCap = ctx.lineJoin = 'round'
      for (const stroke of top().values.strokes || []) {
        ctx.beginPath()
        for (const [x,y] of stroke) ctx.lineTo(x,y)
        ctx.stroke()
      }
    }
    const center = node => {
      const box = node.getBoundingClientRect()
      return point({clientX:box.left + box.width / 2,clientY:box.top + box.height / 2})
    }
    function patternPoint(index) {
      const dots = top().values.dots ||= []
      if (!dots.includes(Number(index))) {
        dots.push(Number(index))
        find('[data-act="dot:' + index + '"]').setAttribute('aria-pressed','true')
      }
    }
    function startCorner(p) {
      p.left = p.node.offsetLeft
      p.top = p.node.offsetTop
      p.maxX = root.clientWidth - p.node.offsetWidth
      p.maxY = root.clientHeight - p.node.offsetHeight
      p.hold = setTimeout(() => {
        if (pointer !== p || p.moved) return
        p.held = true
        if (p.node.dataset.act === 'edge') p.node.classList.add('jp-holding')
        else showCornerToast(3)
      }, 800)
    }
    function moveCorner(p) {
      if (p.held || (!p.moved && Math.hypot(p.dx, p.dy) < 8)) return
      clearTimeout(p.hold)
      p.moved = true
      p.node.classList.add('jp-moving')
      p.u = Math.max(0, Math.min(p.maxX, p.left + p.dx))
      p.v = Math.max(0, Math.min(p.maxY, p.top + p.dy))
      p.node.style.inset = p.v + 'px auto auto ' + p.u + 'px'
    }
    function finishCorner(p) {
      clearTimeout(p.hold)
      pointer = undefined
      p.node.classList.remove('jp-holding','jp-moving')
      if (p.held && p.node.dataset.act === 'edge') fuseConsumedUntil = performance.now() + 200
      if (p.moved || p.held) heldButton = p.node
      if (!p.moved) return
      // 与 UIView+SuspendView 一样，按按钮中心距四边的最短距离吸附。
      const distances = [p.u, p.maxX - p.u, p.v, p.maxY - p.v]
      switch (distances.indexOf(Math.min(...distances))) {
        case 0: p.u = 0; break
        case 1: p.u = p.maxX; break
        case 2: p.v = 0; break
        case 3: p.v = p.maxY; break
      }
      corners[p.node.dataset.act] = p.v + 'px auto auto ' + p.u + 'px'
      p.node.style.inset = corners[p.node.dataset.act]
    }
    function drag(event) {
      const {x,y} = point(event)
      const p = pointer
      p.dx = x - p.x
      p.dy = y - p.y
      if (p.type === 'corner') {
        moveCorner(p)
      } else if (p.type === 'clock') {
        if (Math.abs(p.dx) + Math.abs(p.dy) > 6) p.moved = true
        if (p.moved) {
          p.node.style.left = Math.min(278, Math.max(0,p.left + p.dx)) + 'px'
          p.node.style.top = Math.min(728, Math.max(50,p.top + p.dy)) + 'px'
        }
      } else if (p.type === 'snapping') {
        p.node.style.top = Math.max(120,Math.min(445,(top().values.raised ? 120 : 445) + p.dy)) + 'px'
      } else if (p.type === 'globe') {
        if (Math.abs(p.dx) > 5) {
          p.node.setPointerCapture(event.pointerId)
          const field = find('input')
          field.value = (p.angle + p.dx + 720) % 360
          field.dispatchEvent(new Event('input',{bubbles:true}))
        }
      } else if (p.type === 'pattern') {
        const dot = document.elementFromPoint(event.clientX,event.clientY)?.closest('[data-act^="dot:"]')
        if (dot) patternPoint(dot.dataset.act.slice(4))
      } else if (p.type === 'pad') {
        top().values.strokes.at(-1).push([x - p.c.x + 162, y - p.c.y + 162])
        draw()
      } else if (p.type === 'dial') {
        const input = find('input')
        input.value = (Math.atan2(x - p.c.x, p.c.y - y) * 50 / Math.PI + 100) % 100
        input.dispatchEvent(new Event('input',{bubbles:true}))
      }
    }
    root.addEventListener('contextmenu', event => {
      if (event.target.closest('.jp-edge,.jp-spin')) event.preventDefault()
    })
    root.addEventListener('pointerdown', event => {
      if (!event.isPrimary || event.button !== 0 || !point || top().id === 'search') return
      heldButton = undefined
      const {x,y} = point(event)
      const node = event.target.closest('.jp-edge,.jp-spin,.jp-clock,.jp-grab,.jp-pad,.jp-dial:not(.jp-meter),.jp-pattern,.jp-globe,.jp-snapping')
      const type = node?.matches('.jp-edge,.jp-spin') ? 'corner' :
        node?.className?.slice(3) || (x < 26 || find('.jp-drawer') ? 'edge' : '')
      if (!type) return
      pointer = {id:event.pointerId,x,y,dx:0,dy:0,type,node,time:performance.now(),left:timePosition.left,top:timePosition.top}
      if (type === 'edge') return
      if (type === 'globe') { pointer.angle = top().values['角度'] || 0; return }
      if (type === 'pattern') drag(event)
      node.setPointerCapture(event.pointerId)
      if (type === 'corner') startCorner(pointer)
      if (type === 'pad' || type === 'dial') {
        pointer.c = center(node)
        if (type === 'pad') (top().values.strokes ||= []).push([])
        drag(event)
      }
    })
    root.addEventListener('pointermove', e => { if (pointer?.id === e.pointerId) drag(e) })
    root.addEventListener('pointercancel', event => {
      if (pointer?.id !== event.pointerId) return
      if (pointer.type === 'corner') finishCorner(pointer)
      pointer = undefined
    })
    root.addEventListener('lostpointercapture', event => {
      if (pointer?.id === event.pointerId && pointer.type === 'corner') finishCorner(pointer)
    })
    root.addEventListener('pointerup', e => {
      if (pointer?.id !== e.pointerId) return
      const p = pointer
      pointer = undefined
      if (p.type === 'corner') return finishCorner(p)
      if (p.type === 'clock' && (p.moved || performance.now() - p.time > 470)) {
        last = performance.now()
        if (p.moved) {
          timePosition.left = parseFloat(p.node.style.left) < 139 ? 2 : 276
          timePosition.top = parseFloat(p.node.style.top)
          p.node.style.left = timePosition.left + 'px'
        } else {
          settings.clock = false
          savePreference()
          p.node.remove()
        }
      } else if (p.type === 'snapping' && Math.abs(p.dy) > 8) {
        top().values.raised = p.dy < 0
        rerender()
      } else if (p.type === 'edge' && Math.abs(p.dy) < 50) {
        if (p.dx < -60 && find('.jp-drawer')) dismiss()
        else if (p.dx > 65) {
          if (top().id) back()
          else menu(true)
        }
      } else if (p.type === 'pattern' && Math.abs(p.dx) + Math.abs(p.dy) > 30) {
        runDemo('demo','confirmPattern')
      } else if (p.type === 'grab' && Math.abs(p.dy) > 28) {
        const a = order.indexOf(p.node.closest('[data-group]').dataset.group)
        const target = document.elementFromPoint(e.clientX,e.clientY)?.closest('[data-group]')
        const b = order.indexOf(target?.dataset.group)
        if (a >= 0 && b >= 0 && a !== b && order[a] !== '其他' && order[b] !== '其他') {
          last = performance.now()
          order.splice(b,0,...order.splice(a,1))
          remember()
          rerender()
        }
      }
    })
    const update = options => {
      if (options.lang && options.lang !== lang) {
        lang = options.lang
        order = loadOrder()
      }
      dark = options.dark ?? dark
      if (bridgeSession) {
        theme()
        bridgeSession.update()
        return
      }
      if (runtime?.active) return runtime.send('style',lang)
      const overlayType = find('.jp-overlay')?.dataset.overlay
      rerender()
      if (overlayType === 'popup' || overlayType === 'drawer') menu(overlayType === 'drawer')
    }
    // 同一渲染分支给目录标记仅可查阅的入口，防止清单随示例扩充失效。
    if (!window.JobsPhone.catalogued) {
      for (const entry of routes) {
        stack.push({id:entry.id})
        example(entry)
        stack.pop()
      }
      tick = undefined
      window.JobsPhone.catalogued = true
    }
    render()
    return {open, back, home, update}
  }
  window.JobsPhone = {routes, mount}
})()
