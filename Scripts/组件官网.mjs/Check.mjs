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
  await page.evaluate(async({name,title,score,demo,links})=>{
    const one=selector=>document.querySelector(selector)
    const many=selector=>Array.from(document.querySelectorAll(selector))
    function check(value,reason){
      if(!value)throw Error(reason)
    }
    const language=one('header #language-choice')
    const codes=['system','zh-CN','zh-TW','bo','en','ja','fr','es','de','ru','ko']
    check(language&&Array.from(language.options,opt=>opt.value).join()===codes.join(),'语言选项不完整')
    const navigation=new Set()
    const example=one('pre code').textContent
    // 切回简体再校验演示原文。避免依赖维护机的系统语言。
    for(const code of [...codes.slice(2),'zh-CN']){
      language.value=code
      language.dispatchEvent(new Event('change',{bubbles:true}))
      check(document.documentElement.lang===code,'语言未生效 '+code)
      navigation.add(one('nav').textContent)
      check(many('nav a').every(a=>one(a.hash+' > h2')?.textContent===a.textContent),'译文导航与章节不符 '+code)
      check(one('pre code').textContent===example,'代码示例被改写 '+code)
      if(code==='en')check(one('h1').textContent===window.jobsSiteWords[title]?.[2],'组件标题未随语言更新')
    }
    check(navigation.size===10,'导航未完整翻译')
    for(const el of [one('h1'),one('.intro')]){
      const row=window.jobsSiteWords[el.textContent.trim()]
      check(row?.length===9&&row.every(text=>text.trim()),'组件标题或简介缺少译文')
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
    const calls=many('.code').filter(el=>el.matches('#install > .columns > div:last-child .code')||/^(swift|objc|objective-c|dart)$/i.test(el.querySelector('summary').textContent))
    check(calls.length&&calls.length===many('.try-example').length,'示例体验按钮数量不符')
    for(const el of calls){
      // 仅拦截同一行内的闭包，保留字典、插值、函数类型与捕获列表。
      const lang=el.querySelector('summary').textContent.toLowerCase()
      const pattern=lang==='swift'?/\{(?:[^{}\n]*?\bin[ \t]+|[ \t]*(?:\$\d|print\(|return[ \t]|[A-Za-z_]\w*[.(]))[^{}\n]*\}/:
        lang==='dart'?/\)[ \t]*(?:async[ \t]*)?\{[^{}\n]*\}/:
        ['objc','objective-c'].includes(lang)?/\^[ \t]*(?:\([^{}\n]*\))?[ \t]*\{[^{}\n]*\}/:null
      if(pattern)check(!pattern.test(el.querySelector('code').textContent),'请展开单行闭包并缩进正文')

      const button=el.querySelector('.try-example')
      button.click()
      const preview=one('dialog.preview[open]')
      check(preview?.querySelector('.preview-content output')?.textContent.trim(),'体验缺少初始结果')
      const next=preview.querySelector('.next')
      if(next){
        const stage=preview.querySelector('.stage'),before=stage.dataset.state
        next.click()
        check(stage.dataset.state!==before,'体验操作未更新状态')
      }
      if(preview.querySelector('[role=spinbutton]')){
        const input=preview.querySelector('[role=spinbutton]')
        input.dispatchEvent(new KeyboardEvent('keydown',{key:'ArrowDown'}))
        preview.querySelector('.brp-bar button:last-child').click()
        const result=preview.querySelector('output')
        check(result.textContent.includes('→'),'确认未返回选择结果')
        preview.querySelector('.brp-bar button:first-child').click()
        check(/取消|cancelled/.test(result.textContent),'未呈现取消状态')
      }
      await new Promise((resolve,reject)=>{
        const timeout=setTimeout(()=>reject(Error('体验关闭超时')),3000)
        preview.addEventListener('close',()=>{clearTimeout(timeout);resolve()},{once:true})
        preview.close()
      })
    }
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
  },{name:m.name,title:m.title,score:m.score,demo:demoFor(m),links:m.links})
  for(const width of [375,1280]){
    await page.setViewportSize({width,height:880})
    const fits=await page.evaluate(()=>{
      const rect=s=>document.querySelector(s).getBoundingClientRect()
      const [first,second]=Array.from(document.querySelectorAll('#install > .columns > div'),node=>node.getBoundingClientRect())
      return first.bottom<second.top&&Math.abs(first.left-second.left)<1&&Math.abs(first.width-second.width)<1&&
        document.documentElement.scrollWidth<=innerWidth+1&&rect('.act').bottom<=rect('#environment').top
    })
    if(!fits)throw Error(width+'px 下正文或演示按钮溢出')
  }
}
