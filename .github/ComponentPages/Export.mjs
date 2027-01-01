// 仅导出目录中已登记的静态页面和资源；清单、源码等链接留在对应分支。
import {existsSync,lstatSync,mkdirSync,readFileSync,writeFileSync} from 'node:fs'
import {basename,dirname,join,relative,resolve,sep} from 'node:path'

function check(ok,reason){
  if(!ok)throw Error('组件官网导出失败：'+reason)
}

function inspect(root,file){
  const path=relative(root,file)
  check(path!=='..'&&!path.startsWith('..'+sep),'超出仓库范围 '+file)
  let stat
  for(let current=file;;current=dirname(current)){
    const entry=lstatSync(current)
    check(!entry.isSymbolicLink(),'不允许符号链接 '+current)
    if(current===file)stat=entry
    if(current===root)break
    check(current!==dirname(current),"路径未落在指定目录 "+file)
  }
  check(stat.isFile()||stat.isDirectory(),'不是普通文件或目录 '+file)
  return stat
}

function read(root,file){
  check(inspect(root,file).isFile(),'缺少文件 '+file)
  return readFileSync(file,'utf8')
}

function publicText(file,text){
  check(text.trim(),'空文件 '+file)
  check(!/(?:\/(?:Users|home|Volumes|var\/folders)\/|file:\/\/\/|[A-Z]:\\+Users\\+|%2FUsers%2F)/i.test(text),'含本机路径 '+file)
  return text
}

function prepare(parent,output){
  if(!existsSync(output))mkdirSync(output,{recursive:true})
  check(inspect(parent,output).isDirectory(),'输出路径无效 '+output)
}

export function exportSites(host,output,website='.官网'){
  host=resolve(host)
  output=resolve(output)
  const matches=['JobsOCModules','JobsModules','JobsByPods','JobsByPubs'].filter(d=>existsSync(join(host,d,website,'工程.json')))
  check(matches.length===1,'无法唯一定位工程.json '+host)
  const collection=matches[0]
  const root=join(host,collection,website)
  const profile=JSON.parse(read(host,join(root,'工程.json')))
  const {platform}=profile
  const branch=platform==='OC'?profile.branch:'main'
  check(['Swift','SwiftUI','Flutter','OC'].includes(platform)&&['byPods','main'].includes(branch),'未知工程或分支')
  check((platform==='Flutter')===(collection==='JobsByPubs'),'工程与组件目录不符')
  const repo='Jobs'+platform+'BaseConfigDemo'
  const route=(platform==='OC'?branch+'/':'')+collection+'/'
  const counts={local:0,shared:0,manual:0}

  // 先建立源文件到路由的表，再处理跨组件依赖，避免按目录名猜测包名。
  const localOnly=new Set()
  const routes=new Map(),files=new Map(),pages=new Map(),names=new Set()
  function register(source,target,text){
    check(!routes.has(source),'卡片或文件重复 '+source)
    routes.set(source,target)
    if(text!==undefined){
      const value=publicText(source,text)
      check(!files.has(target)||(target==='Site.js'&&files.get(target)===value),'路由冲突或资源不一致 '+target)
      files.set(target,value)
    }
  }
  function page(source,target,name){
    const html=read(host,source)
    if(name)check(html.includes('<title>'+name+'</title>'),'标题和清单名不符 '+source)
    register(source,target,html)
    pages.set(source,html)
    return html
  }
  const index=page(join(root,'index.html'),'index.html')
  const assets=['Site.css','Directory.js','Three.js']
  // OC 配对分支可能尚未切换模板，只导出页面实际引用的独立语言资源。
  for(const file of ['LanguageData.js','Language.js']){
    if(index.includes('src="./'+file+'"'))assets.push(file)
  }
  for(const asset of assets){
    const file=join(root,asset)
    register(file,asset,read(host,file))
  }
  const shared=new Map()
  if(platform==='SwiftUI'){
    const deps=read(host,join(host,'Podfile.deps'))
    for(const [,name,path] of deps.matchAll(/^\s*pod\s+['"]([^'"/]+)(?:\/[^'"]+)?['"].*?:path\s*=>\s*['"]([^'"]+)['"]/gm))shared.set(name,path)
  }
  for(const [,attrs,body] of index.matchAll(/<a class="card"([^>]*)>([\s\S]*?)<\/a>/g)){
    const kind=attrs.match(/data-source="(local|shared|manual)"/)?.[1]
    const name=body.match(/<h3>([\w.+-]+)<\/h3>/)?.[1]
    const href=attrs.match(/href="([^"]+)"/)?.[1]
    check(kind&&name&&href&&/^[\w][\w.+-]*$/.test(name)&&!names.has(name.toLowerCase()),'无效或重名卡片 '+href)
    names.add(name.toLowerCase())
    counts[kind]++
    const file=resolve(root,decodeURIComponent(href))
    if(kind==='shared'){
      const source=relative(host,resolve(file,'../..'))
      check(source.startsWith('../JobsBaseConfig@JobsSwiftBaseConfigDemo/JobsSwiftModules/')&&
        file===resolve(host,source,website,'index.html')&&shared.get(name)===source,'共享清单不匹配 '+href)
      register(file,'https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsSwiftModules/'+name+'/')
    }else if(kind==='manual'){
      check(Object.hasOwn(profile.manual||{},name)&&file===join(root,'接入',name+'.html'),'手工接入页不匹配 '+href)
      page(file,'接入/'+name+'.html',name)
    }else{
      const dir=resolve(file,'../..')
      check(dirname(dir)===dirname(root)&&file===join(dir,website,'index.html'),'组件入口路径不符 '+href)
      const spec=join(dir,profile.pub?'pubspec.yaml':name+'.podspec')
      // 允许单独发布已登记的文档。源码入库后自动使用真实清单和代码链接。
      if(!existsSync(spec)&&profile.docsOnly?.includes(name)){
        const md=read(host,join(dir,'README.md'))
        check(md.includes('**适用环境**　'+String.fromCharCode(96)+name+' '),'文档与清单名不匹配 '+href)
        localOnly.add(file)
      }else{
        const manifest=read(host,spec)
        check(manifest.match(/(?:\.name\s*=\s*|^name:\s*)['"]?([\w.+-]+)/m)?.[1]===name,'清单名不匹配 '+href)
      }
      const html=page(file,name+'/index.html',name)
      if(platform==='OC'&&branch==='byPods'&&collection==='JobsOCModules'&&!localOnly.has(file)){
        check(html.includes('href="../Package.swift"')&&html.includes('./bazelw build //JobsOCModules:'+name+'</code>'),
          '缺少 SwiftPM 或 Bazel 接入入口 '+name)
      }
      const asset=join(dirname(file),'Site.js')
      register(asset,'Site.js',read(host,asset))
      const evidence=join(dirname(file),'验证记录.json')
      const json=read(host,evidence),record=JSON.parse(json)
      check(record.package===basename(dir),'验证记录归属错误 '+evidence)
      // 检查解码后的字符串，以免转义后的本机路径进入公开记录。
      const decoded=publicText(evidence,JSON.stringify(record))
      check(!/(?:^|[\s"=])(?:\/[\w.-]+\/|[A-Z]:\\+)|\/(?:tmp|private|var|opt|etc|Library)\//i.test(decoded),'验证记录含本机路径 '+evidence)
      register(evidence,name+'/验证记录.json',json)
    }
  }
  const total=Number(index.match(/class="stat"><strong>(\d+)<\/strong>/)?.[1])
  check(names.size>0&&names.size===total&&counts.manual===Object.keys(profile.manual||{}).length,'卡片与统计数量不一致 '+root)

  function rewrite(source,key,url){
    check(url&&!/^[\s/]|\\/.test(url),'无效链接 '+url+' '+source)
    if(/^https?:\/\//i.test(url)){
      const {username,password}=new URL(url)
      check(key==='href'&&!username&&!password,'外部资源或含凭据的链接 '+source)
      return url
    }
    check(!/^[a-z][\w+.-]*:/i.test(url),'不支持的链接协议 '+source)
    const [,path,suffix]=url.match(/^([^?#]*)(.*)$/)
    const file=path?resolve(dirname(source),decodeURIComponent(path)):source
    const route=routes.get(file)
    if(route?.startsWith('https://'))return route+suffix
    if(route){
      const hash=suffix.match(/#(.+)$/)?.[1]
      if(hash)check(pages.get(file)?.includes('id="'+decodeURIComponent(hash)+'"'),'锚点不存在 '+url+' '+source)
      if(!path)return suffix
      const link=relative(dirname(routes.get(source)),route)
      return (link.replace(/(^|\/)index\.html$/,'$1')||'./')+suffix
    }
    check(key==='href'&&!/\.html?$/i.test(file),'未登记的网页或资源 '+url+' '+source)
    if(localOnly.has(source)&&file.startsWith(resolve(source,'../..')+sep)&&!existsSync(file))return null
    const type=inspect(host,file).isDirectory()?'tree':'blob'
    const encoded=relative(host,file).split(sep).map(encodeURIComponent).join('/')
    return 'https://github.com/JobsKits/'+repo+'/'+type+'/'+branch+'/'+encoded+suffix
  }
  for(const [source,html] of pages){
    const out=html.replace(/\s(href|src)=(["'])(.*?)\2/gi,(_,key,q,url)=>{
      const value=rewrite(source,key,url)
      return value===null?' title="源文件随本地工程提供"':' '+key+'='+q+value+q
    })
    files.set(routes.get(source),out)
  }

  // 同时导出 OC 的两条分支时，只占用各自的路由，禁止混入旧文件。
  const dest=resolve(output,route)
  check(!existsSync(dest),'目标已存在 '+dest)
  prepare(output,output)
  if(platform==='OC')prepare(output,join(output,branch))
  mkdirSync(dest)
  for(const [target,content] of files){
    const file=join(dest,target)
    prepare(dest,dirname(file))
    writeFileSync(file,content,{flag:'wx'})
  }
  // 已发布的分支链接仍可访问。兼容页只存在于 Pages 产物。
  if(platform==='OC'&&collection==='JobsOCModules'){
    for (const alias of ['JobsByPods', 'JobsModules']) {
      const legacy=join(output,branch,alias)
      mkdirSync(legacy)
      for(const target of files.keys()){
        if(!target.endsWith('.html'))continue
        const file=join(legacy,target)
        const url=relative(dirname(file),join(dest,target)).replace(/index\.html$/,'')
        prepare(legacy,dirname(file))
        writeFileSync(file,'<!doctype html><html lang="zh-CN"><meta charset="utf-8"><title>JobsOCModules</title>'+
          '<meta http-equiv="refresh" content="0;url='+url+'"><a href="'+url+'">继续访问组件官网</a></html>',{flag:'wx'})
      }
    }
  }
  return {platform,branch,repo,route,...counts}
}
