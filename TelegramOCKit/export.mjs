// Run from any directory with the public artifact root as the only argument.
import {readFile, writeFile, mkdir, lstat, realpath} from 'node:fs/promises';
import {dirname, resolve, join, relative, sep, isAbsolute} from 'node:path';
import {fileURLToPath} from 'node:url';

const source = dirname(fileURLToPath(import.meta.url));
const root = dirname(source);
const kit = source.split(sep).at(-1);
const demo = kit + 'Demo';
if (process.argv.length !== 3 || !process.argv[2]) {
    throw new Error('node ' + kit + '/export.mjs <输出根目录>');
}
const destination = resolve(process.argv[2]);
const within = (parent,child) => {
    const diff=relative(parent,child);
    return !isAbsolute(diff) && diff !== '..' && !diff.startsWith('..'+sep);
};
if (destination === root || within(source,destination) || within(join(root,demo),destination)) {
    throw new Error('请选择独立于源包的输出目录。');
}
await mkdir(destination,{recursive:true});
const out=await realpath(destination);
if (out === root || within(source,out) || within(join(root,demo),out)) {
    throw new Error('输出路径解析后指向源目录。');
}
const read = path=>readFile(join(root,path),'utf8');
const data = JSON.parse((await read(kit+'/.官网/catalog.js')).replace(/^window\.KIT\s*=\s*/,'').replace(/;\s*$/,''));
if(data.kit!==kit || data.demo!==demo)throw new Error('目录名称不一致。');
const modules = Object.keys(data.items);
if(!modules.every(n=>/^[_A-Za-z0-9]+$/.test(n)))throw new Error('组件目录无效。');
const dirs = [kit,demo,...modules.map(n=>kit+'/'+n)];
const manifest = new Set(dirs.flatMap(dir=>[dir+'/site/index.html',dir+'/README.md']));
const assets=['app.js','scene.js','words.js','catalog.js','lab.css','vendor/three.min.js','vendor/THREE-LICENSE.txt'];
for(const file of assets)manifest.add(kit+'/site/'+file);
const exposed = path=>path.replace(/(^|\/)\.官网\//g,'$1site/');
function publicReadme(dir,text){
    return text.replace(/\[([^\]\n]+)\]\(([^)\n]+)\)/g,(entry,label,url)=>{
        if (/^https:\/\//.test(url) || url.startsWith('#'))return entry;
        const path=exposed(url);
        const target=relative(out,resolve(out,dir,path.split('#')[0])).split(sep).join('/');
        return manifest.has(target)?'['+label+']('+path+')':label+'（'+url.split('/').at(-1)+'）';
    });
}
async function safeWrite(dest,body){
    const parts=dest.split('/');
    let path=out;
    for(const part of parts) {
        path=join(path,part);
        const stat=await lstat(path).catch(e=>{if(e.code!=='ENOENT')throw e;return null});
        if(stat?.isSymbolicLink())throw new Error('输出路径包含符号链接 '+dest);
    }
    await mkdir(dirname(path),{recursive:true});
    await writeFile(path,body);
}
for(const dir of dirs){
    const html=await read(dir+'/.官网/index.html');
    await safeWrite(dir+'/site/index.html',html.replaceAll('.官网/','site/'));
    await safeWrite(dir+'/README.md',publicReadme(dir,await read(dir+'/README.md')));
}
for(const file of assets){
    await safeWrite(kit+'/site/'+file,await read(kit+'/.官网/'+file));
}
console.log(kit+': '+dirs.length+' HTML, '+dirs.length+' README, '+assets.length+' assets');
