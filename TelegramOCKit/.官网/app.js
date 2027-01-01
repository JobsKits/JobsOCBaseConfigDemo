(() => {
    'use strict';
const languages={auto:'🌐',zh:'🇨🇳 简体中文',tw:'🇨🇳 繁體中文',bo:'🇨🇳 བོད་ཡིག',en:'🇺🇸 English',ja:'🇯🇵 日本語',fr:'🇫🇷 Français',es:'🇪🇸 Español',de:'🇩🇪 Deutsch',ru:'🇷🇺 Русский',ko:'🇰🇷 한국어'};
const git='<svg class="github" viewBox="0 0 16 16" aria-hidden="true"><path d="M8 0a8 8 0 0 0-2.53 15.59c.4.07.55-.17.55-.39v-1.49c-2.23.49-2.7-.95-2.7-.95-.36-.92-.89-1.17-.89-1.17-.73-.49.06-.48.06-.48.8.06 1.23.83 1.23.83.71 1.22 1.88.87 2.33.66.07-.52.28-.87.51-1.07-1.78-.2-3.65-.89-3.65-3.96 0-.87.31-1.59.82-2.15-.08-.2-.36-1.02.08-2.12 0 0 .67-.22 2.2.82a7.55 7.55 0 0 1 4 0c1.53-1.04 2.2-.82 2.2-.82.44 1.1.16 1.92.08 2.12.52.56.82 1.28.82 2.15 0 3.08-1.87 3.75-3.65 3.95.29.25.54.74.54 1.49v2.2c0 .22.15.46.55.39A8 8 0 0 0 8 0Z"/></svg>';
const logo='<span class="logo"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linejoin="round" stroke-linecap="round"><path d="M2 7 12 2 22 7 12 12Z" fill="#fff" stroke="none"/><path d="m2 12 10 5 10-5M2 17l10 5 10-5"/></svg></span>';
    const q = s => document.querySelector(s), el = id => document.getElementById(id);
    const esc = s => String(s ?? '').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
    const {kit,demo,workspace,items,swift,repo,lang:platform} = window.KIT;
    const {base,root,site,name} = document.documentElement.dataset;
    const live = site.startsWith('.');
    const home = base+'/'+site, demoURL = root+'/'+demo+'/'+site;
    const d = items[name], isDemo = name===demo;
    const href = n => n===demo ? demoURL : base+'/'+encodeURIComponent(n)+'/'+site;
    const title = d?.pod || (isDemo?demo:kit);
    const list = Object.values(items), components=list.filter(x=>x.mode!=='support');
    const index = new Map(words.zh.map((v,i)=>[v,i]));
    const W = s => words[lang]?.[index.get(s)] ?? s;
    const localized = (item,k) => lang==='tw'?item.tw[k]??item[k]:item[k];
    const cn = (item,k) => `<span lang="${lang==='tw'?'zh-Hant':'zh-Hans'}">${esc(localized(item,k))}</span>`;
    const lnk = (url,label,css='')=>`<a class="${css}" href="${esc(url)}"${url.startsWith('https://')?' target="_blank" rel="noopener noreferrer"':''}>${label}</a>`;
    const path = u=>live?lnk(root+'/'+u,esc(u)):'<code>'+esc(u)+'</code>';
    const options = (arr,val)=>arr.map(([k,t])=>`<option value="${esc(k)}" ${k===val?'selected':''}>${esc(t)}</option>`).join('');
    const links = a=>a.length?a.map(k=>items[k]?lnk(href(k),esc(items[k].pod)):'<code>'+esc(k)+'</code>').join(''):'<small>'+W('无')+'</small>';
    const modeNames={direct:'原版调用',port:'原生移植',sample:'独立对照',support:'内部支持'};
    const modes=Object.keys(modeNames).filter(k=>components.some(x=>x.mode===k));
    const github=url=>lnk(url,git+' GitHub ↗');
    const dark=matchMedia('(prefers-color-scheme: dark)');
    function pref(k,v){
        try {
            if(v)localStorage.setItem(kit+'.'+k,v);
            return localStorage.getItem(kit+'.'+k)||'auto';
        } catch { return 'auto'; }
    }
    let skin=pref('theme'), language=pref('language'), lang, cleanup;
    let focus=d?.name||'ComponentFlow', filter='all', term='', graphTerm='', page=0, level=53, shift=0, sample=0;
    function locale(){
        if(language!=='auto'&&words[language])return language;
        for(const raw of navigator.languages||[navigator.language]){
            const s=raw.toLowerCase();
            if(/^zh/.test(s))return /hant|hk|tw|mo/.test(s)?'tw':'zh';
            if(words[s.split('-')[0]])return s.split('-')[0];
        }
        return 'zh';
    }
    function theme(){
        document.documentElement.dataset.skin=skin==='dark'||(skin==='auto'&&dark.matches)?'dark':'light';
    }
    const section=(id,label,html,ext='')=>`<section class="sect" id="${id}"><div class="spread"><h2>${W(label)}</h2>${ext}</div>${html}</section>`;
    function code(label,value,id){
        return `<div class="panel"><div class="spread"><h3>${esc(label)}</h3><button data-copy="${id}">${W('复制')}</button></div><pre class="shot"><code id="${id}">${esc(value)}</code></pre></div>`;
    }
    function diagram(){
        return `<div class="diagram"><div class="strip"><span class="mono" id="graphName"></span><div class="actions"><button id="related">${W('更多关联')} ↻</button><button id="reset">${W('还原')}</button></div></div><input type="search" id="graphSearch" aria-label="${W('同名模块检索')}" placeholder="${W('按名称、类型或源码符号搜索')}" value="${esc(graphTerm)}"><select id="graphList" aria-label="${W('切换节点')}"></select><div class="plot" id="plot"></div><div class="strip"><label>${W('层距')} <input id="level" type="range" value="${level}" min="0" max="95"></label><a id="visit"></a></div></div>`;
    }
    const matches = (x,text)=>[x.name,x.pod,x.group,x.symbol,x.method,x.source,x.trial,x.summary,x.tw.summary,x.tw.group,x.function].join(' ').toLowerCase().includes(text.trim().toLowerCase());
    function graphList(){
        const entries=list.filter(x=>matches(x,graphTerm)).map(x=>[x.name,x.pod]);
        el('graphList').innerHTML=entries.length?options(entries,focus):options([['',W('没有匹配的组件')]],'');
        el('graphList').disabled=!entries.length;
        return entries;
    }
    function scene(previous){
        if(!previous)cleanup?.();
        const model=items[focus], plot=el('plot');
        const names=a=>a.length<4?a:Array.from({length:3},(_,i)=>a[(i+shift)%a.length]);
        plot.replaceChildren();
        const uses=model.mode==='support'?model.used:[...model.used,demo];
        el('graphName').textContent=`↑ ${W('被引用')} ${uses.length} · ↓ ${W('依赖')} ${model.requires.length}`;
        const visit=el('visit');
        visit.href=href(focus);
        visit.textContent=focus+' ↗';
        visit.style.cssText='max-width:54%;overflow:hidden;white-space:nowrap;text-overflow:ellipsis';
        el('related').disabled=uses.length<=3&&model.requires.length<=3;
        el('related').onclick=()=>{shift+=3;scene()};
        el('reset').onclick=()=>{el('level').value=level=53;go(d?.name||'ComponentFlow')};
        el('level').oninput=e=>{level=Number(e.target.value)};
        // 切换语言只重建文字。保留三维视角、图层间距和已经创建的 WebGL 上下文。
        if(previous){
            plot.replaceWith(previous.plot);
            el('level').replaceWith(previous.level);
            previous.plot.querySelectorAll('.tag').forEach(b=>b.setAttribute('aria-label',W('切换节点')+' '+b.title));
            if(isDemo)configureTrial(model);
            return;
        }
        cleanup=window.dependencyScene(plot,{name:focus,uses:names(uses),deps:names(model.requires)},n=>{
            if(n===demo||n===focus){location.href=href(n);return}
            go(n);
            plot.querySelector('.main')?.focus({preventScroll:true});
        },W('切换节点'),el('level'));
        if(isDemo)configureTrial(model);
    }
    function go(n){
        if(!items[n])return;
        focus=n;shift=0;graphTerm='';el('graphSearch').value='';graphList();scene();
    }
    function catalog(){
        return section('modules','组件索引',`<div class="filters"><input type="search" id="search" value="${esc(term)}" placeholder="${W('按名称、类型或源码符号搜索')}" aria-label="${W('在目录中查找')}">${modes.length>1?['all',...modes].map(k=>`<button data-mode="${k}">${W(modeNames[k]||'全部')}</button>`).join(''):''}<button id="clear">${W('清空筛选')}</button></div><div id="cards" class="grid"></div><div class="actions pager"><button id="prev">← ${W('上一页')}</button><output id="page"></output><button id="next">${W('下一页')} →</button></div>`,'<small id="counter"></small>');
    }
    function cards(){
        const entries=components.filter(x=>(filter==='all'||filter===x.mode)&&matches(x,term));
        const pages=Math.max(1,Math.ceil(entries.length/12));
        page=Math.max(0,Math.min(pages-1,page));
        el('counter').textContent=entries.length+' / '+components.length;
        el('cards').innerHTML=entries.slice(page*12,page*12+12).map(x=>`<article class="card"><div class="spread"><span class="badge ${x.mode==='direct'?'ok':''}">${W(x.purpose)}</span><small>${cn(x,'group')}</small></div><h3>${lnk(href(x.name),esc(x.name)+' ↗')}</h3><p class="desc">${cn(x,'trial')}</p><div class="spread tail"><span class="muted">${W('依赖')} ${x.requires.length}</span><button data-node="${x.name}">${W('查看关联')} ↑</button></div></article>`).join('')||`<p class="empty">${W('没有匹配的组件')}</p>`;
        el('page').textContent=`${page+1} / ${pages}`;
        el('prev').disabled=!page;
        el('next').disabled=page+1>=pages;
        const move=step=>{page+=step;cards();el('modules').scrollIntoView()};
        el('prev').onclick=()=>move(-1);
        el('next').onclick=()=>move(1);
        el('clear').onclick=()=>{filter='all';term=el('search').value='';page=0;cards();el('search').focus()};
        document.querySelectorAll('[data-mode]').forEach(b=>{
            b.setAttribute('aria-pressed',String(filter===b.dataset.mode));
            b.onclick=()=>{filter=b.dataset.mode;page=0;cards()};
        });
        document.querySelectorAll('[data-node]').forEach(b=>{
            b.onclick=()=>{go(b.dataset.node);el('graphSearch').focus({preventScroll:true});q('.diagram').scrollIntoView({block:'center'})};
        });
        measure();
    }
    function configureTrial(x){
        if(!el('trialBody'))return;
        el('trialBody').innerHTML=`<div class="panel"><div class="spread"><h3>${lnk(href(x.name),esc(x.pod)+' ↗')}</h3><span class="badge ok">${W(x.purpose)}</span></div><p>${cn(x,'trial')}</p><div class="actions">${x.args.map((a,i)=>`<button data-variant="${i}" aria-pressed="${sample===i}">${'ABC'[i]} · ${esc(a)}</button>`).join('')}</div><output aria-live="polite" class="trial-out" id="trace"></output><div id="preview"></div><p class="muted">${W('只显示样例输入与调用。实际结果请在原生工程中核对。')}</p></div>` + code(W('安装')+' · CocoaPods',x.install,'podCode')+code(W('调用')+' · '+platform,x.call,'demoCode');
        function set(i){
            sample=i;
            el('trace').textContent=`${W('输入')} ${'ABC'[i]} → ${x.args[i]}`;
            el('demoCode').textContent=x.call.replace(/, 0\)(;?)$/,', '+i+')$1').replace('@"A"', '@"'+('ABC'[i])+'"');
            document.querySelectorAll('[data-variant]').forEach(b=>b.setAttribute('aria-pressed',String(Number(b.dataset.variant)===i)));
            if(x.name==='ComponentFlow'){
                const w=[184,72,72][i],h=[40,103,40][i];
                el('preview').innerHTML=`<div class="chart"><div style="position:relative;width:${w}px;height:${h}px">${[72,56,40].map((v,k)=>`<i style="position:absolute;min-height:0;left:${i===0?[0,80,144][k]:(72-v)/2}px;top:${i===1?[0,48,85][k]:5.5*k}px;width:${v}px;height:${40-k*11}px">${i===2&&k!==2?'':'ABC'[k]}</i>`).join('')}</div></div><output>${w} × ${h} pt</output><p>${W('参数调整仅模拟布局，原生结果请在工程中复核。')}</p>`;
            }
        }
        set(sample);
        document.querySelectorAll('[data-variant]').forEach(b=>b.onclick=()=>set(Number(b.dataset.variant)));
    }
    function overview(){
        return section('structure','结构',`<div class="panel"><h3>${W('运行入口')}</h3><div class="flow"><code>${workspace}</code><b>→</b><code>${demo}</code><b>→</b><code>${demo}/Podfile</code><b>→</b><code>${kit}</code></div><p>${W('单独运行演示工程，保留原应用的依赖配置。')}</p><div class="links">${path(demo+'/Podfile')}${!swift?path(demo+'/Podfile.deps'):''}${lnk(demoURL,W('进入演示'))}${!swift?lnk(href('_Support'),'TelegramOCSupport'):''}</div></div>`+code('CocoaPods · Xcode · Bazel',`(cd ${demo} && pod install --deployment)\nopen ${workspace}\n./bazelw build //TelegramBazel:assemble`,'repoCode'));
    }
    function article(x){
        return section('structure','结构',`<div class="panel"><h3>${W('模块原理')}</h3><p>${cn(x,'mechanism')}</p><p>${cn(x,'boundary')}</p><div class="links">${path(x.local)}${path(x.localref)}${path(kit+'/'+x.name+'/'+x.spec)}</div><div class="flow"><code>${demo}</code><b>→</b><code>${x.method}</code><b>→</b><code>${x.pod}</code></div></div><div class="dual"><div class="panel"><h3>${W('本地依赖')} · ${x.requires.length}</h3><div class="links">${links(x.requires)}</div><h3>${W('引用该库')} · ${x.used.length}</h3><div class="links">${links(x.used)}</div></div><div class="panel"><h3>${W('上游依赖')} · ${x.refDeps.length}</h3><div class="links">${x.refDeps.map(n=>lnk(items[n]?.build||x.build,git+esc(n))).join('')||W('无')}</div><p><code>${esc(x.label)}</code></p><div class="links">${x.build?lnk(x.build,git+'BUILD ↗'):''}${x.build?github(x.link):''}${lnk(x.apple,'Apple ↗')}</div></div></div>`+code('Mermaid',x.graph,'graphCode'))+
        section('review','工程评价',`<div class="panel"><p>${cn(x,'review')}</p><p>${cn(x,'audit')}</p><p>${cn(x,'evidence')}</p><small>${W('评估的是当前接入证据，分数不代表上游代码质量。')}</small></div>`);
    }
    function measure(){
        if(!el('jump'))return;
        document.documentElement.style.setProperty('--top',Math.ceil(q('header').getBoundingClientRect().height)+'px');
        el('jump').hidden=document.documentElement.scrollHeight<=innerHeight+2;
        el('up').disabled=scrollY<2;
        el('down').disabled=innerHeight+scrollY>=document.documentElement.scrollHeight-2;
    }
    function render(){
        const previous=el('plot')?{plot:el('plot'),level:el('level')}:null;
        lang=locale();theme();
        document.documentElement.lang=lang==='zh'?'zh-Hans':lang==='tw'?'zh-Hant':lang;
        document.title=title+' · '+W('模块图谱');
        const sections=[...(d||isDemo?[['trial','演示入口']]:[]),...(!d?[['modules','组件索引']]:[]),['structure','结构'],...(d?[['review','评价']]:[]),['version','版本与存储']];
        const stats=d?[[d.version,'版本'],['iOS '+d.ios+'+','运行环境'],[d.requires.length,'直接依赖'],[d.used.length,'引用该库']]:[[57,'功能演示'],['iOS 15+','运行环境'],[list.length,'库目标'],[list.reduce((v,x)=>v+x.requires.length,0),'直接依赖']];
        const heading=d?cn(d,'summary'):W('单独运行演示工程，保留原应用的依赖配置。');
        const raw=['zh','tw'].includes(lang)?'':' · '+W('原文为中文');
        el('app').innerHTML=`<header><div class="wrap"><a class="brand" href="${home}">${logo}<span>${kit}</span></a><nav>${sections.map(([k,t])=>lnk('#'+k,W(t))).join('')}</nav><div class="tools"><select id="skin" aria-label="${W('主题')}">${options([['auto','◐ '+W('跟随系统')],['light','☀ '+W('白天')],['dark','☾ '+W('黑夜')]],skin)}</select><select id="lang" aria-label="${W('语言')}">${options(Object.entries({...languages,auto:'🌐 '+W('跟随系统')}),language)}</select></div></div></header><main class="wrap"><div class="hero detail"><div><div class="overline">${platform}　/　UIKit　·　${d?W(d.purpose):W('框架图谱')}${raw}</div><h1>${title}</h1><p>${heading}</p><div class="actions">${lnk(d||isDemo?'#trial':'#modules',W(d||isDemo?'演示入口':'浏览组件')+' ↓','primary')}${lnk('../README.md',W('阅读文档'))}${d?lnk(home+'#modules',W('组件索引')):lnk(isDemo?home:demoURL,W(isDemo?'首页':'进入演示'))}</div></div>${diagram()}</div><div class="metrics">${stats.map(([v,k])=>`<div class="metric"><strong>${v}</strong><span>${W(k)}</span></div>`).join('')}</div>${d||isDemo?section('trial','演示入口','<div id="trialBody"></div>',lnk('#top',W('图谱')+' ↑')):''}${d?article(d):catalog()+overview()}${section('version','版本与存储',`<div class="panel"><h3>${W('离线浏览')}</h3><p>${W('网站只在本机保存主题和语言，演示使用本地样例，不连接 Telegram。没有业务数据库。')}</p><p>${W('保留上游作者和许可证。分发前需要按各组件核对授权。')}</p><div class="links"><code>Telegram-iOS 13.5 · 4334a025cfdf</code>${github(repo)} ${lnk(base+'/'+site.replace('index.html','vendor/THREE-LICENSE.txt'),'Three.js r160')}</div></div>`)}</main><footer class="wrap spread footer">${lnk(home,kit)}${lnk(demoURL,demo)}</footer><aside class="jump" id="jump"><button id="up" aria-label="${W('顶部')}">↑</button><button id="down" aria-label="${W('底部')}">↓</button></aside>`;
        el('skin').onchange=e=>{skin=e.target.value;pref('theme',skin);theme()};
        el('lang').onchange=e=>{language=e.target.value;pref('language',language);rerender()};
        el('up').onclick=()=>scrollTo(0,0);
        el('down').onclick=()=>scrollTo(0,document.documentElement.scrollHeight);
        if(!d){
            cards();
            el('search').oninput=e=>{term=e.target.value;page=0;cards()};
        }else configureTrial(d);
        graphList();
        el('graphSearch').oninput=e=>{
            graphTerm=e.target.value;
            const results=graphList();
            if(results.length && results[0][0]!==focus){
                focus=results[0][0];shift=0;el('graphList').value=focus;scene();
            }
        };
        el('graphList').onchange=e=>go(e.target.value);
        scene(previous);measure();
    }
    function rerender(){
        const y=scrollY;
        render();el('lang').focus({preventScroll:true});scrollTo(0,y);
    }
    document.addEventListener('click',async e=>{
        const b=e.target.closest('button[data-copy]');
        if(!b)return;
        try {
            await navigator.clipboard.writeText(el(b.dataset.copy).textContent);
            b.textContent=W('已复制');
        }catch{
            const range=document.createRange();
            range.selectNodeContents(el(b.dataset.copy));
            const selection=window.getSelection();
            selection.removeAllRanges();selection.addRange(range);
            b.textContent=W(document.execCommand('copy')?'已复制':'复制失败');
        }
    });
    render();
    if(location.hash)requestAnimationFrame(()=>el(location.hash.slice(1))?.scrollIntoView());
    dark.addEventListener('change',theme);
    addEventListener('scroll',measure,{passive:true});
    addEventListener('resize',measure);
    addEventListener('languagechange',()=>{if(language==='auto')rerender()});
})();
