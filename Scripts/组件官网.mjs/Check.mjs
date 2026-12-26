import {existsSync} from 'node:fs'
import {dirname,resolve} from 'node:path'
import {pathToFileURL} from 'node:url'
import {demoFor} from './Demos.mjs'

// 在独立的离线页面检查实际分发文件。拦截复制请求，避免覆盖用户剪贴板。
export async function checkPage(page,file,m) {
  for(const item of m.links){
    if(item.kind==='owned'&&!existsSync(resolve(dirname(file),item.href)))throw Error('找不到依赖官网 '+item.name)
  }
  await page.goto(pathToFileURL(file).href)
  await page.evaluate(async({name,score,demo,links})=>{
    const one=selector=>document.querySelector(selector)
    const many=selector=>Array.from(document.querySelectorAll(selector))
    function check(value,reason){
      if(!value)throw Error(reason)
    }
    check(document.title===name&&one('.brand').textContent===name,'组件名不一致')
    check(!one('#reference, h2 small')&&many('main > section').length===4,'章节未合并或仍含序号')
    check(many('nav a').length===4&&many('nav a').every(a=>one(a.hash+' > h2')?.textContent===a.textContent),'导航与章节不一致')
    check(many('article').every(a=>!a.closest('details')&&a.closest('main>section')),'正文被折叠或未归入对应章节')
    check(many('a[href^="#"]').every(a=>document.getElementById(decodeURIComponent(a.hash.slice(1)))),'存在失效的章节链接')
    check(many('.facts > div').every(el=>getComputedStyle(el).textAlign==='center'),'卡片内容未居中')
    check(many('details').every(node=>node.closest('.code')&&node.querySelector('pre code')),'只允许折叠代码')
    check(many('.facts strong').length>=3,'环境卡片缺失')
    check(many('.points').reduce((sum,node)=>sum+parseInt(node.textContent),0)===score,'分数不一致')
    check(many('pre').length===many('.code .copy').length,'缺少复制按钮')
    const deps=many('.dependencies a.dependency')
    check(deps.length===links.length,'清单依赖数不一致')
    for(const {name,kind,href} of links){
      const link=deps.find(a=>a.textContent===name)
      check(link?.closest('.'+kind)&&link.getAttribute('href')===href&&link.target==='_blank'&&
        link.relList.contains('noopener')&&link.relList.contains('noreferrer'),'依赖跳转或归属错误 '+name)
    }
    const own=one('.owned .dependency'),external=one('.external .dependency')
    if(own&&external)check(getComputedStyle(own).color!==getComputedStyle(external).color,'依赖类别颜色相同')
    let content
    Object.defineProperty(navigator,'clipboard',{value:{writeText:async text=>{content=text}}})
    for(const block of many('.code')){
      const fold=block.querySelector('details')
      fold.open=false
      content=null
      block.querySelector('.copy').click()
      await Promise.resolve()
      check(content===block.querySelector('code').textContent&&!fold.open,'折叠后复制失败')
      fold.open=true
    }
    for(const [i,state] of demo.states.entries()){
      check(+one('.stage').dataset.state===i&&one('.act').textContent===state.action&&
        one('.readout output').textContent===state.result,'演示与状态不一致')
      one('.act').click()
      if(demo.kind==='wheel'){
        check(one('.readout output').textContent.includes(state.display),'滚轮返回值不一致')
        one('.next').click()
      }
    }
    check(one('.stage').dataset.state==='0','演示无法重置')
  },{name:m.name,score:m.score,demo:demoFor(m),links:m.links})
  for(const width of [375,1280]){
    await page.setViewportSize({width,height:880})
    const fits=await page.evaluate(()=>{
      const rect=s=>document.querySelector(s).getBoundingClientRect()
      return document.documentElement.scrollWidth<=innerWidth+1&&rect('.act').bottom<=rect('#environment').top
    })
    if(!fits)throw Error(width+'px 下正文或演示按钮溢出')
  }
}
