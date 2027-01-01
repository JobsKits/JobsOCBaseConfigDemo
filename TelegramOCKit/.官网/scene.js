/* Three.js r160. Positions express upstream dependencies, the selected module and its consumers. */
window.dependencyScene = function (plot, model, choose, label, level) {
    const items = [], disposers = [];
    let renderer, camera, scene, group, observer, rotation = -0.12, lastX, zoom = 1;
    const width = () => plot.clientWidth;
    const height = () => plot.clientHeight;
    const add = (list, row) => list.slice(0,3).forEach((name,i) => {
        const offset = (i - (Math.min(list.length,3) - 1) * 0.5);
        const el = document.createElement('button');
        el.className = 'tag' + (row === 0 ? ' main' : '');
        el.title = name;
        el.textContent = name;
        el.setAttribute('aria-label', label + ' ' + name);
        el.onclick = () => choose(name);
        plot.append(el);
        items.push({name,el,row,offset});
    });
    add([model.name],0);
    add(model.deps,-1);
    add(model.uses,1);
    function fallback() {
        if (renderer) renderer.domElement.hidden = true;
        items.forEach(({el,row,offset}) => {
            el.style.left = (50 + offset*32)+'%';
            el.style.top = (50 - row*32)+'%';
        });
    }
    fallback();
    if (!window.THREE) return () => {};
    const T = THREE;
    try {
        renderer = new T.WebGLRenderer({alpha:true,antialias:true,powerPreference:'low-power'});
    } catch (err) {
        return () => {};
    }
    const canvas = renderer.domElement;
    plot.prepend(canvas);
    canvas.setAttribute('aria-hidden','true');
    scene = new T.Scene();
    group = new T.Group();
    scene.add(group);
    camera = new T.OrthographicCamera(-1,1,1,-1,0.1,2000);
    camera.position.set(0,0,900);
    const soft = new T.HemisphereLight(0xffffff,0x9abced,2.25);
    const side = new T.DirectionalLight(0xffffff,1.85);
    side.position.set(-90,160,260);
    scene.add(soft,side);
    function geometry(w,h,r) {
        const shape = new T.Shape();
        shape.moveTo(-w/2+r,-h/2);
        shape.lineTo(w/2-r,-h/2);
        shape.quadraticCurveTo(w/2,-h/2,w/2,-h/2+r);
        shape.lineTo(w/2,h/2-r);
        shape.quadraticCurveTo(w/2,h/2,w/2-r,h/2);
        shape.lineTo(-w/2+r,h/2);
        shape.quadraticCurveTo(-w/2,h/2,-w/2,h/2-r);
        shape.lineTo(-w/2,-h/2+r);
        shape.quadraticCurveTo(-w/2,-h/2,-w/2+r,-h/2);
        return new T.ExtrudeGeometry(shape,{depth:6,bevelEnabled:true,bevelThickness:1,bevelSize:1,bevelSegments:3,curveSegments:5});
    }
    function clear() {
        group.traverse(obj => {
            obj.geometry?.dispose();
            obj.material?.dispose();
        });
        group.clear();
    }
    function draw() {
        if (!width() || !height()) return;
        group.rotation.y = rotation;
        group.rotation.x = .23;
        camera.zoom = zoom;
        camera.updateProjectionMatrix();
        renderer.render(scene,camera);
        items.forEach(({node,el}) => {
            const v = node.getWorldPosition(new T.Vector3()).project(camera);
            el.style.left = (50+v.x*50)+'%';
            el.style.top = (50-v.y*50)+'%';
        });
    }
    function arrange() {
        const w = width(),h = height();
        if (!w || !h) return;
        clear();
        Object.assign(camera,{left:-w/2,right:w/2,top:h/2,bottom:-h/2});
        renderer.setPixelRatio(Math.min(devicePixelRatio,2));
        renderer.setSize(w,h,false);
        const separation = 0.24 + Number(level.value)*0.0016;
        items.forEach(item => {
            const {offset,row,el} = item;
            const point = new T.Vector3(offset*w*.323,row*h*separation, -Math.abs(row)*12);
            const node = new T.Group();
            node.position.copy(point);
            group.add(node);
            item.node=node;
            const bw = Math.min(w*(row?.295:.57),el.offsetWidth+12);
            const layers = row ? 1 : 3;
            for(let i=0; i<layers;i++) {
                const color = row===1 ? 0x91baff : row===-1 ? 0x4acfc3 : [0x207dfc,0x74b7ff,0xb0d3ff][i];
                const geo = geometry(bw+(row?0:i*12),el.offsetHeight+5,8);
                const mesh = new T.Mesh(geo,new T.MeshStandardMaterial({color,roughness:.55,metalness:.13}));
                mesh.position.set(-i*4,-6-i*5,-8-i*11);
                node.add(mesh);
            }
            if(row) {
                const curve = new T.CubicBezierCurve3(new T.Vector3(0,0,-27),new T.Vector3(0,point.y*.78,-28),new T.Vector3(point.x,point.y*.2,-15),point);
                const wire = new T.Mesh(new T.TubeGeometry(curve,32,1.35,6,false),new T.MeshBasicMaterial({color:row>0?0x5888db:0x20ae9b}));
                group.add(wire);
            }
        });
        draw();
    }
    function listen(el,event,fn,opts) {
        el.addEventListener(event,fn,opts);
        disposers.push(()=>el.removeEventListener(event,fn,opts));
    }
    listen(canvas,'webglcontextlost',e=>{e.preventDefault();fallback()});
    listen(canvas,'webglcontextrestored',()=>{canvas.hidden=false;arrange()});
    listen(canvas,'pointerdown',e=>{lastX=e.clientX;canvas.setPointerCapture(e.pointerId)});
    listen(canvas,'pointermove',e=>{
        if(lastX===undefined)return;
        rotation=Math.max(-.6,Math.min(.6,rotation+(e.clientX-lastX)*.008));
        lastX=e.clientX;
        draw();
    });
    listen(canvas,'lostpointercapture',()=>{lastX=undefined});
    listen(canvas,'wheel',e=>{
        if (!(e.ctrlKey||e.metaKey)) return;
        e.preventDefault();
        zoom=Math.min(1.06,Math.max(.65,zoom-e.deltaY*.002));
        draw();
    },{passive:false});
    listen(level,'input',arrange);
    observer = new ResizeObserver(arrange);
    observer.observe(plot);
    arrange();
    return () => {
        observer.disconnect();
        disposers.forEach(off=>off());
        clear();
        renderer.dispose();
        renderer.forceContextLoss();
    };
};
