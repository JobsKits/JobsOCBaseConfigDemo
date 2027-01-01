// 同仓只部署一次，保证各子站和原有站点共存。
import assert from 'node:assert/strict'
import {existsSync,realpathSync,writeFileSync} from 'node:fs'
import {join,resolve} from 'node:path'
import {exportSites} from './Export.mjs'

const host=resolve(import.meta.dirname,'../..')
if(!process.argv[2])throw Error('请指定 Pages 输出目录')
const target=resolve(process.argv[2])
const current=exportSites(host,target)
console.log(current)
const home=join(target,'index.html')
if(current.platform==='Swift'){
  assert(existsSync(home),'请先构建 Swift 主站')
}else if(current.platform==='OC'){
  // 两条分支可以分批迁移，配对分支沿用其实际目录。
  const pairedRoot=realpathSync(join(host,'paired'))
  const pairedSite=['JobsOCModules','JobsModules','JobsByPods'].some(dir=>existsSync(join(pairedRoot,dir,'.官网')))?'.官网':'官网'
  const paired=exportSites(pairedRoot,target,pairedSite)
  assert.equal(paired.platform,'OC')
  assert.notEqual(paired.branch,current.branch)
  console.log(paired)
  const cards=[current,paired].sort((a,b)=>b.local-a.local).map(({branch,route,manual,local})=>
    '<a href="./'+(existsSync(join(host,branch===current.branch?'.官网':'paired/'+pairedSite,'index.html'))?branch+'/':route)+'"><strong>'+branch+' <span>↗</span></strong><small>'+
    (local?local+' 个自建组件 · ':'')+manual+' 个手工接入组件</small></a>')
  writeFileSync(home,`<!doctype html>
<html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>OC/JobsOCModules</title>
<script>try{const v=localStorage.getItem('jobs-component-theme');if(['light','dark'].includes(v))document.documentElement.dataset.mode=v}catch{}</script>
<script defer src="./${current.route}LanguageData.js"></script>
<script defer src="./${current.route}Language.js"></script>
<style>
:root{color-scheme:light dark;font:16px system-ui;color:light-dark(#172134,#f1f3fa);background:light-dark(#f8fafc,#10141e)}
[data-mode=light]{color-scheme:light}[data-mode=dark]{color-scheme:dark}
header{display:flex;justify-content:flex-end;position:sticky;top:0;padding:16px 0;background:light-dark(#f8fafc,#10141e)}
body{margin:auto;max-width:48rem;padding:0 6vw}main{padding:8vh 0}h1{font-size:clamp(26px,6vw,56px);letter-spacing:-.04em;margin:.2em 0 1em}
nav{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(250px,100%),1fr));gap:16px}
a{display:grid;gap:18px;padding:26px;color:inherit;text-decoration:none;border:1px solid light-dark(#d5dce8,#45485a);border-radius:14px;background:light-dark(white,#1f2636)}
p,a span,a:hover{color:light-dark(#ac3a1a,#ffaa88)}strong{font-size:24px}a span{float:right}small{font-size:15px}
</style><header><select id="theme" aria-label="主题"><option value="system">跟随系统</option><option value="light">白天</option><option value="dark">黑夜</option></select></header>
<script>
const theme=document.getElementById('theme')
theme.value=document.documentElement.dataset.mode||'system'
theme.onchange=()=>{
  document.documentElement.dataset.mode=theme.value
  try{localStorage.setItem('jobs-component-theme',theme.value)}catch{}
}
</script>
<main><p>Objective-C · <b>选择分支</b></p><h1>OC/JobsOCModules</h1><nav aria-label="选择分支">${cards.join('')}</nav></main></html>`,{flag:'wx'})
}else{
  const route='./'+current.route
  writeFileSync(home,'<!doctype html><html lang="zh-CN"><meta charset="utf-8"><title>'+current.platform+' 组件目录</title>'+
    '<meta http-equiv="refresh" content="0;url='+route+'"><a href="'+route+'">浏览组件目录</a></html>',{flag:'wx'})
}
