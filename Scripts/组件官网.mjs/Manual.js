// 汇总官网中的手工接入示例复用子站的相机、操作和回退，只补充专有模型。
import {Mesh,MeshStandardMaterial} from 'three'
import {RoundedBoxGeometry} from 'three/addons/geometries/RoundedBoxGeometry.js'
import {model as componentModel} from './Scene.js'
export {clear} from './Scene.js'

export function model(group,demo,index,accent){
  if(!['stackLayout','checkbox'].includes(demo.kind))return componentModel(group,demo,index,accent)
  function box(x,y,z,w,h,d,color,angle=0){
    const geometry=new RoundedBoxGeometry(w,h,d,5,.16)
    const node=new Mesh(geometry,new MeshStandardMaterial({color,roughness:.37}))
    node.position.set(x,y,z)
    node.rotation.z=angle
    group.add(node)
  }
  if(demo.kind==='checkbox'){
    box(0,0,0,3.82,3.82,.56,accent)
    if(index===0)box(0,0,.28,3.22,3.22,.28,'#f5f8ff')
    else{
      box(-.72,-.25,.39,1.56,.41,.29,'#ffffff',-Math.PI/4)
      box(.50,-.02,.39,2.26,.41,.29,'#ffffff',Math.PI/4)
    }
    return
  }

  // 保持三个子节点的尺寸和顺序，仅切换堆叠方向。
  const vertical=index===0
  box(0,0,-.22,vertical?3.1:7.56,vertical?4.95:2.28,.43,'#e4ebf9')
  const colors=[accent,'#078a88','#7652bc']
  for(let i=0;i<3;i++){
    const x=vertical?0:(i-1)*2.39,y=vertical?(1-i)*1.49:0
    box(x,y,.23,2.08,1.18,.5,colors[i])
    for(let j=0;j<=i;j++)box(x+(j-i/2)*.41,y,.51,.19,.49,.13,'#ffffff')
  }
}
