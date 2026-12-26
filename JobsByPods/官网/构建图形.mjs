// 仅升级 Three.js 或手工接入演示时运行。依赖来自指定的组件官网生成器。
import {readFileSync,writeFileSync} from 'node:fs'
import {createRequire} from 'node:module'
import {resolve,join} from 'node:path'
const source=process.argv[2]?resolve(process.argv[2]):resolve(import.meta.dirname,'../../Scripts/组件官网.mjs')
const require=createRequire(join(source,'package.json'))
const {build}=require('esbuild')
const library=join(source,'node_modules/three')
const read=path=>readFileSync(path,'utf8')
if(JSON.parse(read(join(library,'package.json'))).version!=='0.180.0')throw Error('先核对 Three.js 版本和许可证')
const {manual}=JSON.parse(read(join(import.meta.dirname,'工程.json')))
const exports='export {Scene,Group,OrthographicCamera,DirectionalLight,HemisphereLight,Shape,ExtrudeGeometry,Mesh,MeshStandardMaterial,Raycaster,Vector2,WebGLRenderer} from "three"'
const custom=Object.values(manual||{}).some(m=>['stackLayout','checkbox'].includes(m.demo.kind))
let demo=manual?read(join(source,'Logo.js')).replace("logo(document.querySelector('.stage'))","if(document.querySelector('.stage'))logo(document.querySelector('.stage'))"):''
if(custom){
  if(!demo.includes("'./Scene.js'"))throw Error('请核对图形模块的导入路径')
  demo=demo.replace("'./Scene.js'","'./Manual.js'")
}
const result=await build({stdin:{contents:exports+'\n'+demo,resolveDir:source},globalName:'CatalogThree',bundle:true,minify:true,write:false,format:'iife',target:'es2020',legalComments:'inline'})
writeFileSync(join(import.meta.dirname,'Three.js'),'/*! Three.js r180\n'+read(join(library,'LICENSE'))+'*/\n'+result.outputFiles[0].text)
