import {dependencies} from './Dependencies.mjs'
import {validation} from './Evidence.mjs'
import {existsSync, readdirSync, readFileSync} from 'node:fs'
import {basename, dirname, join} from 'node:path'
import {parse} from 'yaml'

export const read = file => readFileSync(file,'utf8')
export const block = /<!-- component-guide -->\n([\s\S]*?)\n<!-- \/component-guide -->/
const code = (lang, text) => '```' + lang + '\n' + text.trim() + '\n```'
const clean = s => s.replaceAll('"', '”').replaceAll('|','／').replaceAll('<','＜').replaceAll('>','＞')
export const lineCount = text => text.replace(/当前总行数：\d+（有效行/g,
  '当前总行数：' + text.split('\n').filter(s => s.trim() && !/^\s*(#|```|~~~)/.test(s)).length + '（有效行')

export function inputs(text) {
  const part = text.match(block)?.[1]
  if (!part) throw Error('请先按同目录 README 的组件速览格式编写用途、示例和两张图')
  const [,title,summary] = part.match(/<span id="component-guide"><\/span>\*\*([^\n]+?)\*\*[^\n]*\n\n([^\n]+)/)
  const [,note,lang,example] = part.match(/\*\*调用示例\*\*　([^\n]+)\n\n```([^\n]+)\n([\s\S]+?)\n```/)
  const graphs = Array.from(part.matchAll(/```mermaid\n([\s\S]+?)\n```/g), m=>m[1])
  if (graphs.length !== 2) throw Error('需要架构图与流程图')
  const storage=part.match(/\*\*数据库与版本\*\*　([^\n]+)/)[1]
  return {title,summary,note,lang,example,storage,graphs}
}

function metadata(dir) {
  const pub = existsSync(join(dir,'pubspec.yaml'))
  const folder = basename(dir)
  const spec = pub ? 'pubspec.yaml' : readdirSync(dir).find(f => f.endsWith('.podspec'))
  const source = read(join(dir,spec))
  const host = dirname(dirname(dir))
  if (pub) {
    const {name,version,environment,dependencies={}} = parse(source)
    const env = obj => ['Dart ' + obj.sdk, obj.flutter && 'Flutter ' + obj.flutter].filter(Boolean).join(' · ')
    const ohos = join(dir,'pubspec.ohos.yaml')
    return {pub,spec,folder,name,version,host,module:name,platform:'Flutter',lang:'dart',
      runtime:env(environment), variant:existsSync(ohos)?'鸿蒙专版清单　'+env(parse(read(ohos)).environment)+'。原生能力以实现为准。':'',
      deps:Object.keys(dependencies).filter(d=>d!=='flutter'), install:'dependencies:\n  '+name+':\n    path: JobsByPubs/'+folder,
      instruction:'在宿主 pubspec.yaml 的 dependencies 下合并此项，再运行 flutter pub get。'}
  }
  // 仅读取清单字面量，不执行组件内的 Ruby 脚本。
  const field = key => source.match(new RegExp('^\\s*\\w+\\.'+key+'\\s*=\\s*["\\x27]([^"\\x27]+)', 'm'))?.[1]
  const name=field('name'), version=field('version'), module=field('module_name')??name
  const ios=source.match(/^\s*\w+\.(?:platform\s*=\s*:ios,|ios\.deployment_target\s*=)\s*['"]([\d.]+)/m)?.[1]
  const swift=field('swift_version')
  const deps=[...new Set(Array.from(source.split(/^\s*\w+\.test_spec\b/m)[0].matchAll(/^\s*\w+\.dependency\s*[( ]?\s*['"]([^'"]+)/gm),m=>m[1]).filter(d=>d.split('/')[0]!==name))]
  const ruby=read(join(host,'Podfile.deps'))
  const line=ruby.split('\n').find(s=>s.includes('JobsOCModules/'+folder) && /^\s*pod\s/.test(s))
  const platform = name==='JobsObjectBox'?'Swift':/\.swift\b|\{[^}]*swift\b/.test(source) && !/\.m\b|\{[^}]*\bm\b/.test(source)?'Swift':
    name==='JobsMobileDB' && !ruby.includes('JobsOCDSL')?'Swift': (ruby.includes('JobsOCDSL')?'Objective-C':'Swift')
  const suffix=swift?' · Swift '+swift:''
  if (!name || !version || !ios) throw Error('核对清单名称、版本或平台 '+dir)
  const install = (line?.replace(/,\s*:testspecs?\s*=>\s*\[[^\]]*\]/,'').trim().replace(/,\s*:path/,', :path').replace(/\s+#.*$/,'') || "pod '"+name+"', :path => 'JobsOCModules/"+folder+"'")
  return {pub,spec,folder,name,module,host,version,platform,lang:platform==='Swift'?'swift':'objc',
    runtime:'iOS '+ios+' 及以上'+suffix,variant:'最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。',
    deps,install,instruction:'在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。'}
}

// 宿主经其他本地包接入时，逐项核对直接父包、子包路径、锁定来源和版本。
function transitiveParents(dir,m,host){
  const lock=join(m.host,'pubspec.lock')
  if(!existsSync(lock))return []
  const packages=parse(read(lock)).packages
  const item=packages?.[m.name]
  if(item?.source!=='path'||item.dependency!=='transitive'||item.version!==m.version||
      join(m.host,item.description.path)!==dir)return []
  const parents=[]
  for(const [name,spec] of Object.entries(parse(host).dependencies??{})){
    const entry=packages[name]
    if(!spec?.path||entry?.source!=='path'||join(m.host,entry.description.path)!==join(m.host,spec.path)||!/^([.]\/)?JobsByPubs\//.test(spec.path))continue
    const parent=join(m.host,spec.path)
    const file=join(parent,'pubspec.yaml')
    if(!existsSync(file))continue
    const info=parse(read(file)),child=info.dependencies?.[m.name]?.path
    if(info.name===name&&entry.version===info.version&&child&&join(parent,child)===dir)parents.push(name)
  }
  return parents
}

function evidence(dir,m) {
  const host=read(join(m.host,m.pub?'pubspec.yaml':'Podfile.deps'))
  const path = (m.pub?'JobsByPubs/':'JobsOCModules/')+m.folder
  const direct=m.pub?join(m.host,parse(host).dependencies?.[m.name]?.path??'')===dir:
    host.split('\n').some(l=>l.includes(path)&&!/^\s*#/.test(l))
  const parents=m.pub&&!direct?transitiveParents(dir,m,host):[]
  const declared=direct||parents.length>0
  const evidence=parents.length?'宿主经 '+parents.join('、')+' 接入 '+m.name+'，pubspec.lock 已锁定本地路径与版本。':
    direct?path+' 已出现在宿主依赖清单。':'清单可按相对路径接入。'
  const entry=m.pub?'lib/'+m.name+'.dart':m.spec
  let license=readdirSync(dir).find(s=>/^licen[sc]e(\..*)?$/i.test(s))
  if(!license&&!m.pub&&/\.license\s*=.*:file\s*=>\s*['"]\.\.\/\.\.\/LICENSE['"]/.test(read(join(dir,m.spec)))&&
     existsSync(join(m.host,'LICENSE'))&&read(join(m.host,'LICENSE')).includes('MIT License'))license='Podspec 指定的 ../../LICENSE'
  const check=validation(dir,m)
  const entryOK=existsSync(join(dir,entry))
  return {record:check.record,historical:check.historical, scores:[
    ['发布信息',20,20,m.spec+' 标明版本和适用环境。'],
    ['入口与授权',(entryOK?10:0)+(license?5:0),15,(entryOK?entry+' 可查。':'')+(license?license+' 可查。':''),(entryOK?'':'请复核公开入口。')+(license?'':'包根未见独立许可证。')],
    ['宿主接入',declared?20:10,20,evidence,declared?'':'未检出可核对的宿主路径声明。'],
    ['使用说明',15,15,'提供安装、调用、边界说明和两张可编辑图。'],
    ...check.rows
  ]}
}

export function component(dir, input) {
  const m=metadata(dir)
  const {title,summary,note,example,storage}=input
  const lang=input.lang||input.language||m.lang
  if(![title,summary,note,example,storage].every(s=>s?.trim())) throw Error('缺少接入说明 '+dir)
  const graphs=input.graphs??[
    'flowchart TD\n  H["'+(m.pub?'Flutter 页面':'iOS 宿主')+'"] --> P["'+m.module+'"]\n  P --> A["'+clean(input.steps[1])+'"]\n  A --> B["'+clean(input.steps[2])+'"]'+(m.deps.length?'\n  P -.-> D["'+m.deps.slice(0,2).join(' · ')+(m.deps.length>2?' 等':'')+'"]':''),
    'flowchart LR\n  '+input.steps.map((s,i)=>'ABCD'[i]+'["'+clean(s)+'"]').join(' --> ')]
  const {scores,record,historical}=evidence(dir,{...m,graphs})
  const evidenceTitle=record?'验证记录':historical?'历史验证记录，不计入本次评分':''
  const score=scores.reduce((sum,row)=>sum+row[1],0)
  const links=dependencies(dir,m)
  const depText = links.length ? links.map(d=>'['+d.name+']('+d.markdown+')').join('、') : '清单未列出额外的包依赖'
  const installLang=m.pub?'yaml':'ruby'
  const rubric='清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。'
  // 独立副本保留宿主本地入口，在线链接只指向对应的发布源。
  const config=join(dirname(dir),'.官网','工程.json')
  const profile=existsSync(config)?JSON.parse(read(config)):null
  const project=profile?.platform??(m.pub?'Flutter':m.platform==='Objective-C'?'OC':'Swift')
  const collection=basename(dirname(dir))
  const route=(project==='OC'?(profile?.branch??'byPods')+'/':'')+collection+'/'
  const modules=project==='OC'&&profile?.branch==='byPods'&&collection==='JobsOCModules'
  if(modules&&!existsSync(join(dir,'Package.swift')))throw Error('缺少本地 Swift Package 清单 '+m.name)
  const packageUse=m.name==='JobsAppIconRibbon'?'本包提供 macOS 命令行工具 jobs-app-icon-ribbon。':
    m.name==='JobsMobileDB'?'单独添加本地包并保留随包的 XCFramework。':
    '按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。'
  const bazel=modules?'./bazelw build //JobsOCModules:'+m.name:''
  const alternative=modules?'\n\n**Swift Package Manager**　[Package.swift](./Package.swift) · '+packageUse+
    '\n\n[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。\n\n'+code('shell',bazel):''
  const online='https://jobskits.github.io/Jobs'+project+'BaseConfigDemo/'+route+encodeURIComponent(m.name)+'/'
  const publicLink=m.name==='JobsMobileDB'&&project!=='OC'?
    '[Swift 官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsSwiftModules/JobsMobileDB/) · [SwiftUI 官网](https://jobskits.github.io/JobsSwiftUIBaseConfigDemo/JobsByPods/JobsMobileDB/)':
    '[组件官网]('+online+')'
  const markdown=`<!-- component-guide -->
<span id="component-guide"></span>**${title}**　${publicLink} · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

${summary}

**适用环境**　\`${m.name} ${m.version}\` · \`${m.runtime}\`　[${m.spec}](./${m.spec})

${m.variant}

**清单依赖**　${depText}。

**接入示例**　${m.instruction}

${code(installLang,m.install)}${alternative}

**调用示例**　${note}

${code(lang,example)}

**架构图**　[**Mermaid**](https://mermaid.js.org)

${code('mermaid',graphs[0])}

**关键流程图**

${code('mermaid',graphs[1])}

**数据库与版本**　${storage}

**工程评分 · 接入就绪度 ${score}/100**　${rubric}${evidenceTitle?' ['+evidenceTitle+'](./.官网/验证记录.json)':''}

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
${scores.map(([name,points,max,why,gap])=>'| '+name+' | '+points+' / '+max+' | '+why.replaceAll('|','／')+(gap?' **'+gap+'**':'')+' |').join('\n')}
<!-- /component-guide -->`
  return {...m, ...input, graphs,markdown,lang,scores,score,links,depText,rubric,installLang,record,evidenceTitle,bazel,packageUse}
}
