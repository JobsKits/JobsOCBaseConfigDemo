const prefs = (() => {
  const prefix = 'JobsOCBaseConfigDemo.byPods.'
  const media = matchMedia('(prefers-color-scheme: dark)')
  function get(key, choices) {
    try {
      const value = localStorage.getItem(prefix + key)
      if (choices.includes(value)) return value
    } catch {}
    return 'auto'
  }
  const state = {theme: get('theme', ['day','night']), language: get('language', ['zh','en'])}
  function apply() {
    const {theme, language} = state
    document.documentElement.dataset.theme = theme === 'auto' ? (media.matches ? 'night' : 'day') : theme
    document.documentElement.lang = (language === 'auto' ? navigator.language : language).startsWith('zh') ? 'zh-CN' : 'en'
  }
  function set(key, value) {
    state[key] = value
    try { localStorage.setItem(prefix + key, value) } catch {}
    apply()
  }
  media.addEventListener('change', apply)
  apply()
  return {state, set, apply}
})()
