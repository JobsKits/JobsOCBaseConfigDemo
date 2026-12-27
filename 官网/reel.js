// 轮播只移动预览条，点选才在顶部手机内打开，避免自动演示抢走正在操作的页面。
function mountReel(root, items, open) {
  const labels = {
    'zh-CN': ['点图在手机中体验', '上一张', '下一张', '暂停轮播', '继续轮播'],
    'zh-TW': ['點圖在手機中體驗', '上一張', '下一張', '暫停輪播', '繼續輪播'],
    en: ['Pick a preview to try it on the phone', 'Previous', 'Next', 'Pause slides', 'Play slides'],
    bo: ['པར་མནན་ནས་ཁ་པར་ནང་ཚོད་ལྟ་བྱོས།', 'སྔ་མ།', 'རྗེས་མ།', 'མཚམས་འཇོག', 'མུ་མཐུད།'],
    ja: ['画像を選んで端末で試す', '前へ', '次へ', '一時停止', '再生'],
    fr: ['Choisissez un aperçu à essayer', 'Précédent', 'Suivant', 'Pause', 'Lecture'],
    es: ['Elige una vista para probarla', 'Anterior', 'Siguiente', 'Pausar', 'Reproducir'],
    de: ['Vorschau zum Ausprobieren wählen', 'Zurück', 'Weiter', 'Anhalten', 'Abspielen'],
    ru: ['Выберите пример для телефона', 'Назад', 'Далее', 'Пауза', 'Воспроизвести'],
    ko: ['미리보기를 눌러 체험하기', '이전', '다음', '일시 중지', '재생'],
  }
  const icons = ['M15 5l-7 7 7 7', 'M9 5l7 7-7 7', 'M8 6v12M16 6v12', 'M7 5l11 7-11 7z']
  const icon = i => '<svg viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" aria-hidden="true"><path d="' + icons[i] + '"/></svg>'
  root.innerHTML = '<div class="reel-bar"><strong></strong><button></button><button></button><button></button></div><div class="reel-track"></div>'
  const track = root.lastElementChild
  const [prev, play, next] = root.querySelectorAll('.reel-bar button')
  const cards = items.map(item => {
    const button = document.createElement('button')
    button.dataset.demo = item.id
    const image = new Image()
    image.src = item.image
    image.alt = ''
    image.draggable = false
    button.append(image, document.createElement('span'))
    button.addEventListener('click', () => {
      stop()
      open(item.id)
    })
    track.append(button)
    return button
  })
  const reduced = matchMedia('(prefers-reduced-motion: reduce)')
  let playing = !reduced.matches, visible = false, timer, words
  function label(button, index) {
    button.title = words[index]
    button.setAttribute('aria-label', words[index])
    button.innerHTML = icon(index-1)
  }
  function translate(lang) {
    const locale = ({'zh-Hans':'zh-CN','zh-Hant':'zh-TW'})[lang] || lang
    words = labels[locale] || labels.en
    root.querySelector('strong').textContent = words[0]
    label(prev, 1)
    label(next, 2)
    label(play, playing ? 3 : 4)
    cards.forEach((card, i) => {
      card.lastChild.textContent = card.title = items[i].titles?.[locale] || items[i].title
    })
  }
  function move(direction) {
    const limit = track.scrollWidth - track.clientWidth
    const x = track.scrollLeft
    const step = cards[1].offsetLeft - cards[0].offsetLeft
    const target = direction > 0 && x >= limit-2 ? 0 : direction < 0 && x < 2 ? limit : x + direction*step
    track.scrollTo({left:target, behavior:reduced.matches ? 'instant' : 'smooth'})
  }
  function schedule() {
    clearInterval(timer)
    if (visible && playing && !document.hidden && !track.matches(':hover, :focus-within')) {
      timer = setInterval(() => move(1), 4700)
    }
  }
  function stop() {
    playing = false
    label(play, 4)
    schedule()
  }
  prev.onclick = () => { stop(); move(-1) }
  next.onclick = () => { stop(); move(1) }
  play.onclick = () => {
    playing = !playing
    label(play, playing ? 3 : 4)
    schedule()
  }
  track.addEventListener('pointerenter', schedule)
  track.addEventListener('pointerleave', schedule)
  track.addEventListener('pointerdown', stop)
  track.addEventListener('focusin', stop)
  track.addEventListener('keydown', event => {
    if (!['ArrowRight','ArrowLeft'].includes(event.key)) return
    event.preventDefault()
    const i = cards.indexOf(event.target) + (event.key === 'ArrowRight' ? 1 : -1)
    const card = cards[(cards.length + i) % cards.length]
    card.focus({preventScroll:true})
    track.scrollLeft = card.offsetLeft - cards[0].offsetLeft
  })
  reduced.addEventListener('change', stop)
  document.addEventListener('visibilitychange', schedule)
  new IntersectionObserver(([entry]) => {
    visible = entry.isIntersecting
    schedule()
  }).observe(root)
  translate(document.documentElement.lang)
  return translate
}
