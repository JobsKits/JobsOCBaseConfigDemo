import {execFileSync} from 'node:child_process'
import {renameSync, unlinkSync, readFileSync, writeFileSync, mkdirSync, lstatSync, existsSync, realpathSync} from 'node:fs'
import {resolve, join} from 'node:path'
import {fileURLToPath} from 'node:url'
import assert from 'node:assert/strict'
import {Script} from 'node:vm'

// 只从项目自己的 Git 属性与固定清单取交集。未登记的构建产物与离线缓存不参与发布。
const root = fileURLToPath(new URL('../../', import.meta.url))
const local = '../JobsOCModules/.官网/'
const published = './JobsOCModules/'
const site = join(root, '.官网')
const files = ['index.html','style.css','preferences.js','scene.js','explorer.js','Dependencies/graph.json']
files.push('lab.js','lab.css','phone.js','phone.css')
files.push('Phone/icon.png','Phone/routes.js')
files.push('Phone/Remote.html','Phone/Bridge.html')
assert.equal(files.length, new Set(files).size)
const [mode, output] = process.argv.slice(2)
assert((['--check','--offline'].includes(mode) && !output) || (mode==='--export' && output),'使用 --check、--offline 或 --export 组件导出目录')
const gitExe = process.platform === 'win32'
  ? (await import('./GitHealth.mjs')).ensureWindowsGit({ localOnly: mode === '--check' || mode === '--offline' })
  : 'git'
const git = (...args) => execFileSync(gitExe,args,{cwd:root,encoding:'utf8',maxBuffer:64*1024*1024})
const names = files.map(file=>'.官网/'+file)
const attrs = git('check-attr','-z','jobs-pages','--',...names,'.官网/Dependencies/offline.js','.官网/README.md','.官网/Tools/site.mjs')
assert.deepEqual(attrs.split('\0').filter((_,i)=>i%3===2),[...files.map(()=>'set'),'unspecified','unspecified','unspecified'])
const payload = new Map()
for (const [i, file] of files.entries()) {
  const path = join(site,file)
  assert(lstatSync(path).isFile() && realpathSync(path)===join(realpathSync(root),names[i]),file)
  const bytes = readFileSync(path)
  assert(bytes.length && !bytes.includes('file:///Users/') && !bytes.includes('/Users/jobs/'),file)
  if (file.endsWith('.js') && (!file.includes('/') || file==='Phone/routes.js')) {
    new Script(bytes.toString('utf8'),{filename:file})
  }
  if (mode==='--export') {
    const staged=execFileSync(gitExe,['show',':'+names[i]],{cwd:root,maxBuffer:64*1024*1024})
    assert(bytes.equals(staged),'清单文件未与 Git 索引同步 '+file)
  }
  payload.set(file,/\.(?:gif|jpe?g|webp|png|wasm|mp4|wav|otf|ttf|bin)$/.test(file) ? bytes : bytes.toString('utf8'))
}
const g = JSON.parse(payload.get('Dependencies/graph.json'))
assert.equal(g.schemaVersion,1)
assert(Array.isArray(g.specs) && Array.isArray(g.internal))
for (const spec of g.specs) assert(!/^(?:[A-Za-z]:|\/)|(?:^|\/)\.\.(?:\/|$)/.test(spec.path))
for (const data of [g,g.resolved].filter(Boolean)) {
  const nodes = new Set(data.nodes)
  assert(nodes.size && nodes.size===data.nodes.length && data.nodes.every(n=>typeof n==='string'&&n))
  for(const edge of data.edges) assert(edge.length===2&&edge.every(n=>nodes.has(n)))
  for(const name of data.direct||[]) assert(nodes.has(name))
}
const cache=join(site,'Dependencies/offline.js')
if (mode==='--offline') {
  const bytes = 'window.JobsGraph = '+payload.get('Dependencies/graph.json')
  if (existsSync(cache)) assert(lstatSync(cache).isFile())
  if (!existsSync(cache) || readFileSync(cache,'utf8')!==bytes) {
    const temp=cache+'.'+process.pid+'.tmp'
    writeFileSync(temp,bytes,{flag:'wx'})
    try { renameSync(temp,cache) } catch (error) { unlinkSync(temp);throw error }
  }
}
if (mode!=='--export' && existsSync(cache)) {
  assert(lstatSync(cache).isFile())
  const script = readFileSync(cache,'utf8')
  assert.match(script,/^window\.JobsGraph\s*=\s*/)
  assert.deepEqual(JSON.parse(script.replace(/^window\.JobsGraph\s*=\s*/,'').trim().replace(/;$/,'')),g)
}
const html=payload.get('index.html')
const examples=JSON.parse(html.match(/data-examples='([^']+)'/)[1])
assert(examples.length > 0 && examples.length <= 5)
assert.equal(new Set(examples).size,examples.length)
const routes=payload.get('Phone/routes.js')
for (const id of examples) assert(routes.includes(JSON.stringify(id)),id)
for (const id of ['stage','lab','device','route-search','route-group','phone-template']) {
  assert.equal(html.split('id="'+id+'"').length,2,id)
}
// 本地检查与导出共同校验主站菜单和每个词条，防止退回只提供中英选项的页面。
function menu(id) {
  const source = html.split('<select id="' + id + '"')[1]?.split('</select>')[0]
  assert(source, '缺少菜单 ' + id)
  return [...source.matchAll(/<option value="([^"]+)"/g)].map(match => match[1])
}
assert.deepEqual(menu('theme'), ['auto','day','night'])
const languages = ['zh-CN','zh-TW','bo','en','ja','fr','es','de','ru','ko']
assert.deepEqual(menu('language'), ['auto', ...languages])
const words = payload.get('explorer.js').match(/const words = \{\n([\s\S]*?)\n\}/)[1]
const keys = new Set()
for (const line of words.split('\n')) {
  const [, key, row] = line.match(/^  (\w+): (\[.*\]),?$/)
  const values = JSON.parse(row)
  assert(values.length === languages.length && values.every(value => typeof value === 'string' && value.trim()), key)
  keys.add(key)
}
for (const [, key] of html.matchAll(/data-t="([^"]+)"/g)) assert(keys.has(key), key)
assert(html.includes(local+'index.html'))
function verifyPaths(base, page) {
  for(const [, url] of page.matchAll(/(?:href|src)="([^"]+)"/g)) {
    if (/^(https:\/\/|#)/.test(url)) continue
    assert(lstatSync(resolve(base,url)).isFile(),url)
  }
}
verifyPaths(site,html)
if (output) {
  // 组件脚本先建站，主站只能取代该制品中原来的跳转页。
  const dest = realpathSync(output)
  assert(![realpathSync(root),realpathSync(site)].includes(dest))
  const home = join(dest,'index.html')
  assert(lstatSync(join(dest,published,'index.html')).isFile())
  if (existsSync(home)) {
    assert(lstatSync(home).isFile() && /http-equiv="refresh"/i.test(readFileSync(home,'utf8')),'禁止覆盖已有主页')
  }
  // 所有新增资源目录都必须是新目录，避免跟随目标中已有的软链接。
  const created = new Set()
  for (const [file,raw] of payload) {
    if (file==='index.html') continue
    let folder = dest
    for (const part of file.split('/').slice(0,-1)) {
      folder = join(folder,part)
      if (!created.has(folder)) {
        mkdirSync(folder)
        created.add(folder)
      }
    }
    writeFileSync(join(dest,file),raw,{flag:'wx'})
  }
  const page=html.replaceAll(local,published)
    .replaceAll('../TelegramOCKit/.官网/', './TelegramOCKit/site/')
    .replaceAll('../TelegramOCKitDemo/.官网/', './TelegramOCKitDemo/site/')
  verifyPaths(dest,page)
  writeFileSync(home,page)
}
console.log('JobsOCBaseConfigDemo · byPods',g.nodes.length,'个声明节点',g.edges.length,'条依赖',mode)
