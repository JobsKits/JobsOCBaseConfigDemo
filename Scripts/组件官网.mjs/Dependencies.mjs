import {existsSync,readFileSync,readdirSync} from 'node:fs'
import {basename,dirname,join,relative,resolve} from 'node:path'
import {parse} from 'yaml'
import upstream from './GitHub.json' with {type:'json'}

const read=file=>readFileSync(file,'utf8')

// 以当前宿主的路径和目标清单名为准。SwiftUI 可引用同级工程，手工外援不归为自建。
function podPaths(host){
  const result=new Map()
  const specs=read(join(host,'Podfile.deps'))
  for(const line of specs.split('\n')){
    const match=line.match(/^\s*pod\s+['"]([^'"/]+)(?:\/[^'"]+)?['"].*?:path\s*=>\s*['"]([^'"]+)['"]/)
    if(!match)continue
    const folder=resolve(host,match[2])
    if(basename(dirname(folder))==='JobsOCModules'&&/^(?!ManualBy).+@Pods$/.test(basename(folder)))result.set(match[1],folder)
  }
  return result
}

function ownSite(folder,key,pub){
  const manifest=pub?'pubspec.yaml':readdirSync(folder).find(f=>f.endsWith('.podspec'))
  if(!manifest)throw Error('找不到依赖清单 '+folder)
  const text=read(join(folder,manifest))
  const name=pub?parse(text).name:text.match(/^\s*\w+\.name\s*=\s*['"]([^'"]+)['"]/m)?.[1]
  if(name!==key)throw Error('依赖与清单名不一致 '+key+' → '+folder)
  return join(folder,'.官网','index.html')
}

export function dependencies(dir,m){
  if(!m.deps.length)return []
  const pubs=m.pub?parse(read(join(dir,m.spec))).dependencies:null
  const pods=m.pub?null:podPaths(m.host)
  return m.deps.map(name=>{
    const key=name.split('/')[0]
    const path=pubs?.[key]?.path
    const folder=path?resolve(dir,path):pods?.get(key)
    if(folder&&(!m.pub||basename(dirname(folder))==='JobsByPubs')){
      const site=ownSite(folder,key,m.pub)
      if(!existsSync(site)&&!existsSync(join(folder,'AGENTS.md')))throw Error('自建依赖缺少官网 '+key)
      return {name,kind:'owned',href:relative(join(dir,'.官网'),site),markdown:relative(dir,site)}
    }
    const href=upstream[key]
    if(!/^https:\/\/github\.com\/[\w.-]+\/[\w.-]+(?:\/(?:tree|blob)\/[^\s?#]+)?$/.test(href))
      throw Error('请在 GitHub.json 核实并登记外援项目 '+key)
    return {name,kind:'external',href,markdown:href}
  })
}
