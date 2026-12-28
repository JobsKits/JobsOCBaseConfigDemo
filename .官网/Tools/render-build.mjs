// Pre-render only the three build routes. Serving a page needs no renderer, CDN or npm.
import {createRequire} from 'node:module'
import {readFileSync,writeFileSync} from 'node:fs'
import {fileURLToPath} from 'node:url'
import {resolve} from 'node:path'
import assert from 'node:assert/strict'

const {chromium}=createRequire(import.meta.url)('playwright-core')
const root=fileURLToPath(new URL('../../',import.meta.url))
const file=resolve(root,'.官网/index.html')
const source=readFileSync(file,'utf8')
const runtime=resolve(root,'Libs/OCBaseConfig/JobsMixFunc/JobsOCMarkdown/Resource/JobsOCMarkdownResources.bundle/Vendor/mermaid.min.js')
const browser=await chromium.launch({
  ...(process.env.CHROME_PATH ? {executablePath:process.env.CHROME_PATH} : {channel:'chrome'}),
  headless:true
})
try {
  const page=await browser.newPage({offline:true})
  await page.addScriptTag({path:runtime})
  const diagrams=await page.evaluate(async html=>{
    const doc=new DOMParser().parseFromString(html,'text/html')
    const diagrams=[]
    mermaid.initialize({
      startOnLoad:false,securityLevel:'strict',htmlLabels:false,fontFamily:'monospace',
      theme:'base',themeVariables:{fontSize:'14px'},
      flowchart:{nodeSpacing:14,rankSpacing:28,padding:10,wrappingWidth:320}
    })
    for(const input of doc.querySelectorAll('#bazel .language-mermaid')){
      const id='route'+diagrams.length
      const {svg}=await mermaid.render(id,input.textContent.trim())
      const container=document.createElement('div')
      container.innerHTML=svg
      const chart=container.querySelector('svg')
      // Use the page palette and real SVG text, even when the theme changes offline.
      chart.querySelectorAll('style,defs,linearGradient,g.edgeLabels').forEach(el=>el.remove())
      chart.querySelectorAll('marker').forEach(el=>{if(!svg.includes('url(#'+el.id+')'))el.remove()})
      for (const node of chart.querySelectorAll('g.node')) {
        const text=node.querySelector('text')
        if(text.querySelectorAll('tspan.row').length!==1)throw Error('Expected one-line labels for '+id)
        text.textContent=text.textContent
        text.setAttribute('y','0')
        node.replaceChildren(node.querySelector('rect.label-container'),text)
      }
      for (const el of [chart,...chart.querySelectorAll('*')]) {
        for (const key of el.getAttributeNames()) {
          if(key.startsWith('data-')||key==='style'||key==='aria-roledescription'||(key==='id'&&!el.matches('marker')))el.removeAttribute(key)
        }
      }
      chart.setAttribute('role','img')
      chart.setAttribute('aria-labelledby',id+'Title')
      diagrams.push(chart.outerHTML.replaceAll('<g class="node','\n          <g class="node').replaceAll('<path d="M','\n          <path d="M'))
    }
    return diagrams
  },source)
  const pattern=/<!-- route-svg -->([\s\S]*?)<!-- end-route -->/g
  assert.equal(diagrams.length,3)
  assert.equal([...source.matchAll(pattern)].length,diagrams.length)
  let index=0
  const result=source.replace(pattern,()=>'<!-- route-svg -->\n          '+diagrams[index++]+'\n          <!-- end-route -->')
  assert.equal(readFileSync(file,'utf8')===source,true,'Page changed while rendering')
  if(result!==source)writeFileSync(file,result)
  console.log('Mermaid',diagrams.length,'SVG',result===source?'unchanged':'updated')
} finally {
  await browser.close()
}
