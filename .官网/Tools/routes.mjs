// 导出官网的离线路由和手机控件词典，双击首页无需 fetch。
import assert from 'node:assert/strict'
import { readFileSync, writeFileSync, existsSync } from 'node:fs'
import { resolve } from 'node:path'

const project = resolve(import.meta.dirname, '../..')
const read = path => readFileSync(resolve(project, path), 'utf8')
const languages = ['zh-CN', 'zh-TW', 'bo', 'en', 'ja', 'fr', 'es', 'de', 'ru', 'ko']

function publish(platform, routes, translate) {
  assert.equal(routes.length, new Set(routes.map(item => item.id)).size, '路由存在重复标识')
  const keys = new Set('功能实验室 菜单 更多 搜索 取消 设置 全部展开 全部收缩 点击展开 已展开 数据库 组件速览 当前时间 世界时钟 最近使用 关于 侧滑菜单 悬浮时间 悬浮时间按钮 返回首页时收缩分组 主题切换 跟随系统 白天 黑夜 全部 清空历史 搜索历史 没有匹配的功能 置顶 取消置顶 开始 暂停 重置 确定 删除 保存 添加 用户信息 崩溃日志 返回 点我填充示例数据 修改 数量'.split(' '))
  for (const label of ['搜索 Demo', '输入关键词搜索 Demo', '暂无搜索历史', '输入关键词，查找 Demo。',
    '没有匹配的 Demo', '试试其他关键词，或清空后查看搜索历史。', '清空关键词', '清空', '搜索推荐',
    '请输入搜索关键词', '没有匹配结果', '输入关键词开始搜索。']) keys.add(label)
  for (const [, detail] of searchTerms) keys.add(detail)
  for (const route of routes) {
    const {id, title, group, source, subtitle, section} = route
    assert.ok(id && title && group, JSON.stringify(route))
    assert.ok(source && !source.startsWith('/') && !source.includes('..') && existsSync(resolve(project, source)), id + ' ' + source)
    for (const value of [title, group, subtitle, section]) if (value) keys.add(value)
  }
  const labels = {}
  for (const key of keys) {
    const values = {}
    for (const lang of languages) {
      const value = translate(key, lang)
      if (value && value !== key) values[lang] = value
    }
    if (Object.keys(values).length) labels[key] = values
  }
  // 首页按最终显示的标题、副标题和类名判断分组。译文有变化时只导出例外。
  for (const item of routes) {
    for (const lang of languages) {
      const group = groupFor(item.id, labels[item.title]?.[lang] || item.title, labels[item.subtitle]?.[lang] || item.subtitle)
      if (group !== item.group) (item.groupOverrides ??= {})[lang] = group
    }
  }
  const icon = readFileSync(resolve(project, '.官网/Phone/icon.png')).toString('base64')
  for (const row of routes) {
    if (row.id === 'PicToStrStoreVC' || row.id === 'parity-image-store') row.iconBase64 = icon
  }
  const remote = read('JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据、网络与文本/Demo@JobsRemoteKits/JobsRemoteKitsDemo.html')
  const page = resolve(project, '.官网/Phone/Remote.html')
  if (process.argv.includes('--check')) assert.equal(remote, read(page), 'JobsRemoteKits 练习需要同步')
  else writeFileSync(page, remote)
  const bridge = read('JobsOCBaseConfigDemo/其他/Resources/JobsBridgeDemo.html')
  const bridgePage = resolve(project, '.官网/Phone/Bridge.html')
  if (process.argv.includes('--check')) assert.equal(bridge, read(bridgePage), '跨端交互页面需要同步')
  else writeFileSync(bridgePage, bridge)
  const output = resolve(project, '.官网/Phone/routes.js')
  const code = '// 来源为本仓工程目录。用 node .官网/Tools/routes.mjs 更新。\nwindow.JobsPhoneData = ' +
    JSON.stringify({ platform, routes, labels, searchTerms }, null, 2) + '\n'
  if (process.argv.includes('--check')) assert.ok(read(output) === code, '官网路由需要更新')
  else writeFileSync(output, code)
  console.log(platform, routes.length, 'routes,', Object.keys(labels).length, 'localized labels')
}

import { globSync } from 'node:fs'
const root = 'JobsOCBaseConfigDemo'
const catalog = root + '/业务逻辑/控制器/ViewController@1/ViewController@1.m'
const source = read(catalog)
const paths = globSync(root + '/业务逻辑/**/*.m', {cwd: project})
const byClass = new Map(paths.map(path => [path.split('/').pop(), path]))
// 按首页的判断顺序解析分组，先处理控制器特例，再匹配标题、副标题与类名。
const clauses = source.split('sectionTitleForViewModel{')[1].split('sectionDescriptionForTitle{')[0]
const rules = [...clauses.matchAll(/if \(([^{}]+)\) \{\s*return @"([^"]+)"/g)].map(([, test, group]) => ({
  group,
  classes: [...test.matchAll(/viewModel.cls == (\w+).class/g)].map(hit => hit[1]),
  prefix: test.match(/hasPrefix:@"([^"]+)"/)?.[1],
  words: [...test.matchAll(/@"([^"]+)".inStr\(key\)/g)].map(hit => hit[1])
}))
assert.ok(rules.length > 10, '首页分组条件已变化')
function groupFor(id, title, subtitle) {
  const key = [title, subtitle, id].join(' ').toLowerCase()
  const rule = rules.find(r => r.classes.includes(id) || (r.prefix && id.startsWith(r.prefix)) ||
    r.words.some(word => key.includes(word.toLowerCase())))
  return rule?.group || '业务模块与页面'
}
const directory = source.split('*)dataMutArr{').pop().split('};return _dataMutArr;')[0]
  .replace(/^[ \t]*\/\/.*$/gm, '')
  .replace('self.jobs_countryCodeDemoViewModel()', 'model.byTitle(@"国家 / 地区代码选择").bySubTitle(@"JobsOCCountryCodeCtrl").byCls(JobsOCCountryCodeCtrl.class)')
const routes = [...directory.matchAll(/model.byTitle\(@"([^"]+)"([\s\S]*?)\.byCls\((\w+)\.class\)/g)].map(([, title, rest, id]) => {
  const subtitle = rest.match(/bySubTitle\(@"([^"]+)"/)?.[1] || (id === 'JobsWCDBDemoVC' ? '插入一行 / 查询最近20条数据' : '')
  return {id, title, subtitle, group: groupFor(id, title, subtitle), source: byClass.get(id + '.m') || catalog, ...(id === 'JobsDebugPanelDemoVC' && {debug: true})}
})
assert.equal(routes.length, directory.match(/\.byCls\(/g).length, '有未识别的首页入口')
// 独立 Searcher 示例搜索本地技术词表，不能把首页 Demo 目录当作推荐词。
const searchDemo = read(byClass.get('JobsOCSearcherDemoVC.m'))
const strings = block => [...block.matchAll(/@"([^"]+)"/g)].map(hit => hit[1])
const terms = strings(searchDemo.match(/JobsOCSearcherRecommendTextArr\(void\)[^@]+@\[([\s\S]*?)\];/)[1])
const details = strings(searchDemo.match(/descriptions\s*=\s*@\[([\s\S]*?)\];/)[1])
assert.ok(terms.length && terms.length === details.length, '搜索示例的词表和释义不一致')
const searchTerms = terms.map((term, index) => [term, details[index]])
const dictionary = {}
for (const lang of languages) {
  const locale = {'zh-CN':'zh-Hans', 'zh-TW':'zh-Hant'}[lang] || lang
  const path = root + '/其他/Resources/语言包/' + locale + '.lproj/Localizable.strings'
  const entries = Object.fromEntries([...read(path).matchAll(/^"([^"]+)"\s*=\s*"([^"]+)";/gm)].map(([, key, value]) => [key, value]))
  entries['插入一行 / 查询最近20条数据'] = ['插入一行', '查询最近20条数据'].map(key => entries[key] || key).join(' / ')
  dictionary[lang] = entries
}
// 只抽取工程自有的入口文档标题，不公开内部报告正文或项目笔记。
const documents = ['README.md', 'AGENTS.md', '.官网/README.md', ...globSync('Scripts/*/README.md',{cwd:project}).sort()]
routes.find(row => row.id === 'JobsOCMarkdownDocumentsDemoVC').documents = documents.map(path => [
  path, read(path).match(/^# +(.+)/m)?.[1]?.replace(/<[^>]+>|\*+/g, '')?.replace(/\[([^\]]+)\]\([^)]+\)/g, '$1') || path
])
publish('OC', routes, (key, lang) => dictionary[lang][key])
