// 由包清单和组件速览生成可直接打开的本地目录，不依赖静态服务器。
import {existsSync,lstatSync,writeFileSync,mkdirSync,readdirSync,realpathSync} from 'node:fs'
import {basename,dirname,join,relative} from 'node:path'
import {fileURLToPath} from 'node:url'
import {web,base,profile,groups,sourceName,inventory,read} from './清单.mjs'

const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const external='target="_blank" rel="noopener noreferrer"'
const icons={
  grid:'M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z',
  list:'M3 6h2m4 0h12M3 12h2m4 0h12M3 18h2m4 0h12',
  image:'M5 3h14q2 0 2 2v14q0 2-2 2H5q-2 0-2-2V5q0-2 2-2M3 17l5-5 4 4 4-5 5 5M10 8a1.4 1.4 0 1 0-2.8 0 1.4 1.4 0 1 0 2.8 0',
  database:'M4 6a8 3 0 1 0 16 0 8 3 0 0 0-16 0M4 6v12a8 3 0 0 0 16 0V6M4 12a8 3 0 0 0 16 0',
  cpu:'M5 5h14v14H5zM9 9h6v6H9zM9 2v3m6-3v3M9 19v3m6-3v3M2 9h3m-3 6h3m14-6h3m-3 6h3',
  code:'M7 7l-5 5 5 5M17 7l5 5-5 5M14 4l-4 16',
  external:'M6 18 18 6M6 6h12v12',search:'M18 10.5a7.5 7.5 0 1 1-15 0 7.5 7.5 0 1 1 15 0M16 16l5 5',
  layers:'M2 7l10-5 10 5-10 5zM2 12l10 5 10-5M2 17l10 5 10-5',
  up:'M5 11l7-7 7 7m-7-7v16',down:'M5 13l7 7 7-7m-7 7V4',
  timer:'M9 2h6M12 2v3M18 7l2-2M12 5a8.5 8.5 0 1 1 0 17 8.5 8.5 0 1 1 0-17M12 13.5V9m0 4.5 3.5 2',
  cube:'M12 2l9 5v10l-9 5-9-5V7zM3 7l9 5 9-5M12 12v10',
  bars:'M4 20v-6h3v6zm7 0V4h3v16zm7 0V9h3v11z',
  info:'M21 12a9 9 0 1 1-18 0 9 9 0 0 1 18 0M12 11v5M12 8h.01'
}
const icon=(name,size=19)=>`<svg aria-hidden="true" width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="${icons[name]}"/></svg>`
const chip=(label,n)=>`<div class="stat"><strong>${n}</strong><span>${label}</span></div>`
if(!['OC','Swift','SwiftUI','Flutter'].includes(profile.platform))throw Error('请在工程.json 标明组件归属')
const brand=profile.platform+'/'+basename(base)
const branch=profile.branch||''
const title=profile.name+' 组件库'
const meta=(name,detail=false)=>{
  const prefix=detail?'../':'./'
  const menu=detail?[['overview','组件概览'],['usage','接入示例'],['source','清单与来源']]:[['overview','统计概览'],['directory','组件目录'],['scope','收录说明']]
  return `<!doctype html>
<html lang="zh-CN" data-mode="system" style="--primary:${profile.accent};--light:${profile.dark}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>${esc(name)}</title>
<script>try{const v=localStorage.getItem('jobs-component-theme');if(['light','dark'].includes(v))document.documentElement.dataset.mode=v}catch{}</script>
<link rel="stylesheet" href="${prefix}Site.css">
<script defer src="${prefix}Three.js"></script>
<script defer src="${prefix}Directory.js"></script>
<script defer src="${prefix}LanguageData.js"></script>
<script defer src="${prefix}Language.js"></script>
</head>
<body id="top">
<header><div class="wrap bar">
<a class="brand" href="${detail?'../index.html':'#top'}">${icon('layers',31)}<strong>${detail?esc(name):brand}</strong>${!detail&&branch?` <span class="branch">${branch}</span>`:''}</a>
<nav aria-label="页内导航">${menu.map(([id,text])=>`<a href="#${id}">${text}</a>`).join('')}<div class="jump" hidden><button aria-label="回到顶部">${icon('up')}</button><button aria-label="到底部">${icon('down')}</button></div></nav>
<label class="theme" title="切换主题">
<svg class="theme-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path class="system" d="M3 4h18v13H3zM8 21h8m-4-4v4"/><path class="light" d="M17 12a5 5 0 1 1-10 0 5 5 0 0 1 10 0M12 2v2m0 16v2M2 12h2m16 0h2M5 5l1.5 1.5m11 11L19 19M5 19l1.5-1.5m11-11L19 5"/><path class="dark" d="M20.5 14A9 9 0 0 1 10 3.5 9 9 0 1 0 20.5 14Z"/></svg>
<span class="theme-label" aria-hidden="true"><span class="system">跟随系统</span><span class="light">白天</span><span class="dark">黑夜</span></span>
<svg class="chevron" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-linecap="round" stroke-width="1.7" aria-hidden="true"><path d="m4 6 4 4 4-4"/></svg>
<select id="theme" aria-label="主题"><option value="system" selected>跟随系统</option><option value="light">白天</option><option value="dark">黑夜</option></select>
</label>
</div></header>
<main class="wrap">`
}
const end=detail=>`</main>
<footer class="wrap"><span>${brand}　/　${title}</span><a href="${detail?'../index.html#directory':'../README.md'}" ${external}>${detail?'查看组件目录':'目录 README'} ${icon('external',15)}</a></footer>
</body></html>
`

const requirements=env=>env.replace(/^iOS ([\d.]+) 及以上$/, 'iOS [$1, +∞)')

function manualPage(m){
  const {kind,states,topic}=m.demo
  const code=(lang,txt)=>`<div class="code"><details open><summary>${lang}</summary><pre><code>${esc(txt)}</code></pre></details><button class="copy" aria-live="polite">复制</button></div>`
  const link=(url,text)=>url?`<a href="${esc(url)}" ${external}>${text} ${icon('external',15)}</a>`:''
  return `${meta(m.name,true)}
<section id="overview" class="hero">
<div><p class="eyebrow">${profile.name}　/　手工接入</p>
<h1>${esc(m.title)}</h1>
<p class="intro">${esc(m.summary)}</p>
<div class="stats">${chip('本地版本',esc(m.version))}${chip('iOS 版本',esc(requirements(m.env).slice(4)))}${chip('锁定版本',m.locked?'一致':'待核')}</div></div>
<figure class="stage" data-demo="${esc(JSON.stringify(m.demo))}" data-color="${profile.accent}">
<figcaption>${esc(topic)} <span>交互模拟</span></figcaption>
<div class="model"><div class="fallback">${esc(states[0].display)}</div><canvas tabindex="0" aria-label="${esc(topic)}。使用方向键切换，回车操作，Home 重置。"></canvas></div>
<div class="controls"><div class="readout"><small>切换示例</small><output aria-live="polite">${esc(states[0].result)}</output></div><div class="steps"><button class="prev" aria-label="上一项">${kind==='wheel'?'↑':'‹'}</button><button class="next" aria-label="下一项">${kind==='wheel'?'↓':'›'}</button><button class="act">${esc(states[0].action)}</button></div></div>
</figure>
</section>
<section class="block" id="usage"><h2>接入示例</h2>
<div class="notes"><div><h3>宿主依赖声明</h3><p>在当前工程的 Podfile.deps 中使用此路径。组件适用于 ${esc(requirements(m.env))}，宿主和传递依赖可能有更高要求。</p>${code('Podfile.deps',m.install)}</div>
<div><h3>${esc(m.name)} 使用说明</h3><p>${esc(m.usage)}</p>${m.example?code(m.language==='Swift'?'Swift':'Objective-C',m.example):''}</div></div></section>
<section class="block" id="source"><h2>清单与来源</h2>
<p>本页记录 ${profile.name} 对 ${esc(m.dependency)} 的本地接入方式。版本取自当前 Podspec。生成时核对本机 Podfile.lock，锁文件缺失或版本不符时标为待核。手工包不计入自建组件的工程评分。</p>
<div class="links">${link(m.spec,'Podspec')}${link(m.readme,'组件 README')}${link(m.homepage,'上游项目')}${link('../../../Podfile.deps','宿主清单')}</div>
</section>
${end(true)}`
}

function card(m){
  const [label,color,symbol]=groups[m.group]
  const env=requirements(m.env.split(' · ')[0])
  return `<a class="card" data-group="${m.group}" data-source="${m.origin}" data-score="${m.score??-1}" data-deps="${esc(m.deps||'')}" style="--color:${color}" href="${esc(m.href)}" ${external} aria-label="在新窗口查看 ${esc(m.name)} · ${esc(m.title)}">
<div class="card-head"><span class="glyph">${icon(symbol,21)}</span><div><h3>${esc(m.name)}</h3><div class="purpose">${esc(m.title)}</div></div>${icon('external')}</div>
<p>${esc(m.summary)}</p>
<div class="card-meta"><span>v${esc(m.version)}</span><span>${esc(env)}</span><span>${sourceName[m.origin]}</span>${m.score!=null?`<b title="接入就绪度">${m.score} 分</b>`:''}</div>
<span class="category" hidden>${label}</span></a>`
}

function directory(rows){
  const sources=Object.keys(sourceName).filter(k=>rows.some(x=>x.origin===k))
  const total=k=>rows.filter(m=>m.origin===k).length
  const sections=groups.map(([label,color],i)=>({label,color,i,n:rows.filter(m=>m.group===i).length})).filter(g=>g.n)
  const stats=profile.pub?[['本地 Pub',rows.length],['功能分类',sections.length],['鸿蒙专版',rows.filter(m=>m.ohos).length]]:
    [['收录组件',rows.length],['本地自建',total('local')],total('shared')?['共享引用',total('shared')]:['手工接入',total('manual')]]
  const bySource=sources.map(k=>sourceName[k]+' '+total(k)+' 个').join('，')
  const counts=sections.map(g=>`<button class="key" data-group="${g.i}" style="--color:${g.color}" aria-pressed="false"><i></i>${g.label}<b>${g.n}</b></button>`).join('')
  const intro=profile.platform==='OC'&&!total('local')?'查看本分支通过本地路径接入的依赖及使用示例。':
    profile.pub?'按用途查找本地 Dart 包与 Flutter 插件，核对 SDK 要求、平台差异和接入方式。':
    total('shared')?'一起查阅 SwiftUI 本地组件和来自 Swift UIKit 的共享组件，按用途查看接入示例与验证记录。':
    profile.platform==='OC'?'按用途浏览拆分后的 Objective-C 组件，区分本地开发模块和手工引入的依赖。':'查找 Swift UIKit 的控件、媒体与基础能力，查看依赖、接入示例和验证记录。'
  return `${meta(brand+(branch?' · '+branch:'')+' · 组件库')}
<section class="hero" id="overview">
<div><p class="eyebrow">${profile.label}</p><h1>${title}</h1>
<p class="intro">${intro}</p><div class="stats">${stats.map(s=>chip(...s)).join('')}</div></div>
<figure class="plot" aria-label="功能分类分布">
<div class="donut"><div class="flat" aria-hidden="true"></div><canvas aria-hidden="true"></canvas>
<div class="center"><strong>${rows.length}</strong><span>全部组件</span></div></div>
<div class="legend"><figcaption>按用途筛选</figcaption>${counts}</div>
</figure></section>
<section id="directory" class="block">
<div class="dock"><div class="title"><h2>组件目录 <span id="count" aria-live="polite">${rows.length}</span></h2>
<div class="tools"><label class="search">${icon('search')}<input id="query" aria-label="搜索组件" type="search" placeholder="搜索名称、用途或依赖" autocomplete="off"></label>
${sources.length>1?`<select id="origin" aria-label="筛选来源"><option value="">全部来源</option>${sources.map(k=>`<option value="${k}">${sourceName[k]}</option>`).join('')}</select>`:''}
<select id="sort" aria-label="排序方式"><option value="asc">名称 A–Z</option><option value="desc">名称 Z–A</option>${total('local')?'<option value="score">评分从高到低</option>':''}</select>
<div class="modes"><button data-view="grid" aria-label="卡片视图" aria-pressed="true">${icon('grid',17)}</button><button data-view="list" aria-label="列表视图" aria-pressed="false">${icon('list',18)}</button></div></div></div>
<div class="filters"><button data-group="" aria-pressed="true">全部</button>${sections.map(g=>`<button data-group="${g.i}" aria-pressed="false">${g.label}</button>`).join('')}<button id="clear" hidden>清空筛选</button></div></div>
<div id="items" data-view="grid">${rows.map(card).join('\n')}</div>
<div class="empty" hidden><h3>没有匹配的组件</h3><p>试试其他关键词，或清除当前筛选条件。</p><button id="reset">显示全部</button></div>
</section>
<section class="block" id="scope"><h2>收录说明</h2>
<div class="notes"><div><h3>${icon('layers')} 组件来源</h3><p>${bySource}。${profile.note}</p></div>
<div id="storage"><h3>${icon('database')} 数据库与版本</h3><p>本目录读取组件清单生成静态页面，无需数据库。版本以各包${profile.pub?'的 pubspec.yaml':'的 Podspec'} 为准。${total('local')?'自建组件的分数反映接入就绪度，测试条件和存储方案见各组件官网。':'手工接入页提供依赖声明、接口示例和锁定版本，未对第三方框架评分。'}</p></div></div>
</section>
${end(false)}`
}

// README 只同步有标记的目录和统计，保留正文及手写的 Flutter 包说明。
function guide(rows){
  const md=read(join(base,'README.md'))
  const blocks=[...md.matchAll(/<!-- catalog -->[\s\S]*?<!-- \/catalog -->/g)]
  if(blocks.length!==1)throw Error('请核对目录 README 的 catalog 标记')
  const kinds=Object.keys(sourceName)
  const stats=kinds.map(k=>[k,rows.filter(m=>m.origin===k).length]).filter(([,n])=>n)
    .map(([k,n])=>sourceName[k]+' '+n+' 个').join('，')
  const name=brand+(branch?' · '+branch:'')
  const online='https://jobskits.github.io/Jobs'+profile.platform+'BaseConfigDemo/'+(branch?branch+'/':'')+basename(base)+'/'
  const lines=['<!-- catalog -->','**['+name+' 汇总官网]('+online+')** · [本地目录](./.官网/index.html)　共 '+rows.length+' 个组件，'+stats+'。可按功能和名称筛选，点击组件在新标签页查看详情。顶栏可并排选择主题和语言，默认跟随系统，浏览器允许时会保留选择。']
  if(!profile.pub){
    lines.push('','| 组件 | 用途 | 使用方式 | 官网 |','| --- | --- | --- | --- |')
    for(const k of kinds){
      for(const m of rows.filter(row=>row.origin===k)){
        const manual=k==='manual'
        const path=relative(base,join(web,m.href))
        const link=path.startsWith('../')?path:'./'+path
        const doc=manual?relative(base,join(web,'接入',m.spec)):link.replace(/\.官网\/index\.html$/,'README.md')
        const label=manual?'手工接入':k==='local'?'本地组件':'共享路径'
        const url=manual?online+m.href:(k==='shared'?'https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsSwiftModules/':online)+encodeURIComponent(m.name)+'/'
        lines.push('| [`'+m.name+'`](<'+doc+'>) | '+m.title.replaceAll('|','\\|')+' | '+label+' | ['+(manual?'接入说明':'查看官网')+'](<'+url+'>) · [本地](<'+link+'>) |')
      }
    }
  }
  lines.push('<!-- /catalog -->')
  let result=md.replace(blocks[0][0],()=>lines.join('\n'))
  if(profile.pub)for(const m of rows){
    const link='./'+relative(base,join(web,m.href))
    const prefix='[官网]('+online+encodeURIComponent(m.name)+'/) · '
    result=result.replace('[官网]('+link+')',prefix+'[本地]('+link+')')
  }
  const count=result.split('\n').filter(line=>line.trim()&&!/^\s*(#|```|~~~)/.test(line)).length
  return result.replace(/当前总行数：\d+（有效行/,'当前总行数：'+count+'（有效行')
}

export function buildCatalog(check=false){
  const rows=inventory()
  const files=new Map([['index.html',directory(rows)],['../README.md',guide(rows)]])
  for(const m of rows.filter(m=>m.origin==='manual'))files.set(m.href,manualPage(m))
  for(const file of ['Site.css','Three.js','Directory.js','LanguageData.js','Language.js']){
    if(!existsSync(join(web,file)))throw Error('缺少目录资源 '+file)
  }
  const detail=join(web,'接入')
  if(existsSync(detail)){
    if(lstatSync(detail).isSymbolicLink())throw Error('不跟随接入目录符号链接')
    for(const file of readdirSync(detail))if(file.endsWith('.html')&&!files.has('接入/'+file))throw Error('请确认已移除的依赖页面 '+file)
  }
  for(const [name,text] of files){
    const file=join(web,name)
    if(lstatSync(file,{throwIfNoEntry:false})?.isSymbolicLink())throw Error('不写入符号链接 '+name)
    if(existsSync(file)&&read(file)===text)continue
    if(check)throw Error('需要更新 '+file)
    mkdirSync(dirname(file),{recursive:true})
    writeFileSync(file,text)
  }
  console.log(check?'目录校验':'目录生成',title,rows.length,'个组件')
}
if(process.argv[1]&&realpathSync(process.argv[1])===fileURLToPath(import.meta.url)){
  if(process.argv.slice(2).some(arg=>arg!=='--check'))throw Error('使用 node 生成目录.mjs [--check]')
  buildCatalog(process.argv.includes('--check'))
}
