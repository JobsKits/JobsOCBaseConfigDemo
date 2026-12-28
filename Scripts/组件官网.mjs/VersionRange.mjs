// 仅用于官网展示，保留版本原有精度和预发布标识。遇到未知语法就保留整条声明。
function interval(range) {
  const bounds=[...range.matchAll(/([<>]=?)\s*(\d+(?:\.\d+)*(?:-[\w.-]+)?(?:\+[\w.-]+)?)/g)]
  if(!bounds.length || bounds.map(([,op,version])=>op+version).join('')!==range.replace(/\s+/g,''))return null
  let left,right
  for(const [,op,version] of bounds){
    if(op.startsWith('>')){
      if(left)return null
      left=(op==='>='?'[':'(')+version
    }else{
      if(right)return null
      right=version+(op==='<='?']':')')
    }
  }
  return (left??'(−∞')+', '+(right??'+∞)')
}

export function versionInterval(value) {
  const ranges=value.replaceAll('≥','>=').replaceAll('≤','<=').split('||').map(interval)
  return ranges.every(Boolean)?ranges.join(' ∪ '):value
}

export function requirements(text) {
  return text.replace(/\b(Dart|Flutter) ([^·。]+?)(?= · |。|$)/g,
    (_,sdk,value)=>sdk+' '+versionInterval(value))
    .replace(/\biOS ([\d.]+) 及以上/g,'iOS [$1, +∞)')
}
