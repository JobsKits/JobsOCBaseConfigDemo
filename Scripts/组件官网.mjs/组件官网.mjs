// 将指定组件的 README 与清单转换成可双击的离线官网。
import {existsSync, mkdirSync, readdirSync, writeFileSync, lstatSync} from 'node:fs'
import {basename, dirname, join, resolve} from 'node:path'
import {pathToFileURL} from 'node:url'
import {parseArgs} from 'node:util'
import {component, inputs, block, lineCount, read} from './Component.mjs'
import {checkPage} from './Check.mjs'
import {browser, bundle, site} from './Render.mjs'

const {values,positionals}=parseArgs({allowPositionals:true,options:{
  check:{type:'boolean'},all:{type:'boolean'},help:{type:'boolean'}
}})
if(values.help||(!values.all&&!positionals.length)){
  console.log('node 组件官网.mjs [--check] <组件目录...> 或 --all。省略 --check 会更新速览、官网、交互脚本和对应汇总目录。')
  process.exit(values.help?0:1)
}
const root=resolve(import.meta.dirname,'../..')
const base=join(root,existsSync(join(root,'JobsByPubs'))?'JobsByPubs':'JobsOCModules')
const dirs=values.all?readdirSync(base,{withFileTypes:true}).filter(x=>x.isDirectory()&&!x.name.startsWith('ManualBy')&&/(ByPub|@Pods)$/.test(x.name)).map(x=>join(base,x.name)):
  positionals.map(x=>resolve(x))
if(!dirs.length)throw Error('未找到组件目录')
function save(file,text) {
  if(existsSync(file)&&lstatSync(file).isSymbolicLink()) throw Error('拒绝写入符号链接 '+file)
  if(existsSync(file)&&read(file)===text)return
  if(values.check)throw Error('与当前内容不一致 '+file)
  mkdirSync(dirname(file),{recursive:true})
  writeFileSync(file,text)
}
// 子站可脱离汇总目录双击打开，所有组件共用同一套词典和偏好逻辑。
const resources=join(base,'.官网')
const languageFiles=['LanguageData.js','Language.js'].map(name=>join(resources,name))
if(lstatSync(resources).isSymbolicLink()||languageFiles.some(file=>!lstatSync(file).isFile())){
  throw Error('请核对组件目录下的语言资源')
}
const js=[await bundle(),...languageFiles.map(read)].join('\n;\n')
const {engine,page}=await browser()
const preview=values.check?await engine.newPage({offline:true,reducedMotion:'reduce'}):null
const errors=[]
preview?.on('pageerror',e=>errors.push(e.message))
let failures=0
try {
  for(const dir of dirs){
    try{
      const file=join(dir,'README.md'),out=join(dir,'.官网')
      if(!['JobsOCModules','JobsByPubs'].includes(basename(dirname(dir)))||
          /^ManualBy/.test(basename(dir))||lstatSync(dir).isSymbolicLink()||
          (existsSync(out)&&lstatSync(out).isSymbolicLink()))throw Error('组件边界不符')
      const rules=readdirSync(dir).filter(name=>/^agents?\.md$/i.test(name))
      if(rules.length!==1||rules[0]!=='AGENTS.md')throw Error('组件根目录应只保留 AGENTS.md 作为 AI 维护规约')
      const guide=read(join(dir,'AGENTS.md'))
      if(!guide.includes('./.官网/index.html')||!guide.includes('./README.md'))throw Error('请在 AGENTS.md 中核对组件官网与 README 链接')
      const before=read(file)
      const m=component(dir,inputs(before))
      const md=lineCount(before.replace(block,()=>m.markdown))
      const html=await site(page,m,md,dir)
      if(read(file)!==before)throw Error('README 在构建期间已变更')
      save(file,md)
      save(join(out,'Site.js'),js)
      save(join(out,'index.html'),html)
      if(preview){
        errors.length=0
        await checkPage(preview,join(out,'index.html'),m)
        if(errors.length)throw Error(errors.join('、'))
      }
    }catch(error){
      failures++
      console.error(dir,error.message)
    }
  }
}finally{await engine.close()}
console.log(values.check?'检查':'生成',dirs.length,'个组件，失败',failures)
if(failures)process.exitCode=1

// 使用固定的工程入口，避免执行位置参数指向的任意脚本。
if(!failures){
  const catalogs=new Set()
  if(dirs.some(dir=>dirname(dir)===base))catalogs.add(base)
  for(const path of catalogs){
    const {buildCatalog}=await import(pathToFileURL(join(path,'.官网','生成目录.mjs')).href)
    buildCatalog(values.check)
  }
}
