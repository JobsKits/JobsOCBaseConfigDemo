const prefs = (() => {
  const prefix = 'JobsOCBaseConfigDemo.byPods.'
  const media = matchMedia('(prefers-color-scheme: dark)')
  const languages = ['zh-CN','en','zh-TW','bo','ja','fr','es','de','ru','ko']
  const choices = {theme: ['auto','day','night'], language: ['auto', ...languages]}
  function get(key) {
    try {
      const value = localStorage.getItem(prefix + key)
      if (key === 'language' && value === 'zh') return 'zh-CN'
      if (choices[key].includes(value)) return value
    } catch {}
    return 'auto'
  }
  function preferredLanguage() {
    for (const tag of [...(navigator.languages || []), navigator.language]) {
      const [base, script, region] = String(tag).toLowerCase().split(/[-_]/)
      if (base === 'zh') {
        if (script === 'hans') return 'zh-CN'
        return ['hant','tw','hk','mo'].includes(script || region) ? 'zh-TW' : 'zh-CN'
      }
      if (languages.includes(base)) return base
    }
    return 'zh-CN'
  }
  const state = {theme: get('theme'), language: get('language')}
  function apply() {
    const root = document.documentElement
    root.dataset.theme = state.theme === 'auto' ? (media.matches ? 'night' : 'day') : state.theme
    const locale = state.language === 'auto' ? preferredLanguage() : state.language
    if (root.lang !== locale) {
      root.lang = locale
      window.dispatchEvent(new Event('site-language'))
    }
  }
  function set(key, value) {
    if (!choices[key].includes(value)) return
    state[key] = value
    try { localStorage.setItem(prefix + key, value) } catch {}
    apply()
  }
  window.addEventListener('storage', event => {
    if (event.storageArea !== localStorage) return
    for (const key of Object.keys(state)) {
      if (event.key !== null && event.key !== prefix + key) continue
      state[key] = get(key)
      const menu = document.getElementById(key)
      if (menu) menu.value = state[key]
    }
    apply()
  })
  media.addEventListener('change', () => {
    if (state.theme === 'auto') apply()
  })
  window.addEventListener('languagechange', () => {
    if (state.language === 'auto') apply()
  })
  apply()
  return {state, set, languages}
})()
