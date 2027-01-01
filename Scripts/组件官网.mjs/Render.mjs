import {requirements} from './VersionRange.mjs'
import {organize} from './Notes.mjs'
import {demoFor} from './Demos.mjs'
import {read,block} from './Component.mjs'
import {marked} from 'marked'
import {build} from 'esbuild'
import {chromium} from 'playwright-core'
import {join} from 'node:path'
import {createRequire} from 'node:module'
import {existsSync} from 'node:fs'

const here=import.meta.dirname
const require=createRequire(import.meta.url)
const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const css=read(join(here,'Site.css'))
const githubCSS=read(join(here,'GitHub.css'))
const menu=[['environment','适用环境'],['install','接入示例'],['design','架构与流程'],['score','工程评分']]
const ext='target="_blank" rel="noopener noreferrer"'

export async function bundle() {
  const result=await build({
    stdin:{contents:"import './Reader.js';import {start} from './Logo.js';start()",resolveDir:here},
    bundle:true,format:'iife',minify:true,write:false,target:'es2020',legalComments:'inline'
  })
  const license=read(join(here,'node_modules/three/LICENSE'))
  return '/*! Three.js r180\n'+license+'*/\n'+result.outputFiles[0].text
}

export async function browser() {
  const launch=process.env.CHROME_PATH ? {executablePath:process.env.CHROME_PATH}:{channel:'chrome'}
  const engine=await chromium.launch({headless:true,...launch})
  const page=await engine.newPage({offline:true})
  await page.route('**/*',route=>route.abort())
  await page.addScriptTag({path:require.resolve('dompurify').replace('purify.cjs.js','purify.min.js')})
  await page.addScriptTag({path:join(here,'node_modules/mermaid/dist/mermaid.min.js')})
  return {engine,page}
}

function legacy(md){
  // 仅清理 Markdown 页眉和导航。代码中的 # 注释、分隔线和缩进要逐字保留。
  const tokens=marked.lexer(md.replace(block,''),{gfm:true})
  return marked.parser(tokens.filter(t=>t.type!=='hr'&&!(t.type==='heading'&&t.depth===1)),{gfm:true})
    .replace(/<iframe\b[\s\S]*?<\/iframe>/gi,'')
    .replace(/<a [^>]*href="#(?:前言|🔚)"[^>]*>.*?<\/a>/g,'')
    .replace(/<p>\s*\[toc\]\s*<\/p>|<p>\s*当前总行数：[^<]*<\/p>/gi,'')
    .replace(/<a href="https?:\/\/example\.local\/[^"]*">([^<]*)<\/a>/g,'$1')
}

async function renderDiagrams(page,graphs,documentHTML) {
  return page.evaluate(async({graphs,documentHTML})=>{
    const c=document.createElement('article')
    c.innerHTML=DOMPurify.sanitize(documentHTML,{
      USE_PROFILES:{html:true},FORBID_TAGS:['style','img','audio','video','input','button','form','textarea','select','source'],
      FORBID_ATTR:['style','class','name','srcset'],ALLOW_DATA_ATTR:false
    })
    for(const el of c.querySelectorAll('summary')){
      const label=document.createElement('strong')
      label.append(...el.childNodes)
      el.replaceWith(label)
    }
    for(const el of c.querySelectorAll('details')) el.replaceWith(...el.childNodes)
    const langs=Array.from(documentHTML.matchAll(/<pre(?: [^>]*)?>(?:<code class="language-([\w.+-]+)")?/gi),v=>v[1]||'代码')
    c.querySelectorAll('pre').forEach((el,i)=>el.setAttribute('data-lang',langs[i]))
    c.querySelectorAll('[id]').forEach(el=>el.id='doc-'+el.id)
    c.querySelectorAll('a[href]').forEach(el=>{
      const href=el.getAttribute('href')
      if(/^GitHub(?:\s|$)/i.test(el.textContent.trim()))el.classList.add('github-mark')
      if(href==='./.官网/index.html'){el.setAttribute('href','#top')} else if(href.startsWith('#')){
        el.setAttribute('href',href==='#前言'?'#top':href==='#🔚'?'#bottom':href==='#component-guide'?'#install':'#doc-'+href.slice(1))
      } else if(/^https?:\/\//.test(href)||!/^(?:\/|[a-z]+:)/i.test(href)){
        if(!href.startsWith('http')) el.setAttribute('href','../'+href)
        el.target='_blank'
        el.rel='noopener noreferrer'
      } else el.removeAttribute('href')
    })
    const svg=[]
    for(const [i,graph] of graphs.entries()){
      mermaid.initialize({startOnLoad:false,securityLevel:'strict',theme:'base',deterministicIds:true,deterministicIDSeed:'jobs',
        themeVariables:{fontFamily:'Arial, sans-serif',fontSize:'16px',primaryColor:'#ebf0ff',primaryBorderColor:'#546dcc',primaryTextColor:'#132756',lineColor:'#6c82b2'},
        flowchart:{htmlLabels:false,useMaxWidth:false,curve:'basis',nodeSpacing:26,rankSpacing:30,padding:13}})
      const result=await mermaid.render('diagram'+i,graph)
      const el=new DOMParser().parseFromString(result.svg,'image/svg+xml').documentElement
      if(el.localName!=='svg')throw Error('图形输出无效')
      el.removeAttribute('width')
      el.removeAttribute('height')
      el.removeAttribute('style')
      svg.push(el.outerHTML)
    }
    return {svg,article:c.innerHTML}
  },{graphs,documentHTML})
}

function chart(title,svg,source) {
  return `<div class="chart"><div class="chartbar"><strong>${title}</strong>
<div class="tools"><output>100%</output><button aria-label="缩小">−</button><button aria-label="适应窗口">⊡</button><button aria-label="放大">+</button></div></div>
<div class="viewport" tabindex="0" aria-label="${title}，加减键缩放，方向键平移，数字零复位">${svg}</div>
${code('Mermaid 源码',source,false)}</div>`
}

function code(lang,text,open=true) {
  const escaped=esc(text).replace(/[ \t]+(?=\n)/g,w=>w.replaceAll(' ','&#32;').replaceAll('\t','&#9;'))
  return `<div class="code"><details${open?' open':''}><summary>${esc(lang)}</summary><pre><code>${escaped}</code></pre></details><button type="button" class="copy" aria-live="polite">复制</button></div>`
}

function dependencyList(links){
  if(!links.length)return ''
  const groups=[]
  for(const [kind,label] of [['owned','自建 · 官网'],['external','外援 · GitHub']]){
    const entries=links.filter(item=>item.kind===kind)
    if(!entries.length)continue
    const anchors=entries.map(({name,href})=>'<a class="dependency" href="'+esc(href)+'" '+ext+'>'+esc(name)+'</a>')
    groups.push('<div class="dep-group '+kind+'"><span class="dep-label">'+label+'</span><div class="dep-links">'+anchors.join('')+'</div></div>')
  }
  return '<div class="dependencies"><b>清单依赖</b><div>'+groups.join('')+'</div></div>'
}

function environment(m){
  const cards=[[m.version,'组件版本']]
  for(const constraint of requirements(m.runtime).split(' · ')){
    const [platform,...range]=constraint.split(' ')
    cards.push([range.join(' '),platform+' 版本'])
  }
  cards.push([String(m.deps.length),'清单依赖数'])
  return `<div class="facts">${cards.map(([value,label])=>`<div><strong>${esc(value)}</strong>${esc(label)}</div>`).join('')}</div>
<div class="conditions"><p><b>运行条件</b>${esc(requirements(m.variant||m.runtime))}</p>
${dependencyList(m.links)}
<p id="storage"><b>数据库与版本</b>${esc(m.storage)}</p></div>`
}

export async function site(page,m,md,dir) {
  const markup=legacy(md)
  const graphs=[...m.graphs]
  if (/^flowchart LR\b/.test(graphs[1])) graphs.push(graphs[1].replace(/^flowchart LR/,'flowchart TD'))
  const {svg,article}=await renderDiagrams(page,graphs,markup)
  const detail=article.replace(/href="\.\.\/([^"]+)"/g,(match,href)=>{
    const file=decodeURI(href.split('#')[0])
    if(file.startsWith('../'))return ''
    return existsSync(join(dir,file))?match:''
  })
  const {sections,blocks}=await page.evaluate(organize,{html:detail,meta:{
    name:m.name,folder:m.folder,version:m.version,platform:m.runtime.split(' · ')[0].replace(' 及以上',''),
    summary:m.summary,install:m.install,example:m.example,storage:m.storage,note:m.note,instruction:m.instruction,graphs:m.graphs
  }})
  function group(i,content){
    const notes=sections[menu[i][0]].replace(/<!--code-(\d+)-->/g,(_,id)=>{
      const {value,lang}=blocks[id-1]
      return code(lang,value,value.split('\n').length<=14)
    })
    const [id,label]=menu[i]
    return `<section id="${id}"><h2>${label}</h2>${content}${notes}</section>`
  }
  const [primary,light]=m.pub?['#006656','#60e6c9']:m.platform==='Swift'?['#234cd0','#98b3ff']:['#ab3a1b','#ffa487']
  const demo=demoFor(m)
  const hasGitHub=m.links.some(link=>link.kind==='external')||detail.includes('class="github-mark"')
  const wheel=demo.kind==='wheel'
  const badge=m.pub?'Dart / Flutter':m.platform+' / iOS'
  return `<!doctype html>
<html lang="zh-CN" data-mode="system" style="--primary:${primary};--light:${light}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="${esc(m.summary)}">
<title>${esc(m.name)}</title>
<script>try{const mode=localStorage.getItem('jobs-component-theme');if(['light','dark'].includes(mode))document.documentElement.dataset.mode=mode}catch{}</script>
<style>${css}${hasGitHub?githubCSS:''}</style>
<script defer src="./Site.js"></script>
</head>
<body id="top">
<header><div class="bar wrap"><a class="brand" href="#top"><svg aria-hidden="true" viewBox="0 0 36 36" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round"><path d="M2 10 18 2 34 10 18 18Z" fill="currentColor"/><path d="m2 18 16 8 16-8M2 26l16 8 16-8"/></svg><span>${esc(m.name)}</span></a>
<nav aria-label="章节">${menu.map(([id,title])=>'<a href="#'+id+'">'+title+'</a>').join('')}</nav>
<label class="theme" title="切换主题">
<svg class="theme-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path class="system" d="M3 4h18v13H3zM8 21h8m-4-4v4"/><path class="light" d="M17 12a5 5 0 1 1-10 0 5 5 0 0 1 10 0M12 2v2m0 16v2M2 12h2m16 0h2M5 5l1.5 1.5m11 11L19 19M5 19l1.5-1.5m11-11L19 5"/><path class="dark" d="M20.5 14A9 9 0 0 1 10 3.5 9 9 0 1 0 20.5 14Z"/></svg>
<span class="theme-label" aria-hidden="true"><span class="system">跟随系统</span><span class="light">白天</span><span class="dark">黑夜</span></span>
<svg class="chevron" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-linecap="round" stroke-width="1.7" aria-hidden="true"><path d="m4 6 4 4 4-4"/></svg>
<select id="theme" aria-label="主题"><option value="system" selected>跟随系统</option><option value="light">白天</option><option value="dark">黑夜</option></select>
</label>
</div></header>
<main class="wrap">
<div class="hero">
<div><div class="kicker">${badge}　·　v${esc(m.version)}</div>
<h1>${esc(m.title)}</h1><div class="pkg">${esc(m.name)}</div>
<p class="intro">${esc(m.summary)}</p>
<div class="actions"><a href="#install">开始接入　↗</a><a href="#design">查看架构　↓</a></div></div>
<figure class="stage"${demo.door?' data-door="'+esc(demo.door)+'"':''} data-demo="${esc(JSON.stringify(demo))}" data-color="${primary}">
<figcaption class="caption">${esc(demo.topic)} <span>交互模拟</span></figcaption>
<div class="model"><div class="fallback">${esc(demo.states[0].display)}</div>
<canvas tabindex="0" aria-label="${esc(demo.topic)}，${wheel?'上下拖动选择，回车确认':'点按或拖动切换状态'}，方向键切换，Home 复位"></canvas></div>
<div class="controls"><div class="readout"><small>${wheel?'上下拖动或滚动选择':'点按模型或拖动切换'}</small><output aria-live="polite">${esc(demo.states[0].result)}</output></div>
<div class="steps"><button class="prev" aria-label="上一项">${wheel?'↑':'‹'}</button><button class="next" aria-label="下一项">${wheel?'↓':'›'}</button><button class="act">${esc(demo.states[0].action)}</button></div></div>
</figure></div>
${group(0,environment(m))}
${group(1,`<div class="columns"><div><h3>安装到宿主${m.pub?'':' <a class="installer" href="https://cocoapods.org/" '+ext+'>CocoaPods ↗</a>'}</h3><p>${esc(m.instruction)}</p>${code(m.pub?'pubspec.yaml':'Podfile',m.install)}${m.bazel?`
<h3>Swift Package Manager <a class="installer" href="../Package.swift" ${ext}>Package.swift ↗</a></h3><p>${esc(m.packageUse)}</p>
<h3>Bazel</h3><p>在 OC byPods 工程根目录运行。首次构建先执行 <code>./bazelw run //:install_ocr</code>，再执行 <code>./bazelw run //:prepare</code>。</p>${code('Shell',m.bazel)}`:''}</div>
<div><h3>调用示例</h3><p>${esc(m.note)}</p>${code(m.lang,m.example)}</div></div>`)}
${group(2,'<div class="charts">'+chart('架构图',svg[0],m.graphs[0])+chart('关键流程',svg[1]+(svg[2]??''),m.graphs[1])+'</div>')}
${group(3,`<div class="marks"><div><strong>接入就绪度</strong><div class="total">${m.score}<small> / 100</small></div><p class="rubric">${m.rubric}</p>${m.evidenceTitle?' <a href="./验证记录.json" '+ext+'>查看'+esc(m.evidenceTitle)+' ↗</a>':''}</div>
<div>${m.scores.map(([title,value,max,why,gap])=>`<div class="row"><strong>${esc(title)}</strong><span class="points">${value} / ${max}</span><div>${esc(why)}${gap?'<mark>'+esc(gap)+'</mark>':''}</div></div>`).join('')}</div></div>`)}
</main>
<footer class="wrap" id="bottom"><span>${esc(m.name)} · ${esc(m.version)}</span><span>Three.js r180 · Mermaid 11.17.2</span><a href="../README.md" ${ext}>README.md ↗</a></footer>
<div class="jump" hidden><button aria-label="回到顶部">↑</button><button aria-label="到底部">↓</button></div>
</body></html>
`
}
