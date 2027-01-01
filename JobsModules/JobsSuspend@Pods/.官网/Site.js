/*! Three.js r180
The MIT License

Copyright © 2010-2025 three.js authors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
*/
(()=>{var fn=i=>document.querySelector(i),Zs=fn("#theme");Zs.value=document.documentElement.dataset.mode;Zs.onchange=()=>{document.documentElement.dataset.mode=Zs.value;try{localStorage.setItem("jobs-component-theme",Zs.value)}catch{}};var Nh=fn("nav"),Fh=[...document.querySelectorAll("main>section")],Oh=[...Nh.querySelectorAll("a")],ns=fn(".jump"),Bh=[...document.querySelectorAll(".notes aside")].map(i=>[...i.querySelectorAll("a")].map(t=>({a:t,article:document.getElementById(t.hash.slice(1))})));function Js(){let i=fn("header").offsetHeight+105;for(let n of Bh){let s=n.filter(({article:r})=>r.getBoundingClientRect().top<=i).at(-1)||n[0];for(let r of n)r===s&&!r.a.hasAttribute("aria-current")?r.a.setAttribute("aria-current","location"):r!==s&&r.a.removeAttribute("aria-current")}let t=document.documentElement.scrollHeight-innerHeight;ns.hidden=t<=1,ns.firstElementChild.disabled=scrollY<=1,ns.lastElementChild.disabled=scrollY>=t-1;let e=Fh.filter(n=>n.getBoundingClientRect().top<=fn("header").offsetHeight+4).at(-1);Oh.forEach(n=>n.classList.toggle("current",!!e&&n.hash==="#"+e.id))}ns.firstElementChild.onclick=()=>scrollTo(0,0);ns.lastElementChild.onclick=()=>scrollTo(0,document.documentElement.scrollHeight);addEventListener("scroll",Js,{passive:!0});new ResizeObserver(()=>{document.documentElement.style.setProperty("--bar",fn("header").offsetHeight+"px"),Js()}).observe(fn("header"));new ResizeObserver(Js).observe(document.body);Js();document.querySelectorAll(".copy").forEach(i=>{i.onclick=async()=>{let t=i.closest(".code").querySelector("code");try{await navigator.clipboard.writeText(t.textContent),i.textContent="\u5DF2\u590D\u5236"}catch{let e=document.createElement("textarea");e.value=t.textContent,e.style.cssText="position:fixed;top:0;left:0;opacity:0",document.body.append(e),e.select();let n=!1;try{n=document.execCommand("copy")}catch{}if(e.remove(),i.focus({preventScroll:!0}),n){i.textContent="\u5DF2\u590D\u5236",setTimeout(()=>i.textContent="\u590D\u5236",2e3);return}t.closest("details").open=!0;let s=document.createRange();s.selectNodeContents(t),getSelection().removeAllRanges(),getSelection().addRange(s),i.textContent="\u5DF2\u9009\u4E2D"}setTimeout(()=>i.textContent="\u590D\u5236",2e3)}});function zh(i){let t=i.querySelector(".viewport"),e=t.querySelectorAll("svg"),n=new Map,s=1,r=0,a=0;function o(){let h=(s-1)*t.clientWidth/2,f=(s-1)*t.clientHeight/2;r=Math.max(-h,Math.min(r,h)),a=Math.max(-f,Math.min(a,f));for(let d of e)d.style.transform="translate("+r+"px,"+a+"px) scale("+s+")";i.querySelector("output").textContent=Math.round(s*100)+"%"}function c(h,f=0,d=0){let y=Math.min(8,Math.max(1,s*h))/s;r=f+(r-f)*y,a=d+(a-d)*y,s*=y,o()}let l=[()=>c(.8),()=>c(0),()=>c(1.25)];i.querySelectorAll(".tools button").forEach((h,f)=>h.onclick=l[f]),t.onkeydown=h=>{let f={"-":l[0],0:l[1],"+":l[2],"=":l[2],ArrowUp:()=>a+=25,ArrowDown:()=>a-=25,ArrowLeft:()=>r+=25,ArrowRight:()=>r-=25}[h.key];f&&(h.preventDefault(),f(),o())};function u(h){let f=t.getBoundingClientRect();return{x:h.clientX-f.left-f.width/2,y:h.clientY-f.top-f.height/2}}t.addEventListener("wheel",h=>{h.preventDefault();let f=u(h);c(Math.exp(-h.deltaY*.002),f.x,f.y)},{passive:!1}),t.onpointerdown=h=>{h.button===1&&h.preventDefault(),t.setPointerCapture(h.pointerId),n.set(h.pointerId,u(h))},t.onpointermove=h=>{let f=n.get(h.pointerId);if(!f)return;let d=u(h);if(n.set(h.pointerId,d),n.size===2){let y=[...n.values()].find(m=>m!==d),v=m=>Math.hypot(m.x-y.x,m.y-y.y);c(v(d)/Math.max(1,v(f)),(f.x+y.x)/2,(f.y+y.y)/2),r+=(d.x-f.x)/2,a+=(d.y-f.y)/2}else h.buttons===4?c(Math.exp((f.y-d.y)*.015),f.x,f.y):(r+=d.x-f.x,a+=d.y-f.y);o()},t.onlostpointercapture=h=>n.delete(h.pointerId),new ResizeObserver(o).observe(t)}document.querySelectorAll(".chart").forEach(zh);function wl(){if(!location.hash)return;let i;try{i=decodeURIComponent(location.hash.slice(1))}catch{return}let t=document.getElementById(i==="reference"?fn(".topic")?.id||"install":i);if(!t)return;let e=t.closest("details");e&&(e.open=!0),document.documentElement.style.setProperty("--bar",fn("header").offsetHeight+"px"),t.scrollIntoView()}addEventListener("load",wl);addEventListener("hashchange",wl);/**
 * @license
 * Copyright 2010-2025 Three.js Authors
 * SPDX-License-Identifier: MIT
 */var Ql=0,Lo=1,jl=2;var Do=1,tc=2,ln=3,vn=0,Ce=1,cn=2,Rn=0,ri=1,Uo=2,No=3,Fo=4,ec=5,Vn=100,nc=101,ic=102,sc=103,rc=104,ac=200,oc=201,lc=202,cc=203,xr=204,yr=205,hc=206,uc=207,dc=208,fc=209,pc=210,mc=211,gc=212,_c=213,xc=214,Yr=0,Zr=1,Jr=2,ai=3,$r=4,Kr=5,Qr=6,jr=7,Oo=0,yc=1,vc=2,In=0,Mc=1,Sc=2,bc=3,Tc=4,Ec=5,wc=6,Ac=7;var Bo=300,fi=301,pi=302,ta=303,ea=304,Fs=306,vr=1e3,kn=1001,Mr=1002,Xe=1003,Cc=1004;var Os=1005;var je=1006,na=1007;var Jn=1008;var nn=1009,zo=1010,ko=1011,Wi=1012,ia=1013,$n=1014,hn=1015,Xi=1016,sa=1017,ra=1018,qi=1020,Vo=35902,Ho=35899,Go=1021,Wo=1022,Ye=1023,Ni=1026,Yi=1027,Xo=1028,aa=1029,qo=1030,oa=1031;var la=1033,Bs=33776,zs=33777,ks=33778,Vs=33779,ca=35840,ha=35841,ua=35842,da=35843,fa=36196,pa=37492,ma=37496,ga=37808,_a=37809,xa=37810,ya=37811,va=37812,Ma=37813,Sa=37814,ba=37815,Ta=37816,Ea=37817,wa=37818,Aa=37819,Ca=37820,Ra=37821,Ia=36492,Pa=36494,La=36495,Da=36283,Ua=36284,Na=36285,Fa=36286;var us=2300,Sr=2301,_r=2302,yo=2400,vo=2401,Mo=2402;var Rc=3200,Ic=3201;var Yo=0,Pc=1,Pn="",ve="srgb",oi="srgb-linear",ds="linear",jt="srgb";var ii=7680;var So=519,Lc=512,Dc=513,Uc=514,Zo=515,Nc=516,Fc=517,Oc=518,Bc=519,bo=35044;var Jo="300 es",Qe=2e3,fs=2001;var Mn=class{addEventListener(t,e){this._listeners===void 0&&(this._listeners={});let n=this._listeners;n[t]===void 0&&(n[t]=[]),n[t].indexOf(e)===-1&&n[t].push(e)}hasEventListener(t,e){let n=this._listeners;return n===void 0?!1:n[t]!==void 0&&n[t].indexOf(e)!==-1}removeEventListener(t,e){let n=this._listeners;if(n===void 0)return;let s=n[t];if(s!==void 0){let r=s.indexOf(e);r!==-1&&s.splice(r,1)}}dispatchEvent(t){let e=this._listeners;if(e===void 0)return;let n=e[t.type];if(n!==void 0){t.target=this;let s=n.slice(0);for(let r=0,a=s.length;r<a;r++)s[r].call(this,t);t.target=null}}},Me=["00","01","02","03","04","05","06","07","08","09","0a","0b","0c","0d","0e","0f","10","11","12","13","14","15","16","17","18","19","1a","1b","1c","1d","1e","1f","20","21","22","23","24","25","26","27","28","29","2a","2b","2c","2d","2e","2f","30","31","32","33","34","35","36","37","38","39","3a","3b","3c","3d","3e","3f","40","41","42","43","44","45","46","47","48","49","4a","4b","4c","4d","4e","4f","50","51","52","53","54","55","56","57","58","59","5a","5b","5c","5d","5e","5f","60","61","62","63","64","65","66","67","68","69","6a","6b","6c","6d","6e","6f","70","71","72","73","74","75","76","77","78","79","7a","7b","7c","7d","7e","7f","80","81","82","83","84","85","86","87","88","89","8a","8b","8c","8d","8e","8f","90","91","92","93","94","95","96","97","98","99","9a","9b","9c","9d","9e","9f","a0","a1","a2","a3","a4","a5","a6","a7","a8","a9","aa","ab","ac","ad","ae","af","b0","b1","b2","b3","b4","b5","b6","b7","b8","b9","ba","bb","bc","bd","be","bf","c0","c1","c2","c3","c4","c5","c6","c7","c8","c9","ca","cb","cc","cd","ce","cf","d0","d1","d2","d3","d4","d5","d6","d7","d8","d9","da","db","dc","dd","de","df","e0","e1","e2","e3","e4","e5","e6","e7","e8","e9","ea","eb","ec","ed","ee","ef","f0","f1","f2","f3","f4","f5","f6","f7","f8","f9","fa","fb","fc","fd","fe","ff"];var Xa=Math.PI/180,br=180/Math.PI;function Zi(){let i=Math.random()*4294967295|0,t=Math.random()*4294967295|0,e=Math.random()*4294967295|0,n=Math.random()*4294967295|0;return(Me[i&255]+Me[i>>8&255]+Me[i>>16&255]+Me[i>>24&255]+"-"+Me[t&255]+Me[t>>8&255]+"-"+Me[t>>16&15|64]+Me[t>>24&255]+"-"+Me[e&63|128]+Me[e>>8&255]+"-"+Me[e>>16&255]+Me[e>>24&255]+Me[n&255]+Me[n>>8&255]+Me[n>>16&255]+Me[n>>24&255]).toLowerCase()}function Yt(i,t,e){return Math.max(t,Math.min(e,i))}function kh(i,t){return(i%t+t)%t}function qa(i,t,e){return(1-e)*i+e*t}function is(i,t){switch(t.constructor){case Float32Array:return i;case Uint32Array:return i/4294967295;case Uint16Array:return i/65535;case Uint8Array:return i/255;case Int32Array:return Math.max(i/2147483647,-1);case Int16Array:return Math.max(i/32767,-1);case Int8Array:return Math.max(i/127,-1);default:throw new Error("Invalid component type.")}}function Ie(i,t){switch(t.constructor){case Float32Array:return i;case Uint32Array:return Math.round(i*4294967295);case Uint16Array:return Math.round(i*65535);case Uint8Array:return Math.round(i*255);case Int32Array:return Math.round(i*2147483647);case Int16Array:return Math.round(i*32767);case Int8Array:return Math.round(i*127);default:throw new Error("Invalid component type.")}}var mt=class i{constructor(t=0,e=0){i.prototype.isVector2=!0,this.x=t,this.y=e}get width(){return this.x}set width(t){this.x=t}get height(){return this.y}set height(t){this.y=t}set(t,e){return this.x=t,this.y=e,this}setScalar(t){return this.x=t,this.y=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y)}copy(t){return this.x=t.x,this.y=t.y,this}add(t){return this.x+=t.x,this.y+=t.y,this}addScalar(t){return this.x+=t,this.y+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this}subScalar(t){return this.x-=t,this.y-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this}multiply(t){return this.x*=t.x,this.y*=t.y,this}multiplyScalar(t){return this.x*=t,this.y*=t,this}divide(t){return this.x/=t.x,this.y/=t.y,this}divideScalar(t){return this.multiplyScalar(1/t)}applyMatrix3(t){let e=this.x,n=this.y,s=t.elements;return this.x=s[0]*e+s[3]*n+s[6],this.y=s[1]*e+s[4]*n+s[7],this}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this}clamp(t,e){return this.x=Yt(this.x,t.x,e.x),this.y=Yt(this.y,t.y,e.y),this}clampScalar(t,e){return this.x=Yt(this.x,t,e),this.y=Yt(this.y,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(Yt(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this}negate(){return this.x=-this.x,this.y=-this.y,this}dot(t){return this.x*t.x+this.y*t.y}cross(t){return this.x*t.y-this.y*t.x}lengthSq(){return this.x*this.x+this.y*this.y}length(){return Math.sqrt(this.x*this.x+this.y*this.y)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)}normalize(){return this.divideScalar(this.length()||1)}angle(){return Math.atan2(-this.y,-this.x)+Math.PI}angleTo(t){let e=Math.sqrt(this.lengthSq()*t.lengthSq());if(e===0)return Math.PI/2;let n=this.dot(t)/e;return Math.acos(Yt(n,-1,1))}distanceTo(t){return Math.sqrt(this.distanceToSquared(t))}distanceToSquared(t){let e=this.x-t.x,n=this.y-t.y;return e*e+n*n}manhattanDistanceTo(t){return Math.abs(this.x-t.x)+Math.abs(this.y-t.y)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this}equals(t){return t.x===this.x&&t.y===this.y}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this}rotateAround(t,e){let n=Math.cos(e),s=Math.sin(e),r=this.x-t.x,a=this.y-t.y;return this.x=r*n-a*s+t.x,this.y=r*s+a*n+t.y,this}random(){return this.x=Math.random(),this.y=Math.random(),this}*[Symbol.iterator](){yield this.x,yield this.y}},Sn=class{constructor(t=0,e=0,n=0,s=1){this.isQuaternion=!0,this._x=t,this._y=e,this._z=n,this._w=s}static slerpFlat(t,e,n,s,r,a,o){let c=n[s+0],l=n[s+1],u=n[s+2],h=n[s+3],f=r[a+0],d=r[a+1],y=r[a+2],v=r[a+3];if(o===0){t[e+0]=c,t[e+1]=l,t[e+2]=u,t[e+3]=h;return}if(o===1){t[e+0]=f,t[e+1]=d,t[e+2]=y,t[e+3]=v;return}if(h!==v||c!==f||l!==d||u!==y){let m=1-o,p=c*f+l*d+u*y+h*v,g=p>=0?1:-1,_=1-p*p;if(_>Number.EPSILON){let E=Math.sqrt(_),T=Math.atan2(E,p*g);m=Math.sin(m*T)/E,o=Math.sin(o*T)/E}let x=o*g;if(c=c*m+f*x,l=l*m+d*x,u=u*m+y*x,h=h*m+v*x,m===1-o){let E=1/Math.sqrt(c*c+l*l+u*u+h*h);c*=E,l*=E,u*=E,h*=E}}t[e]=c,t[e+1]=l,t[e+2]=u,t[e+3]=h}static multiplyQuaternionsFlat(t,e,n,s,r,a){let o=n[s],c=n[s+1],l=n[s+2],u=n[s+3],h=r[a],f=r[a+1],d=r[a+2],y=r[a+3];return t[e]=o*y+u*h+c*d-l*f,t[e+1]=c*y+u*f+l*h-o*d,t[e+2]=l*y+u*d+o*f-c*h,t[e+3]=u*y-o*h-c*f-l*d,t}get x(){return this._x}set x(t){this._x=t,this._onChangeCallback()}get y(){return this._y}set y(t){this._y=t,this._onChangeCallback()}get z(){return this._z}set z(t){this._z=t,this._onChangeCallback()}get w(){return this._w}set w(t){this._w=t,this._onChangeCallback()}set(t,e,n,s){return this._x=t,this._y=e,this._z=n,this._w=s,this._onChangeCallback(),this}clone(){return new this.constructor(this._x,this._y,this._z,this._w)}copy(t){return this._x=t.x,this._y=t.y,this._z=t.z,this._w=t.w,this._onChangeCallback(),this}setFromEuler(t,e=!0){let n=t._x,s=t._y,r=t._z,a=t._order,o=Math.cos,c=Math.sin,l=o(n/2),u=o(s/2),h=o(r/2),f=c(n/2),d=c(s/2),y=c(r/2);switch(a){case"XYZ":this._x=f*u*h+l*d*y,this._y=l*d*h-f*u*y,this._z=l*u*y+f*d*h,this._w=l*u*h-f*d*y;break;case"YXZ":this._x=f*u*h+l*d*y,this._y=l*d*h-f*u*y,this._z=l*u*y-f*d*h,this._w=l*u*h+f*d*y;break;case"ZXY":this._x=f*u*h-l*d*y,this._y=l*d*h+f*u*y,this._z=l*u*y+f*d*h,this._w=l*u*h-f*d*y;break;case"ZYX":this._x=f*u*h-l*d*y,this._y=l*d*h+f*u*y,this._z=l*u*y-f*d*h,this._w=l*u*h+f*d*y;break;case"YZX":this._x=f*u*h+l*d*y,this._y=l*d*h+f*u*y,this._z=l*u*y-f*d*h,this._w=l*u*h-f*d*y;break;case"XZY":this._x=f*u*h-l*d*y,this._y=l*d*h-f*u*y,this._z=l*u*y+f*d*h,this._w=l*u*h+f*d*y;break;default:console.warn("THREE.Quaternion: .setFromEuler() encountered an unknown order: "+a)}return e===!0&&this._onChangeCallback(),this}setFromAxisAngle(t,e){let n=e/2,s=Math.sin(n);return this._x=t.x*s,this._y=t.y*s,this._z=t.z*s,this._w=Math.cos(n),this._onChangeCallback(),this}setFromRotationMatrix(t){let e=t.elements,n=e[0],s=e[4],r=e[8],a=e[1],o=e[5],c=e[9],l=e[2],u=e[6],h=e[10],f=n+o+h;if(f>0){let d=.5/Math.sqrt(f+1);this._w=.25/d,this._x=(u-c)*d,this._y=(r-l)*d,this._z=(a-s)*d}else if(n>o&&n>h){let d=2*Math.sqrt(1+n-o-h);this._w=(u-c)/d,this._x=.25*d,this._y=(s+a)/d,this._z=(r+l)/d}else if(o>h){let d=2*Math.sqrt(1+o-n-h);this._w=(r-l)/d,this._x=(s+a)/d,this._y=.25*d,this._z=(c+u)/d}else{let d=2*Math.sqrt(1+h-n-o);this._w=(a-s)/d,this._x=(r+l)/d,this._y=(c+u)/d,this._z=.25*d}return this._onChangeCallback(),this}setFromUnitVectors(t,e){let n=t.dot(e)+1;return n<1e-8?(n=0,Math.abs(t.x)>Math.abs(t.z)?(this._x=-t.y,this._y=t.x,this._z=0,this._w=n):(this._x=0,this._y=-t.z,this._z=t.y,this._w=n)):(this._x=t.y*e.z-t.z*e.y,this._y=t.z*e.x-t.x*e.z,this._z=t.x*e.y-t.y*e.x,this._w=n),this.normalize()}angleTo(t){return 2*Math.acos(Math.abs(Yt(this.dot(t),-1,1)))}rotateTowards(t,e){let n=this.angleTo(t);if(n===0)return this;let s=Math.min(1,e/n);return this.slerp(t,s),this}identity(){return this.set(0,0,0,1)}invert(){return this.conjugate()}conjugate(){return this._x*=-1,this._y*=-1,this._z*=-1,this._onChangeCallback(),this}dot(t){return this._x*t._x+this._y*t._y+this._z*t._z+this._w*t._w}lengthSq(){return this._x*this._x+this._y*this._y+this._z*this._z+this._w*this._w}length(){return Math.sqrt(this._x*this._x+this._y*this._y+this._z*this._z+this._w*this._w)}normalize(){let t=this.length();return t===0?(this._x=0,this._y=0,this._z=0,this._w=1):(t=1/t,this._x=this._x*t,this._y=this._y*t,this._z=this._z*t,this._w=this._w*t),this._onChangeCallback(),this}multiply(t){return this.multiplyQuaternions(this,t)}premultiply(t){return this.multiplyQuaternions(t,this)}multiplyQuaternions(t,e){let n=t._x,s=t._y,r=t._z,a=t._w,o=e._x,c=e._y,l=e._z,u=e._w;return this._x=n*u+a*o+s*l-r*c,this._y=s*u+a*c+r*o-n*l,this._z=r*u+a*l+n*c-s*o,this._w=a*u-n*o-s*c-r*l,this._onChangeCallback(),this}slerp(t,e){if(e===0)return this;if(e===1)return this.copy(t);let n=this._x,s=this._y,r=this._z,a=this._w,o=a*t._w+n*t._x+s*t._y+r*t._z;if(o<0?(this._w=-t._w,this._x=-t._x,this._y=-t._y,this._z=-t._z,o=-o):this.copy(t),o>=1)return this._w=a,this._x=n,this._y=s,this._z=r,this;let c=1-o*o;if(c<=Number.EPSILON){let d=1-e;return this._w=d*a+e*this._w,this._x=d*n+e*this._x,this._y=d*s+e*this._y,this._z=d*r+e*this._z,this.normalize(),this}let l=Math.sqrt(c),u=Math.atan2(l,o),h=Math.sin((1-e)*u)/l,f=Math.sin(e*u)/l;return this._w=a*h+this._w*f,this._x=n*h+this._x*f,this._y=s*h+this._y*f,this._z=r*h+this._z*f,this._onChangeCallback(),this}slerpQuaternions(t,e,n){return this.copy(t).slerp(e,n)}random(){let t=2*Math.PI*Math.random(),e=2*Math.PI*Math.random(),n=Math.random(),s=Math.sqrt(1-n),r=Math.sqrt(n);return this.set(s*Math.sin(t),s*Math.cos(t),r*Math.sin(e),r*Math.cos(e))}equals(t){return t._x===this._x&&t._y===this._y&&t._z===this._z&&t._w===this._w}fromArray(t,e=0){return this._x=t[e],this._y=t[e+1],this._z=t[e+2],this._w=t[e+3],this._onChangeCallback(),this}toArray(t=[],e=0){return t[e]=this._x,t[e+1]=this._y,t[e+2]=this._z,t[e+3]=this._w,t}fromBufferAttribute(t,e){return this._x=t.getX(e),this._y=t.getY(e),this._z=t.getZ(e),this._w=t.getW(e),this._onChangeCallback(),this}toJSON(){return this.toArray()}_onChange(t){return this._onChangeCallback=t,this}_onChangeCallback(){}*[Symbol.iterator](){yield this._x,yield this._y,yield this._z,yield this._w}},U=class i{constructor(t=0,e=0,n=0){i.prototype.isVector3=!0,this.x=t,this.y=e,this.z=n}set(t,e,n){return n===void 0&&(n=this.z),this.x=t,this.y=e,this.z=n,this}setScalar(t){return this.x=t,this.y=t,this.z=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setZ(t){return this.z=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;case 2:this.z=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;case 2:return this.z;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y,this.z)}copy(t){return this.x=t.x,this.y=t.y,this.z=t.z,this}add(t){return this.x+=t.x,this.y+=t.y,this.z+=t.z,this}addScalar(t){return this.x+=t,this.y+=t,this.z+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this.z=t.z+e.z,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this.z+=t.z*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this.z-=t.z,this}subScalar(t){return this.x-=t,this.y-=t,this.z-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this.z=t.z-e.z,this}multiply(t){return this.x*=t.x,this.y*=t.y,this.z*=t.z,this}multiplyScalar(t){return this.x*=t,this.y*=t,this.z*=t,this}multiplyVectors(t,e){return this.x=t.x*e.x,this.y=t.y*e.y,this.z=t.z*e.z,this}applyEuler(t){return this.applyQuaternion(Al.setFromEuler(t))}applyAxisAngle(t,e){return this.applyQuaternion(Al.setFromAxisAngle(t,e))}applyMatrix3(t){let e=this.x,n=this.y,s=this.z,r=t.elements;return this.x=r[0]*e+r[3]*n+r[6]*s,this.y=r[1]*e+r[4]*n+r[7]*s,this.z=r[2]*e+r[5]*n+r[8]*s,this}applyNormalMatrix(t){return this.applyMatrix3(t).normalize()}applyMatrix4(t){let e=this.x,n=this.y,s=this.z,r=t.elements,a=1/(r[3]*e+r[7]*n+r[11]*s+r[15]);return this.x=(r[0]*e+r[4]*n+r[8]*s+r[12])*a,this.y=(r[1]*e+r[5]*n+r[9]*s+r[13])*a,this.z=(r[2]*e+r[6]*n+r[10]*s+r[14])*a,this}applyQuaternion(t){let e=this.x,n=this.y,s=this.z,r=t.x,a=t.y,o=t.z,c=t.w,l=2*(a*s-o*n),u=2*(o*e-r*s),h=2*(r*n-a*e);return this.x=e+c*l+a*h-o*u,this.y=n+c*u+o*l-r*h,this.z=s+c*h+r*u-a*l,this}project(t){return this.applyMatrix4(t.matrixWorldInverse).applyMatrix4(t.projectionMatrix)}unproject(t){return this.applyMatrix4(t.projectionMatrixInverse).applyMatrix4(t.matrixWorld)}transformDirection(t){let e=this.x,n=this.y,s=this.z,r=t.elements;return this.x=r[0]*e+r[4]*n+r[8]*s,this.y=r[1]*e+r[5]*n+r[9]*s,this.z=r[2]*e+r[6]*n+r[10]*s,this.normalize()}divide(t){return this.x/=t.x,this.y/=t.y,this.z/=t.z,this}divideScalar(t){return this.multiplyScalar(1/t)}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this.z=Math.min(this.z,t.z),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this.z=Math.max(this.z,t.z),this}clamp(t,e){return this.x=Yt(this.x,t.x,e.x),this.y=Yt(this.y,t.y,e.y),this.z=Yt(this.z,t.z,e.z),this}clampScalar(t,e){return this.x=Yt(this.x,t,e),this.y=Yt(this.y,t,e),this.z=Yt(this.z,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(Yt(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this.z=Math.floor(this.z),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this.z=Math.ceil(this.z),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this.z=Math.round(this.z),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this.z=Math.trunc(this.z),this}negate(){return this.x=-this.x,this.y=-this.y,this.z=-this.z,this}dot(t){return this.x*t.x+this.y*t.y+this.z*t.z}lengthSq(){return this.x*this.x+this.y*this.y+this.z*this.z}length(){return Math.sqrt(this.x*this.x+this.y*this.y+this.z*this.z)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)+Math.abs(this.z)}normalize(){return this.divideScalar(this.length()||1)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this.z+=(t.z-this.z)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this.z=t.z+(e.z-t.z)*n,this}cross(t){return this.crossVectors(this,t)}crossVectors(t,e){let n=t.x,s=t.y,r=t.z,a=e.x,o=e.y,c=e.z;return this.x=s*c-r*o,this.y=r*a-n*c,this.z=n*o-s*a,this}projectOnVector(t){let e=t.lengthSq();if(e===0)return this.set(0,0,0);let n=t.dot(this)/e;return this.copy(t).multiplyScalar(n)}projectOnPlane(t){return Ya.copy(this).projectOnVector(t),this.sub(Ya)}reflect(t){return this.sub(Ya.copy(t).multiplyScalar(2*this.dot(t)))}angleTo(t){let e=Math.sqrt(this.lengthSq()*t.lengthSq());if(e===0)return Math.PI/2;let n=this.dot(t)/e;return Math.acos(Yt(n,-1,1))}distanceTo(t){return Math.sqrt(this.distanceToSquared(t))}distanceToSquared(t){let e=this.x-t.x,n=this.y-t.y,s=this.z-t.z;return e*e+n*n+s*s}manhattanDistanceTo(t){return Math.abs(this.x-t.x)+Math.abs(this.y-t.y)+Math.abs(this.z-t.z)}setFromSpherical(t){return this.setFromSphericalCoords(t.radius,t.phi,t.theta)}setFromSphericalCoords(t,e,n){let s=Math.sin(e)*t;return this.x=s*Math.sin(n),this.y=Math.cos(e)*t,this.z=s*Math.cos(n),this}setFromCylindrical(t){return this.setFromCylindricalCoords(t.radius,t.theta,t.y)}setFromCylindricalCoords(t,e,n){return this.x=t*Math.sin(e),this.y=n,this.z=t*Math.cos(e),this}setFromMatrixPosition(t){let e=t.elements;return this.x=e[12],this.y=e[13],this.z=e[14],this}setFromMatrixScale(t){let e=this.setFromMatrixColumn(t,0).length(),n=this.setFromMatrixColumn(t,1).length(),s=this.setFromMatrixColumn(t,2).length();return this.x=e,this.y=n,this.z=s,this}setFromMatrixColumn(t,e){return this.fromArray(t.elements,e*4)}setFromMatrix3Column(t,e){return this.fromArray(t.elements,e*3)}setFromEuler(t){return this.x=t._x,this.y=t._y,this.z=t._z,this}setFromColor(t){return this.x=t.r,this.y=t.g,this.z=t.b,this}equals(t){return t.x===this.x&&t.y===this.y&&t.z===this.z}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this.z=t[e+2],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t[e+2]=this.z,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this.z=t.getZ(e),this}random(){return this.x=Math.random(),this.y=Math.random(),this.z=Math.random(),this}randomDirection(){let t=Math.random()*Math.PI*2,e=Math.random()*2-1,n=Math.sqrt(1-e*e);return this.x=n*Math.cos(t),this.y=e,this.z=n*Math.sin(t),this}*[Symbol.iterator](){yield this.x,yield this.y,yield this.z}},Ya=new U,Al=new Sn,Gt=class i{constructor(t,e,n,s,r,a,o,c,l){i.prototype.isMatrix3=!0,this.elements=[1,0,0,0,1,0,0,0,1],t!==void 0&&this.set(t,e,n,s,r,a,o,c,l)}set(t,e,n,s,r,a,o,c,l){let u=this.elements;return u[0]=t,u[1]=s,u[2]=o,u[3]=e,u[4]=r,u[5]=c,u[6]=n,u[7]=a,u[8]=l,this}identity(){return this.set(1,0,0,0,1,0,0,0,1),this}copy(t){let e=this.elements,n=t.elements;return e[0]=n[0],e[1]=n[1],e[2]=n[2],e[3]=n[3],e[4]=n[4],e[5]=n[5],e[6]=n[6],e[7]=n[7],e[8]=n[8],this}extractBasis(t,e,n){return t.setFromMatrix3Column(this,0),e.setFromMatrix3Column(this,1),n.setFromMatrix3Column(this,2),this}setFromMatrix4(t){let e=t.elements;return this.set(e[0],e[4],e[8],e[1],e[5],e[9],e[2],e[6],e[10]),this}multiply(t){return this.multiplyMatrices(this,t)}premultiply(t){return this.multiplyMatrices(t,this)}multiplyMatrices(t,e){let n=t.elements,s=e.elements,r=this.elements,a=n[0],o=n[3],c=n[6],l=n[1],u=n[4],h=n[7],f=n[2],d=n[5],y=n[8],v=s[0],m=s[3],p=s[6],g=s[1],_=s[4],x=s[7],E=s[2],T=s[5],A=s[8];return r[0]=a*v+o*g+c*E,r[3]=a*m+o*_+c*T,r[6]=a*p+o*x+c*A,r[1]=l*v+u*g+h*E,r[4]=l*m+u*_+h*T,r[7]=l*p+u*x+h*A,r[2]=f*v+d*g+y*E,r[5]=f*m+d*_+y*T,r[8]=f*p+d*x+y*A,this}multiplyScalar(t){let e=this.elements;return e[0]*=t,e[3]*=t,e[6]*=t,e[1]*=t,e[4]*=t,e[7]*=t,e[2]*=t,e[5]*=t,e[8]*=t,this}determinant(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],a=t[4],o=t[5],c=t[6],l=t[7],u=t[8];return e*a*u-e*o*l-n*r*u+n*o*c+s*r*l-s*a*c}invert(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],a=t[4],o=t[5],c=t[6],l=t[7],u=t[8],h=u*a-o*l,f=o*c-u*r,d=l*r-a*c,y=e*h+n*f+s*d;if(y===0)return this.set(0,0,0,0,0,0,0,0,0);let v=1/y;return t[0]=h*v,t[1]=(s*l-u*n)*v,t[2]=(o*n-s*a)*v,t[3]=f*v,t[4]=(u*e-s*c)*v,t[5]=(s*r-o*e)*v,t[6]=d*v,t[7]=(n*c-l*e)*v,t[8]=(a*e-n*r)*v,this}transpose(){let t,e=this.elements;return t=e[1],e[1]=e[3],e[3]=t,t=e[2],e[2]=e[6],e[6]=t,t=e[5],e[5]=e[7],e[7]=t,this}getNormalMatrix(t){return this.setFromMatrix4(t).invert().transpose()}transposeIntoArray(t){let e=this.elements;return t[0]=e[0],t[1]=e[3],t[2]=e[6],t[3]=e[1],t[4]=e[4],t[5]=e[7],t[6]=e[2],t[7]=e[5],t[8]=e[8],this}setUvTransform(t,e,n,s,r,a,o){let c=Math.cos(r),l=Math.sin(r);return this.set(n*c,n*l,-n*(c*a+l*o)+a+t,-s*l,s*c,-s*(-l*a+c*o)+o+e,0,0,1),this}scale(t,e){return this.premultiply(Za.makeScale(t,e)),this}rotate(t){return this.premultiply(Za.makeRotation(-t)),this}translate(t,e){return this.premultiply(Za.makeTranslation(t,e)),this}makeTranslation(t,e){return t.isVector2?this.set(1,0,t.x,0,1,t.y,0,0,1):this.set(1,0,t,0,1,e,0,0,1),this}makeRotation(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,-n,0,n,e,0,0,0,1),this}makeScale(t,e){return this.set(t,0,0,0,e,0,0,0,1),this}equals(t){let e=this.elements,n=t.elements;for(let s=0;s<9;s++)if(e[s]!==n[s])return!1;return!0}fromArray(t,e=0){for(let n=0;n<9;n++)this.elements[n]=t[n+e];return this}toArray(t=[],e=0){let n=this.elements;return t[e]=n[0],t[e+1]=n[1],t[e+2]=n[2],t[e+3]=n[3],t[e+4]=n[4],t[e+5]=n[5],t[e+6]=n[6],t[e+7]=n[7],t[e+8]=n[8],t}clone(){return new this.constructor().fromArray(this.elements)}},Za=new Gt;function $o(i){for(let t=i.length-1;t>=0;--t)if(i[t]>=65535)return!0;return!1}function ps(i){return document.createElementNS("http://www.w3.org/1999/xhtml",i)}function zc(){let i=ps("canvas");return i.style.display="block",i}var Cl={};function Fi(i){i in Cl||(Cl[i]=!0,console.warn(i))}function kc(i,t,e){return new Promise(function(n,s){function r(){switch(i.clientWaitSync(t,i.SYNC_FLUSH_COMMANDS_BIT,0)){case i.WAIT_FAILED:s();break;case i.TIMEOUT_EXPIRED:setTimeout(r,e);break;default:n()}}setTimeout(r,e)})}var Rl=new Gt().set(.4123908,.3575843,.1804808,.212639,.7151687,.0721923,.0193308,.1191948,.9505322),Il=new Gt().set(3.2409699,-1.5373832,-.4986108,-.9692436,1.8759675,.0415551,.0556301,-.203977,1.0569715);function Vh(){let i={enabled:!0,workingColorSpace:oi,spaces:{},convert:function(s,r,a){return this.enabled===!1||r===a||!r||!a||(this.spaces[r].transfer===jt&&(s.r=yn(s.r),s.g=yn(s.g),s.b=yn(s.b)),this.spaces[r].primaries!==this.spaces[a].primaries&&(s.applyMatrix3(this.spaces[r].toXYZ),s.applyMatrix3(this.spaces[a].fromXYZ)),this.spaces[a].transfer===jt&&(s.r=Ui(s.r),s.g=Ui(s.g),s.b=Ui(s.b))),s},workingToColorSpace:function(s,r){return this.convert(s,this.workingColorSpace,r)},colorSpaceToWorking:function(s,r){return this.convert(s,r,this.workingColorSpace)},getPrimaries:function(s){return this.spaces[s].primaries},getTransfer:function(s){return s===Pn?ds:this.spaces[s].transfer},getToneMappingMode:function(s){return this.spaces[s].outputColorSpaceConfig.toneMappingMode||"standard"},getLuminanceCoefficients:function(s,r=this.workingColorSpace){return s.fromArray(this.spaces[r].luminanceCoefficients)},define:function(s){Object.assign(this.spaces,s)},_getMatrix:function(s,r,a){return s.copy(this.spaces[r].toXYZ).multiply(this.spaces[a].fromXYZ)},_getDrawingBufferColorSpace:function(s){return this.spaces[s].outputColorSpaceConfig.drawingBufferColorSpace},_getUnpackColorSpace:function(s=this.workingColorSpace){return this.spaces[s].workingColorSpaceConfig.unpackColorSpace},fromWorkingColorSpace:function(s,r){return Fi("THREE.ColorManagement: .fromWorkingColorSpace() has been renamed to .workingToColorSpace()."),i.workingToColorSpace(s,r)},toWorkingColorSpace:function(s,r){return Fi("THREE.ColorManagement: .toWorkingColorSpace() has been renamed to .colorSpaceToWorking()."),i.colorSpaceToWorking(s,r)}},t=[.64,.33,.3,.6,.15,.06],e=[.2126,.7152,.0722],n=[.3127,.329];return i.define({[oi]:{primaries:t,whitePoint:n,transfer:ds,toXYZ:Rl,fromXYZ:Il,luminanceCoefficients:e,workingColorSpaceConfig:{unpackColorSpace:ve},outputColorSpaceConfig:{drawingBufferColorSpace:ve}},[ve]:{primaries:t,whitePoint:n,transfer:jt,toXYZ:Rl,fromXYZ:Il,luminanceCoefficients:e,outputColorSpaceConfig:{drawingBufferColorSpace:ve}}}),i}var $t=Vh();function yn(i){return i<.04045?i*.0773993808:Math.pow(i*.9478672986+.0521327014,2.4)}function Ui(i){return i<.0031308?i*12.92:1.055*Math.pow(i,.41666)-.055}var Si,Tr=class{static getDataURL(t,e="image/png"){if(/^data:/i.test(t.src)||typeof HTMLCanvasElement>"u")return t.src;let n;if(t instanceof HTMLCanvasElement)n=t;else{Si===void 0&&(Si=ps("canvas")),Si.width=t.width,Si.height=t.height;let s=Si.getContext("2d");t instanceof ImageData?s.putImageData(t,0,0):s.drawImage(t,0,0,t.width,t.height),n=Si}return n.toDataURL(e)}static sRGBToLinear(t){if(typeof HTMLImageElement<"u"&&t instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&t instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&t instanceof ImageBitmap){let e=ps("canvas");e.width=t.width,e.height=t.height;let n=e.getContext("2d");n.drawImage(t,0,0,t.width,t.height);let s=n.getImageData(0,0,t.width,t.height),r=s.data;for(let a=0;a<r.length;a++)r[a]=yn(r[a]/255)*255;return n.putImageData(s,0,0),e}else if(t.data){let e=t.data.slice(0);for(let n=0;n<e.length;n++)e instanceof Uint8Array||e instanceof Uint8ClampedArray?e[n]=Math.floor(yn(e[n]/255)*255):e[n]=yn(e[n]);return{data:e,width:t.width,height:t.height}}else return console.warn("THREE.ImageUtils.sRGBToLinear(): Unsupported image type. No color space conversion applied."),t}},Hh=0,Oi=class{constructor(t=null){this.isSource=!0,Object.defineProperty(this,"id",{value:Hh++}),this.uuid=Zi(),this.data=t,this.dataReady=!0,this.version=0}getSize(t){let e=this.data;return typeof HTMLVideoElement<"u"&&e instanceof HTMLVideoElement?t.set(e.videoWidth,e.videoHeight,0):e instanceof VideoFrame?t.set(e.displayHeight,e.displayWidth,0):e!==null?t.set(e.width,e.height,e.depth||0):t.set(0,0,0),t}set needsUpdate(t){t===!0&&this.version++}toJSON(t){let e=t===void 0||typeof t=="string";if(!e&&t.images[this.uuid]!==void 0)return t.images[this.uuid];let n={uuid:this.uuid,url:""},s=this.data;if(s!==null){let r;if(Array.isArray(s)){r=[];for(let a=0,o=s.length;a<o;a++)s[a].isDataTexture?r.push(Ja(s[a].image)):r.push(Ja(s[a]))}else r=Ja(s);n.url=r}return e||(t.images[this.uuid]=n),n}};function Ja(i){return typeof HTMLImageElement<"u"&&i instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&i instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&i instanceof ImageBitmap?Tr.getDataURL(i):i.data?{data:Array.from(i.data),width:i.width,height:i.height,type:i.data.constructor.name}:(console.warn("THREE.Texture: Unable to serialize Texture."),{})}var Gh=0,$a=new U,Le=class i extends Mn{constructor(t=i.DEFAULT_IMAGE,e=i.DEFAULT_MAPPING,n=kn,s=kn,r=je,a=Jn,o=Ye,c=nn,l=i.DEFAULT_ANISOTROPY,u=Pn){super(),this.isTexture=!0,Object.defineProperty(this,"id",{value:Gh++}),this.uuid=Zi(),this.name="",this.source=new Oi(t),this.mipmaps=[],this.mapping=e,this.channel=0,this.wrapS=n,this.wrapT=s,this.magFilter=r,this.minFilter=a,this.anisotropy=l,this.format=o,this.internalFormat=null,this.type=c,this.offset=new mt(0,0),this.repeat=new mt(1,1),this.center=new mt(0,0),this.rotation=0,this.matrixAutoUpdate=!0,this.matrix=new Gt,this.generateMipmaps=!0,this.premultiplyAlpha=!1,this.flipY=!0,this.unpackAlignment=4,this.colorSpace=u,this.userData={},this.updateRanges=[],this.version=0,this.onUpdate=null,this.renderTarget=null,this.isRenderTargetTexture=!1,this.isArrayTexture=!!(t&&t.depth&&t.depth>1),this.pmremVersion=0}get width(){return this.source.getSize($a).x}get height(){return this.source.getSize($a).y}get depth(){return this.source.getSize($a).z}get image(){return this.source.data}set image(t=null){this.source.data=t}updateMatrix(){this.matrix.setUvTransform(this.offset.x,this.offset.y,this.repeat.x,this.repeat.y,this.rotation,this.center.x,this.center.y)}addUpdateRange(t,e){this.updateRanges.push({start:t,count:e})}clearUpdateRanges(){this.updateRanges.length=0}clone(){return new this.constructor().copy(this)}copy(t){return this.name=t.name,this.source=t.source,this.mipmaps=t.mipmaps.slice(0),this.mapping=t.mapping,this.channel=t.channel,this.wrapS=t.wrapS,this.wrapT=t.wrapT,this.magFilter=t.magFilter,this.minFilter=t.minFilter,this.anisotropy=t.anisotropy,this.format=t.format,this.internalFormat=t.internalFormat,this.type=t.type,this.offset.copy(t.offset),this.repeat.copy(t.repeat),this.center.copy(t.center),this.rotation=t.rotation,this.matrixAutoUpdate=t.matrixAutoUpdate,this.matrix.copy(t.matrix),this.generateMipmaps=t.generateMipmaps,this.premultiplyAlpha=t.premultiplyAlpha,this.flipY=t.flipY,this.unpackAlignment=t.unpackAlignment,this.colorSpace=t.colorSpace,this.renderTarget=t.renderTarget,this.isRenderTargetTexture=t.isRenderTargetTexture,this.isArrayTexture=t.isArrayTexture,this.userData=JSON.parse(JSON.stringify(t.userData)),this.needsUpdate=!0,this}setValues(t){for(let e in t){let n=t[e];if(n===void 0){console.warn(`THREE.Texture.setValues(): parameter '${e}' has value of undefined.`);continue}let s=this[e];if(s===void 0){console.warn(`THREE.Texture.setValues(): property '${e}' does not exist.`);continue}s&&n&&s.isVector2&&n.isVector2||s&&n&&s.isVector3&&n.isVector3||s&&n&&s.isMatrix3&&n.isMatrix3?s.copy(n):this[e]=n}}toJSON(t){let e=t===void 0||typeof t=="string";if(!e&&t.textures[this.uuid]!==void 0)return t.textures[this.uuid];let n={metadata:{version:4.7,type:"Texture",generator:"Texture.toJSON"},uuid:this.uuid,name:this.name,image:this.source.toJSON(t).uuid,mapping:this.mapping,channel:this.channel,repeat:[this.repeat.x,this.repeat.y],offset:[this.offset.x,this.offset.y],center:[this.center.x,this.center.y],rotation:this.rotation,wrap:[this.wrapS,this.wrapT],format:this.format,internalFormat:this.internalFormat,type:this.type,colorSpace:this.colorSpace,minFilter:this.minFilter,magFilter:this.magFilter,anisotropy:this.anisotropy,flipY:this.flipY,generateMipmaps:this.generateMipmaps,premultiplyAlpha:this.premultiplyAlpha,unpackAlignment:this.unpackAlignment};return Object.keys(this.userData).length>0&&(n.userData=this.userData),e||(t.textures[this.uuid]=n),n}dispose(){this.dispatchEvent({type:"dispose"})}transformUv(t){if(this.mapping!==Bo)return t;if(t.applyMatrix3(this.matrix),t.x<0||t.x>1)switch(this.wrapS){case vr:t.x=t.x-Math.floor(t.x);break;case kn:t.x=t.x<0?0:1;break;case Mr:Math.abs(Math.floor(t.x)%2)===1?t.x=Math.ceil(t.x)-t.x:t.x=t.x-Math.floor(t.x);break}if(t.y<0||t.y>1)switch(this.wrapT){case vr:t.y=t.y-Math.floor(t.y);break;case kn:t.y=t.y<0?0:1;break;case Mr:Math.abs(Math.floor(t.y)%2)===1?t.y=Math.ceil(t.y)-t.y:t.y=t.y-Math.floor(t.y);break}return this.flipY&&(t.y=1-t.y),t}set needsUpdate(t){t===!0&&(this.version++,this.source.needsUpdate=!0)}set needsPMREMUpdate(t){t===!0&&this.pmremVersion++}};Le.DEFAULT_IMAGE=null;Le.DEFAULT_MAPPING=Bo;Le.DEFAULT_ANISOTROPY=1;var de=class i{constructor(t=0,e=0,n=0,s=1){i.prototype.isVector4=!0,this.x=t,this.y=e,this.z=n,this.w=s}get width(){return this.z}set width(t){this.z=t}get height(){return this.w}set height(t){this.w=t}set(t,e,n,s){return this.x=t,this.y=e,this.z=n,this.w=s,this}setScalar(t){return this.x=t,this.y=t,this.z=t,this.w=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setZ(t){return this.z=t,this}setW(t){return this.w=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;case 2:this.z=e;break;case 3:this.w=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;case 2:return this.z;case 3:return this.w;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y,this.z,this.w)}copy(t){return this.x=t.x,this.y=t.y,this.z=t.z,this.w=t.w!==void 0?t.w:1,this}add(t){return this.x+=t.x,this.y+=t.y,this.z+=t.z,this.w+=t.w,this}addScalar(t){return this.x+=t,this.y+=t,this.z+=t,this.w+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this.z=t.z+e.z,this.w=t.w+e.w,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this.z+=t.z*e,this.w+=t.w*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this.z-=t.z,this.w-=t.w,this}subScalar(t){return this.x-=t,this.y-=t,this.z-=t,this.w-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this.z=t.z-e.z,this.w=t.w-e.w,this}multiply(t){return this.x*=t.x,this.y*=t.y,this.z*=t.z,this.w*=t.w,this}multiplyScalar(t){return this.x*=t,this.y*=t,this.z*=t,this.w*=t,this}applyMatrix4(t){let e=this.x,n=this.y,s=this.z,r=this.w,a=t.elements;return this.x=a[0]*e+a[4]*n+a[8]*s+a[12]*r,this.y=a[1]*e+a[5]*n+a[9]*s+a[13]*r,this.z=a[2]*e+a[6]*n+a[10]*s+a[14]*r,this.w=a[3]*e+a[7]*n+a[11]*s+a[15]*r,this}divide(t){return this.x/=t.x,this.y/=t.y,this.z/=t.z,this.w/=t.w,this}divideScalar(t){return this.multiplyScalar(1/t)}setAxisAngleFromQuaternion(t){this.w=2*Math.acos(t.w);let e=Math.sqrt(1-t.w*t.w);return e<1e-4?(this.x=1,this.y=0,this.z=0):(this.x=t.x/e,this.y=t.y/e,this.z=t.z/e),this}setAxisAngleFromRotationMatrix(t){let e,n,s,r,c=t.elements,l=c[0],u=c[4],h=c[8],f=c[1],d=c[5],y=c[9],v=c[2],m=c[6],p=c[10];if(Math.abs(u-f)<.01&&Math.abs(h-v)<.01&&Math.abs(y-m)<.01){if(Math.abs(u+f)<.1&&Math.abs(h+v)<.1&&Math.abs(y+m)<.1&&Math.abs(l+d+p-3)<.1)return this.set(1,0,0,0),this;e=Math.PI;let _=(l+1)/2,x=(d+1)/2,E=(p+1)/2,T=(u+f)/4,A=(h+v)/4,I=(y+m)/4;return _>x&&_>E?_<.01?(n=0,s=.707106781,r=.707106781):(n=Math.sqrt(_),s=T/n,r=A/n):x>E?x<.01?(n=.707106781,s=0,r=.707106781):(s=Math.sqrt(x),n=T/s,r=I/s):E<.01?(n=.707106781,s=.707106781,r=0):(r=Math.sqrt(E),n=A/r,s=I/r),this.set(n,s,r,e),this}let g=Math.sqrt((m-y)*(m-y)+(h-v)*(h-v)+(f-u)*(f-u));return Math.abs(g)<.001&&(g=1),this.x=(m-y)/g,this.y=(h-v)/g,this.z=(f-u)/g,this.w=Math.acos((l+d+p-1)/2),this}setFromMatrixPosition(t){let e=t.elements;return this.x=e[12],this.y=e[13],this.z=e[14],this.w=e[15],this}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this.z=Math.min(this.z,t.z),this.w=Math.min(this.w,t.w),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this.z=Math.max(this.z,t.z),this.w=Math.max(this.w,t.w),this}clamp(t,e){return this.x=Yt(this.x,t.x,e.x),this.y=Yt(this.y,t.y,e.y),this.z=Yt(this.z,t.z,e.z),this.w=Yt(this.w,t.w,e.w),this}clampScalar(t,e){return this.x=Yt(this.x,t,e),this.y=Yt(this.y,t,e),this.z=Yt(this.z,t,e),this.w=Yt(this.w,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(Yt(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this.z=Math.floor(this.z),this.w=Math.floor(this.w),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this.z=Math.ceil(this.z),this.w=Math.ceil(this.w),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this.z=Math.round(this.z),this.w=Math.round(this.w),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this.z=Math.trunc(this.z),this.w=Math.trunc(this.w),this}negate(){return this.x=-this.x,this.y=-this.y,this.z=-this.z,this.w=-this.w,this}dot(t){return this.x*t.x+this.y*t.y+this.z*t.z+this.w*t.w}lengthSq(){return this.x*this.x+this.y*this.y+this.z*this.z+this.w*this.w}length(){return Math.sqrt(this.x*this.x+this.y*this.y+this.z*this.z+this.w*this.w)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)+Math.abs(this.z)+Math.abs(this.w)}normalize(){return this.divideScalar(this.length()||1)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this.z+=(t.z-this.z)*e,this.w+=(t.w-this.w)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this.z=t.z+(e.z-t.z)*n,this.w=t.w+(e.w-t.w)*n,this}equals(t){return t.x===this.x&&t.y===this.y&&t.z===this.z&&t.w===this.w}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this.z=t[e+2],this.w=t[e+3],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t[e+2]=this.z,t[e+3]=this.w,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this.z=t.getZ(e),this.w=t.getW(e),this}random(){return this.x=Math.random(),this.y=Math.random(),this.z=Math.random(),this.w=Math.random(),this}*[Symbol.iterator](){yield this.x,yield this.y,yield this.z,yield this.w}},Er=class extends Mn{constructor(t=1,e=1,n={}){super(),n=Object.assign({generateMipmaps:!1,internalFormat:null,minFilter:je,depthBuffer:!0,stencilBuffer:!1,resolveDepthBuffer:!0,resolveStencilBuffer:!0,depthTexture:null,samples:0,count:1,depth:1,multiview:!1},n),this.isRenderTarget=!0,this.width=t,this.height=e,this.depth=n.depth,this.scissor=new de(0,0,t,e),this.scissorTest=!1,this.viewport=new de(0,0,t,e);let s={width:t,height:e,depth:n.depth},r=new Le(s);this.textures=[];let a=n.count;for(let o=0;o<a;o++)this.textures[o]=r.clone(),this.textures[o].isRenderTargetTexture=!0,this.textures[o].renderTarget=this;this._setTextureOptions(n),this.depthBuffer=n.depthBuffer,this.stencilBuffer=n.stencilBuffer,this.resolveDepthBuffer=n.resolveDepthBuffer,this.resolveStencilBuffer=n.resolveStencilBuffer,this._depthTexture=null,this.depthTexture=n.depthTexture,this.samples=n.samples,this.multiview=n.multiview}_setTextureOptions(t={}){let e={minFilter:je,generateMipmaps:!1,flipY:!1,internalFormat:null};t.mapping!==void 0&&(e.mapping=t.mapping),t.wrapS!==void 0&&(e.wrapS=t.wrapS),t.wrapT!==void 0&&(e.wrapT=t.wrapT),t.wrapR!==void 0&&(e.wrapR=t.wrapR),t.magFilter!==void 0&&(e.magFilter=t.magFilter),t.minFilter!==void 0&&(e.minFilter=t.minFilter),t.format!==void 0&&(e.format=t.format),t.type!==void 0&&(e.type=t.type),t.anisotropy!==void 0&&(e.anisotropy=t.anisotropy),t.colorSpace!==void 0&&(e.colorSpace=t.colorSpace),t.flipY!==void 0&&(e.flipY=t.flipY),t.generateMipmaps!==void 0&&(e.generateMipmaps=t.generateMipmaps),t.internalFormat!==void 0&&(e.internalFormat=t.internalFormat);for(let n=0;n<this.textures.length;n++)this.textures[n].setValues(e)}get texture(){return this.textures[0]}set texture(t){this.textures[0]=t}set depthTexture(t){this._depthTexture!==null&&(this._depthTexture.renderTarget=null),t!==null&&(t.renderTarget=this),this._depthTexture=t}get depthTexture(){return this._depthTexture}setSize(t,e,n=1){if(this.width!==t||this.height!==e||this.depth!==n){this.width=t,this.height=e,this.depth=n;for(let s=0,r=this.textures.length;s<r;s++)this.textures[s].image.width=t,this.textures[s].image.height=e,this.textures[s].image.depth=n,this.textures[s].isArrayTexture=this.textures[s].image.depth>1;this.dispose()}this.viewport.set(0,0,t,e),this.scissor.set(0,0,t,e)}clone(){return new this.constructor().copy(this)}copy(t){this.width=t.width,this.height=t.height,this.depth=t.depth,this.scissor.copy(t.scissor),this.scissorTest=t.scissorTest,this.viewport.copy(t.viewport),this.textures.length=0;for(let e=0,n=t.textures.length;e<n;e++){this.textures[e]=t.textures[e].clone(),this.textures[e].isRenderTargetTexture=!0,this.textures[e].renderTarget=this;let s=Object.assign({},t.textures[e].image);this.textures[e].source=new Oi(s)}return this.depthBuffer=t.depthBuffer,this.stencilBuffer=t.stencilBuffer,this.resolveDepthBuffer=t.resolveDepthBuffer,this.resolveStencilBuffer=t.resolveStencilBuffer,t.depthTexture!==null&&(this.depthTexture=t.depthTexture.clone()),this.samples=t.samples,this}dispose(){this.dispatchEvent({type:"dispose"})}},on=class extends Er{constructor(t=1,e=1,n={}){super(t,e,n),this.isWebGLRenderTarget=!0}},ms=class extends Le{constructor(t=null,e=1,n=1,s=1){super(null),this.isDataArrayTexture=!0,this.image={data:t,width:e,height:n,depth:s},this.magFilter=Xe,this.minFilter=Xe,this.wrapR=kn,this.generateMipmaps=!1,this.flipY=!1,this.unpackAlignment=1,this.layerUpdates=new Set}addLayerUpdate(t){this.layerUpdates.add(t)}clearLayerUpdates(){this.layerUpdates.clear()}};var wr=class extends Le{constructor(t=null,e=1,n=1,s=1){super(null),this.isData3DTexture=!0,this.image={data:t,width:e,height:n,depth:s},this.magFilter=Xe,this.minFilter=Xe,this.wrapR=kn,this.generateMipmaps=!1,this.flipY=!1,this.unpackAlignment=1}};var Hn=class{constructor(t=new U(1/0,1/0,1/0),e=new U(-1/0,-1/0,-1/0)){this.isBox3=!0,this.min=t,this.max=e}set(t,e){return this.min.copy(t),this.max.copy(e),this}setFromArray(t){this.makeEmpty();for(let e=0,n=t.length;e<n;e+=3)this.expandByPoint(Je.fromArray(t,e));return this}setFromBufferAttribute(t){this.makeEmpty();for(let e=0,n=t.count;e<n;e++)this.expandByPoint(Je.fromBufferAttribute(t,e));return this}setFromPoints(t){this.makeEmpty();for(let e=0,n=t.length;e<n;e++)this.expandByPoint(t[e]);return this}setFromCenterAndSize(t,e){let n=Je.copy(e).multiplyScalar(.5);return this.min.copy(t).sub(n),this.max.copy(t).add(n),this}setFromObject(t,e=!1){return this.makeEmpty(),this.expandByObject(t,e)}clone(){return new this.constructor().copy(this)}copy(t){return this.min.copy(t.min),this.max.copy(t.max),this}makeEmpty(){return this.min.x=this.min.y=this.min.z=1/0,this.max.x=this.max.y=this.max.z=-1/0,this}isEmpty(){return this.max.x<this.min.x||this.max.y<this.min.y||this.max.z<this.min.z}getCenter(t){return this.isEmpty()?t.set(0,0,0):t.addVectors(this.min,this.max).multiplyScalar(.5)}getSize(t){return this.isEmpty()?t.set(0,0,0):t.subVectors(this.max,this.min)}expandByPoint(t){return this.min.min(t),this.max.max(t),this}expandByVector(t){return this.min.sub(t),this.max.add(t),this}expandByScalar(t){return this.min.addScalar(-t),this.max.addScalar(t),this}expandByObject(t,e=!1){t.updateWorldMatrix(!1,!1);let n=t.geometry;if(n!==void 0){let r=n.getAttribute("position");if(e===!0&&r!==void 0&&t.isInstancedMesh!==!0)for(let a=0,o=r.count;a<o;a++)t.isMesh===!0?t.getVertexPosition(a,Je):Je.fromBufferAttribute(r,a),Je.applyMatrix4(t.matrixWorld),this.expandByPoint(Je);else t.boundingBox!==void 0?(t.boundingBox===null&&t.computeBoundingBox(),$s.copy(t.boundingBox)):(n.boundingBox===null&&n.computeBoundingBox(),$s.copy(n.boundingBox)),$s.applyMatrix4(t.matrixWorld),this.union($s)}let s=t.children;for(let r=0,a=s.length;r<a;r++)this.expandByObject(s[r],e);return this}containsPoint(t){return t.x>=this.min.x&&t.x<=this.max.x&&t.y>=this.min.y&&t.y<=this.max.y&&t.z>=this.min.z&&t.z<=this.max.z}containsBox(t){return this.min.x<=t.min.x&&t.max.x<=this.max.x&&this.min.y<=t.min.y&&t.max.y<=this.max.y&&this.min.z<=t.min.z&&t.max.z<=this.max.z}getParameter(t,e){return e.set((t.x-this.min.x)/(this.max.x-this.min.x),(t.y-this.min.y)/(this.max.y-this.min.y),(t.z-this.min.z)/(this.max.z-this.min.z))}intersectsBox(t){return t.max.x>=this.min.x&&t.min.x<=this.max.x&&t.max.y>=this.min.y&&t.min.y<=this.max.y&&t.max.z>=this.min.z&&t.min.z<=this.max.z}intersectsSphere(t){return this.clampPoint(t.center,Je),Je.distanceToSquared(t.center)<=t.radius*t.radius}intersectsPlane(t){let e,n;return t.normal.x>0?(e=t.normal.x*this.min.x,n=t.normal.x*this.max.x):(e=t.normal.x*this.max.x,n=t.normal.x*this.min.x),t.normal.y>0?(e+=t.normal.y*this.min.y,n+=t.normal.y*this.max.y):(e+=t.normal.y*this.max.y,n+=t.normal.y*this.min.y),t.normal.z>0?(e+=t.normal.z*this.min.z,n+=t.normal.z*this.max.z):(e+=t.normal.z*this.max.z,n+=t.normal.z*this.min.z),e<=-t.constant&&n>=-t.constant}intersectsTriangle(t){if(this.isEmpty())return!1;this.getCenter(ss),Ks.subVectors(this.max,ss),bi.subVectors(t.a,ss),Ti.subVectors(t.b,ss),Ei.subVectors(t.c,ss),Dn.subVectors(Ti,bi),Un.subVectors(Ei,Ti),jn.subVectors(bi,Ei);let e=[0,-Dn.z,Dn.y,0,-Un.z,Un.y,0,-jn.z,jn.y,Dn.z,0,-Dn.x,Un.z,0,-Un.x,jn.z,0,-jn.x,-Dn.y,Dn.x,0,-Un.y,Un.x,0,-jn.y,jn.x,0];return!Ka(e,bi,Ti,Ei,Ks)||(e=[1,0,0,0,1,0,0,0,1],!Ka(e,bi,Ti,Ei,Ks))?!1:(Qs.crossVectors(Dn,Un),e=[Qs.x,Qs.y,Qs.z],Ka(e,bi,Ti,Ei,Ks))}clampPoint(t,e){return e.copy(t).clamp(this.min,this.max)}distanceToPoint(t){return this.clampPoint(t,Je).distanceTo(t)}getBoundingSphere(t){return this.isEmpty()?t.makeEmpty():(this.getCenter(t.center),t.radius=this.getSize(Je).length()*.5),t}intersect(t){return this.min.max(t.min),this.max.min(t.max),this.isEmpty()&&this.makeEmpty(),this}union(t){return this.min.min(t.min),this.max.max(t.max),this}applyMatrix4(t){return this.isEmpty()?this:(pn[0].set(this.min.x,this.min.y,this.min.z).applyMatrix4(t),pn[1].set(this.min.x,this.min.y,this.max.z).applyMatrix4(t),pn[2].set(this.min.x,this.max.y,this.min.z).applyMatrix4(t),pn[3].set(this.min.x,this.max.y,this.max.z).applyMatrix4(t),pn[4].set(this.max.x,this.min.y,this.min.z).applyMatrix4(t),pn[5].set(this.max.x,this.min.y,this.max.z).applyMatrix4(t),pn[6].set(this.max.x,this.max.y,this.min.z).applyMatrix4(t),pn[7].set(this.max.x,this.max.y,this.max.z).applyMatrix4(t),this.setFromPoints(pn),this)}translate(t){return this.min.add(t),this.max.add(t),this}equals(t){return t.min.equals(this.min)&&t.max.equals(this.max)}toJSON(){return{min:this.min.toArray(),max:this.max.toArray()}}fromJSON(t){return this.min.fromArray(t.min),this.max.fromArray(t.max),this}},pn=[new U,new U,new U,new U,new U,new U,new U,new U],Je=new U,$s=new Hn,bi=new U,Ti=new U,Ei=new U,Dn=new U,Un=new U,jn=new U,ss=new U,Ks=new U,Qs=new U,ti=new U;function Ka(i,t,e,n,s){for(let r=0,a=i.length-3;r<=a;r+=3){ti.fromArray(i,r);let o=s.x*Math.abs(ti.x)+s.y*Math.abs(ti.y)+s.z*Math.abs(ti.z),c=t.dot(ti),l=e.dot(ti),u=n.dot(ti);if(Math.max(-Math.max(c,l,u),Math.min(c,l,u))>o)return!1}return!0}var Wh=new Hn,rs=new U,Qa=new U,Bi=class{constructor(t=new U,e=-1){this.isSphere=!0,this.center=t,this.radius=e}set(t,e){return this.center.copy(t),this.radius=e,this}setFromPoints(t,e){let n=this.center;e!==void 0?n.copy(e):Wh.setFromPoints(t).getCenter(n);let s=0;for(let r=0,a=t.length;r<a;r++)s=Math.max(s,n.distanceToSquared(t[r]));return this.radius=Math.sqrt(s),this}copy(t){return this.center.copy(t.center),this.radius=t.radius,this}isEmpty(){return this.radius<0}makeEmpty(){return this.center.set(0,0,0),this.radius=-1,this}containsPoint(t){return t.distanceToSquared(this.center)<=this.radius*this.radius}distanceToPoint(t){return t.distanceTo(this.center)-this.radius}intersectsSphere(t){let e=this.radius+t.radius;return t.center.distanceToSquared(this.center)<=e*e}intersectsBox(t){return t.intersectsSphere(this)}intersectsPlane(t){return Math.abs(t.distanceToPoint(this.center))<=this.radius}clampPoint(t,e){let n=this.center.distanceToSquared(t);return e.copy(t),n>this.radius*this.radius&&(e.sub(this.center).normalize(),e.multiplyScalar(this.radius).add(this.center)),e}getBoundingBox(t){return this.isEmpty()?(t.makeEmpty(),t):(t.set(this.center,this.center),t.expandByScalar(this.radius),t)}applyMatrix4(t){return this.center.applyMatrix4(t),this.radius=this.radius*t.getMaxScaleOnAxis(),this}translate(t){return this.center.add(t),this}expandByPoint(t){if(this.isEmpty())return this.center.copy(t),this.radius=0,this;rs.subVectors(t,this.center);let e=rs.lengthSq();if(e>this.radius*this.radius){let n=Math.sqrt(e),s=(n-this.radius)*.5;this.center.addScaledVector(rs,s/n),this.radius+=s}return this}union(t){return t.isEmpty()?this:this.isEmpty()?(this.copy(t),this):(this.center.equals(t.center)===!0?this.radius=Math.max(this.radius,t.radius):(Qa.subVectors(t.center,this.center).setLength(t.radius),this.expandByPoint(rs.copy(t.center).add(Qa)),this.expandByPoint(rs.copy(t.center).sub(Qa))),this)}equals(t){return t.center.equals(this.center)&&t.radius===this.radius}clone(){return new this.constructor().copy(this)}toJSON(){return{radius:this.radius,center:this.center.toArray()}}fromJSON(t){return this.radius=t.radius,this.center.fromArray(t.center),this}},mn=new U,ja=new U,js=new U,Nn=new U,to=new U,tr=new U,eo=new U,gs=class{constructor(t=new U,e=new U(0,0,-1)){this.origin=t,this.direction=e}set(t,e){return this.origin.copy(t),this.direction.copy(e),this}copy(t){return this.origin.copy(t.origin),this.direction.copy(t.direction),this}at(t,e){return e.copy(this.origin).addScaledVector(this.direction,t)}lookAt(t){return this.direction.copy(t).sub(this.origin).normalize(),this}recast(t){return this.origin.copy(this.at(t,mn)),this}closestPointToPoint(t,e){e.subVectors(t,this.origin);let n=e.dot(this.direction);return n<0?e.copy(this.origin):e.copy(this.origin).addScaledVector(this.direction,n)}distanceToPoint(t){return Math.sqrt(this.distanceSqToPoint(t))}distanceSqToPoint(t){let e=mn.subVectors(t,this.origin).dot(this.direction);return e<0?this.origin.distanceToSquared(t):(mn.copy(this.origin).addScaledVector(this.direction,e),mn.distanceToSquared(t))}distanceSqToSegment(t,e,n,s){ja.copy(t).add(e).multiplyScalar(.5),js.copy(e).sub(t).normalize(),Nn.copy(this.origin).sub(ja);let r=t.distanceTo(e)*.5,a=-this.direction.dot(js),o=Nn.dot(this.direction),c=-Nn.dot(js),l=Nn.lengthSq(),u=Math.abs(1-a*a),h,f,d,y;if(u>0)if(h=a*c-o,f=a*o-c,y=r*u,h>=0)if(f>=-y)if(f<=y){let v=1/u;h*=v,f*=v,d=h*(h+a*f+2*o)+f*(a*h+f+2*c)+l}else f=r,h=Math.max(0,-(a*f+o)),d=-h*h+f*(f+2*c)+l;else f=-r,h=Math.max(0,-(a*f+o)),d=-h*h+f*(f+2*c)+l;else f<=-y?(h=Math.max(0,-(-a*r+o)),f=h>0?-r:Math.min(Math.max(-r,-c),r),d=-h*h+f*(f+2*c)+l):f<=y?(h=0,f=Math.min(Math.max(-r,-c),r),d=f*(f+2*c)+l):(h=Math.max(0,-(a*r+o)),f=h>0?r:Math.min(Math.max(-r,-c),r),d=-h*h+f*(f+2*c)+l);else f=a>0?-r:r,h=Math.max(0,-(a*f+o)),d=-h*h+f*(f+2*c)+l;return n&&n.copy(this.origin).addScaledVector(this.direction,h),s&&s.copy(ja).addScaledVector(js,f),d}intersectSphere(t,e){mn.subVectors(t.center,this.origin);let n=mn.dot(this.direction),s=mn.dot(mn)-n*n,r=t.radius*t.radius;if(s>r)return null;let a=Math.sqrt(r-s),o=n-a,c=n+a;return c<0?null:o<0?this.at(c,e):this.at(o,e)}intersectsSphere(t){return t.radius<0?!1:this.distanceSqToPoint(t.center)<=t.radius*t.radius}distanceToPlane(t){let e=t.normal.dot(this.direction);if(e===0)return t.distanceToPoint(this.origin)===0?0:null;let n=-(this.origin.dot(t.normal)+t.constant)/e;return n>=0?n:null}intersectPlane(t,e){let n=this.distanceToPlane(t);return n===null?null:this.at(n,e)}intersectsPlane(t){let e=t.distanceToPoint(this.origin);return e===0||t.normal.dot(this.direction)*e<0}intersectBox(t,e){let n,s,r,a,o,c,l=1/this.direction.x,u=1/this.direction.y,h=1/this.direction.z,f=this.origin;return l>=0?(n=(t.min.x-f.x)*l,s=(t.max.x-f.x)*l):(n=(t.max.x-f.x)*l,s=(t.min.x-f.x)*l),u>=0?(r=(t.min.y-f.y)*u,a=(t.max.y-f.y)*u):(r=(t.max.y-f.y)*u,a=(t.min.y-f.y)*u),n>a||r>s||((r>n||isNaN(n))&&(n=r),(a<s||isNaN(s))&&(s=a),h>=0?(o=(t.min.z-f.z)*h,c=(t.max.z-f.z)*h):(o=(t.max.z-f.z)*h,c=(t.min.z-f.z)*h),n>c||o>s)||((o>n||n!==n)&&(n=o),(c<s||s!==s)&&(s=c),s<0)?null:this.at(n>=0?n:s,e)}intersectsBox(t){return this.intersectBox(t,mn)!==null}intersectTriangle(t,e,n,s,r){to.subVectors(e,t),tr.subVectors(n,t),eo.crossVectors(to,tr);let a=this.direction.dot(eo),o;if(a>0){if(s)return null;o=1}else if(a<0)o=-1,a=-a;else return null;Nn.subVectors(this.origin,t);let c=o*this.direction.dot(tr.crossVectors(Nn,tr));if(c<0)return null;let l=o*this.direction.dot(to.cross(Nn));if(l<0||c+l>a)return null;let u=-o*Nn.dot(eo);return u<0?null:this.at(u/a,r)}applyMatrix4(t){return this.origin.applyMatrix4(t),this.direction.transformDirection(t),this}equals(t){return t.origin.equals(this.origin)&&t.direction.equals(this.direction)}clone(){return new this.constructor().copy(this)}},ue=class i{constructor(t,e,n,s,r,a,o,c,l,u,h,f,d,y,v,m){i.prototype.isMatrix4=!0,this.elements=[1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1],t!==void 0&&this.set(t,e,n,s,r,a,o,c,l,u,h,f,d,y,v,m)}set(t,e,n,s,r,a,o,c,l,u,h,f,d,y,v,m){let p=this.elements;return p[0]=t,p[4]=e,p[8]=n,p[12]=s,p[1]=r,p[5]=a,p[9]=o,p[13]=c,p[2]=l,p[6]=u,p[10]=h,p[14]=f,p[3]=d,p[7]=y,p[11]=v,p[15]=m,this}identity(){return this.set(1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1),this}clone(){return new i().fromArray(this.elements)}copy(t){let e=this.elements,n=t.elements;return e[0]=n[0],e[1]=n[1],e[2]=n[2],e[3]=n[3],e[4]=n[4],e[5]=n[5],e[6]=n[6],e[7]=n[7],e[8]=n[8],e[9]=n[9],e[10]=n[10],e[11]=n[11],e[12]=n[12],e[13]=n[13],e[14]=n[14],e[15]=n[15],this}copyPosition(t){let e=this.elements,n=t.elements;return e[12]=n[12],e[13]=n[13],e[14]=n[14],this}setFromMatrix3(t){let e=t.elements;return this.set(e[0],e[3],e[6],0,e[1],e[4],e[7],0,e[2],e[5],e[8],0,0,0,0,1),this}extractBasis(t,e,n){return t.setFromMatrixColumn(this,0),e.setFromMatrixColumn(this,1),n.setFromMatrixColumn(this,2),this}makeBasis(t,e,n){return this.set(t.x,e.x,n.x,0,t.y,e.y,n.y,0,t.z,e.z,n.z,0,0,0,0,1),this}extractRotation(t){let e=this.elements,n=t.elements,s=1/wi.setFromMatrixColumn(t,0).length(),r=1/wi.setFromMatrixColumn(t,1).length(),a=1/wi.setFromMatrixColumn(t,2).length();return e[0]=n[0]*s,e[1]=n[1]*s,e[2]=n[2]*s,e[3]=0,e[4]=n[4]*r,e[5]=n[5]*r,e[6]=n[6]*r,e[7]=0,e[8]=n[8]*a,e[9]=n[9]*a,e[10]=n[10]*a,e[11]=0,e[12]=0,e[13]=0,e[14]=0,e[15]=1,this}makeRotationFromEuler(t){let e=this.elements,n=t.x,s=t.y,r=t.z,a=Math.cos(n),o=Math.sin(n),c=Math.cos(s),l=Math.sin(s),u=Math.cos(r),h=Math.sin(r);if(t.order==="XYZ"){let f=a*u,d=a*h,y=o*u,v=o*h;e[0]=c*u,e[4]=-c*h,e[8]=l,e[1]=d+y*l,e[5]=f-v*l,e[9]=-o*c,e[2]=v-f*l,e[6]=y+d*l,e[10]=a*c}else if(t.order==="YXZ"){let f=c*u,d=c*h,y=l*u,v=l*h;e[0]=f+v*o,e[4]=y*o-d,e[8]=a*l,e[1]=a*h,e[5]=a*u,e[9]=-o,e[2]=d*o-y,e[6]=v+f*o,e[10]=a*c}else if(t.order==="ZXY"){let f=c*u,d=c*h,y=l*u,v=l*h;e[0]=f-v*o,e[4]=-a*h,e[8]=y+d*o,e[1]=d+y*o,e[5]=a*u,e[9]=v-f*o,e[2]=-a*l,e[6]=o,e[10]=a*c}else if(t.order==="ZYX"){let f=a*u,d=a*h,y=o*u,v=o*h;e[0]=c*u,e[4]=y*l-d,e[8]=f*l+v,e[1]=c*h,e[5]=v*l+f,e[9]=d*l-y,e[2]=-l,e[6]=o*c,e[10]=a*c}else if(t.order==="YZX"){let f=a*c,d=a*l,y=o*c,v=o*l;e[0]=c*u,e[4]=v-f*h,e[8]=y*h+d,e[1]=h,e[5]=a*u,e[9]=-o*u,e[2]=-l*u,e[6]=d*h+y,e[10]=f-v*h}else if(t.order==="XZY"){let f=a*c,d=a*l,y=o*c,v=o*l;e[0]=c*u,e[4]=-h,e[8]=l*u,e[1]=f*h+v,e[5]=a*u,e[9]=d*h-y,e[2]=y*h-d,e[6]=o*u,e[10]=v*h+f}return e[3]=0,e[7]=0,e[11]=0,e[12]=0,e[13]=0,e[14]=0,e[15]=1,this}makeRotationFromQuaternion(t){return this.compose(Xh,t,qh)}lookAt(t,e,n){let s=this.elements;return Oe.subVectors(t,e),Oe.lengthSq()===0&&(Oe.z=1),Oe.normalize(),Fn.crossVectors(n,Oe),Fn.lengthSq()===0&&(Math.abs(n.z)===1?Oe.x+=1e-4:Oe.z+=1e-4,Oe.normalize(),Fn.crossVectors(n,Oe)),Fn.normalize(),er.crossVectors(Oe,Fn),s[0]=Fn.x,s[4]=er.x,s[8]=Oe.x,s[1]=Fn.y,s[5]=er.y,s[9]=Oe.y,s[2]=Fn.z,s[6]=er.z,s[10]=Oe.z,this}multiply(t){return this.multiplyMatrices(this,t)}premultiply(t){return this.multiplyMatrices(t,this)}multiplyMatrices(t,e){let n=t.elements,s=e.elements,r=this.elements,a=n[0],o=n[4],c=n[8],l=n[12],u=n[1],h=n[5],f=n[9],d=n[13],y=n[2],v=n[6],m=n[10],p=n[14],g=n[3],_=n[7],x=n[11],E=n[15],T=s[0],A=s[4],I=s[8],b=s[12],S=s[1],R=s[5],N=s[9],D=s[13],O=s[2],V=s[6],k=s[10],$=s[14],H=s[3],lt=s[7],ft=s[11],vt=s[15];return r[0]=a*T+o*S+c*O+l*H,r[4]=a*A+o*R+c*V+l*lt,r[8]=a*I+o*N+c*k+l*ft,r[12]=a*b+o*D+c*$+l*vt,r[1]=u*T+h*S+f*O+d*H,r[5]=u*A+h*R+f*V+d*lt,r[9]=u*I+h*N+f*k+d*ft,r[13]=u*b+h*D+f*$+d*vt,r[2]=y*T+v*S+m*O+p*H,r[6]=y*A+v*R+m*V+p*lt,r[10]=y*I+v*N+m*k+p*ft,r[14]=y*b+v*D+m*$+p*vt,r[3]=g*T+_*S+x*O+E*H,r[7]=g*A+_*R+x*V+E*lt,r[11]=g*I+_*N+x*k+E*ft,r[15]=g*b+_*D+x*$+E*vt,this}multiplyScalar(t){let e=this.elements;return e[0]*=t,e[4]*=t,e[8]*=t,e[12]*=t,e[1]*=t,e[5]*=t,e[9]*=t,e[13]*=t,e[2]*=t,e[6]*=t,e[10]*=t,e[14]*=t,e[3]*=t,e[7]*=t,e[11]*=t,e[15]*=t,this}determinant(){let t=this.elements,e=t[0],n=t[4],s=t[8],r=t[12],a=t[1],o=t[5],c=t[9],l=t[13],u=t[2],h=t[6],f=t[10],d=t[14],y=t[3],v=t[7],m=t[11],p=t[15];return y*(+r*c*h-s*l*h-r*o*f+n*l*f+s*o*d-n*c*d)+v*(+e*c*d-e*l*f+r*a*f-s*a*d+s*l*u-r*c*u)+m*(+e*l*h-e*o*d-r*a*h+n*a*d+r*o*u-n*l*u)+p*(-s*o*u-e*c*h+e*o*f+s*a*h-n*a*f+n*c*u)}transpose(){let t=this.elements,e;return e=t[1],t[1]=t[4],t[4]=e,e=t[2],t[2]=t[8],t[8]=e,e=t[6],t[6]=t[9],t[9]=e,e=t[3],t[3]=t[12],t[12]=e,e=t[7],t[7]=t[13],t[13]=e,e=t[11],t[11]=t[14],t[14]=e,this}setPosition(t,e,n){let s=this.elements;return t.isVector3?(s[12]=t.x,s[13]=t.y,s[14]=t.z):(s[12]=t,s[13]=e,s[14]=n),this}invert(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],a=t[4],o=t[5],c=t[6],l=t[7],u=t[8],h=t[9],f=t[10],d=t[11],y=t[12],v=t[13],m=t[14],p=t[15],g=h*m*l-v*f*l+v*c*d-o*m*d-h*c*p+o*f*p,_=y*f*l-u*m*l-y*c*d+a*m*d+u*c*p-a*f*p,x=u*v*l-y*h*l+y*o*d-a*v*d-u*o*p+a*h*p,E=y*h*c-u*v*c-y*o*f+a*v*f+u*o*m-a*h*m,T=e*g+n*_+s*x+r*E;if(T===0)return this.set(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);let A=1/T;return t[0]=g*A,t[1]=(v*f*r-h*m*r-v*s*d+n*m*d+h*s*p-n*f*p)*A,t[2]=(o*m*r-v*c*r+v*s*l-n*m*l-o*s*p+n*c*p)*A,t[3]=(h*c*r-o*f*r-h*s*l+n*f*l+o*s*d-n*c*d)*A,t[4]=_*A,t[5]=(u*m*r-y*f*r+y*s*d-e*m*d-u*s*p+e*f*p)*A,t[6]=(y*c*r-a*m*r-y*s*l+e*m*l+a*s*p-e*c*p)*A,t[7]=(a*f*r-u*c*r+u*s*l-e*f*l-a*s*d+e*c*d)*A,t[8]=x*A,t[9]=(y*h*r-u*v*r-y*n*d+e*v*d+u*n*p-e*h*p)*A,t[10]=(a*v*r-y*o*r+y*n*l-e*v*l-a*n*p+e*o*p)*A,t[11]=(u*o*r-a*h*r-u*n*l+e*h*l+a*n*d-e*o*d)*A,t[12]=E*A,t[13]=(u*v*s-y*h*s+y*n*f-e*v*f-u*n*m+e*h*m)*A,t[14]=(y*o*s-a*v*s-y*n*c+e*v*c+a*n*m-e*o*m)*A,t[15]=(a*h*s-u*o*s+u*n*c-e*h*c-a*n*f+e*o*f)*A,this}scale(t){let e=this.elements,n=t.x,s=t.y,r=t.z;return e[0]*=n,e[4]*=s,e[8]*=r,e[1]*=n,e[5]*=s,e[9]*=r,e[2]*=n,e[6]*=s,e[10]*=r,e[3]*=n,e[7]*=s,e[11]*=r,this}getMaxScaleOnAxis(){let t=this.elements,e=t[0]*t[0]+t[1]*t[1]+t[2]*t[2],n=t[4]*t[4]+t[5]*t[5]+t[6]*t[6],s=t[8]*t[8]+t[9]*t[9]+t[10]*t[10];return Math.sqrt(Math.max(e,n,s))}makeTranslation(t,e,n){return t.isVector3?this.set(1,0,0,t.x,0,1,0,t.y,0,0,1,t.z,0,0,0,1):this.set(1,0,0,t,0,1,0,e,0,0,1,n,0,0,0,1),this}makeRotationX(t){let e=Math.cos(t),n=Math.sin(t);return this.set(1,0,0,0,0,e,-n,0,0,n,e,0,0,0,0,1),this}makeRotationY(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,0,n,0,0,1,0,0,-n,0,e,0,0,0,0,1),this}makeRotationZ(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,-n,0,0,n,e,0,0,0,0,1,0,0,0,0,1),this}makeRotationAxis(t,e){let n=Math.cos(e),s=Math.sin(e),r=1-n,a=t.x,o=t.y,c=t.z,l=r*a,u=r*o;return this.set(l*a+n,l*o-s*c,l*c+s*o,0,l*o+s*c,u*o+n,u*c-s*a,0,l*c-s*o,u*c+s*a,r*c*c+n,0,0,0,0,1),this}makeScale(t,e,n){return this.set(t,0,0,0,0,e,0,0,0,0,n,0,0,0,0,1),this}makeShear(t,e,n,s,r,a){return this.set(1,n,r,0,t,1,a,0,e,s,1,0,0,0,0,1),this}compose(t,e,n){let s=this.elements,r=e._x,a=e._y,o=e._z,c=e._w,l=r+r,u=a+a,h=o+o,f=r*l,d=r*u,y=r*h,v=a*u,m=a*h,p=o*h,g=c*l,_=c*u,x=c*h,E=n.x,T=n.y,A=n.z;return s[0]=(1-(v+p))*E,s[1]=(d+x)*E,s[2]=(y-_)*E,s[3]=0,s[4]=(d-x)*T,s[5]=(1-(f+p))*T,s[6]=(m+g)*T,s[7]=0,s[8]=(y+_)*A,s[9]=(m-g)*A,s[10]=(1-(f+v))*A,s[11]=0,s[12]=t.x,s[13]=t.y,s[14]=t.z,s[15]=1,this}decompose(t,e,n){let s=this.elements,r=wi.set(s[0],s[1],s[2]).length(),a=wi.set(s[4],s[5],s[6]).length(),o=wi.set(s[8],s[9],s[10]).length();this.determinant()<0&&(r=-r),t.x=s[12],t.y=s[13],t.z=s[14],$e.copy(this);let l=1/r,u=1/a,h=1/o;return $e.elements[0]*=l,$e.elements[1]*=l,$e.elements[2]*=l,$e.elements[4]*=u,$e.elements[5]*=u,$e.elements[6]*=u,$e.elements[8]*=h,$e.elements[9]*=h,$e.elements[10]*=h,e.setFromRotationMatrix($e),n.x=r,n.y=a,n.z=o,this}makePerspective(t,e,n,s,r,a,o=Qe,c=!1){let l=this.elements,u=2*r/(e-t),h=2*r/(n-s),f=(e+t)/(e-t),d=(n+s)/(n-s),y,v;if(c)y=r/(a-r),v=a*r/(a-r);else if(o===Qe)y=-(a+r)/(a-r),v=-2*a*r/(a-r);else if(o===fs)y=-a/(a-r),v=-a*r/(a-r);else throw new Error("THREE.Matrix4.makePerspective(): Invalid coordinate system: "+o);return l[0]=u,l[4]=0,l[8]=f,l[12]=0,l[1]=0,l[5]=h,l[9]=d,l[13]=0,l[2]=0,l[6]=0,l[10]=y,l[14]=v,l[3]=0,l[7]=0,l[11]=-1,l[15]=0,this}makeOrthographic(t,e,n,s,r,a,o=Qe,c=!1){let l=this.elements,u=2/(e-t),h=2/(n-s),f=-(e+t)/(e-t),d=-(n+s)/(n-s),y,v;if(c)y=1/(a-r),v=a/(a-r);else if(o===Qe)y=-2/(a-r),v=-(a+r)/(a-r);else if(o===fs)y=-1/(a-r),v=-r/(a-r);else throw new Error("THREE.Matrix4.makeOrthographic(): Invalid coordinate system: "+o);return l[0]=u,l[4]=0,l[8]=0,l[12]=f,l[1]=0,l[5]=h,l[9]=0,l[13]=d,l[2]=0,l[6]=0,l[10]=y,l[14]=v,l[3]=0,l[7]=0,l[11]=0,l[15]=1,this}equals(t){let e=this.elements,n=t.elements;for(let s=0;s<16;s++)if(e[s]!==n[s])return!1;return!0}fromArray(t,e=0){for(let n=0;n<16;n++)this.elements[n]=t[n+e];return this}toArray(t=[],e=0){let n=this.elements;return t[e]=n[0],t[e+1]=n[1],t[e+2]=n[2],t[e+3]=n[3],t[e+4]=n[4],t[e+5]=n[5],t[e+6]=n[6],t[e+7]=n[7],t[e+8]=n[8],t[e+9]=n[9],t[e+10]=n[10],t[e+11]=n[11],t[e+12]=n[12],t[e+13]=n[13],t[e+14]=n[14],t[e+15]=n[15],t}},wi=new U,$e=new ue,Xh=new U(0,0,0),qh=new U(1,1,1),Fn=new U,er=new U,Oe=new U,Pl=new ue,Ll=new Sn,tn=class i{constructor(t=0,e=0,n=0,s=i.DEFAULT_ORDER){this.isEuler=!0,this._x=t,this._y=e,this._z=n,this._order=s}get x(){return this._x}set x(t){this._x=t,this._onChangeCallback()}get y(){return this._y}set y(t){this._y=t,this._onChangeCallback()}get z(){return this._z}set z(t){this._z=t,this._onChangeCallback()}get order(){return this._order}set order(t){this._order=t,this._onChangeCallback()}set(t,e,n,s=this._order){return this._x=t,this._y=e,this._z=n,this._order=s,this._onChangeCallback(),this}clone(){return new this.constructor(this._x,this._y,this._z,this._order)}copy(t){return this._x=t._x,this._y=t._y,this._z=t._z,this._order=t._order,this._onChangeCallback(),this}setFromRotationMatrix(t,e=this._order,n=!0){let s=t.elements,r=s[0],a=s[4],o=s[8],c=s[1],l=s[5],u=s[9],h=s[2],f=s[6],d=s[10];switch(e){case"XYZ":this._y=Math.asin(Yt(o,-1,1)),Math.abs(o)<.9999999?(this._x=Math.atan2(-u,d),this._z=Math.atan2(-a,r)):(this._x=Math.atan2(f,l),this._z=0);break;case"YXZ":this._x=Math.asin(-Yt(u,-1,1)),Math.abs(u)<.9999999?(this._y=Math.atan2(o,d),this._z=Math.atan2(c,l)):(this._y=Math.atan2(-h,r),this._z=0);break;case"ZXY":this._x=Math.asin(Yt(f,-1,1)),Math.abs(f)<.9999999?(this._y=Math.atan2(-h,d),this._z=Math.atan2(-a,l)):(this._y=0,this._z=Math.atan2(c,r));break;case"ZYX":this._y=Math.asin(-Yt(h,-1,1)),Math.abs(h)<.9999999?(this._x=Math.atan2(f,d),this._z=Math.atan2(c,r)):(this._x=0,this._z=Math.atan2(-a,l));break;case"YZX":this._z=Math.asin(Yt(c,-1,1)),Math.abs(c)<.9999999?(this._x=Math.atan2(-u,l),this._y=Math.atan2(-h,r)):(this._x=0,this._y=Math.atan2(o,d));break;case"XZY":this._z=Math.asin(-Yt(a,-1,1)),Math.abs(a)<.9999999?(this._x=Math.atan2(f,l),this._y=Math.atan2(o,r)):(this._x=Math.atan2(-u,d),this._y=0);break;default:console.warn("THREE.Euler: .setFromRotationMatrix() encountered an unknown order: "+e)}return this._order=e,n===!0&&this._onChangeCallback(),this}setFromQuaternion(t,e,n){return Pl.makeRotationFromQuaternion(t),this.setFromRotationMatrix(Pl,e,n)}setFromVector3(t,e=this._order){return this.set(t.x,t.y,t.z,e)}reorder(t){return Ll.setFromEuler(this),this.setFromQuaternion(Ll,t)}equals(t){return t._x===this._x&&t._y===this._y&&t._z===this._z&&t._order===this._order}fromArray(t){return this._x=t[0],this._y=t[1],this._z=t[2],t[3]!==void 0&&(this._order=t[3]),this._onChangeCallback(),this}toArray(t=[],e=0){return t[e]=this._x,t[e+1]=this._y,t[e+2]=this._z,t[e+3]=this._order,t}_onChange(t){return this._onChangeCallback=t,this}_onChangeCallback(){}*[Symbol.iterator](){yield this._x,yield this._y,yield this._z,yield this._order}};tn.DEFAULT_ORDER="XYZ";var zi=class{constructor(){this.mask=1}set(t){this.mask=(1<<t|0)>>>0}enable(t){this.mask|=1<<t|0}enableAll(){this.mask=-1}toggle(t){this.mask^=1<<t|0}disable(t){this.mask&=~(1<<t|0)}disableAll(){this.mask=0}test(t){return(this.mask&t.mask)!==0}isEnabled(t){return(this.mask&(1<<t|0))!==0}},Yh=0,Dl=new U,Ai=new Sn,gn=new ue,nr=new U,as=new U,Zh=new U,Jh=new Sn,Ul=new U(1,0,0),Nl=new U(0,1,0),Fl=new U(0,0,1),Ol={type:"added"},$h={type:"removed"},Ci={type:"childadded",child:null},no={type:"childremoved",child:null},be=class i extends Mn{constructor(){super(),this.isObject3D=!0,Object.defineProperty(this,"id",{value:Yh++}),this.uuid=Zi(),this.name="",this.type="Object3D",this.parent=null,this.children=[],this.up=i.DEFAULT_UP.clone();let t=new U,e=new tn,n=new Sn,s=new U(1,1,1);function r(){n.setFromEuler(e,!1)}function a(){e.setFromQuaternion(n,void 0,!1)}e._onChange(r),n._onChange(a),Object.defineProperties(this,{position:{configurable:!0,enumerable:!0,value:t},rotation:{configurable:!0,enumerable:!0,value:e},quaternion:{configurable:!0,enumerable:!0,value:n},scale:{configurable:!0,enumerable:!0,value:s},modelViewMatrix:{value:new ue},normalMatrix:{value:new Gt}}),this.matrix=new ue,this.matrixWorld=new ue,this.matrixAutoUpdate=i.DEFAULT_MATRIX_AUTO_UPDATE,this.matrixWorldAutoUpdate=i.DEFAULT_MATRIX_WORLD_AUTO_UPDATE,this.matrixWorldNeedsUpdate=!1,this.layers=new zi,this.visible=!0,this.castShadow=!1,this.receiveShadow=!1,this.frustumCulled=!0,this.renderOrder=0,this.animations=[],this.customDepthMaterial=void 0,this.customDistanceMaterial=void 0,this.userData={}}onBeforeShadow(){}onAfterShadow(){}onBeforeRender(){}onAfterRender(){}applyMatrix4(t){this.matrixAutoUpdate&&this.updateMatrix(),this.matrix.premultiply(t),this.matrix.decompose(this.position,this.quaternion,this.scale)}applyQuaternion(t){return this.quaternion.premultiply(t),this}setRotationFromAxisAngle(t,e){this.quaternion.setFromAxisAngle(t,e)}setRotationFromEuler(t){this.quaternion.setFromEuler(t,!0)}setRotationFromMatrix(t){this.quaternion.setFromRotationMatrix(t)}setRotationFromQuaternion(t){this.quaternion.copy(t)}rotateOnAxis(t,e){return Ai.setFromAxisAngle(t,e),this.quaternion.multiply(Ai),this}rotateOnWorldAxis(t,e){return Ai.setFromAxisAngle(t,e),this.quaternion.premultiply(Ai),this}rotateX(t){return this.rotateOnAxis(Ul,t)}rotateY(t){return this.rotateOnAxis(Nl,t)}rotateZ(t){return this.rotateOnAxis(Fl,t)}translateOnAxis(t,e){return Dl.copy(t).applyQuaternion(this.quaternion),this.position.add(Dl.multiplyScalar(e)),this}translateX(t){return this.translateOnAxis(Ul,t)}translateY(t){return this.translateOnAxis(Nl,t)}translateZ(t){return this.translateOnAxis(Fl,t)}localToWorld(t){return this.updateWorldMatrix(!0,!1),t.applyMatrix4(this.matrixWorld)}worldToLocal(t){return this.updateWorldMatrix(!0,!1),t.applyMatrix4(gn.copy(this.matrixWorld).invert())}lookAt(t,e,n){t.isVector3?nr.copy(t):nr.set(t,e,n);let s=this.parent;this.updateWorldMatrix(!0,!1),as.setFromMatrixPosition(this.matrixWorld),this.isCamera||this.isLight?gn.lookAt(as,nr,this.up):gn.lookAt(nr,as,this.up),this.quaternion.setFromRotationMatrix(gn),s&&(gn.extractRotation(s.matrixWorld),Ai.setFromRotationMatrix(gn),this.quaternion.premultiply(Ai.invert()))}add(t){if(arguments.length>1){for(let e=0;e<arguments.length;e++)this.add(arguments[e]);return this}return t===this?(console.error("THREE.Object3D.add: object can't be added as a child of itself.",t),this):(t&&t.isObject3D?(t.removeFromParent(),t.parent=this,this.children.push(t),t.dispatchEvent(Ol),Ci.child=t,this.dispatchEvent(Ci),Ci.child=null):console.error("THREE.Object3D.add: object not an instance of THREE.Object3D.",t),this)}remove(t){if(arguments.length>1){for(let n=0;n<arguments.length;n++)this.remove(arguments[n]);return this}let e=this.children.indexOf(t);return e!==-1&&(t.parent=null,this.children.splice(e,1),t.dispatchEvent($h),no.child=t,this.dispatchEvent(no),no.child=null),this}removeFromParent(){let t=this.parent;return t!==null&&t.remove(this),this}clear(){return this.remove(...this.children)}attach(t){return this.updateWorldMatrix(!0,!1),gn.copy(this.matrixWorld).invert(),t.parent!==null&&(t.parent.updateWorldMatrix(!0,!1),gn.multiply(t.parent.matrixWorld)),t.applyMatrix4(gn),t.removeFromParent(),t.parent=this,this.children.push(t),t.updateWorldMatrix(!1,!0),t.dispatchEvent(Ol),Ci.child=t,this.dispatchEvent(Ci),Ci.child=null,this}getObjectById(t){return this.getObjectByProperty("id",t)}getObjectByName(t){return this.getObjectByProperty("name",t)}getObjectByProperty(t,e){if(this[t]===e)return this;for(let n=0,s=this.children.length;n<s;n++){let a=this.children[n].getObjectByProperty(t,e);if(a!==void 0)return a}}getObjectsByProperty(t,e,n=[]){this[t]===e&&n.push(this);let s=this.children;for(let r=0,a=s.length;r<a;r++)s[r].getObjectsByProperty(t,e,n);return n}getWorldPosition(t){return this.updateWorldMatrix(!0,!1),t.setFromMatrixPosition(this.matrixWorld)}getWorldQuaternion(t){return this.updateWorldMatrix(!0,!1),this.matrixWorld.decompose(as,t,Zh),t}getWorldScale(t){return this.updateWorldMatrix(!0,!1),this.matrixWorld.decompose(as,Jh,t),t}getWorldDirection(t){this.updateWorldMatrix(!0,!1);let e=this.matrixWorld.elements;return t.set(e[8],e[9],e[10]).normalize()}raycast(){}traverse(t){t(this);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].traverse(t)}traverseVisible(t){if(this.visible===!1)return;t(this);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].traverseVisible(t)}traverseAncestors(t){let e=this.parent;e!==null&&(t(e),e.traverseAncestors(t))}updateMatrix(){this.matrix.compose(this.position,this.quaternion,this.scale),this.matrixWorldNeedsUpdate=!0}updateMatrixWorld(t){this.matrixAutoUpdate&&this.updateMatrix(),(this.matrixWorldNeedsUpdate||t)&&(this.matrixWorldAutoUpdate===!0&&(this.parent===null?this.matrixWorld.copy(this.matrix):this.matrixWorld.multiplyMatrices(this.parent.matrixWorld,this.matrix)),this.matrixWorldNeedsUpdate=!1,t=!0);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].updateMatrixWorld(t)}updateWorldMatrix(t,e){let n=this.parent;if(t===!0&&n!==null&&n.updateWorldMatrix(!0,!1),this.matrixAutoUpdate&&this.updateMatrix(),this.matrixWorldAutoUpdate===!0&&(this.parent===null?this.matrixWorld.copy(this.matrix):this.matrixWorld.multiplyMatrices(this.parent.matrixWorld,this.matrix)),e===!0){let s=this.children;for(let r=0,a=s.length;r<a;r++)s[r].updateWorldMatrix(!1,!0)}}toJSON(t){let e=t===void 0||typeof t=="string",n={};e&&(t={geometries:{},materials:{},textures:{},images:{},shapes:{},skeletons:{},animations:{},nodes:{}},n.metadata={version:4.7,type:"Object",generator:"Object3D.toJSON"});let s={};s.uuid=this.uuid,s.type=this.type,this.name!==""&&(s.name=this.name),this.castShadow===!0&&(s.castShadow=!0),this.receiveShadow===!0&&(s.receiveShadow=!0),this.visible===!1&&(s.visible=!1),this.frustumCulled===!1&&(s.frustumCulled=!1),this.renderOrder!==0&&(s.renderOrder=this.renderOrder),Object.keys(this.userData).length>0&&(s.userData=this.userData),s.layers=this.layers.mask,s.matrix=this.matrix.toArray(),s.up=this.up.toArray(),this.matrixAutoUpdate===!1&&(s.matrixAutoUpdate=!1),this.isInstancedMesh&&(s.type="InstancedMesh",s.count=this.count,s.instanceMatrix=this.instanceMatrix.toJSON(),this.instanceColor!==null&&(s.instanceColor=this.instanceColor.toJSON())),this.isBatchedMesh&&(s.type="BatchedMesh",s.perObjectFrustumCulled=this.perObjectFrustumCulled,s.sortObjects=this.sortObjects,s.drawRanges=this._drawRanges,s.reservedRanges=this._reservedRanges,s.geometryInfo=this._geometryInfo.map(o=>({...o,boundingBox:o.boundingBox?o.boundingBox.toJSON():void 0,boundingSphere:o.boundingSphere?o.boundingSphere.toJSON():void 0})),s.instanceInfo=this._instanceInfo.map(o=>({...o})),s.availableInstanceIds=this._availableInstanceIds.slice(),s.availableGeometryIds=this._availableGeometryIds.slice(),s.nextIndexStart=this._nextIndexStart,s.nextVertexStart=this._nextVertexStart,s.geometryCount=this._geometryCount,s.maxInstanceCount=this._maxInstanceCount,s.maxVertexCount=this._maxVertexCount,s.maxIndexCount=this._maxIndexCount,s.geometryInitialized=this._geometryInitialized,s.matricesTexture=this._matricesTexture.toJSON(t),s.indirectTexture=this._indirectTexture.toJSON(t),this._colorsTexture!==null&&(s.colorsTexture=this._colorsTexture.toJSON(t)),this.boundingSphere!==null&&(s.boundingSphere=this.boundingSphere.toJSON()),this.boundingBox!==null&&(s.boundingBox=this.boundingBox.toJSON()));function r(o,c){return o[c.uuid]===void 0&&(o[c.uuid]=c.toJSON(t)),c.uuid}if(this.isScene)this.background&&(this.background.isColor?s.background=this.background.toJSON():this.background.isTexture&&(s.background=this.background.toJSON(t).uuid)),this.environment&&this.environment.isTexture&&this.environment.isRenderTargetTexture!==!0&&(s.environment=this.environment.toJSON(t).uuid);else if(this.isMesh||this.isLine||this.isPoints){s.geometry=r(t.geometries,this.geometry);let o=this.geometry.parameters;if(o!==void 0&&o.shapes!==void 0){let c=o.shapes;if(Array.isArray(c))for(let l=0,u=c.length;l<u;l++){let h=c[l];r(t.shapes,h)}else r(t.shapes,c)}}if(this.isSkinnedMesh&&(s.bindMode=this.bindMode,s.bindMatrix=this.bindMatrix.toArray(),this.skeleton!==void 0&&(r(t.skeletons,this.skeleton),s.skeleton=this.skeleton.uuid)),this.material!==void 0)if(Array.isArray(this.material)){let o=[];for(let c=0,l=this.material.length;c<l;c++)o.push(r(t.materials,this.material[c]));s.material=o}else s.material=r(t.materials,this.material);if(this.children.length>0){s.children=[];for(let o=0;o<this.children.length;o++)s.children.push(this.children[o].toJSON(t).object)}if(this.animations.length>0){s.animations=[];for(let o=0;o<this.animations.length;o++){let c=this.animations[o];s.animations.push(r(t.animations,c))}}if(e){let o=a(t.geometries),c=a(t.materials),l=a(t.textures),u=a(t.images),h=a(t.shapes),f=a(t.skeletons),d=a(t.animations),y=a(t.nodes);o.length>0&&(n.geometries=o),c.length>0&&(n.materials=c),l.length>0&&(n.textures=l),u.length>0&&(n.images=u),h.length>0&&(n.shapes=h),f.length>0&&(n.skeletons=f),d.length>0&&(n.animations=d),y.length>0&&(n.nodes=y)}return n.object=s,n;function a(o){let c=[];for(let l in o){let u=o[l];delete u.metadata,c.push(u)}return c}}clone(t){return new this.constructor().copy(this,t)}copy(t,e=!0){if(this.name=t.name,this.up.copy(t.up),this.position.copy(t.position),this.rotation.order=t.rotation.order,this.quaternion.copy(t.quaternion),this.scale.copy(t.scale),this.matrix.copy(t.matrix),this.matrixWorld.copy(t.matrixWorld),this.matrixAutoUpdate=t.matrixAutoUpdate,this.matrixWorldAutoUpdate=t.matrixWorldAutoUpdate,this.matrixWorldNeedsUpdate=t.matrixWorldNeedsUpdate,this.layers.mask=t.layers.mask,this.visible=t.visible,this.castShadow=t.castShadow,this.receiveShadow=t.receiveShadow,this.frustumCulled=t.frustumCulled,this.renderOrder=t.renderOrder,this.animations=t.animations.slice(),this.userData=JSON.parse(JSON.stringify(t.userData)),e===!0)for(let n=0;n<t.children.length;n++){let s=t.children[n];this.add(s.clone())}return this}};be.DEFAULT_UP=new U(0,1,0);be.DEFAULT_MATRIX_AUTO_UPDATE=!0;be.DEFAULT_MATRIX_WORLD_AUTO_UPDATE=!0;var Ke=new U,_n=new U,io=new U,xn=new U,Ri=new U,Ii=new U,Bl=new U,so=new U,ro=new U,ao=new U,oo=new de,lo=new de,co=new de,zn=class i{constructor(t=new U,e=new U,n=new U){this.a=t,this.b=e,this.c=n}static getNormal(t,e,n,s){s.subVectors(n,e),Ke.subVectors(t,e),s.cross(Ke);let r=s.lengthSq();return r>0?s.multiplyScalar(1/Math.sqrt(r)):s.set(0,0,0)}static getBarycoord(t,e,n,s,r){Ke.subVectors(s,e),_n.subVectors(n,e),io.subVectors(t,e);let a=Ke.dot(Ke),o=Ke.dot(_n),c=Ke.dot(io),l=_n.dot(_n),u=_n.dot(io),h=a*l-o*o;if(h===0)return r.set(0,0,0),null;let f=1/h,d=(l*c-o*u)*f,y=(a*u-o*c)*f;return r.set(1-d-y,y,d)}static containsPoint(t,e,n,s){return this.getBarycoord(t,e,n,s,xn)===null?!1:xn.x>=0&&xn.y>=0&&xn.x+xn.y<=1}static getInterpolation(t,e,n,s,r,a,o,c){return this.getBarycoord(t,e,n,s,xn)===null?(c.x=0,c.y=0,"z"in c&&(c.z=0),"w"in c&&(c.w=0),null):(c.setScalar(0),c.addScaledVector(r,xn.x),c.addScaledVector(a,xn.y),c.addScaledVector(o,xn.z),c)}static getInterpolatedAttribute(t,e,n,s,r,a){return oo.setScalar(0),lo.setScalar(0),co.setScalar(0),oo.fromBufferAttribute(t,e),lo.fromBufferAttribute(t,n),co.fromBufferAttribute(t,s),a.setScalar(0),a.addScaledVector(oo,r.x),a.addScaledVector(lo,r.y),a.addScaledVector(co,r.z),a}static isFrontFacing(t,e,n,s){return Ke.subVectors(n,e),_n.subVectors(t,e),Ke.cross(_n).dot(s)<0}set(t,e,n){return this.a.copy(t),this.b.copy(e),this.c.copy(n),this}setFromPointsAndIndices(t,e,n,s){return this.a.copy(t[e]),this.b.copy(t[n]),this.c.copy(t[s]),this}setFromAttributeAndIndices(t,e,n,s){return this.a.fromBufferAttribute(t,e),this.b.fromBufferAttribute(t,n),this.c.fromBufferAttribute(t,s),this}clone(){return new this.constructor().copy(this)}copy(t){return this.a.copy(t.a),this.b.copy(t.b),this.c.copy(t.c),this}getArea(){return Ke.subVectors(this.c,this.b),_n.subVectors(this.a,this.b),Ke.cross(_n).length()*.5}getMidpoint(t){return t.addVectors(this.a,this.b).add(this.c).multiplyScalar(1/3)}getNormal(t){return i.getNormal(this.a,this.b,this.c,t)}getPlane(t){return t.setFromCoplanarPoints(this.a,this.b,this.c)}getBarycoord(t,e){return i.getBarycoord(t,this.a,this.b,this.c,e)}getInterpolation(t,e,n,s,r){return i.getInterpolation(t,this.a,this.b,this.c,e,n,s,r)}containsPoint(t){return i.containsPoint(t,this.a,this.b,this.c)}isFrontFacing(t){return i.isFrontFacing(this.a,this.b,this.c,t)}intersectsBox(t){return t.intersectsTriangle(this)}closestPointToPoint(t,e){let n=this.a,s=this.b,r=this.c,a,o;Ri.subVectors(s,n),Ii.subVectors(r,n),so.subVectors(t,n);let c=Ri.dot(so),l=Ii.dot(so);if(c<=0&&l<=0)return e.copy(n);ro.subVectors(t,s);let u=Ri.dot(ro),h=Ii.dot(ro);if(u>=0&&h<=u)return e.copy(s);let f=c*h-u*l;if(f<=0&&c>=0&&u<=0)return a=c/(c-u),e.copy(n).addScaledVector(Ri,a);ao.subVectors(t,r);let d=Ri.dot(ao),y=Ii.dot(ao);if(y>=0&&d<=y)return e.copy(r);let v=d*l-c*y;if(v<=0&&l>=0&&y<=0)return o=l/(l-y),e.copy(n).addScaledVector(Ii,o);let m=u*y-d*h;if(m<=0&&h-u>=0&&d-y>=0)return Bl.subVectors(r,s),o=(h-u)/(h-u+(d-y)),e.copy(s).addScaledVector(Bl,o);let p=1/(m+v+f);return a=v*p,o=f*p,e.copy(n).addScaledVector(Ri,a).addScaledVector(Ii,o)}equals(t){return t.a.equals(this.a)&&t.b.equals(this.b)&&t.c.equals(this.c)}},Vc={aliceblue:15792383,antiquewhite:16444375,aqua:65535,aquamarine:8388564,azure:15794175,beige:16119260,bisque:16770244,black:0,blanchedalmond:16772045,blue:255,blueviolet:9055202,brown:10824234,burlywood:14596231,cadetblue:6266528,chartreuse:8388352,chocolate:13789470,coral:16744272,cornflowerblue:6591981,cornsilk:16775388,crimson:14423100,cyan:65535,darkblue:139,darkcyan:35723,darkgoldenrod:12092939,darkgray:11119017,darkgreen:25600,darkgrey:11119017,darkkhaki:12433259,darkmagenta:9109643,darkolivegreen:5597999,darkorange:16747520,darkorchid:10040012,darkred:9109504,darksalmon:15308410,darkseagreen:9419919,darkslateblue:4734347,darkslategray:3100495,darkslategrey:3100495,darkturquoise:52945,darkviolet:9699539,deeppink:16716947,deepskyblue:49151,dimgray:6908265,dimgrey:6908265,dodgerblue:2003199,firebrick:11674146,floralwhite:16775920,forestgreen:2263842,fuchsia:16711935,gainsboro:14474460,ghostwhite:16316671,gold:16766720,goldenrod:14329120,gray:8421504,green:32768,greenyellow:11403055,grey:8421504,honeydew:15794160,hotpink:16738740,indianred:13458524,indigo:4915330,ivory:16777200,khaki:15787660,lavender:15132410,lavenderblush:16773365,lawngreen:8190976,lemonchiffon:16775885,lightblue:11393254,lightcoral:15761536,lightcyan:14745599,lightgoldenrodyellow:16448210,lightgray:13882323,lightgreen:9498256,lightgrey:13882323,lightpink:16758465,lightsalmon:16752762,lightseagreen:2142890,lightskyblue:8900346,lightslategray:7833753,lightslategrey:7833753,lightsteelblue:11584734,lightyellow:16777184,lime:65280,limegreen:3329330,linen:16445670,magenta:16711935,maroon:8388608,mediumaquamarine:6737322,mediumblue:205,mediumorchid:12211667,mediumpurple:9662683,mediumseagreen:3978097,mediumslateblue:8087790,mediumspringgreen:64154,mediumturquoise:4772300,mediumvioletred:13047173,midnightblue:1644912,mintcream:16121850,mistyrose:16770273,moccasin:16770229,navajowhite:16768685,navy:128,oldlace:16643558,olive:8421376,olivedrab:7048739,orange:16753920,orangered:16729344,orchid:14315734,palegoldenrod:15657130,palegreen:10025880,paleturquoise:11529966,palevioletred:14381203,papayawhip:16773077,peachpuff:16767673,peru:13468991,pink:16761035,plum:14524637,powderblue:11591910,purple:8388736,rebeccapurple:6697881,red:16711680,rosybrown:12357519,royalblue:4286945,saddlebrown:9127187,salmon:16416882,sandybrown:16032864,seagreen:3050327,seashell:16774638,sienna:10506797,silver:12632256,skyblue:8900331,slateblue:6970061,slategray:7372944,slategrey:7372944,snow:16775930,springgreen:65407,steelblue:4620980,tan:13808780,teal:32896,thistle:14204888,tomato:16737095,turquoise:4251856,violet:15631086,wheat:16113331,white:16777215,whitesmoke:16119285,yellow:16776960,yellowgreen:10145074},On={h:0,s:0,l:0},ir={h:0,s:0,l:0};function ho(i,t,e){return e<0&&(e+=1),e>1&&(e-=1),e<1/6?i+(t-i)*6*e:e<1/2?t:e<2/3?i+(t-i)*6*(2/3-e):i}var qt=class{constructor(t,e,n){return this.isColor=!0,this.r=1,this.g=1,this.b=1,this.set(t,e,n)}set(t,e,n){if(e===void 0&&n===void 0){let s=t;s&&s.isColor?this.copy(s):typeof s=="number"?this.setHex(s):typeof s=="string"&&this.setStyle(s)}else this.setRGB(t,e,n);return this}setScalar(t){return this.r=t,this.g=t,this.b=t,this}setHex(t,e=ve){return t=Math.floor(t),this.r=(t>>16&255)/255,this.g=(t>>8&255)/255,this.b=(t&255)/255,$t.colorSpaceToWorking(this,e),this}setRGB(t,e,n,s=$t.workingColorSpace){return this.r=t,this.g=e,this.b=n,$t.colorSpaceToWorking(this,s),this}setHSL(t,e,n,s=$t.workingColorSpace){if(t=kh(t,1),e=Yt(e,0,1),n=Yt(n,0,1),e===0)this.r=this.g=this.b=n;else{let r=n<=.5?n*(1+e):n+e-n*e,a=2*n-r;this.r=ho(a,r,t+1/3),this.g=ho(a,r,t),this.b=ho(a,r,t-1/3)}return $t.colorSpaceToWorking(this,s),this}setStyle(t,e=ve){function n(r){r!==void 0&&parseFloat(r)<1&&console.warn("THREE.Color: Alpha component of "+t+" will be ignored.")}let s;if(s=/^(\w+)\(([^\)]*)\)/.exec(t)){let r,a=s[1],o=s[2];switch(a){case"rgb":case"rgba":if(r=/^\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(o))return n(r[4]),this.setRGB(Math.min(255,parseInt(r[1],10))/255,Math.min(255,parseInt(r[2],10))/255,Math.min(255,parseInt(r[3],10))/255,e);if(r=/^\s*(\d+)\%\s*,\s*(\d+)\%\s*,\s*(\d+)\%\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(o))return n(r[4]),this.setRGB(Math.min(100,parseInt(r[1],10))/100,Math.min(100,parseInt(r[2],10))/100,Math.min(100,parseInt(r[3],10))/100,e);break;case"hsl":case"hsla":if(r=/^\s*(\d*\.?\d+)\s*,\s*(\d*\.?\d+)\%\s*,\s*(\d*\.?\d+)\%\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(o))return n(r[4]),this.setHSL(parseFloat(r[1])/360,parseFloat(r[2])/100,parseFloat(r[3])/100,e);break;default:console.warn("THREE.Color: Unknown color model "+t)}}else if(s=/^\#([A-Fa-f\d]+)$/.exec(t)){let r=s[1],a=r.length;if(a===3)return this.setRGB(parseInt(r.charAt(0),16)/15,parseInt(r.charAt(1),16)/15,parseInt(r.charAt(2),16)/15,e);if(a===6)return this.setHex(parseInt(r,16),e);console.warn("THREE.Color: Invalid hex color "+t)}else if(t&&t.length>0)return this.setColorName(t,e);return this}setColorName(t,e=ve){let n=Vc[t.toLowerCase()];return n!==void 0?this.setHex(n,e):console.warn("THREE.Color: Unknown color "+t),this}clone(){return new this.constructor(this.r,this.g,this.b)}copy(t){return this.r=t.r,this.g=t.g,this.b=t.b,this}copySRGBToLinear(t){return this.r=yn(t.r),this.g=yn(t.g),this.b=yn(t.b),this}copyLinearToSRGB(t){return this.r=Ui(t.r),this.g=Ui(t.g),this.b=Ui(t.b),this}convertSRGBToLinear(){return this.copySRGBToLinear(this),this}convertLinearToSRGB(){return this.copyLinearToSRGB(this),this}getHex(t=ve){return $t.workingToColorSpace(Se.copy(this),t),Math.round(Yt(Se.r*255,0,255))*65536+Math.round(Yt(Se.g*255,0,255))*256+Math.round(Yt(Se.b*255,0,255))}getHexString(t=ve){return("000000"+this.getHex(t).toString(16)).slice(-6)}getHSL(t,e=$t.workingColorSpace){$t.workingToColorSpace(Se.copy(this),e);let n=Se.r,s=Se.g,r=Se.b,a=Math.max(n,s,r),o=Math.min(n,s,r),c,l,u=(o+a)/2;if(o===a)c=0,l=0;else{let h=a-o;switch(l=u<=.5?h/(a+o):h/(2-a-o),a){case n:c=(s-r)/h+(s<r?6:0);break;case s:c=(r-n)/h+2;break;case r:c=(n-s)/h+4;break}c/=6}return t.h=c,t.s=l,t.l=u,t}getRGB(t,e=$t.workingColorSpace){return $t.workingToColorSpace(Se.copy(this),e),t.r=Se.r,t.g=Se.g,t.b=Se.b,t}getStyle(t=ve){$t.workingToColorSpace(Se.copy(this),t);let e=Se.r,n=Se.g,s=Se.b;return t!==ve?`color(${t} ${e.toFixed(3)} ${n.toFixed(3)} ${s.toFixed(3)})`:`rgb(${Math.round(e*255)},${Math.round(n*255)},${Math.round(s*255)})`}offsetHSL(t,e,n){return this.getHSL(On),this.setHSL(On.h+t,On.s+e,On.l+n)}add(t){return this.r+=t.r,this.g+=t.g,this.b+=t.b,this}addColors(t,e){return this.r=t.r+e.r,this.g=t.g+e.g,this.b=t.b+e.b,this}addScalar(t){return this.r+=t,this.g+=t,this.b+=t,this}sub(t){return this.r=Math.max(0,this.r-t.r),this.g=Math.max(0,this.g-t.g),this.b=Math.max(0,this.b-t.b),this}multiply(t){return this.r*=t.r,this.g*=t.g,this.b*=t.b,this}multiplyScalar(t){return this.r*=t,this.g*=t,this.b*=t,this}lerp(t,e){return this.r+=(t.r-this.r)*e,this.g+=(t.g-this.g)*e,this.b+=(t.b-this.b)*e,this}lerpColors(t,e,n){return this.r=t.r+(e.r-t.r)*n,this.g=t.g+(e.g-t.g)*n,this.b=t.b+(e.b-t.b)*n,this}lerpHSL(t,e){this.getHSL(On),t.getHSL(ir);let n=qa(On.h,ir.h,e),s=qa(On.s,ir.s,e),r=qa(On.l,ir.l,e);return this.setHSL(n,s,r),this}setFromVector3(t){return this.r=t.x,this.g=t.y,this.b=t.z,this}applyMatrix3(t){let e=this.r,n=this.g,s=this.b,r=t.elements;return this.r=r[0]*e+r[3]*n+r[6]*s,this.g=r[1]*e+r[4]*n+r[7]*s,this.b=r[2]*e+r[5]*n+r[8]*s,this}equals(t){return t.r===this.r&&t.g===this.g&&t.b===this.b}fromArray(t,e=0){return this.r=t[e],this.g=t[e+1],this.b=t[e+2],this}toArray(t=[],e=0){return t[e]=this.r,t[e+1]=this.g,t[e+2]=this.b,t}fromBufferAttribute(t,e){return this.r=t.getX(e),this.g=t.getY(e),this.b=t.getZ(e),this}toJSON(){return this.getHex()}*[Symbol.iterator](){yield this.r,yield this.g,yield this.b}},Se=new qt;qt.NAMES=Vc;var Kh=0,Gn=class extends Mn{constructor(){super(),this.isMaterial=!0,Object.defineProperty(this,"id",{value:Kh++}),this.uuid=Zi(),this.name="",this.type="Material",this.blending=ri,this.side=vn,this.vertexColors=!1,this.opacity=1,this.transparent=!1,this.alphaHash=!1,this.blendSrc=xr,this.blendDst=yr,this.blendEquation=Vn,this.blendSrcAlpha=null,this.blendDstAlpha=null,this.blendEquationAlpha=null,this.blendColor=new qt(0,0,0),this.blendAlpha=0,this.depthFunc=ai,this.depthTest=!0,this.depthWrite=!0,this.stencilWriteMask=255,this.stencilFunc=So,this.stencilRef=0,this.stencilFuncMask=255,this.stencilFail=ii,this.stencilZFail=ii,this.stencilZPass=ii,this.stencilWrite=!1,this.clippingPlanes=null,this.clipIntersection=!1,this.clipShadows=!1,this.shadowSide=null,this.colorWrite=!0,this.precision=null,this.polygonOffset=!1,this.polygonOffsetFactor=0,this.polygonOffsetUnits=0,this.dithering=!1,this.alphaToCoverage=!1,this.premultipliedAlpha=!1,this.forceSinglePass=!1,this.allowOverride=!0,this.visible=!0,this.toneMapped=!0,this.userData={},this.version=0,this._alphaTest=0}get alphaTest(){return this._alphaTest}set alphaTest(t){this._alphaTest>0!=t>0&&this.version++,this._alphaTest=t}onBeforeRender(){}onBeforeCompile(){}customProgramCacheKey(){return this.onBeforeCompile.toString()}setValues(t){if(t!==void 0)for(let e in t){let n=t[e];if(n===void 0){console.warn(`THREE.Material: parameter '${e}' has value of undefined.`);continue}let s=this[e];if(s===void 0){console.warn(`THREE.Material: '${e}' is not a property of THREE.${this.type}.`);continue}s&&s.isColor?s.set(n):s&&s.isVector3&&n&&n.isVector3?s.copy(n):this[e]=n}}toJSON(t){let e=t===void 0||typeof t=="string";e&&(t={textures:{},images:{}});let n={metadata:{version:4.7,type:"Material",generator:"Material.toJSON"}};n.uuid=this.uuid,n.type=this.type,this.name!==""&&(n.name=this.name),this.color&&this.color.isColor&&(n.color=this.color.getHex()),this.roughness!==void 0&&(n.roughness=this.roughness),this.metalness!==void 0&&(n.metalness=this.metalness),this.sheen!==void 0&&(n.sheen=this.sheen),this.sheenColor&&this.sheenColor.isColor&&(n.sheenColor=this.sheenColor.getHex()),this.sheenRoughness!==void 0&&(n.sheenRoughness=this.sheenRoughness),this.emissive&&this.emissive.isColor&&(n.emissive=this.emissive.getHex()),this.emissiveIntensity!==void 0&&this.emissiveIntensity!==1&&(n.emissiveIntensity=this.emissiveIntensity),this.specular&&this.specular.isColor&&(n.specular=this.specular.getHex()),this.specularIntensity!==void 0&&(n.specularIntensity=this.specularIntensity),this.specularColor&&this.specularColor.isColor&&(n.specularColor=this.specularColor.getHex()),this.shininess!==void 0&&(n.shininess=this.shininess),this.clearcoat!==void 0&&(n.clearcoat=this.clearcoat),this.clearcoatRoughness!==void 0&&(n.clearcoatRoughness=this.clearcoatRoughness),this.clearcoatMap&&this.clearcoatMap.isTexture&&(n.clearcoatMap=this.clearcoatMap.toJSON(t).uuid),this.clearcoatRoughnessMap&&this.clearcoatRoughnessMap.isTexture&&(n.clearcoatRoughnessMap=this.clearcoatRoughnessMap.toJSON(t).uuid),this.clearcoatNormalMap&&this.clearcoatNormalMap.isTexture&&(n.clearcoatNormalMap=this.clearcoatNormalMap.toJSON(t).uuid,n.clearcoatNormalScale=this.clearcoatNormalScale.toArray()),this.sheenColorMap&&this.sheenColorMap.isTexture&&(n.sheenColorMap=this.sheenColorMap.toJSON(t).uuid),this.sheenRoughnessMap&&this.sheenRoughnessMap.isTexture&&(n.sheenRoughnessMap=this.sheenRoughnessMap.toJSON(t).uuid),this.dispersion!==void 0&&(n.dispersion=this.dispersion),this.iridescence!==void 0&&(n.iridescence=this.iridescence),this.iridescenceIOR!==void 0&&(n.iridescenceIOR=this.iridescenceIOR),this.iridescenceThicknessRange!==void 0&&(n.iridescenceThicknessRange=this.iridescenceThicknessRange),this.iridescenceMap&&this.iridescenceMap.isTexture&&(n.iridescenceMap=this.iridescenceMap.toJSON(t).uuid),this.iridescenceThicknessMap&&this.iridescenceThicknessMap.isTexture&&(n.iridescenceThicknessMap=this.iridescenceThicknessMap.toJSON(t).uuid),this.anisotropy!==void 0&&(n.anisotropy=this.anisotropy),this.anisotropyRotation!==void 0&&(n.anisotropyRotation=this.anisotropyRotation),this.anisotropyMap&&this.anisotropyMap.isTexture&&(n.anisotropyMap=this.anisotropyMap.toJSON(t).uuid),this.map&&this.map.isTexture&&(n.map=this.map.toJSON(t).uuid),this.matcap&&this.matcap.isTexture&&(n.matcap=this.matcap.toJSON(t).uuid),this.alphaMap&&this.alphaMap.isTexture&&(n.alphaMap=this.alphaMap.toJSON(t).uuid),this.lightMap&&this.lightMap.isTexture&&(n.lightMap=this.lightMap.toJSON(t).uuid,n.lightMapIntensity=this.lightMapIntensity),this.aoMap&&this.aoMap.isTexture&&(n.aoMap=this.aoMap.toJSON(t).uuid,n.aoMapIntensity=this.aoMapIntensity),this.bumpMap&&this.bumpMap.isTexture&&(n.bumpMap=this.bumpMap.toJSON(t).uuid,n.bumpScale=this.bumpScale),this.normalMap&&this.normalMap.isTexture&&(n.normalMap=this.normalMap.toJSON(t).uuid,n.normalMapType=this.normalMapType,n.normalScale=this.normalScale.toArray()),this.displacementMap&&this.displacementMap.isTexture&&(n.displacementMap=this.displacementMap.toJSON(t).uuid,n.displacementScale=this.displacementScale,n.displacementBias=this.displacementBias),this.roughnessMap&&this.roughnessMap.isTexture&&(n.roughnessMap=this.roughnessMap.toJSON(t).uuid),this.metalnessMap&&this.metalnessMap.isTexture&&(n.metalnessMap=this.metalnessMap.toJSON(t).uuid),this.emissiveMap&&this.emissiveMap.isTexture&&(n.emissiveMap=this.emissiveMap.toJSON(t).uuid),this.specularMap&&this.specularMap.isTexture&&(n.specularMap=this.specularMap.toJSON(t).uuid),this.specularIntensityMap&&this.specularIntensityMap.isTexture&&(n.specularIntensityMap=this.specularIntensityMap.toJSON(t).uuid),this.specularColorMap&&this.specularColorMap.isTexture&&(n.specularColorMap=this.specularColorMap.toJSON(t).uuid),this.envMap&&this.envMap.isTexture&&(n.envMap=this.envMap.toJSON(t).uuid,this.combine!==void 0&&(n.combine=this.combine)),this.envMapRotation!==void 0&&(n.envMapRotation=this.envMapRotation.toArray()),this.envMapIntensity!==void 0&&(n.envMapIntensity=this.envMapIntensity),this.reflectivity!==void 0&&(n.reflectivity=this.reflectivity),this.refractionRatio!==void 0&&(n.refractionRatio=this.refractionRatio),this.gradientMap&&this.gradientMap.isTexture&&(n.gradientMap=this.gradientMap.toJSON(t).uuid),this.transmission!==void 0&&(n.transmission=this.transmission),this.transmissionMap&&this.transmissionMap.isTexture&&(n.transmissionMap=this.transmissionMap.toJSON(t).uuid),this.thickness!==void 0&&(n.thickness=this.thickness),this.thicknessMap&&this.thicknessMap.isTexture&&(n.thicknessMap=this.thicknessMap.toJSON(t).uuid),this.attenuationDistance!==void 0&&this.attenuationDistance!==1/0&&(n.attenuationDistance=this.attenuationDistance),this.attenuationColor!==void 0&&(n.attenuationColor=this.attenuationColor.getHex()),this.size!==void 0&&(n.size=this.size),this.shadowSide!==null&&(n.shadowSide=this.shadowSide),this.sizeAttenuation!==void 0&&(n.sizeAttenuation=this.sizeAttenuation),this.blending!==ri&&(n.blending=this.blending),this.side!==vn&&(n.side=this.side),this.vertexColors===!0&&(n.vertexColors=!0),this.opacity<1&&(n.opacity=this.opacity),this.transparent===!0&&(n.transparent=!0),this.blendSrc!==xr&&(n.blendSrc=this.blendSrc),this.blendDst!==yr&&(n.blendDst=this.blendDst),this.blendEquation!==Vn&&(n.blendEquation=this.blendEquation),this.blendSrcAlpha!==null&&(n.blendSrcAlpha=this.blendSrcAlpha),this.blendDstAlpha!==null&&(n.blendDstAlpha=this.blendDstAlpha),this.blendEquationAlpha!==null&&(n.blendEquationAlpha=this.blendEquationAlpha),this.blendColor&&this.blendColor.isColor&&(n.blendColor=this.blendColor.getHex()),this.blendAlpha!==0&&(n.blendAlpha=this.blendAlpha),this.depthFunc!==ai&&(n.depthFunc=this.depthFunc),this.depthTest===!1&&(n.depthTest=this.depthTest),this.depthWrite===!1&&(n.depthWrite=this.depthWrite),this.colorWrite===!1&&(n.colorWrite=this.colorWrite),this.stencilWriteMask!==255&&(n.stencilWriteMask=this.stencilWriteMask),this.stencilFunc!==So&&(n.stencilFunc=this.stencilFunc),this.stencilRef!==0&&(n.stencilRef=this.stencilRef),this.stencilFuncMask!==255&&(n.stencilFuncMask=this.stencilFuncMask),this.stencilFail!==ii&&(n.stencilFail=this.stencilFail),this.stencilZFail!==ii&&(n.stencilZFail=this.stencilZFail),this.stencilZPass!==ii&&(n.stencilZPass=this.stencilZPass),this.stencilWrite===!0&&(n.stencilWrite=this.stencilWrite),this.rotation!==void 0&&this.rotation!==0&&(n.rotation=this.rotation),this.polygonOffset===!0&&(n.polygonOffset=!0),this.polygonOffsetFactor!==0&&(n.polygonOffsetFactor=this.polygonOffsetFactor),this.polygonOffsetUnits!==0&&(n.polygonOffsetUnits=this.polygonOffsetUnits),this.linewidth!==void 0&&this.linewidth!==1&&(n.linewidth=this.linewidth),this.dashSize!==void 0&&(n.dashSize=this.dashSize),this.gapSize!==void 0&&(n.gapSize=this.gapSize),this.scale!==void 0&&(n.scale=this.scale),this.dithering===!0&&(n.dithering=!0),this.alphaTest>0&&(n.alphaTest=this.alphaTest),this.alphaHash===!0&&(n.alphaHash=!0),this.alphaToCoverage===!0&&(n.alphaToCoverage=!0),this.premultipliedAlpha===!0&&(n.premultipliedAlpha=!0),this.forceSinglePass===!0&&(n.forceSinglePass=!0),this.wireframe===!0&&(n.wireframe=!0),this.wireframeLinewidth>1&&(n.wireframeLinewidth=this.wireframeLinewidth),this.wireframeLinecap!=="round"&&(n.wireframeLinecap=this.wireframeLinecap),this.wireframeLinejoin!=="round"&&(n.wireframeLinejoin=this.wireframeLinejoin),this.flatShading===!0&&(n.flatShading=!0),this.visible===!1&&(n.visible=!1),this.toneMapped===!1&&(n.toneMapped=!1),this.fog===!1&&(n.fog=!1),Object.keys(this.userData).length>0&&(n.userData=this.userData);function s(r){let a=[];for(let o in r){let c=r[o];delete c.metadata,a.push(c)}return a}if(e){let r=s(t.textures),a=s(t.images);r.length>0&&(n.textures=r),a.length>0&&(n.images=a)}return n}clone(){return new this.constructor().copy(this)}copy(t){this.name=t.name,this.blending=t.blending,this.side=t.side,this.vertexColors=t.vertexColors,this.opacity=t.opacity,this.transparent=t.transparent,this.blendSrc=t.blendSrc,this.blendDst=t.blendDst,this.blendEquation=t.blendEquation,this.blendSrcAlpha=t.blendSrcAlpha,this.blendDstAlpha=t.blendDstAlpha,this.blendEquationAlpha=t.blendEquationAlpha,this.blendColor.copy(t.blendColor),this.blendAlpha=t.blendAlpha,this.depthFunc=t.depthFunc,this.depthTest=t.depthTest,this.depthWrite=t.depthWrite,this.stencilWriteMask=t.stencilWriteMask,this.stencilFunc=t.stencilFunc,this.stencilRef=t.stencilRef,this.stencilFuncMask=t.stencilFuncMask,this.stencilFail=t.stencilFail,this.stencilZFail=t.stencilZFail,this.stencilZPass=t.stencilZPass,this.stencilWrite=t.stencilWrite;let e=t.clippingPlanes,n=null;if(e!==null){let s=e.length;n=new Array(s);for(let r=0;r!==s;++r)n[r]=e[r].clone()}return this.clippingPlanes=n,this.clipIntersection=t.clipIntersection,this.clipShadows=t.clipShadows,this.shadowSide=t.shadowSide,this.colorWrite=t.colorWrite,this.precision=t.precision,this.polygonOffset=t.polygonOffset,this.polygonOffsetFactor=t.polygonOffsetFactor,this.polygonOffsetUnits=t.polygonOffsetUnits,this.dithering=t.dithering,this.alphaTest=t.alphaTest,this.alphaHash=t.alphaHash,this.alphaToCoverage=t.alphaToCoverage,this.premultipliedAlpha=t.premultipliedAlpha,this.forceSinglePass=t.forceSinglePass,this.visible=t.visible,this.toneMapped=t.toneMapped,this.userData=JSON.parse(JSON.stringify(t.userData)),this}dispose(){this.dispatchEvent({type:"dispose"})}set needsUpdate(t){t===!0&&this.version++}},bn=class extends Gn{constructor(t){super(),this.isMeshBasicMaterial=!0,this.type="MeshBasicMaterial",this.color=new qt(16777215),this.map=null,this.lightMap=null,this.lightMapIntensity=1,this.aoMap=null,this.aoMapIntensity=1,this.specularMap=null,this.alphaMap=null,this.envMap=null,this.envMapRotation=new tn,this.combine=Oo,this.reflectivity=1,this.refractionRatio=.98,this.wireframe=!1,this.wireframeLinewidth=1,this.wireframeLinecap="round",this.wireframeLinejoin="round",this.fog=!0,this.setValues(t)}copy(t){return super.copy(t),this.color.copy(t.color),this.map=t.map,this.lightMap=t.lightMap,this.lightMapIntensity=t.lightMapIntensity,this.aoMap=t.aoMap,this.aoMapIntensity=t.aoMapIntensity,this.specularMap=t.specularMap,this.alphaMap=t.alphaMap,this.envMap=t.envMap,this.envMapRotation.copy(t.envMapRotation),this.combine=t.combine,this.reflectivity=t.reflectivity,this.refractionRatio=t.refractionRatio,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.wireframeLinecap=t.wireframeLinecap,this.wireframeLinejoin=t.wireframeLinejoin,this.fog=t.fog,this}};var me=new U,sr=new mt,Qh=0,ze=class{constructor(t,e,n=!1){if(Array.isArray(t))throw new TypeError("THREE.BufferAttribute: array should be a Typed Array.");this.isBufferAttribute=!0,Object.defineProperty(this,"id",{value:Qh++}),this.name="",this.array=t,this.itemSize=e,this.count=t!==void 0?t.length/e:0,this.normalized=n,this.usage=bo,this.updateRanges=[],this.gpuType=hn,this.version=0}onUploadCallback(){}set needsUpdate(t){t===!0&&this.version++}setUsage(t){return this.usage=t,this}addUpdateRange(t,e){this.updateRanges.push({start:t,count:e})}clearUpdateRanges(){this.updateRanges.length=0}copy(t){return this.name=t.name,this.array=new t.array.constructor(t.array),this.itemSize=t.itemSize,this.count=t.count,this.normalized=t.normalized,this.usage=t.usage,this.gpuType=t.gpuType,this}copyAt(t,e,n){t*=this.itemSize,n*=e.itemSize;for(let s=0,r=this.itemSize;s<r;s++)this.array[t+s]=e.array[n+s];return this}copyArray(t){return this.array.set(t),this}applyMatrix3(t){if(this.itemSize===2)for(let e=0,n=this.count;e<n;e++)sr.fromBufferAttribute(this,e),sr.applyMatrix3(t),this.setXY(e,sr.x,sr.y);else if(this.itemSize===3)for(let e=0,n=this.count;e<n;e++)me.fromBufferAttribute(this,e),me.applyMatrix3(t),this.setXYZ(e,me.x,me.y,me.z);return this}applyMatrix4(t){for(let e=0,n=this.count;e<n;e++)me.fromBufferAttribute(this,e),me.applyMatrix4(t),this.setXYZ(e,me.x,me.y,me.z);return this}applyNormalMatrix(t){for(let e=0,n=this.count;e<n;e++)me.fromBufferAttribute(this,e),me.applyNormalMatrix(t),this.setXYZ(e,me.x,me.y,me.z);return this}transformDirection(t){for(let e=0,n=this.count;e<n;e++)me.fromBufferAttribute(this,e),me.transformDirection(t),this.setXYZ(e,me.x,me.y,me.z);return this}set(t,e=0){return this.array.set(t,e),this}getComponent(t,e){let n=this.array[t*this.itemSize+e];return this.normalized&&(n=is(n,this.array)),n}setComponent(t,e,n){return this.normalized&&(n=Ie(n,this.array)),this.array[t*this.itemSize+e]=n,this}getX(t){let e=this.array[t*this.itemSize];return this.normalized&&(e=is(e,this.array)),e}setX(t,e){return this.normalized&&(e=Ie(e,this.array)),this.array[t*this.itemSize]=e,this}getY(t){let e=this.array[t*this.itemSize+1];return this.normalized&&(e=is(e,this.array)),e}setY(t,e){return this.normalized&&(e=Ie(e,this.array)),this.array[t*this.itemSize+1]=e,this}getZ(t){let e=this.array[t*this.itemSize+2];return this.normalized&&(e=is(e,this.array)),e}setZ(t,e){return this.normalized&&(e=Ie(e,this.array)),this.array[t*this.itemSize+2]=e,this}getW(t){let e=this.array[t*this.itemSize+3];return this.normalized&&(e=is(e,this.array)),e}setW(t,e){return this.normalized&&(e=Ie(e,this.array)),this.array[t*this.itemSize+3]=e,this}setXY(t,e,n){return t*=this.itemSize,this.normalized&&(e=Ie(e,this.array),n=Ie(n,this.array)),this.array[t+0]=e,this.array[t+1]=n,this}setXYZ(t,e,n,s){return t*=this.itemSize,this.normalized&&(e=Ie(e,this.array),n=Ie(n,this.array),s=Ie(s,this.array)),this.array[t+0]=e,this.array[t+1]=n,this.array[t+2]=s,this}setXYZW(t,e,n,s,r){return t*=this.itemSize,this.normalized&&(e=Ie(e,this.array),n=Ie(n,this.array),s=Ie(s,this.array),r=Ie(r,this.array)),this.array[t+0]=e,this.array[t+1]=n,this.array[t+2]=s,this.array[t+3]=r,this}onUpload(t){return this.onUploadCallback=t,this}clone(){return new this.constructor(this.array,this.itemSize).copy(this)}toJSON(){let t={itemSize:this.itemSize,type:this.array.constructor.name,array:Array.from(this.array),normalized:this.normalized};return this.name!==""&&(t.name=this.name),this.usage!==bo&&(t.usage=this.usage),t}};var _s=class extends ze{constructor(t,e,n){super(new Uint16Array(t),e,n)}};var xs=class extends ze{constructor(t,e,n){super(new Uint32Array(t),e,n)}};var pe=class extends ze{constructor(t,e,n){super(new Float32Array(t),e,n)}},jh=0,We=new ue,uo=new be,Pi=new U,Be=new Hn,os=new Hn,ye=new U,qe=class i extends Mn{constructor(){super(),this.isBufferGeometry=!0,Object.defineProperty(this,"id",{value:jh++}),this.uuid=Zi(),this.name="",this.type="BufferGeometry",this.index=null,this.indirect=null,this.attributes={},this.morphAttributes={},this.morphTargetsRelative=!1,this.groups=[],this.boundingBox=null,this.boundingSphere=null,this.drawRange={start:0,count:1/0},this.userData={}}getIndex(){return this.index}setIndex(t){return Array.isArray(t)?this.index=new($o(t)?xs:_s)(t,1):this.index=t,this}setIndirect(t){return this.indirect=t,this}getIndirect(){return this.indirect}getAttribute(t){return this.attributes[t]}setAttribute(t,e){return this.attributes[t]=e,this}deleteAttribute(t){return delete this.attributes[t],this}hasAttribute(t){return this.attributes[t]!==void 0}addGroup(t,e,n=0){this.groups.push({start:t,count:e,materialIndex:n})}clearGroups(){this.groups=[]}setDrawRange(t,e){this.drawRange.start=t,this.drawRange.count=e}applyMatrix4(t){let e=this.attributes.position;e!==void 0&&(e.applyMatrix4(t),e.needsUpdate=!0);let n=this.attributes.normal;if(n!==void 0){let r=new Gt().getNormalMatrix(t);n.applyNormalMatrix(r),n.needsUpdate=!0}let s=this.attributes.tangent;return s!==void 0&&(s.transformDirection(t),s.needsUpdate=!0),this.boundingBox!==null&&this.computeBoundingBox(),this.boundingSphere!==null&&this.computeBoundingSphere(),this}applyQuaternion(t){return We.makeRotationFromQuaternion(t),this.applyMatrix4(We),this}rotateX(t){return We.makeRotationX(t),this.applyMatrix4(We),this}rotateY(t){return We.makeRotationY(t),this.applyMatrix4(We),this}rotateZ(t){return We.makeRotationZ(t),this.applyMatrix4(We),this}translate(t,e,n){return We.makeTranslation(t,e,n),this.applyMatrix4(We),this}scale(t,e,n){return We.makeScale(t,e,n),this.applyMatrix4(We),this}lookAt(t){return uo.lookAt(t),uo.updateMatrix(),this.applyMatrix4(uo.matrix),this}center(){return this.computeBoundingBox(),this.boundingBox.getCenter(Pi).negate(),this.translate(Pi.x,Pi.y,Pi.z),this}setFromPoints(t){let e=this.getAttribute("position");if(e===void 0){let n=[];for(let s=0,r=t.length;s<r;s++){let a=t[s];n.push(a.x,a.y,a.z||0)}this.setAttribute("position",new pe(n,3))}else{let n=Math.min(t.length,e.count);for(let s=0;s<n;s++){let r=t[s];e.setXYZ(s,r.x,r.y,r.z||0)}t.length>e.count&&console.warn("THREE.BufferGeometry: Buffer size too small for points data. Use .dispose() and create a new geometry."),e.needsUpdate=!0}return this}computeBoundingBox(){this.boundingBox===null&&(this.boundingBox=new Hn);let t=this.attributes.position,e=this.morphAttributes.position;if(t&&t.isGLBufferAttribute){console.error("THREE.BufferGeometry.computeBoundingBox(): GLBufferAttribute requires a manual bounding box.",this),this.boundingBox.set(new U(-1/0,-1/0,-1/0),new U(1/0,1/0,1/0));return}if(t!==void 0){if(this.boundingBox.setFromBufferAttribute(t),e)for(let n=0,s=e.length;n<s;n++){let r=e[n];Be.setFromBufferAttribute(r),this.morphTargetsRelative?(ye.addVectors(this.boundingBox.min,Be.min),this.boundingBox.expandByPoint(ye),ye.addVectors(this.boundingBox.max,Be.max),this.boundingBox.expandByPoint(ye)):(this.boundingBox.expandByPoint(Be.min),this.boundingBox.expandByPoint(Be.max))}}else this.boundingBox.makeEmpty();(isNaN(this.boundingBox.min.x)||isNaN(this.boundingBox.min.y)||isNaN(this.boundingBox.min.z))&&console.error('THREE.BufferGeometry.computeBoundingBox(): Computed min/max have NaN values. The "position" attribute is likely to have NaN values.',this)}computeBoundingSphere(){this.boundingSphere===null&&(this.boundingSphere=new Bi);let t=this.attributes.position,e=this.morphAttributes.position;if(t&&t.isGLBufferAttribute){console.error("THREE.BufferGeometry.computeBoundingSphere(): GLBufferAttribute requires a manual bounding sphere.",this),this.boundingSphere.set(new U,1/0);return}if(t){let n=this.boundingSphere.center;if(Be.setFromBufferAttribute(t),e)for(let r=0,a=e.length;r<a;r++){let o=e[r];os.setFromBufferAttribute(o),this.morphTargetsRelative?(ye.addVectors(Be.min,os.min),Be.expandByPoint(ye),ye.addVectors(Be.max,os.max),Be.expandByPoint(ye)):(Be.expandByPoint(os.min),Be.expandByPoint(os.max))}Be.getCenter(n);let s=0;for(let r=0,a=t.count;r<a;r++)ye.fromBufferAttribute(t,r),s=Math.max(s,n.distanceToSquared(ye));if(e)for(let r=0,a=e.length;r<a;r++){let o=e[r],c=this.morphTargetsRelative;for(let l=0,u=o.count;l<u;l++)ye.fromBufferAttribute(o,l),c&&(Pi.fromBufferAttribute(t,l),ye.add(Pi)),s=Math.max(s,n.distanceToSquared(ye))}this.boundingSphere.radius=Math.sqrt(s),isNaN(this.boundingSphere.radius)&&console.error('THREE.BufferGeometry.computeBoundingSphere(): Computed radius is NaN. The "position" attribute is likely to have NaN values.',this)}}computeTangents(){let t=this.index,e=this.attributes;if(t===null||e.position===void 0||e.normal===void 0||e.uv===void 0){console.error("THREE.BufferGeometry: .computeTangents() failed. Missing required attributes (index, position, normal or uv)");return}let n=e.position,s=e.normal,r=e.uv;this.hasAttribute("tangent")===!1&&this.setAttribute("tangent",new ze(new Float32Array(4*n.count),4));let a=this.getAttribute("tangent"),o=[],c=[];for(let I=0;I<n.count;I++)o[I]=new U,c[I]=new U;let l=new U,u=new U,h=new U,f=new mt,d=new mt,y=new mt,v=new U,m=new U;function p(I,b,S){l.fromBufferAttribute(n,I),u.fromBufferAttribute(n,b),h.fromBufferAttribute(n,S),f.fromBufferAttribute(r,I),d.fromBufferAttribute(r,b),y.fromBufferAttribute(r,S),u.sub(l),h.sub(l),d.sub(f),y.sub(f);let R=1/(d.x*y.y-y.x*d.y);isFinite(R)&&(v.copy(u).multiplyScalar(y.y).addScaledVector(h,-d.y).multiplyScalar(R),m.copy(h).multiplyScalar(d.x).addScaledVector(u,-y.x).multiplyScalar(R),o[I].add(v),o[b].add(v),o[S].add(v),c[I].add(m),c[b].add(m),c[S].add(m))}let g=this.groups;g.length===0&&(g=[{start:0,count:t.count}]);for(let I=0,b=g.length;I<b;++I){let S=g[I],R=S.start,N=S.count;for(let D=R,O=R+N;D<O;D+=3)p(t.getX(D+0),t.getX(D+1),t.getX(D+2))}let _=new U,x=new U,E=new U,T=new U;function A(I){E.fromBufferAttribute(s,I),T.copy(E);let b=o[I];_.copy(b),_.sub(E.multiplyScalar(E.dot(b))).normalize(),x.crossVectors(T,b);let R=x.dot(c[I])<0?-1:1;a.setXYZW(I,_.x,_.y,_.z,R)}for(let I=0,b=g.length;I<b;++I){let S=g[I],R=S.start,N=S.count;for(let D=R,O=R+N;D<O;D+=3)A(t.getX(D+0)),A(t.getX(D+1)),A(t.getX(D+2))}}computeVertexNormals(){let t=this.index,e=this.getAttribute("position");if(e!==void 0){let n=this.getAttribute("normal");if(n===void 0)n=new ze(new Float32Array(e.count*3),3),this.setAttribute("normal",n);else for(let f=0,d=n.count;f<d;f++)n.setXYZ(f,0,0,0);let s=new U,r=new U,a=new U,o=new U,c=new U,l=new U,u=new U,h=new U;if(t)for(let f=0,d=t.count;f<d;f+=3){let y=t.getX(f+0),v=t.getX(f+1),m=t.getX(f+2);s.fromBufferAttribute(e,y),r.fromBufferAttribute(e,v),a.fromBufferAttribute(e,m),u.subVectors(a,r),h.subVectors(s,r),u.cross(h),o.fromBufferAttribute(n,y),c.fromBufferAttribute(n,v),l.fromBufferAttribute(n,m),o.add(u),c.add(u),l.add(u),n.setXYZ(y,o.x,o.y,o.z),n.setXYZ(v,c.x,c.y,c.z),n.setXYZ(m,l.x,l.y,l.z)}else for(let f=0,d=e.count;f<d;f+=3)s.fromBufferAttribute(e,f+0),r.fromBufferAttribute(e,f+1),a.fromBufferAttribute(e,f+2),u.subVectors(a,r),h.subVectors(s,r),u.cross(h),n.setXYZ(f+0,u.x,u.y,u.z),n.setXYZ(f+1,u.x,u.y,u.z),n.setXYZ(f+2,u.x,u.y,u.z);this.normalizeNormals(),n.needsUpdate=!0}}normalizeNormals(){let t=this.attributes.normal;for(let e=0,n=t.count;e<n;e++)ye.fromBufferAttribute(t,e),ye.normalize(),t.setXYZ(e,ye.x,ye.y,ye.z)}toNonIndexed(){function t(o,c){let l=o.array,u=o.itemSize,h=o.normalized,f=new l.constructor(c.length*u),d=0,y=0;for(let v=0,m=c.length;v<m;v++){o.isInterleavedBufferAttribute?d=c[v]*o.data.stride+o.offset:d=c[v]*u;for(let p=0;p<u;p++)f[y++]=l[d++]}return new ze(f,u,h)}if(this.index===null)return console.warn("THREE.BufferGeometry.toNonIndexed(): BufferGeometry is already non-indexed."),this;let e=new i,n=this.index.array,s=this.attributes;for(let o in s){let c=s[o],l=t(c,n);e.setAttribute(o,l)}let r=this.morphAttributes;for(let o in r){let c=[],l=r[o];for(let u=0,h=l.length;u<h;u++){let f=l[u],d=t(f,n);c.push(d)}e.morphAttributes[o]=c}e.morphTargetsRelative=this.morphTargetsRelative;let a=this.groups;for(let o=0,c=a.length;o<c;o++){let l=a[o];e.addGroup(l.start,l.count,l.materialIndex)}return e}toJSON(){let t={metadata:{version:4.7,type:"BufferGeometry",generator:"BufferGeometry.toJSON"}};if(t.uuid=this.uuid,t.type=this.type,this.name!==""&&(t.name=this.name),Object.keys(this.userData).length>0&&(t.userData=this.userData),this.parameters!==void 0){let c=this.parameters;for(let l in c)c[l]!==void 0&&(t[l]=c[l]);return t}t.data={attributes:{}};let e=this.index;e!==null&&(t.data.index={type:e.array.constructor.name,array:Array.prototype.slice.call(e.array)});let n=this.attributes;for(let c in n){let l=n[c];t.data.attributes[c]=l.toJSON(t.data)}let s={},r=!1;for(let c in this.morphAttributes){let l=this.morphAttributes[c],u=[];for(let h=0,f=l.length;h<f;h++){let d=l[h];u.push(d.toJSON(t.data))}u.length>0&&(s[c]=u,r=!0)}r&&(t.data.morphAttributes=s,t.data.morphTargetsRelative=this.morphTargetsRelative);let a=this.groups;a.length>0&&(t.data.groups=JSON.parse(JSON.stringify(a)));let o=this.boundingSphere;return o!==null&&(t.data.boundingSphere=o.toJSON()),t}clone(){return new this.constructor().copy(this)}copy(t){this.index=null,this.attributes={},this.morphAttributes={},this.groups=[],this.boundingBox=null,this.boundingSphere=null;let e={};this.name=t.name;let n=t.index;n!==null&&this.setIndex(n.clone());let s=t.attributes;for(let l in s){let u=s[l];this.setAttribute(l,u.clone(e))}let r=t.morphAttributes;for(let l in r){let u=[],h=r[l];for(let f=0,d=h.length;f<d;f++)u.push(h[f].clone(e));this.morphAttributes[l]=u}this.morphTargetsRelative=t.morphTargetsRelative;let a=t.groups;for(let l=0,u=a.length;l<u;l++){let h=a[l];this.addGroup(h.start,h.count,h.materialIndex)}let o=t.boundingBox;o!==null&&(this.boundingBox=o.clone());let c=t.boundingSphere;return c!==null&&(this.boundingSphere=c.clone()),this.drawRange.start=t.drawRange.start,this.drawRange.count=t.drawRange.count,this.userData=t.userData,this}dispose(){this.dispatchEvent({type:"dispose"})}},zl=new ue,ei=new gs,rr=new Bi,kl=new U,ar=new U,or=new U,lr=new U,fo=new U,cr=new U,Vl=new U,hr=new U,ge=class extends be{constructor(t=new qe,e=new bn){super(),this.isMesh=!0,this.type="Mesh",this.geometry=t,this.material=e,this.morphTargetDictionary=void 0,this.morphTargetInfluences=void 0,this.count=1,this.updateMorphTargets()}copy(t,e){return super.copy(t,e),t.morphTargetInfluences!==void 0&&(this.morphTargetInfluences=t.morphTargetInfluences.slice()),t.morphTargetDictionary!==void 0&&(this.morphTargetDictionary=Object.assign({},t.morphTargetDictionary)),this.material=Array.isArray(t.material)?t.material.slice():t.material,this.geometry=t.geometry,this}updateMorphTargets(){let e=this.geometry.morphAttributes,n=Object.keys(e);if(n.length>0){let s=e[n[0]];if(s!==void 0){this.morphTargetInfluences=[],this.morphTargetDictionary={};for(let r=0,a=s.length;r<a;r++){let o=s[r].name||String(r);this.morphTargetInfluences.push(0),this.morphTargetDictionary[o]=r}}}}getVertexPosition(t,e){let n=this.geometry,s=n.attributes.position,r=n.morphAttributes.position,a=n.morphTargetsRelative;e.fromBufferAttribute(s,t);let o=this.morphTargetInfluences;if(r&&o){cr.set(0,0,0);for(let c=0,l=r.length;c<l;c++){let u=o[c],h=r[c];u!==0&&(fo.fromBufferAttribute(h,t),a?cr.addScaledVector(fo,u):cr.addScaledVector(fo.sub(e),u))}e.add(cr)}return e}raycast(t,e){let n=this.geometry,s=this.material,r=this.matrixWorld;s!==void 0&&(n.boundingSphere===null&&n.computeBoundingSphere(),rr.copy(n.boundingSphere),rr.applyMatrix4(r),ei.copy(t.ray).recast(t.near),!(rr.containsPoint(ei.origin)===!1&&(ei.intersectSphere(rr,kl)===null||ei.origin.distanceToSquared(kl)>(t.far-t.near)**2))&&(zl.copy(r).invert(),ei.copy(t.ray).applyMatrix4(zl),!(n.boundingBox!==null&&ei.intersectsBox(n.boundingBox)===!1)&&this._computeIntersections(t,e,ei)))}_computeIntersections(t,e,n){let s,r=this.geometry,a=this.material,o=r.index,c=r.attributes.position,l=r.attributes.uv,u=r.attributes.uv1,h=r.attributes.normal,f=r.groups,d=r.drawRange;if(o!==null)if(Array.isArray(a))for(let y=0,v=f.length;y<v;y++){let m=f[y],p=a[m.materialIndex],g=Math.max(m.start,d.start),_=Math.min(o.count,Math.min(m.start+m.count,d.start+d.count));for(let x=g,E=_;x<E;x+=3){let T=o.getX(x),A=o.getX(x+1),I=o.getX(x+2);s=ur(this,p,t,n,l,u,h,T,A,I),s&&(s.faceIndex=Math.floor(x/3),s.face.materialIndex=m.materialIndex,e.push(s))}}else{let y=Math.max(0,d.start),v=Math.min(o.count,d.start+d.count);for(let m=y,p=v;m<p;m+=3){let g=o.getX(m),_=o.getX(m+1),x=o.getX(m+2);s=ur(this,a,t,n,l,u,h,g,_,x),s&&(s.faceIndex=Math.floor(m/3),e.push(s))}}else if(c!==void 0)if(Array.isArray(a))for(let y=0,v=f.length;y<v;y++){let m=f[y],p=a[m.materialIndex],g=Math.max(m.start,d.start),_=Math.min(c.count,Math.min(m.start+m.count,d.start+d.count));for(let x=g,E=_;x<E;x+=3){let T=x,A=x+1,I=x+2;s=ur(this,p,t,n,l,u,h,T,A,I),s&&(s.faceIndex=Math.floor(x/3),s.face.materialIndex=m.materialIndex,e.push(s))}}else{let y=Math.max(0,d.start),v=Math.min(c.count,d.start+d.count);for(let m=y,p=v;m<p;m+=3){let g=m,_=m+1,x=m+2;s=ur(this,a,t,n,l,u,h,g,_,x),s&&(s.faceIndex=Math.floor(m/3),e.push(s))}}}};function tu(i,t,e,n,s,r,a,o){let c;if(t.side===Ce?c=n.intersectTriangle(a,r,s,!0,o):c=n.intersectTriangle(s,r,a,t.side===vn,o),c===null)return null;hr.copy(o),hr.applyMatrix4(i.matrixWorld);let l=e.ray.origin.distanceTo(hr);return l<e.near||l>e.far?null:{distance:l,point:hr.clone(),object:i}}function ur(i,t,e,n,s,r,a,o,c,l){i.getVertexPosition(o,ar),i.getVertexPosition(c,or),i.getVertexPosition(l,lr);let u=tu(i,t,e,n,ar,or,lr,Vl);if(u){let h=new U;zn.getBarycoord(Vl,ar,or,lr,h),s&&(u.uv=zn.getInterpolatedAttribute(s,o,c,l,h,new mt)),r&&(u.uv1=zn.getInterpolatedAttribute(r,o,c,l,h,new mt)),a&&(u.normal=zn.getInterpolatedAttribute(a,o,c,l,h,new U),u.normal.dot(n.direction)>0&&u.normal.multiplyScalar(-1));let f={a:o,b:c,c:l,normal:new U,materialIndex:0};zn.getNormal(ar,or,lr,f.normal),u.face=f,u.barycoord=h}return u}var Wn=class i extends qe{constructor(t=1,e=1,n=1,s=1,r=1,a=1){super(),this.type="BoxGeometry",this.parameters={width:t,height:e,depth:n,widthSegments:s,heightSegments:r,depthSegments:a};let o=this;s=Math.floor(s),r=Math.floor(r),a=Math.floor(a);let c=[],l=[],u=[],h=[],f=0,d=0;y("z","y","x",-1,-1,n,e,t,a,r,0),y("z","y","x",1,-1,n,e,-t,a,r,1),y("x","z","y",1,1,t,n,e,s,a,2),y("x","z","y",1,-1,t,n,-e,s,a,3),y("x","y","z",1,-1,t,e,n,s,r,4),y("x","y","z",-1,-1,t,e,-n,s,r,5),this.setIndex(c),this.setAttribute("position",new pe(l,3)),this.setAttribute("normal",new pe(u,3)),this.setAttribute("uv",new pe(h,2));function y(v,m,p,g,_,x,E,T,A,I,b){let S=x/A,R=E/I,N=x/2,D=E/2,O=T/2,V=A+1,k=I+1,$=0,H=0,lt=new U;for(let ft=0;ft<k;ft++){let vt=ft*R-D;for(let tt=0;tt<V;tt++){let St=tt*S-N;lt[v]=St*g,lt[m]=vt*_,lt[p]=O,l.push(lt.x,lt.y,lt.z),lt[v]=0,lt[m]=0,lt[p]=T>0?1:-1,u.push(lt.x,lt.y,lt.z),h.push(tt/A),h.push(1-ft/I),$+=1}}for(let ft=0;ft<I;ft++)for(let vt=0;vt<A;vt++){let tt=f+vt+V*ft,St=f+vt+V*(ft+1),Dt=f+(vt+1)+V*(ft+1),Ft=f+(vt+1)+V*ft;c.push(tt,St,Ft),c.push(St,Dt,Ft),H+=6}o.addGroup(d,H,b),d+=H,f+=$}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.width,t.height,t.depth,t.widthSegments,t.heightSegments,t.depthSegments)}};function mi(i){let t={};for(let e in i){t[e]={};for(let n in i[e]){let s=i[e][n];s&&(s.isColor||s.isMatrix3||s.isMatrix4||s.isVector2||s.isVector3||s.isVector4||s.isTexture||s.isQuaternion)?s.isRenderTargetTexture?(console.warn("UniformsUtils: Textures of render targets cannot be cloned via cloneUniforms() or mergeUniforms()."),t[e][n]=null):t[e][n]=s.clone():Array.isArray(s)?t[e][n]=s.slice():t[e][n]=s}}return t}function Te(i){let t={};for(let e=0;e<i.length;e++){let n=mi(i[e]);for(let s in n)t[s]=n[s]}return t}function eu(i){let t=[];for(let e=0;e<i.length;e++)t.push(i[e].clone());return t}function Ko(i){let t=i.getRenderTarget();return t===null?i.outputColorSpace:t.isXRRenderTarget===!0?t.texture.colorSpace:$t.workingColorSpace}var Hc={clone:mi,merge:Te},nu=`void main() {
	gl_Position = projectionMatrix * modelViewMatrix * vec4( position, 1.0 );
}`,iu=`void main() {
	gl_FragColor = vec4( 1.0, 0.0, 0.0, 1.0 );
}`,en=class extends Gn{constructor(t){super(),this.isShaderMaterial=!0,this.type="ShaderMaterial",this.defines={},this.uniforms={},this.uniformsGroups=[],this.vertexShader=nu,this.fragmentShader=iu,this.linewidth=1,this.wireframe=!1,this.wireframeLinewidth=1,this.fog=!1,this.lights=!1,this.clipping=!1,this.forceSinglePass=!0,this.extensions={clipCullDistance:!1,multiDraw:!1},this.defaultAttributeValues={color:[1,1,1],uv:[0,0],uv1:[0,0]},this.index0AttributeName=void 0,this.uniformsNeedUpdate=!1,this.glslVersion=null,t!==void 0&&this.setValues(t)}copy(t){return super.copy(t),this.fragmentShader=t.fragmentShader,this.vertexShader=t.vertexShader,this.uniforms=mi(t.uniforms),this.uniformsGroups=eu(t.uniformsGroups),this.defines=Object.assign({},t.defines),this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.fog=t.fog,this.lights=t.lights,this.clipping=t.clipping,this.extensions=Object.assign({},t.extensions),this.glslVersion=t.glslVersion,this}toJSON(t){let e=super.toJSON(t);e.glslVersion=this.glslVersion,e.uniforms={};for(let s in this.uniforms){let a=this.uniforms[s].value;a&&a.isTexture?e.uniforms[s]={type:"t",value:a.toJSON(t).uuid}:a&&a.isColor?e.uniforms[s]={type:"c",value:a.getHex()}:a&&a.isVector2?e.uniforms[s]={type:"v2",value:a.toArray()}:a&&a.isVector3?e.uniforms[s]={type:"v3",value:a.toArray()}:a&&a.isVector4?e.uniforms[s]={type:"v4",value:a.toArray()}:a&&a.isMatrix3?e.uniforms[s]={type:"m3",value:a.toArray()}:a&&a.isMatrix4?e.uniforms[s]={type:"m4",value:a.toArray()}:e.uniforms[s]={value:a}}Object.keys(this.defines).length>0&&(e.defines=this.defines),e.vertexShader=this.vertexShader,e.fragmentShader=this.fragmentShader,e.lights=this.lights,e.clipping=this.clipping;let n={};for(let s in this.extensions)this.extensions[s]===!0&&(n[s]=!0);return Object.keys(n).length>0&&(e.extensions=n),e}},ys=class extends be{constructor(){super(),this.isCamera=!0,this.type="Camera",this.matrixWorldInverse=new ue,this.projectionMatrix=new ue,this.projectionMatrixInverse=new ue,this.coordinateSystem=Qe,this._reversedDepth=!1}get reversedDepth(){return this._reversedDepth}copy(t,e){return super.copy(t,e),this.matrixWorldInverse.copy(t.matrixWorldInverse),this.projectionMatrix.copy(t.projectionMatrix),this.projectionMatrixInverse.copy(t.projectionMatrixInverse),this.coordinateSystem=t.coordinateSystem,this}getWorldDirection(t){return super.getWorldDirection(t).negate()}updateMatrixWorld(t){super.updateMatrixWorld(t),this.matrixWorldInverse.copy(this.matrixWorld).invert()}updateWorldMatrix(t,e){super.updateWorldMatrix(t,e),this.matrixWorldInverse.copy(this.matrixWorld).invert()}clone(){return new this.constructor().copy(this)}},Bn=new U,Hl=new mt,Gl=new mt,Pe=class extends ys{constructor(t=50,e=1,n=.1,s=2e3){super(),this.isPerspectiveCamera=!0,this.type="PerspectiveCamera",this.fov=t,this.zoom=1,this.near=n,this.far=s,this.focus=10,this.aspect=e,this.view=null,this.filmGauge=35,this.filmOffset=0,this.updateProjectionMatrix()}copy(t,e){return super.copy(t,e),this.fov=t.fov,this.zoom=t.zoom,this.near=t.near,this.far=t.far,this.focus=t.focus,this.aspect=t.aspect,this.view=t.view===null?null:Object.assign({},t.view),this.filmGauge=t.filmGauge,this.filmOffset=t.filmOffset,this}setFocalLength(t){let e=.5*this.getFilmHeight()/t;this.fov=br*2*Math.atan(e),this.updateProjectionMatrix()}getFocalLength(){let t=Math.tan(Xa*.5*this.fov);return .5*this.getFilmHeight()/t}getEffectiveFOV(){return br*2*Math.atan(Math.tan(Xa*.5*this.fov)/this.zoom)}getFilmWidth(){return this.filmGauge*Math.min(this.aspect,1)}getFilmHeight(){return this.filmGauge/Math.max(this.aspect,1)}getViewBounds(t,e,n){Bn.set(-1,-1,.5).applyMatrix4(this.projectionMatrixInverse),e.set(Bn.x,Bn.y).multiplyScalar(-t/Bn.z),Bn.set(1,1,.5).applyMatrix4(this.projectionMatrixInverse),n.set(Bn.x,Bn.y).multiplyScalar(-t/Bn.z)}getViewSize(t,e){return this.getViewBounds(t,Hl,Gl),e.subVectors(Gl,Hl)}setViewOffset(t,e,n,s,r,a){this.aspect=t/e,this.view===null&&(this.view={enabled:!0,fullWidth:1,fullHeight:1,offsetX:0,offsetY:0,width:1,height:1}),this.view.enabled=!0,this.view.fullWidth=t,this.view.fullHeight=e,this.view.offsetX=n,this.view.offsetY=s,this.view.width=r,this.view.height=a,this.updateProjectionMatrix()}clearViewOffset(){this.view!==null&&(this.view.enabled=!1),this.updateProjectionMatrix()}updateProjectionMatrix(){let t=this.near,e=t*Math.tan(Xa*.5*this.fov)/this.zoom,n=2*e,s=this.aspect*n,r=-.5*s,a=this.view;if(this.view!==null&&this.view.enabled){let c=a.fullWidth,l=a.fullHeight;r+=a.offsetX*s/c,e-=a.offsetY*n/l,s*=a.width/c,n*=a.height/l}let o=this.filmOffset;o!==0&&(r+=t*o/this.getFilmWidth()),this.projectionMatrix.makePerspective(r,r+s,e,e-n,t,this.far,this.coordinateSystem,this.reversedDepth),this.projectionMatrixInverse.copy(this.projectionMatrix).invert()}toJSON(t){let e=super.toJSON(t);return e.object.fov=this.fov,e.object.zoom=this.zoom,e.object.near=this.near,e.object.far=this.far,e.object.focus=this.focus,e.object.aspect=this.aspect,this.view!==null&&(e.object.view=Object.assign({},this.view)),e.object.filmGauge=this.filmGauge,e.object.filmOffset=this.filmOffset,e}},Li=-90,Di=1,Ar=class extends be{constructor(t,e,n){super(),this.type="CubeCamera",this.renderTarget=n,this.coordinateSystem=null,this.activeMipmapLevel=0;let s=new Pe(Li,Di,t,e);s.layers=this.layers,this.add(s);let r=new Pe(Li,Di,t,e);r.layers=this.layers,this.add(r);let a=new Pe(Li,Di,t,e);a.layers=this.layers,this.add(a);let o=new Pe(Li,Di,t,e);o.layers=this.layers,this.add(o);let c=new Pe(Li,Di,t,e);c.layers=this.layers,this.add(c);let l=new Pe(Li,Di,t,e);l.layers=this.layers,this.add(l)}updateCoordinateSystem(){let t=this.coordinateSystem,e=this.children.concat(),[n,s,r,a,o,c]=e;for(let l of e)this.remove(l);if(t===Qe)n.up.set(0,1,0),n.lookAt(1,0,0),s.up.set(0,1,0),s.lookAt(-1,0,0),r.up.set(0,0,-1),r.lookAt(0,1,0),a.up.set(0,0,1),a.lookAt(0,-1,0),o.up.set(0,1,0),o.lookAt(0,0,1),c.up.set(0,1,0),c.lookAt(0,0,-1);else if(t===fs)n.up.set(0,-1,0),n.lookAt(-1,0,0),s.up.set(0,-1,0),s.lookAt(1,0,0),r.up.set(0,0,1),r.lookAt(0,1,0),a.up.set(0,0,-1),a.lookAt(0,-1,0),o.up.set(0,-1,0),o.lookAt(0,0,1),c.up.set(0,-1,0),c.lookAt(0,0,-1);else throw new Error("THREE.CubeCamera.updateCoordinateSystem(): Invalid coordinate system: "+t);for(let l of e)this.add(l),l.updateMatrixWorld()}update(t,e){this.parent===null&&this.updateMatrixWorld();let{renderTarget:n,activeMipmapLevel:s}=this;this.coordinateSystem!==t.coordinateSystem&&(this.coordinateSystem=t.coordinateSystem,this.updateCoordinateSystem());let[r,a,o,c,l,u]=this.children,h=t.getRenderTarget(),f=t.getActiveCubeFace(),d=t.getActiveMipmapLevel(),y=t.xr.enabled;t.xr.enabled=!1;let v=n.texture.generateMipmaps;n.texture.generateMipmaps=!1,t.setRenderTarget(n,0,s),t.render(e,r),t.setRenderTarget(n,1,s),t.render(e,a),t.setRenderTarget(n,2,s),t.render(e,o),t.setRenderTarget(n,3,s),t.render(e,c),t.setRenderTarget(n,4,s),t.render(e,l),n.texture.generateMipmaps=v,t.setRenderTarget(n,5,s),t.render(e,u),t.setRenderTarget(h,f,d),t.xr.enabled=y,n.texture.needsPMREMUpdate=!0}},vs=class extends Le{constructor(t=[],e=fi,n,s,r,a,o,c,l,u){super(t,e,n,s,r,a,o,c,l,u),this.isCubeTexture=!0,this.flipY=!1}get images(){return this.image}set images(t){this.image=t}},Cr=class extends on{constructor(t=1,e={}){super(t,t,e),this.isWebGLCubeRenderTarget=!0;let n={width:t,height:t,depth:1},s=[n,n,n,n,n,n];this.texture=new vs(s),this._setTextureOptions(e),this.texture.isRenderTargetTexture=!0}fromEquirectangularTexture(t,e){this.texture.type=e.type,this.texture.colorSpace=e.colorSpace,this.texture.generateMipmaps=e.generateMipmaps,this.texture.minFilter=e.minFilter,this.texture.magFilter=e.magFilter;let n={uniforms:{tEquirect:{value:null}},vertexShader:`

				varying vec3 vWorldDirection;

				vec3 transformDirection( in vec3 dir, in mat4 matrix ) {

					return normalize( ( matrix * vec4( dir, 0.0 ) ).xyz );

				}

				void main() {

					vWorldDirection = transformDirection( position, modelMatrix );

					#include <begin_vertex>
					#include <project_vertex>

				}
			`,fragmentShader:`

				uniform sampler2D tEquirect;

				varying vec3 vWorldDirection;

				#include <common>

				void main() {

					vec3 direction = normalize( vWorldDirection );

					vec2 sampleUV = equirectUv( direction );

					gl_FragColor = texture2D( tEquirect, sampleUV );

				}
			`},s=new Wn(5,5,5),r=new en({name:"CubemapFromEquirect",uniforms:mi(n.uniforms),vertexShader:n.vertexShader,fragmentShader:n.fragmentShader,side:Ce,blending:Rn});r.uniforms.tEquirect.value=e;let a=new ge(s,r),o=e.minFilter;return e.minFilter===Jn&&(e.minFilter=je),new Ar(1,10,this).update(t,a),e.minFilter=o,a.geometry.dispose(),a.material.dispose(),this}clear(t,e=!0,n=!0,s=!0){let r=t.getRenderTarget();for(let a=0;a<6;a++)t.setRenderTarget(this,a),t.clear(e,n,s);t.setRenderTarget(r)}},Ae=class extends be{constructor(){super(),this.isGroup=!0,this.type="Group"}},su={type:"move"},ki=class{constructor(){this._targetRay=null,this._grip=null,this._hand=null}getHandSpace(){return this._hand===null&&(this._hand=new Ae,this._hand.matrixAutoUpdate=!1,this._hand.visible=!1,this._hand.joints={},this._hand.inputState={pinching:!1}),this._hand}getTargetRaySpace(){return this._targetRay===null&&(this._targetRay=new Ae,this._targetRay.matrixAutoUpdate=!1,this._targetRay.visible=!1,this._targetRay.hasLinearVelocity=!1,this._targetRay.linearVelocity=new U,this._targetRay.hasAngularVelocity=!1,this._targetRay.angularVelocity=new U),this._targetRay}getGripSpace(){return this._grip===null&&(this._grip=new Ae,this._grip.matrixAutoUpdate=!1,this._grip.visible=!1,this._grip.hasLinearVelocity=!1,this._grip.linearVelocity=new U,this._grip.hasAngularVelocity=!1,this._grip.angularVelocity=new U),this._grip}dispatchEvent(t){return this._targetRay!==null&&this._targetRay.dispatchEvent(t),this._grip!==null&&this._grip.dispatchEvent(t),this._hand!==null&&this._hand.dispatchEvent(t),this}connect(t){if(t&&t.hand){let e=this._hand;if(e)for(let n of t.hand.values())this._getHandJoint(e,n)}return this.dispatchEvent({type:"connected",data:t}),this}disconnect(t){return this.dispatchEvent({type:"disconnected",data:t}),this._targetRay!==null&&(this._targetRay.visible=!1),this._grip!==null&&(this._grip.visible=!1),this._hand!==null&&(this._hand.visible=!1),this}update(t,e,n){let s=null,r=null,a=null,o=this._targetRay,c=this._grip,l=this._hand;if(t&&e.session.visibilityState!=="visible-blurred"){if(l&&t.hand){a=!0;for(let v of t.hand.values()){let m=e.getJointPose(v,n),p=this._getHandJoint(l,v);m!==null&&(p.matrix.fromArray(m.transform.matrix),p.matrix.decompose(p.position,p.rotation,p.scale),p.matrixWorldNeedsUpdate=!0,p.jointRadius=m.radius),p.visible=m!==null}let u=l.joints["index-finger-tip"],h=l.joints["thumb-tip"],f=u.position.distanceTo(h.position),d=.02,y=.005;l.inputState.pinching&&f>d+y?(l.inputState.pinching=!1,this.dispatchEvent({type:"pinchend",handedness:t.handedness,target:this})):!l.inputState.pinching&&f<=d-y&&(l.inputState.pinching=!0,this.dispatchEvent({type:"pinchstart",handedness:t.handedness,target:this}))}else c!==null&&t.gripSpace&&(r=e.getPose(t.gripSpace,n),r!==null&&(c.matrix.fromArray(r.transform.matrix),c.matrix.decompose(c.position,c.rotation,c.scale),c.matrixWorldNeedsUpdate=!0,r.linearVelocity?(c.hasLinearVelocity=!0,c.linearVelocity.copy(r.linearVelocity)):c.hasLinearVelocity=!1,r.angularVelocity?(c.hasAngularVelocity=!0,c.angularVelocity.copy(r.angularVelocity)):c.hasAngularVelocity=!1));o!==null&&(s=e.getPose(t.targetRaySpace,n),s===null&&r!==null&&(s=r),s!==null&&(o.matrix.fromArray(s.transform.matrix),o.matrix.decompose(o.position,o.rotation,o.scale),o.matrixWorldNeedsUpdate=!0,s.linearVelocity?(o.hasLinearVelocity=!0,o.linearVelocity.copy(s.linearVelocity)):o.hasLinearVelocity=!1,s.angularVelocity?(o.hasAngularVelocity=!0,o.angularVelocity.copy(s.angularVelocity)):o.hasAngularVelocity=!1,this.dispatchEvent(su)))}return o!==null&&(o.visible=s!==null),c!==null&&(c.visible=r!==null),l!==null&&(l.visible=a!==null),this}_getHandJoint(t,e){if(t.joints[e.jointName]===void 0){let n=new Ae;n.matrixAutoUpdate=!1,n.visible=!1,t.joints[e.jointName]=n,t.add(n)}return t.joints[e.jointName]}};var li=class extends be{constructor(){super(),this.isScene=!0,this.type="Scene",this.background=null,this.environment=null,this.fog=null,this.backgroundBlurriness=0,this.backgroundIntensity=1,this.backgroundRotation=new tn,this.environmentIntensity=1,this.environmentRotation=new tn,this.overrideMaterial=null,typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("observe",{detail:this}))}copy(t,e){return super.copy(t,e),t.background!==null&&(this.background=t.background.clone()),t.environment!==null&&(this.environment=t.environment.clone()),t.fog!==null&&(this.fog=t.fog.clone()),this.backgroundBlurriness=t.backgroundBlurriness,this.backgroundIntensity=t.backgroundIntensity,this.backgroundRotation.copy(t.backgroundRotation),this.environmentIntensity=t.environmentIntensity,this.environmentRotation.copy(t.environmentRotation),t.overrideMaterial!==null&&(this.overrideMaterial=t.overrideMaterial.clone()),this.matrixAutoUpdate=t.matrixAutoUpdate,this}toJSON(t){let e=super.toJSON(t);return this.fog!==null&&(e.object.fog=this.fog.toJSON()),this.backgroundBlurriness>0&&(e.object.backgroundBlurriness=this.backgroundBlurriness),this.backgroundIntensity!==1&&(e.object.backgroundIntensity=this.backgroundIntensity),e.object.backgroundRotation=this.backgroundRotation.toArray(),this.environmentIntensity!==1&&(e.object.environmentIntensity=this.environmentIntensity),e.object.environmentRotation=this.environmentRotation.toArray(),e}};var po=new U,ru=new U,au=new Gt,an=class{constructor(t=new U(1,0,0),e=0){this.isPlane=!0,this.normal=t,this.constant=e}set(t,e){return this.normal.copy(t),this.constant=e,this}setComponents(t,e,n,s){return this.normal.set(t,e,n),this.constant=s,this}setFromNormalAndCoplanarPoint(t,e){return this.normal.copy(t),this.constant=-e.dot(this.normal),this}setFromCoplanarPoints(t,e,n){let s=po.subVectors(n,e).cross(ru.subVectors(t,e)).normalize();return this.setFromNormalAndCoplanarPoint(s,t),this}copy(t){return this.normal.copy(t.normal),this.constant=t.constant,this}normalize(){let t=1/this.normal.length();return this.normal.multiplyScalar(t),this.constant*=t,this}negate(){return this.constant*=-1,this.normal.negate(),this}distanceToPoint(t){return this.normal.dot(t)+this.constant}distanceToSphere(t){return this.distanceToPoint(t.center)-t.radius}projectPoint(t,e){return e.copy(t).addScaledVector(this.normal,-this.distanceToPoint(t))}intersectLine(t,e){let n=t.delta(po),s=this.normal.dot(n);if(s===0)return this.distanceToPoint(t.start)===0?e.copy(t.start):null;let r=-(t.start.dot(this.normal)+this.constant)/s;return r<0||r>1?null:e.copy(t.start).addScaledVector(n,r)}intersectsLine(t){let e=this.distanceToPoint(t.start),n=this.distanceToPoint(t.end);return e<0&&n>0||n<0&&e>0}intersectsBox(t){return t.intersectsPlane(this)}intersectsSphere(t){return t.intersectsPlane(this)}coplanarPoint(t){return t.copy(this.normal).multiplyScalar(-this.constant)}applyMatrix4(t,e){let n=e||au.getNormalMatrix(t),s=this.coplanarPoint(po).applyMatrix4(t),r=this.normal.applyMatrix3(n).normalize();return this.constant=-s.dot(r),this}translate(t){return this.constant-=t.dot(this.normal),this}equals(t){return t.normal.equals(this.normal)&&t.constant===this.constant}clone(){return new this.constructor().copy(this)}},ni=new Bi,ou=new mt(.5,.5),dr=new U,Vi=class{constructor(t=new an,e=new an,n=new an,s=new an,r=new an,a=new an){this.planes=[t,e,n,s,r,a]}set(t,e,n,s,r,a){let o=this.planes;return o[0].copy(t),o[1].copy(e),o[2].copy(n),o[3].copy(s),o[4].copy(r),o[5].copy(a),this}copy(t){let e=this.planes;for(let n=0;n<6;n++)e[n].copy(t.planes[n]);return this}setFromProjectionMatrix(t,e=Qe,n=!1){let s=this.planes,r=t.elements,a=r[0],o=r[1],c=r[2],l=r[3],u=r[4],h=r[5],f=r[6],d=r[7],y=r[8],v=r[9],m=r[10],p=r[11],g=r[12],_=r[13],x=r[14],E=r[15];if(s[0].setComponents(l-a,d-u,p-y,E-g).normalize(),s[1].setComponents(l+a,d+u,p+y,E+g).normalize(),s[2].setComponents(l+o,d+h,p+v,E+_).normalize(),s[3].setComponents(l-o,d-h,p-v,E-_).normalize(),n)s[4].setComponents(c,f,m,x).normalize(),s[5].setComponents(l-c,d-f,p-m,E-x).normalize();else if(s[4].setComponents(l-c,d-f,p-m,E-x).normalize(),e===Qe)s[5].setComponents(l+c,d+f,p+m,E+x).normalize();else if(e===fs)s[5].setComponents(c,f,m,x).normalize();else throw new Error("THREE.Frustum.setFromProjectionMatrix(): Invalid coordinate system: "+e);return this}intersectsObject(t){if(t.boundingSphere!==void 0)t.boundingSphere===null&&t.computeBoundingSphere(),ni.copy(t.boundingSphere).applyMatrix4(t.matrixWorld);else{let e=t.geometry;e.boundingSphere===null&&e.computeBoundingSphere(),ni.copy(e.boundingSphere).applyMatrix4(t.matrixWorld)}return this.intersectsSphere(ni)}intersectsSprite(t){ni.center.set(0,0,0);let e=ou.distanceTo(t.center);return ni.radius=.7071067811865476+e,ni.applyMatrix4(t.matrixWorld),this.intersectsSphere(ni)}intersectsSphere(t){let e=this.planes,n=t.center,s=-t.radius;for(let r=0;r<6;r++)if(e[r].distanceToPoint(n)<s)return!1;return!0}intersectsBox(t){let e=this.planes;for(let n=0;n<6;n++){let s=e[n];if(dr.x=s.normal.x>0?t.max.x:t.min.x,dr.y=s.normal.y>0?t.max.y:t.min.y,dr.z=s.normal.z>0?t.max.z:t.min.z,s.distanceToPoint(dr)<0)return!1}return!0}containsPoint(t){let e=this.planes;for(let n=0;n<6;n++)if(e[n].distanceToPoint(t)<0)return!1;return!0}clone(){return new this.constructor().copy(this)}};var ci=class extends Le{constructor(t,e,n,s,r,a,o,c,l){super(t,e,n,s,r,a,o,c,l),this.isCanvasTexture=!0,this.needsUpdate=!0}},Ms=class extends Le{constructor(t,e,n=$n,s,r,a,o=Xe,c=Xe,l,u=Ni,h=1){if(u!==Ni&&u!==Yi)throw new Error("DepthTexture format must be either THREE.DepthFormat or THREE.DepthStencilFormat");let f={width:t,height:e,depth:h};super(f,s,r,a,o,c,u,n,l),this.isDepthTexture=!0,this.flipY=!1,this.generateMipmaps=!1,this.compareFunction=null}copy(t){return super.copy(t),this.source=new Oi(Object.assign({},t.image)),this.compareFunction=t.compareFunction,this}toJSON(t){let e=super.toJSON(t);return this.compareFunction!==null&&(e.compareFunction=this.compareFunction),e}},Ss=class extends Le{constructor(t=null){super(),this.sourceTexture=t,this.isExternalTexture=!0}copy(t){return super.copy(t),this.sourceTexture=t.sourceTexture,this}};var Tn=class i extends qe{constructor(t=1,e=1,n=1,s=32,r=1,a=!1,o=0,c=Math.PI*2){super(),this.type="CylinderGeometry",this.parameters={radiusTop:t,radiusBottom:e,height:n,radialSegments:s,heightSegments:r,openEnded:a,thetaStart:o,thetaLength:c};let l=this;s=Math.floor(s),r=Math.floor(r);let u=[],h=[],f=[],d=[],y=0,v=[],m=n/2,p=0;g(),a===!1&&(t>0&&_(!0),e>0&&_(!1)),this.setIndex(u),this.setAttribute("position",new pe(h,3)),this.setAttribute("normal",new pe(f,3)),this.setAttribute("uv",new pe(d,2));function g(){let x=new U,E=new U,T=0,A=(e-t)/n;for(let I=0;I<=r;I++){let b=[],S=I/r,R=S*(e-t)+t;for(let N=0;N<=s;N++){let D=N/s,O=D*c+o,V=Math.sin(O),k=Math.cos(O);E.x=R*V,E.y=-S*n+m,E.z=R*k,h.push(E.x,E.y,E.z),x.set(V,A,k).normalize(),f.push(x.x,x.y,x.z),d.push(D,1-S),b.push(y++)}v.push(b)}for(let I=0;I<s;I++)for(let b=0;b<r;b++){let S=v[b][I],R=v[b+1][I],N=v[b+1][I+1],D=v[b][I+1];(t>0||b!==0)&&(u.push(S,R,D),T+=3),(e>0||b!==r-1)&&(u.push(R,N,D),T+=3)}l.addGroup(p,T,0),p+=T}function _(x){let E=y,T=new mt,A=new U,I=0,b=x===!0?t:e,S=x===!0?1:-1;for(let N=1;N<=s;N++)h.push(0,m*S,0),f.push(0,S,0),d.push(.5,.5),y++;let R=y;for(let N=0;N<=s;N++){let O=N/s*c+o,V=Math.cos(O),k=Math.sin(O);A.x=b*k,A.y=m*S,A.z=b*V,h.push(A.x,A.y,A.z),f.push(0,S,0),T.x=V*.5+.5,T.y=k*.5*S+.5,d.push(T.x,T.y),y++}for(let N=0;N<s;N++){let D=E+N,O=R+N;x===!0?u.push(O,O+1,D):u.push(O+1,O,D),I+=3}l.addGroup(p,I,x===!0?1:2),p+=I}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.radiusTop,t.radiusBottom,t.height,t.radialSegments,t.heightSegments,t.openEnded,t.thetaStart,t.thetaLength)}};var ke=class{constructor(){this.type="Curve",this.arcLengthDivisions=200,this.needsUpdate=!1,this.cacheArcLengths=null}getPoint(){console.warn("THREE.Curve: .getPoint() not implemented.")}getPointAt(t,e){let n=this.getUtoTmapping(t);return this.getPoint(n,e)}getPoints(t=5){let e=[];for(let n=0;n<=t;n++)e.push(this.getPoint(n/t));return e}getSpacedPoints(t=5){let e=[];for(let n=0;n<=t;n++)e.push(this.getPointAt(n/t));return e}getLength(){let t=this.getLengths();return t[t.length-1]}getLengths(t=this.arcLengthDivisions){if(this.cacheArcLengths&&this.cacheArcLengths.length===t+1&&!this.needsUpdate)return this.cacheArcLengths;this.needsUpdate=!1;let e=[],n,s=this.getPoint(0),r=0;e.push(0);for(let a=1;a<=t;a++)n=this.getPoint(a/t),r+=n.distanceTo(s),e.push(r),s=n;return this.cacheArcLengths=e,e}updateArcLengths(){this.needsUpdate=!0,this.getLengths()}getUtoTmapping(t,e=null){let n=this.getLengths(),s=0,r=n.length,a;e?a=e:a=t*n[r-1];let o=0,c=r-1,l;for(;o<=c;)if(s=Math.floor(o+(c-o)/2),l=n[s]-a,l<0)o=s+1;else if(l>0)c=s-1;else{c=s;break}if(s=c,n[s]===a)return s/(r-1);let u=n[s],f=n[s+1]-u,d=(a-u)/f;return(s+d)/(r-1)}getTangent(t,e){let s=t-1e-4,r=t+1e-4;s<0&&(s=0),r>1&&(r=1);let a=this.getPoint(s),o=this.getPoint(r),c=e||(a.isVector2?new mt:new U);return c.copy(o).sub(a).normalize(),c}getTangentAt(t,e){let n=this.getUtoTmapping(t);return this.getTangent(n,e)}computeFrenetFrames(t,e=!1){let n=new U,s=[],r=[],a=[],o=new U,c=new ue;for(let d=0;d<=t;d++){let y=d/t;s[d]=this.getTangentAt(y,new U)}r[0]=new U,a[0]=new U;let l=Number.MAX_VALUE,u=Math.abs(s[0].x),h=Math.abs(s[0].y),f=Math.abs(s[0].z);u<=l&&(l=u,n.set(1,0,0)),h<=l&&(l=h,n.set(0,1,0)),f<=l&&n.set(0,0,1),o.crossVectors(s[0],n).normalize(),r[0].crossVectors(s[0],o),a[0].crossVectors(s[0],r[0]);for(let d=1;d<=t;d++){if(r[d]=r[d-1].clone(),a[d]=a[d-1].clone(),o.crossVectors(s[d-1],s[d]),o.length()>Number.EPSILON){o.normalize();let y=Math.acos(Yt(s[d-1].dot(s[d]),-1,1));r[d].applyMatrix4(c.makeRotationAxis(o,y))}a[d].crossVectors(s[d],r[d])}if(e===!0){let d=Math.acos(Yt(r[0].dot(r[t]),-1,1));d/=t,s[0].dot(o.crossVectors(r[0],r[t]))>0&&(d=-d);for(let y=1;y<=t;y++)r[y].applyMatrix4(c.makeRotationAxis(s[y],d*y)),a[y].crossVectors(s[y],r[y])}return{tangents:s,normals:r,binormals:a}}clone(){return new this.constructor().copy(this)}copy(t){return this.arcLengthDivisions=t.arcLengthDivisions,this}toJSON(){let t={metadata:{version:4.7,type:"Curve",generator:"Curve.toJSON"}};return t.arcLengthDivisions=this.arcLengthDivisions,t.type=this.type,t}fromJSON(t){return this.arcLengthDivisions=t.arcLengthDivisions,this}},Hi=class extends ke{constructor(t=0,e=0,n=1,s=1,r=0,a=Math.PI*2,o=!1,c=0){super(),this.isEllipseCurve=!0,this.type="EllipseCurve",this.aX=t,this.aY=e,this.xRadius=n,this.yRadius=s,this.aStartAngle=r,this.aEndAngle=a,this.aClockwise=o,this.aRotation=c}getPoint(t,e=new mt){let n=e,s=Math.PI*2,r=this.aEndAngle-this.aStartAngle,a=Math.abs(r)<Number.EPSILON;for(;r<0;)r+=s;for(;r>s;)r-=s;r<Number.EPSILON&&(a?r=0:r=s),this.aClockwise===!0&&!a&&(r===s?r=-s:r=r-s);let o=this.aStartAngle+t*r,c=this.aX+this.xRadius*Math.cos(o),l=this.aY+this.yRadius*Math.sin(o);if(this.aRotation!==0){let u=Math.cos(this.aRotation),h=Math.sin(this.aRotation),f=c-this.aX,d=l-this.aY;c=f*u-d*h+this.aX,l=f*h+d*u+this.aY}return n.set(c,l)}copy(t){return super.copy(t),this.aX=t.aX,this.aY=t.aY,this.xRadius=t.xRadius,this.yRadius=t.yRadius,this.aStartAngle=t.aStartAngle,this.aEndAngle=t.aEndAngle,this.aClockwise=t.aClockwise,this.aRotation=t.aRotation,this}toJSON(){let t=super.toJSON();return t.aX=this.aX,t.aY=this.aY,t.xRadius=this.xRadius,t.yRadius=this.yRadius,t.aStartAngle=this.aStartAngle,t.aEndAngle=this.aEndAngle,t.aClockwise=this.aClockwise,t.aRotation=this.aRotation,t}fromJSON(t){return super.fromJSON(t),this.aX=t.aX,this.aY=t.aY,this.xRadius=t.xRadius,this.yRadius=t.yRadius,this.aStartAngle=t.aStartAngle,this.aEndAngle=t.aEndAngle,this.aClockwise=t.aClockwise,this.aRotation=t.aRotation,this}},Rr=class extends Hi{constructor(t,e,n,s,r,a){super(t,e,n,n,s,r,a),this.isArcCurve=!0,this.type="ArcCurve"}};function Qo(){let i=0,t=0,e=0,n=0;function s(r,a,o,c){i=r,t=o,e=-3*r+3*a-2*o-c,n=2*r-2*a+o+c}return{initCatmullRom:function(r,a,o,c,l){s(a,o,l*(o-r),l*(c-a))},initNonuniformCatmullRom:function(r,a,o,c,l,u,h){let f=(a-r)/l-(o-r)/(l+u)+(o-a)/u,d=(o-a)/u-(c-a)/(u+h)+(c-o)/h;f*=u,d*=u,s(a,o,f,d)},calc:function(r){let a=r*r,o=a*r;return i+t*r+e*a+n*o}}}var fr=new U,mo=new Qo,go=new Qo,_o=new Qo,Ir=class extends ke{constructor(t=[],e=!1,n="centripetal",s=.5){super(),this.isCatmullRomCurve3=!0,this.type="CatmullRomCurve3",this.points=t,this.closed=e,this.curveType=n,this.tension=s}getPoint(t,e=new U){let n=e,s=this.points,r=s.length,a=(r-(this.closed?0:1))*t,o=Math.floor(a),c=a-o;this.closed?o+=o>0?0:(Math.floor(Math.abs(o)/r)+1)*r:c===0&&o===r-1&&(o=r-2,c=1);let l,u;this.closed||o>0?l=s[(o-1)%r]:(fr.subVectors(s[0],s[1]).add(s[0]),l=fr);let h=s[o%r],f=s[(o+1)%r];if(this.closed||o+2<r?u=s[(o+2)%r]:(fr.subVectors(s[r-1],s[r-2]).add(s[r-1]),u=fr),this.curveType==="centripetal"||this.curveType==="chordal"){let d=this.curveType==="chordal"?.5:.25,y=Math.pow(l.distanceToSquared(h),d),v=Math.pow(h.distanceToSquared(f),d),m=Math.pow(f.distanceToSquared(u),d);v<1e-4&&(v=1),y<1e-4&&(y=v),m<1e-4&&(m=v),mo.initNonuniformCatmullRom(l.x,h.x,f.x,u.x,y,v,m),go.initNonuniformCatmullRom(l.y,h.y,f.y,u.y,y,v,m),_o.initNonuniformCatmullRom(l.z,h.z,f.z,u.z,y,v,m)}else this.curveType==="catmullrom"&&(mo.initCatmullRom(l.x,h.x,f.x,u.x,this.tension),go.initCatmullRom(l.y,h.y,f.y,u.y,this.tension),_o.initCatmullRom(l.z,h.z,f.z,u.z,this.tension));return n.set(mo.calc(c),go.calc(c),_o.calc(c)),n}copy(t){super.copy(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(s.clone())}return this.closed=t.closed,this.curveType=t.curveType,this.tension=t.tension,this}toJSON(){let t=super.toJSON();t.points=[];for(let e=0,n=this.points.length;e<n;e++){let s=this.points[e];t.points.push(s.toArray())}return t.closed=this.closed,t.curveType=this.curveType,t.tension=this.tension,t}fromJSON(t){super.fromJSON(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(new U().fromArray(s))}return this.closed=t.closed,this.curveType=t.curveType,this.tension=t.tension,this}};function Wl(i,t,e,n,s){let r=(n-t)*.5,a=(s-e)*.5,o=i*i,c=i*o;return(2*e-2*n+r+a)*c+(-3*e+3*n-2*r-a)*o+r*i+e}function lu(i,t){let e=1-i;return e*e*t}function cu(i,t){return 2*(1-i)*i*t}function hu(i,t){return i*i*t}function cs(i,t,e,n){return lu(i,t)+cu(i,e)+hu(i,n)}function uu(i,t){let e=1-i;return e*e*e*t}function du(i,t){let e=1-i;return 3*e*e*i*t}function fu(i,t){return 3*(1-i)*i*i*t}function pu(i,t){return i*i*i*t}function hs(i,t,e,n,s){return uu(i,t)+du(i,e)+fu(i,n)+pu(i,s)}var bs=class extends ke{constructor(t=new mt,e=new mt,n=new mt,s=new mt){super(),this.isCubicBezierCurve=!0,this.type="CubicBezierCurve",this.v0=t,this.v1=e,this.v2=n,this.v3=s}getPoint(t,e=new mt){let n=e,s=this.v0,r=this.v1,a=this.v2,o=this.v3;return n.set(hs(t,s.x,r.x,a.x,o.x),hs(t,s.y,r.y,a.y,o.y)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this.v3.copy(t.v3),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t.v3=this.v3.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this.v3.fromArray(t.v3),this}},Pr=class extends ke{constructor(t=new U,e=new U,n=new U,s=new U){super(),this.isCubicBezierCurve3=!0,this.type="CubicBezierCurve3",this.v0=t,this.v1=e,this.v2=n,this.v3=s}getPoint(t,e=new U){let n=e,s=this.v0,r=this.v1,a=this.v2,o=this.v3;return n.set(hs(t,s.x,r.x,a.x,o.x),hs(t,s.y,r.y,a.y,o.y),hs(t,s.z,r.z,a.z,o.z)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this.v3.copy(t.v3),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t.v3=this.v3.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this.v3.fromArray(t.v3),this}},Ts=class extends ke{constructor(t=new mt,e=new mt){super(),this.isLineCurve=!0,this.type="LineCurve",this.v1=t,this.v2=e}getPoint(t,e=new mt){let n=e;return t===1?n.copy(this.v2):(n.copy(this.v2).sub(this.v1),n.multiplyScalar(t).add(this.v1)),n}getPointAt(t,e){return this.getPoint(t,e)}getTangent(t,e=new mt){return e.subVectors(this.v2,this.v1).normalize()}getTangentAt(t,e){return this.getTangent(t,e)}copy(t){return super.copy(t),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},Lr=class extends ke{constructor(t=new U,e=new U){super(),this.isLineCurve3=!0,this.type="LineCurve3",this.v1=t,this.v2=e}getPoint(t,e=new U){let n=e;return t===1?n.copy(this.v2):(n.copy(this.v2).sub(this.v1),n.multiplyScalar(t).add(this.v1)),n}getPointAt(t,e){return this.getPoint(t,e)}getTangent(t,e=new U){return e.subVectors(this.v2,this.v1).normalize()}getTangentAt(t,e){return this.getTangent(t,e)}copy(t){return super.copy(t),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},Es=class extends ke{constructor(t=new mt,e=new mt,n=new mt){super(),this.isQuadraticBezierCurve=!0,this.type="QuadraticBezierCurve",this.v0=t,this.v1=e,this.v2=n}getPoint(t,e=new mt){let n=e,s=this.v0,r=this.v1,a=this.v2;return n.set(cs(t,s.x,r.x,a.x),cs(t,s.y,r.y,a.y)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},Dr=class extends ke{constructor(t=new U,e=new U,n=new U){super(),this.isQuadraticBezierCurve3=!0,this.type="QuadraticBezierCurve3",this.v0=t,this.v1=e,this.v2=n}getPoint(t,e=new U){let n=e,s=this.v0,r=this.v1,a=this.v2;return n.set(cs(t,s.x,r.x,a.x),cs(t,s.y,r.y,a.y),cs(t,s.z,r.z,a.z)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},ws=class extends ke{constructor(t=[]){super(),this.isSplineCurve=!0,this.type="SplineCurve",this.points=t}getPoint(t,e=new mt){let n=e,s=this.points,r=(s.length-1)*t,a=Math.floor(r),o=r-a,c=s[a===0?a:a-1],l=s[a],u=s[a>s.length-2?s.length-1:a+1],h=s[a>s.length-3?s.length-1:a+2];return n.set(Wl(o,c.x,l.x,u.x,h.x),Wl(o,c.y,l.y,u.y,h.y)),n}copy(t){super.copy(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(s.clone())}return this}toJSON(){let t=super.toJSON();t.points=[];for(let e=0,n=this.points.length;e<n;e++){let s=this.points[e];t.points.push(s.toArray())}return t}fromJSON(t){super.fromJSON(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(new mt().fromArray(s))}return this}},To=Object.freeze({__proto__:null,ArcCurve:Rr,CatmullRomCurve3:Ir,CubicBezierCurve:bs,CubicBezierCurve3:Pr,EllipseCurve:Hi,LineCurve:Ts,LineCurve3:Lr,QuadraticBezierCurve:Es,QuadraticBezierCurve3:Dr,SplineCurve:ws}),Ur=class extends ke{constructor(){super(),this.type="CurvePath",this.curves=[],this.autoClose=!1}add(t){this.curves.push(t)}closePath(){let t=this.curves[0].getPoint(0),e=this.curves[this.curves.length-1].getPoint(1);if(!t.equals(e)){let n=t.isVector2===!0?"LineCurve":"LineCurve3";this.curves.push(new To[n](e,t))}return this}getPoint(t,e){let n=t*this.getLength(),s=this.getCurveLengths(),r=0;for(;r<s.length;){if(s[r]>=n){let a=s[r]-n,o=this.curves[r],c=o.getLength(),l=c===0?0:1-a/c;return o.getPointAt(l,e)}r++}return null}getLength(){let t=this.getCurveLengths();return t[t.length-1]}updateArcLengths(){this.needsUpdate=!0,this.cacheLengths=null,this.getCurveLengths()}getCurveLengths(){if(this.cacheLengths&&this.cacheLengths.length===this.curves.length)return this.cacheLengths;let t=[],e=0;for(let n=0,s=this.curves.length;n<s;n++)e+=this.curves[n].getLength(),t.push(e);return this.cacheLengths=t,t}getSpacedPoints(t=40){let e=[];for(let n=0;n<=t;n++)e.push(this.getPoint(n/t));return this.autoClose&&e.push(e[0]),e}getPoints(t=12){let e=[],n;for(let s=0,r=this.curves;s<r.length;s++){let a=r[s],o=a.isEllipseCurve?t*2:a.isLineCurve||a.isLineCurve3?1:a.isSplineCurve?t*a.points.length:t,c=a.getPoints(o);for(let l=0;l<c.length;l++){let u=c[l];n&&n.equals(u)||(e.push(u),n=u)}}return this.autoClose&&e.length>1&&!e[e.length-1].equals(e[0])&&e.push(e[0]),e}copy(t){super.copy(t),this.curves=[];for(let e=0,n=t.curves.length;e<n;e++){let s=t.curves[e];this.curves.push(s.clone())}return this.autoClose=t.autoClose,this}toJSON(){let t=super.toJSON();t.autoClose=this.autoClose,t.curves=[];for(let e=0,n=this.curves.length;e<n;e++){let s=this.curves[e];t.curves.push(s.toJSON())}return t}fromJSON(t){super.fromJSON(t),this.autoClose=t.autoClose,this.curves=[];for(let e=0,n=t.curves.length;e<n;e++){let s=t.curves[e];this.curves.push(new To[s.type]().fromJSON(s))}return this}},As=class extends Ur{constructor(t){super(),this.type="Path",this.currentPoint=new mt,t&&this.setFromPoints(t)}setFromPoints(t){this.moveTo(t[0].x,t[0].y);for(let e=1,n=t.length;e<n;e++)this.lineTo(t[e].x,t[e].y);return this}moveTo(t,e){return this.currentPoint.set(t,e),this}lineTo(t,e){let n=new Ts(this.currentPoint.clone(),new mt(t,e));return this.curves.push(n),this.currentPoint.set(t,e),this}quadraticCurveTo(t,e,n,s){let r=new Es(this.currentPoint.clone(),new mt(t,e),new mt(n,s));return this.curves.push(r),this.currentPoint.set(n,s),this}bezierCurveTo(t,e,n,s,r,a){let o=new bs(this.currentPoint.clone(),new mt(t,e),new mt(n,s),new mt(r,a));return this.curves.push(o),this.currentPoint.set(r,a),this}splineThru(t){let e=[this.currentPoint.clone()].concat(t),n=new ws(e);return this.curves.push(n),this.currentPoint.copy(t[t.length-1]),this}arc(t,e,n,s,r,a){let o=this.currentPoint.x,c=this.currentPoint.y;return this.absarc(t+o,e+c,n,s,r,a),this}absarc(t,e,n,s,r,a){return this.absellipse(t,e,n,n,s,r,a),this}ellipse(t,e,n,s,r,a,o,c){let l=this.currentPoint.x,u=this.currentPoint.y;return this.absellipse(t+l,e+u,n,s,r,a,o,c),this}absellipse(t,e,n,s,r,a,o,c){let l=new Hi(t,e,n,s,r,a,o,c);if(this.curves.length>0){let h=l.getPoint(0);h.equals(this.currentPoint)||this.lineTo(h.x,h.y)}this.curves.push(l);let u=l.getPoint(1);return this.currentPoint.copy(u),this}copy(t){return super.copy(t),this.currentPoint.copy(t.currentPoint),this}toJSON(){let t=super.toJSON();return t.currentPoint=this.currentPoint.toArray(),t}fromJSON(t){return super.fromJSON(t),this.currentPoint.fromArray(t.currentPoint),this}},En=class extends As{constructor(t){super(t),this.uuid=Zi(),this.type="Shape",this.holes=[]}getPointsHoles(t){let e=[];for(let n=0,s=this.holes.length;n<s;n++)e[n]=this.holes[n].getPoints(t);return e}extractPoints(t){return{shape:this.getPoints(t),holes:this.getPointsHoles(t)}}copy(t){super.copy(t),this.holes=[];for(let e=0,n=t.holes.length;e<n;e++){let s=t.holes[e];this.holes.push(s.clone())}return this}toJSON(){let t=super.toJSON();t.uuid=this.uuid,t.holes=[];for(let e=0,n=this.holes.length;e<n;e++){let s=this.holes[e];t.holes.push(s.toJSON())}return t}fromJSON(t){super.fromJSON(t),this.uuid=t.uuid,this.holes=[];for(let e=0,n=t.holes.length;e<n;e++){let s=t.holes[e];this.holes.push(new As().fromJSON(s))}return this}};function mu(i,t,e=2){let n=t&&t.length,s=n?t[0]*e:i.length,r=Gc(i,0,s,e,!0),a=[];if(!r||r.next===r.prev)return a;let o,c,l;if(n&&(r=vu(i,t,r,e)),i.length>80*e){o=1/0,c=1/0;let u=-1/0,h=-1/0;for(let f=e;f<s;f+=e){let d=i[f],y=i[f+1];d<o&&(o=d),y<c&&(c=y),d>u&&(u=d),y>h&&(h=y)}l=Math.max(u-o,h-c),l=l!==0?32767/l:0}return Cs(r,a,e,o,c,l,0),a}function Gc(i,t,e,n,s){let r;if(s===Pu(i,t,e,n)>0)for(let a=t;a<e;a+=n)r=Xl(a/n|0,i[a],i[a+1],r);else for(let a=e-n;a>=t;a-=n)r=Xl(a/n|0,i[a],i[a+1],r);return r&&Gi(r,r.next)&&(Is(r),r=r.next),r}function hi(i,t){if(!i)return i;t||(t=i);let e=i,n;do if(n=!1,!e.steiner&&(Gi(e,e.next)||he(e.prev,e,e.next)===0)){if(Is(e),e=t=e.prev,e===e.next)break;n=!0}else e=e.next;while(n||e!==t);return t}function Cs(i,t,e,n,s,r,a){if(!i)return;!a&&r&&Eu(i,n,s,r);let o=i;for(;i.prev!==i.next;){let c=i.prev,l=i.next;if(r?_u(i,n,s,r):gu(i)){t.push(c.i,i.i,l.i),Is(i),i=l.next,o=l.next;continue}if(i=l,i===o){a?a===1?(i=xu(hi(i),t),Cs(i,t,e,n,s,r,2)):a===2&&yu(i,t,e,n,s,r):Cs(hi(i),t,e,n,s,r,1);break}}}function gu(i){let t=i.prev,e=i,n=i.next;if(he(t,e,n)>=0)return!1;let s=t.x,r=e.x,a=n.x,o=t.y,c=e.y,l=n.y,u=Math.min(s,r,a),h=Math.min(o,c,l),f=Math.max(s,r,a),d=Math.max(o,c,l),y=n.next;for(;y!==t;){if(y.x>=u&&y.x<=f&&y.y>=h&&y.y<=d&&ls(s,o,r,c,a,l,y.x,y.y)&&he(y.prev,y,y.next)>=0)return!1;y=y.next}return!0}function _u(i,t,e,n){let s=i.prev,r=i,a=i.next;if(he(s,r,a)>=0)return!1;let o=s.x,c=r.x,l=a.x,u=s.y,h=r.y,f=a.y,d=Math.min(o,c,l),y=Math.min(u,h,f),v=Math.max(o,c,l),m=Math.max(u,h,f),p=Eo(d,y,t,e,n),g=Eo(v,m,t,e,n),_=i.prevZ,x=i.nextZ;for(;_&&_.z>=p&&x&&x.z<=g;){if(_.x>=d&&_.x<=v&&_.y>=y&&_.y<=m&&_!==s&&_!==a&&ls(o,u,c,h,l,f,_.x,_.y)&&he(_.prev,_,_.next)>=0||(_=_.prevZ,x.x>=d&&x.x<=v&&x.y>=y&&x.y<=m&&x!==s&&x!==a&&ls(o,u,c,h,l,f,x.x,x.y)&&he(x.prev,x,x.next)>=0))return!1;x=x.nextZ}for(;_&&_.z>=p;){if(_.x>=d&&_.x<=v&&_.y>=y&&_.y<=m&&_!==s&&_!==a&&ls(o,u,c,h,l,f,_.x,_.y)&&he(_.prev,_,_.next)>=0)return!1;_=_.prevZ}for(;x&&x.z<=g;){if(x.x>=d&&x.x<=v&&x.y>=y&&x.y<=m&&x!==s&&x!==a&&ls(o,u,c,h,l,f,x.x,x.y)&&he(x.prev,x,x.next)>=0)return!1;x=x.nextZ}return!0}function xu(i,t){let e=i;do{let n=e.prev,s=e.next.next;!Gi(n,s)&&Xc(n,e,e.next,s)&&Rs(n,s)&&Rs(s,n)&&(t.push(n.i,e.i,s.i),Is(e),Is(e.next),e=i=s),e=e.next}while(e!==i);return hi(e)}function yu(i,t,e,n,s,r){let a=i;do{let o=a.next.next;for(;o!==a.prev;){if(a.i!==o.i&&Cu(a,o)){let c=qc(a,o);a=hi(a,a.next),c=hi(c,c.next),Cs(a,t,e,n,s,r,0),Cs(c,t,e,n,s,r,0);return}o=o.next}a=a.next}while(a!==i)}function vu(i,t,e,n){let s=[];for(let r=0,a=t.length;r<a;r++){let o=t[r]*n,c=r<a-1?t[r+1]*n:i.length,l=Gc(i,o,c,n,!1);l===l.next&&(l.steiner=!0),s.push(Au(l))}s.sort(Mu);for(let r=0;r<s.length;r++)e=Su(s[r],e);return e}function Mu(i,t){let e=i.x-t.x;if(e===0&&(e=i.y-t.y,e===0)){let n=(i.next.y-i.y)/(i.next.x-i.x),s=(t.next.y-t.y)/(t.next.x-t.x);e=n-s}return e}function Su(i,t){let e=bu(i,t);if(!e)return t;let n=qc(e,i);return hi(n,n.next),hi(e,e.next)}function bu(i,t){let e=t,n=i.x,s=i.y,r=-1/0,a;if(Gi(i,e))return e;do{if(Gi(i,e.next))return e.next;if(s<=e.y&&s>=e.next.y&&e.next.y!==e.y){let h=e.x+(s-e.y)*(e.next.x-e.x)/(e.next.y-e.y);if(h<=n&&h>r&&(r=h,a=e.x<e.next.x?e:e.next,h===n))return a}e=e.next}while(e!==t);if(!a)return null;let o=a,c=a.x,l=a.y,u=1/0;e=a;do{if(n>=e.x&&e.x>=c&&n!==e.x&&Wc(s<l?n:r,s,c,l,s<l?r:n,s,e.x,e.y)){let h=Math.abs(s-e.y)/(n-e.x);Rs(e,i)&&(h<u||h===u&&(e.x>a.x||e.x===a.x&&Tu(a,e)))&&(a=e,u=h)}e=e.next}while(e!==o);return a}function Tu(i,t){return he(i.prev,i,t.prev)<0&&he(t.next,i,i.next)<0}function Eu(i,t,e,n){let s=i;do s.z===0&&(s.z=Eo(s.x,s.y,t,e,n)),s.prevZ=s.prev,s.nextZ=s.next,s=s.next;while(s!==i);s.prevZ.nextZ=null,s.prevZ=null,wu(s)}function wu(i){let t,e=1;do{let n=i,s;i=null;let r=null;for(t=0;n;){t++;let a=n,o=0;for(let l=0;l<e&&(o++,a=a.nextZ,!!a);l++);let c=e;for(;o>0||c>0&&a;)o!==0&&(c===0||!a||n.z<=a.z)?(s=n,n=n.nextZ,o--):(s=a,a=a.nextZ,c--),r?r.nextZ=s:i=s,s.prevZ=r,r=s;n=a}r.nextZ=null,e*=2}while(t>1);return i}function Eo(i,t,e,n,s){return i=(i-e)*s|0,t=(t-n)*s|0,i=(i|i<<8)&16711935,i=(i|i<<4)&252645135,i=(i|i<<2)&858993459,i=(i|i<<1)&1431655765,t=(t|t<<8)&16711935,t=(t|t<<4)&252645135,t=(t|t<<2)&858993459,t=(t|t<<1)&1431655765,i|t<<1}function Au(i){let t=i,e=i;do(t.x<e.x||t.x===e.x&&t.y<e.y)&&(e=t),t=t.next;while(t!==i);return e}function Wc(i,t,e,n,s,r,a,o){return(s-a)*(t-o)>=(i-a)*(r-o)&&(i-a)*(n-o)>=(e-a)*(t-o)&&(e-a)*(r-o)>=(s-a)*(n-o)}function ls(i,t,e,n,s,r,a,o){return!(i===a&&t===o)&&Wc(i,t,e,n,s,r,a,o)}function Cu(i,t){return i.next.i!==t.i&&i.prev.i!==t.i&&!Ru(i,t)&&(Rs(i,t)&&Rs(t,i)&&Iu(i,t)&&(he(i.prev,i,t.prev)||he(i,t.prev,t))||Gi(i,t)&&he(i.prev,i,i.next)>0&&he(t.prev,t,t.next)>0)}function he(i,t,e){return(t.y-i.y)*(e.x-t.x)-(t.x-i.x)*(e.y-t.y)}function Gi(i,t){return i.x===t.x&&i.y===t.y}function Xc(i,t,e,n){let s=mr(he(i,t,e)),r=mr(he(i,t,n)),a=mr(he(e,n,i)),o=mr(he(e,n,t));return!!(s!==r&&a!==o||s===0&&pr(i,e,t)||r===0&&pr(i,n,t)||a===0&&pr(e,i,n)||o===0&&pr(e,t,n))}function pr(i,t,e){return t.x<=Math.max(i.x,e.x)&&t.x>=Math.min(i.x,e.x)&&t.y<=Math.max(i.y,e.y)&&t.y>=Math.min(i.y,e.y)}function mr(i){return i>0?1:i<0?-1:0}function Ru(i,t){let e=i;do{if(e.i!==i.i&&e.next.i!==i.i&&e.i!==t.i&&e.next.i!==t.i&&Xc(e,e.next,i,t))return!0;e=e.next}while(e!==i);return!1}function Rs(i,t){return he(i.prev,i,i.next)<0?he(i,t,i.next)>=0&&he(i,i.prev,t)>=0:he(i,t,i.prev)<0||he(i,i.next,t)<0}function Iu(i,t){let e=i,n=!1,s=(i.x+t.x)/2,r=(i.y+t.y)/2;do e.y>r!=e.next.y>r&&e.next.y!==e.y&&s<(e.next.x-e.x)*(r-e.y)/(e.next.y-e.y)+e.x&&(n=!n),e=e.next;while(e!==i);return n}function qc(i,t){let e=wo(i.i,i.x,i.y),n=wo(t.i,t.x,t.y),s=i.next,r=t.prev;return i.next=t,t.prev=i,e.next=s,s.prev=e,n.next=e,e.prev=n,r.next=n,n.prev=r,n}function Xl(i,t,e,n){let s=wo(i,t,e);return n?(s.next=n.next,s.prev=n,n.next.prev=s,n.next=s):(s.prev=s,s.next=s),s}function Is(i){i.next.prev=i.prev,i.prev.next=i.next,i.prevZ&&(i.prevZ.nextZ=i.nextZ),i.nextZ&&(i.nextZ.prevZ=i.prevZ)}function wo(i,t,e){return{i,x:t,y:e,prev:null,next:null,z:0,prevZ:null,nextZ:null,steiner:!1}}function Pu(i,t,e,n){let s=0;for(let r=t,a=e-n;r<e;r+=n)s+=(i[a]-i[r])*(i[r+1]+i[a+1]),a=r;return s}var Ao=class{static triangulate(t,e,n=2){return mu(t,e,n)}},si=class i{static area(t){let e=t.length,n=0;for(let s=e-1,r=0;r<e;s=r++)n+=t[s].x*t[r].y-t[r].x*t[s].y;return n*.5}static isClockWise(t){return i.area(t)<0}static triangulateShape(t,e){let n=[],s=[],r=[];ql(t),Yl(n,t);let a=t.length;e.forEach(ql);for(let c=0;c<e.length;c++)s.push(a),a+=e[c].length,Yl(n,e[c]);let o=Ao.triangulate(n,s);for(let c=0;c<o.length;c+=3)r.push(o.slice(c,c+3));return r}};function ql(i){let t=i.length;t>2&&i[t-1].equals(i[0])&&i.pop()}function Yl(i,t){for(let e=0;e<t.length;e++)i.push(t[e].x),i.push(t[e].y)}var Xn=class i extends qe{constructor(t=new En([new mt(.5,.5),new mt(-.5,.5),new mt(-.5,-.5),new mt(.5,-.5)]),e={}){super(),this.type="ExtrudeGeometry",this.parameters={shapes:t,options:e},t=Array.isArray(t)?t:[t];let n=this,s=[],r=[];for(let o=0,c=t.length;o<c;o++){let l=t[o];a(l)}this.setAttribute("position",new pe(s,3)),this.setAttribute("uv",new pe(r,2)),this.computeVertexNormals();function a(o){let c=[],l=e.curveSegments!==void 0?e.curveSegments:12,u=e.steps!==void 0?e.steps:1,h=e.depth!==void 0?e.depth:1,f=e.bevelEnabled!==void 0?e.bevelEnabled:!0,d=e.bevelThickness!==void 0?e.bevelThickness:.2,y=e.bevelSize!==void 0?e.bevelSize:d-.1,v=e.bevelOffset!==void 0?e.bevelOffset:0,m=e.bevelSegments!==void 0?e.bevelSegments:3,p=e.extrudePath,g=e.UVGenerator!==void 0?e.UVGenerator:Lu,_,x=!1,E,T,A,I;p&&(_=p.getSpacedPoints(u),x=!0,f=!1,E=p.computeFrenetFrames(u,!1),T=new U,A=new U,I=new U),f||(m=0,d=0,y=0,v=0);let b=o.extractPoints(l),S=b.shape,R=b.holes;if(!si.isClockWise(S)){S=S.reverse();for(let nt=0,K=R.length;nt<K;nt++){let J=R[nt];si.isClockWise(J)&&(R[nt]=J.reverse())}}function D(nt){let J=10000000000000001e-36,Z=nt[0];for(let ht=1;ht<=nt.length;ht++){let it=ht%nt.length,ut=nt[it],Vt=ut.x-Z.x,kt=ut.y-Z.y,C=Vt*Vt+kt*kt,M=Math.max(Math.abs(ut.x),Math.abs(ut.y),Math.abs(Z.x),Math.abs(Z.y)),z=J*M*M;if(C<=z){nt.splice(it,1),ht--;continue}Z=ut}}D(S),R.forEach(D);let O=R.length,V=S;for(let nt=0;nt<O;nt++){let K=R[nt];S=S.concat(K)}function k(nt,K,J){return K||console.error("THREE.ExtrudeGeometry: vec does not exist"),nt.clone().addScaledVector(K,J)}let $=S.length;function H(nt,K,J){let Z,ht,it,ut=nt.x-K.x,Vt=nt.y-K.y,kt=J.x-nt.x,C=J.y-nt.y,M=ut*ut+Vt*Vt,z=ut*C-Vt*kt;if(Math.abs(z)>Number.EPSILON){let X=Math.sqrt(M),et=Math.sqrt(kt*kt+C*C),q=K.x-Vt/X,Rt=K.y+ut/X,ct=J.x-C/et,wt=J.y+kt/et,At=((ct-q)*C-(wt-Rt)*kt)/(ut*C-Vt*kt);Z=q+ut*At-nt.x,ht=Rt+Vt*At-nt.y;let st=Z*Z+ht*ht;if(st<=2)return new mt(Z,ht);it=Math.sqrt(st/2)}else{let X=!1;ut>Number.EPSILON?kt>Number.EPSILON&&(X=!0):ut<-Number.EPSILON?kt<-Number.EPSILON&&(X=!0):Math.sign(Vt)===Math.sign(C)&&(X=!0),X?(Z=-Vt,ht=ut,it=Math.sqrt(M)):(Z=ut,ht=Vt,it=Math.sqrt(M/2))}return new mt(Z/it,ht/it)}let lt=[];for(let nt=0,K=V.length,J=K-1,Z=nt+1;nt<K;nt++,J++,Z++)J===K&&(J=0),Z===K&&(Z=0),lt[nt]=H(V[nt],V[J],V[Z]);let ft=[],vt,tt=lt.concat();for(let nt=0,K=O;nt<K;nt++){let J=R[nt];vt=[];for(let Z=0,ht=J.length,it=ht-1,ut=Z+1;Z<ht;Z++,it++,ut++)it===ht&&(it=0),ut===ht&&(ut=0),vt[Z]=H(J[Z],J[it],J[ut]);ft.push(vt),tt=tt.concat(vt)}let St;if(m===0)St=si.triangulateShape(V,R);else{let nt=[],K=[];for(let J=0;J<m;J++){let Z=J/m,ht=d*Math.cos(Z*Math.PI/2),it=y*Math.sin(Z*Math.PI/2)+v;for(let ut=0,Vt=V.length;ut<Vt;ut++){let kt=k(V[ut],lt[ut],it);Pt(kt.x,kt.y,-ht),Z===0&&nt.push(kt)}for(let ut=0,Vt=O;ut<Vt;ut++){let kt=R[ut];vt=ft[ut];let C=[];for(let M=0,z=kt.length;M<z;M++){let X=k(kt[M],vt[M],it);Pt(X.x,X.y,-ht),Z===0&&C.push(X)}Z===0&&K.push(C)}}St=si.triangulateShape(nt,K)}let Dt=St.length,Ft=y+v;for(let nt=0;nt<$;nt++){let K=f?k(S[nt],tt[nt],Ft):S[nt];x?(A.copy(E.normals[0]).multiplyScalar(K.x),T.copy(E.binormals[0]).multiplyScalar(K.y),I.copy(_[0]).add(A).add(T),Pt(I.x,I.y,I.z)):Pt(K.x,K.y,0)}for(let nt=1;nt<=u;nt++)for(let K=0;K<$;K++){let J=f?k(S[K],tt[K],Ft):S[K];x?(A.copy(E.normals[nt]).multiplyScalar(J.x),T.copy(E.binormals[nt]).multiplyScalar(J.y),I.copy(_[nt]).add(A).add(T),Pt(I.x,I.y,I.z)):Pt(J.x,J.y,h/u*nt)}for(let nt=m-1;nt>=0;nt--){let K=nt/m,J=d*Math.cos(K*Math.PI/2),Z=y*Math.sin(K*Math.PI/2)+v;for(let ht=0,it=V.length;ht<it;ht++){let ut=k(V[ht],lt[ht],Z);Pt(ut.x,ut.y,h+J)}for(let ht=0,it=R.length;ht<it;ht++){let ut=R[ht];vt=ft[ht];for(let Vt=0,kt=ut.length;Vt<kt;Vt++){let C=k(ut[Vt],vt[Vt],Z);x?Pt(C.x,C.y+_[u-1].y,_[u-1].x+J):Pt(C.x,C.y,h+J)}}}Y(),j();function Y(){let nt=s.length/3;if(f){let K=0,J=$*K;for(let Z=0;Z<Dt;Z++){let ht=St[Z];Et(ht[2]+J,ht[1]+J,ht[0]+J)}K=u+m*2,J=$*K;for(let Z=0;Z<Dt;Z++){let ht=St[Z];Et(ht[0]+J,ht[1]+J,ht[2]+J)}}else{for(let K=0;K<Dt;K++){let J=St[K];Et(J[2],J[1],J[0])}for(let K=0;K<Dt;K++){let J=St[K];Et(J[0]+$*u,J[1]+$*u,J[2]+$*u)}}n.addGroup(nt,s.length/3-nt,0)}function j(){let nt=s.length/3,K=0;yt(V,K),K+=V.length;for(let J=0,Z=R.length;J<Z;J++){let ht=R[J];yt(ht,K),K+=ht.length}n.addGroup(nt,s.length/3-nt,1)}function yt(nt,K){let J=nt.length;for(;--J>=0;){let Z=J,ht=J-1;ht<0&&(ht=nt.length-1);for(let it=0,ut=u+m*2;it<ut;it++){let Vt=$*it,kt=$*(it+1),C=K+Z+Vt,M=K+ht+Vt,z=K+ht+kt,X=K+Z+kt;Zt(C,M,z,X)}}}function Pt(nt,K,J){c.push(nt),c.push(K),c.push(J)}function Et(nt,K,J){ie(nt),ie(K),ie(J);let Z=s.length/3,ht=g.generateTopUV(n,s,Z-3,Z-2,Z-1);P(ht[0]),P(ht[1]),P(ht[2])}function Zt(nt,K,J,Z){ie(nt),ie(K),ie(Z),ie(K),ie(J),ie(Z);let ht=s.length/3,it=g.generateSideWallUV(n,s,ht-6,ht-3,ht-2,ht-1);P(it[0]),P(it[1]),P(it[3]),P(it[1]),P(it[2]),P(it[3])}function ie(nt){s.push(c[nt*3+0]),s.push(c[nt*3+1]),s.push(c[nt*3+2])}function P(nt){r.push(nt.x),r.push(nt.y)}}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}toJSON(){let t=super.toJSON(),e=this.parameters.shapes,n=this.parameters.options;return Du(e,n,t)}static fromJSON(t,e){let n=[];for(let r=0,a=t.shapes.length;r<a;r++){let o=e[t.shapes[r]];n.push(o)}let s=t.options.extrudePath;return s!==void 0&&(t.options.extrudePath=new To[s.type]().fromJSON(s)),new i(n,t.options)}},Lu={generateTopUV:function(i,t,e,n,s){let r=t[e*3],a=t[e*3+1],o=t[n*3],c=t[n*3+1],l=t[s*3],u=t[s*3+1];return[new mt(r,a),new mt(o,c),new mt(l,u)]},generateSideWallUV:function(i,t,e,n,s,r){let a=t[e*3],o=t[e*3+1],c=t[e*3+2],l=t[n*3],u=t[n*3+1],h=t[n*3+2],f=t[s*3],d=t[s*3+1],y=t[s*3+2],v=t[r*3],m=t[r*3+1],p=t[r*3+2];return Math.abs(o-u)<Math.abs(a-l)?[new mt(a,1-c),new mt(l,1-h),new mt(f,1-y),new mt(v,1-p)]:[new mt(o,1-c),new mt(u,1-h),new mt(d,1-y),new mt(m,1-p)]}};function Du(i,t,e){if(e.shapes=[],Array.isArray(i))for(let n=0,s=i.length;n<s;n++){let r=i[n];e.shapes.push(r.uuid)}else e.shapes.push(i.uuid);return e.options=Object.assign({},t),t.extrudePath!==void 0&&(e.options.extrudePath=t.extrudePath.toJSON()),e}var wn=class i extends qe{constructor(t=1,e=1,n=1,s=1){super(),this.type="PlaneGeometry",this.parameters={width:t,height:e,widthSegments:n,heightSegments:s};let r=t/2,a=e/2,o=Math.floor(n),c=Math.floor(s),l=o+1,u=c+1,h=t/o,f=e/c,d=[],y=[],v=[],m=[];for(let p=0;p<u;p++){let g=p*f-a;for(let _=0;_<l;_++){let x=_*h-r;y.push(x,-g,0),v.push(0,0,1),m.push(_/o),m.push(1-p/c)}}for(let p=0;p<c;p++)for(let g=0;g<o;g++){let _=g+l*p,x=g+l*(p+1),E=g+1+l*(p+1),T=g+1+l*p;d.push(_,x,T),d.push(x,E,T)}this.setIndex(d),this.setAttribute("position",new pe(y,3)),this.setAttribute("normal",new pe(v,3)),this.setAttribute("uv",new pe(m,2))}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.width,t.height,t.widthSegments,t.heightSegments)}};var Ps=class i extends qe{constructor(t=1,e=32,n=16,s=0,r=Math.PI*2,a=0,o=Math.PI){super(),this.type="SphereGeometry",this.parameters={radius:t,widthSegments:e,heightSegments:n,phiStart:s,phiLength:r,thetaStart:a,thetaLength:o},e=Math.max(3,Math.floor(e)),n=Math.max(2,Math.floor(n));let c=Math.min(a+o,Math.PI),l=0,u=[],h=new U,f=new U,d=[],y=[],v=[],m=[];for(let p=0;p<=n;p++){let g=[],_=p/n,x=0;p===0&&a===0?x=.5/e:p===n&&c===Math.PI&&(x=-.5/e);for(let E=0;E<=e;E++){let T=E/e;h.x=-t*Math.cos(s+T*r)*Math.sin(a+_*o),h.y=t*Math.cos(a+_*o),h.z=t*Math.sin(s+T*r)*Math.sin(a+_*o),y.push(h.x,h.y,h.z),f.copy(h).normalize(),v.push(f.x,f.y,f.z),m.push(T+x,1-_),g.push(l++)}u.push(g)}for(let p=0;p<n;p++)for(let g=0;g<e;g++){let _=u[p][g+1],x=u[p][g],E=u[p+1][g],T=u[p+1][g+1];(p!==0||a>0)&&d.push(_,x,T),(p!==n-1||c<Math.PI)&&d.push(x,E,T)}this.setIndex(d),this.setAttribute("position",new pe(y,3)),this.setAttribute("normal",new pe(v,3)),this.setAttribute("uv",new pe(m,2))}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.radius,t.widthSegments,t.heightSegments,t.phiStart,t.phiLength,t.thetaStart,t.thetaLength)}};var Ls=class i extends qe{constructor(t=1,e=.4,n=12,s=48,r=Math.PI*2){super(),this.type="TorusGeometry",this.parameters={radius:t,tube:e,radialSegments:n,tubularSegments:s,arc:r},n=Math.floor(n),s=Math.floor(s);let a=[],o=[],c=[],l=[],u=new U,h=new U,f=new U;for(let d=0;d<=n;d++)for(let y=0;y<=s;y++){let v=y/s*r,m=d/n*Math.PI*2;h.x=(t+e*Math.cos(m))*Math.cos(v),h.y=(t+e*Math.cos(m))*Math.sin(v),h.z=e*Math.sin(m),o.push(h.x,h.y,h.z),u.x=t*Math.cos(v),u.y=t*Math.sin(v),f.subVectors(h,u).normalize(),c.push(f.x,f.y,f.z),l.push(y/s),l.push(d/n)}for(let d=1;d<=n;d++)for(let y=1;y<=s;y++){let v=(s+1)*d+y-1,m=(s+1)*(d-1)+y-1,p=(s+1)*(d-1)+y,g=(s+1)*d+y;a.push(v,m,g),a.push(m,p,g)}this.setIndex(a),this.setAttribute("position",new pe(o,3)),this.setAttribute("normal",new pe(c,3)),this.setAttribute("uv",new pe(l,2))}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.radius,t.tube,t.radialSegments,t.tubularSegments,t.arc)}};var qn=class extends Gn{constructor(t){super(),this.isMeshStandardMaterial=!0,this.type="MeshStandardMaterial",this.defines={STANDARD:""},this.color=new qt(16777215),this.roughness=1,this.metalness=0,this.map=null,this.lightMap=null,this.lightMapIntensity=1,this.aoMap=null,this.aoMapIntensity=1,this.emissive=new qt(0),this.emissiveIntensity=1,this.emissiveMap=null,this.bumpMap=null,this.bumpScale=1,this.normalMap=null,this.normalMapType=Yo,this.normalScale=new mt(1,1),this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.roughnessMap=null,this.metalnessMap=null,this.alphaMap=null,this.envMap=null,this.envMapRotation=new tn,this.envMapIntensity=1,this.wireframe=!1,this.wireframeLinewidth=1,this.wireframeLinecap="round",this.wireframeLinejoin="round",this.flatShading=!1,this.fog=!0,this.setValues(t)}copy(t){return super.copy(t),this.defines={STANDARD:""},this.color.copy(t.color),this.roughness=t.roughness,this.metalness=t.metalness,this.map=t.map,this.lightMap=t.lightMap,this.lightMapIntensity=t.lightMapIntensity,this.aoMap=t.aoMap,this.aoMapIntensity=t.aoMapIntensity,this.emissive.copy(t.emissive),this.emissiveMap=t.emissiveMap,this.emissiveIntensity=t.emissiveIntensity,this.bumpMap=t.bumpMap,this.bumpScale=t.bumpScale,this.normalMap=t.normalMap,this.normalMapType=t.normalMapType,this.normalScale.copy(t.normalScale),this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this.roughnessMap=t.roughnessMap,this.metalnessMap=t.metalnessMap,this.alphaMap=t.alphaMap,this.envMap=t.envMap,this.envMapRotation.copy(t.envMapRotation),this.envMapIntensity=t.envMapIntensity,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.wireframeLinecap=t.wireframeLinecap,this.wireframeLinejoin=t.wireframeLinejoin,this.flatShading=t.flatShading,this.fog=t.fog,this}};var Nr=class extends Gn{constructor(t){super(),this.isMeshDepthMaterial=!0,this.type="MeshDepthMaterial",this.depthPacking=Rc,this.map=null,this.alphaMap=null,this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.wireframe=!1,this.wireframeLinewidth=1,this.setValues(t)}copy(t){return super.copy(t),this.depthPacking=t.depthPacking,this.map=t.map,this.alphaMap=t.alphaMap,this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this}},Fr=class extends Gn{constructor(t){super(),this.isMeshDistanceMaterial=!0,this.type="MeshDistanceMaterial",this.map=null,this.alphaMap=null,this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.setValues(t)}copy(t){return super.copy(t),this.map=t.map,this.alphaMap=t.alphaMap,this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this}};function gr(i,t){return!i||i.constructor===t?i:typeof t.BYTES_PER_ELEMENT=="number"?new t(i):Array.prototype.slice.call(i)}function Uu(i){return ArrayBuffer.isView(i)&&!(i instanceof DataView)}var ui=class{constructor(t,e,n,s){this.parameterPositions=t,this._cachedIndex=0,this.resultBuffer=s!==void 0?s:new e.constructor(n),this.sampleValues=e,this.valueSize=n,this.settings=null,this.DefaultSettings_={}}evaluate(t){let e=this.parameterPositions,n=this._cachedIndex,s=e[n],r=e[n-1];n:{t:{let a;e:{i:if(!(t<s)){for(let o=n+2;;){if(s===void 0){if(t<r)break i;return n=e.length,this._cachedIndex=n,this.copySampleValue_(n-1)}if(n===o)break;if(r=s,s=e[++n],t<s)break t}a=e.length;break e}if(!(t>=r)){let o=e[1];t<o&&(n=2,r=o);for(let c=n-2;;){if(r===void 0)return this._cachedIndex=0,this.copySampleValue_(0);if(n===c)break;if(s=r,r=e[--n-1],t>=r)break t}a=n,n=0;break e}break n}for(;n<a;){let o=n+a>>>1;t<e[o]?a=o:n=o+1}if(s=e[n],r=e[n-1],r===void 0)return this._cachedIndex=0,this.copySampleValue_(0);if(s===void 0)return n=e.length,this._cachedIndex=n,this.copySampleValue_(n-1)}this._cachedIndex=n,this.intervalChanged_(n,r,s)}return this.interpolate_(n,r,t,s)}getSettings_(){return this.settings||this.DefaultSettings_}copySampleValue_(t){let e=this.resultBuffer,n=this.sampleValues,s=this.valueSize,r=t*s;for(let a=0;a!==s;++a)e[a]=n[r+a];return e}interpolate_(){throw new Error("call to abstract method")}intervalChanged_(){}},Or=class extends ui{constructor(t,e,n,s){super(t,e,n,s),this._weightPrev=-0,this._offsetPrev=-0,this._weightNext=-0,this._offsetNext=-0,this.DefaultSettings_={endingStart:yo,endingEnd:yo}}intervalChanged_(t,e,n){let s=this.parameterPositions,r=t-2,a=t+1,o=s[r],c=s[a];if(o===void 0)switch(this.getSettings_().endingStart){case vo:r=t,o=2*e-n;break;case Mo:r=s.length-2,o=e+s[r]-s[r+1];break;default:r=t,o=n}if(c===void 0)switch(this.getSettings_().endingEnd){case vo:a=t,c=2*n-e;break;case Mo:a=1,c=n+s[1]-s[0];break;default:a=t-1,c=e}let l=(n-e)*.5,u=this.valueSize;this._weightPrev=l/(e-o),this._weightNext=l/(c-n),this._offsetPrev=r*u,this._offsetNext=a*u}interpolate_(t,e,n,s){let r=this.resultBuffer,a=this.sampleValues,o=this.valueSize,c=t*o,l=c-o,u=this._offsetPrev,h=this._offsetNext,f=this._weightPrev,d=this._weightNext,y=(n-e)/(s-e),v=y*y,m=v*y,p=-f*m+2*f*v-f*y,g=(1+f)*m+(-1.5-2*f)*v+(-.5+f)*y+1,_=(-1-d)*m+(1.5+d)*v+.5*y,x=d*m-d*v;for(let E=0;E!==o;++E)r[E]=p*a[u+E]+g*a[l+E]+_*a[c+E]+x*a[h+E];return r}},Br=class extends ui{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t,e,n,s){let r=this.resultBuffer,a=this.sampleValues,o=this.valueSize,c=t*o,l=c-o,u=(n-e)/(s-e),h=1-u;for(let f=0;f!==o;++f)r[f]=a[l+f]*h+a[c+f]*u;return r}},zr=class extends ui{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t){return this.copySampleValue_(t-1)}},Ve=class{constructor(t,e,n,s){if(t===void 0)throw new Error("THREE.KeyframeTrack: track name is undefined");if(e===void 0||e.length===0)throw new Error("THREE.KeyframeTrack: no keyframes in track named "+t);this.name=t,this.times=gr(e,this.TimeBufferType),this.values=gr(n,this.ValueBufferType),this.setInterpolation(s||this.DefaultInterpolation)}static toJSON(t){let e=t.constructor,n;if(e.toJSON!==this.toJSON)n=e.toJSON(t);else{n={name:t.name,times:gr(t.times,Array),values:gr(t.values,Array)};let s=t.getInterpolation();s!==t.DefaultInterpolation&&(n.interpolation=s)}return n.type=t.ValueTypeName,n}InterpolantFactoryMethodDiscrete(t){return new zr(this.times,this.values,this.getValueSize(),t)}InterpolantFactoryMethodLinear(t){return new Br(this.times,this.values,this.getValueSize(),t)}InterpolantFactoryMethodSmooth(t){return new Or(this.times,this.values,this.getValueSize(),t)}setInterpolation(t){let e;switch(t){case us:e=this.InterpolantFactoryMethodDiscrete;break;case Sr:e=this.InterpolantFactoryMethodLinear;break;case _r:e=this.InterpolantFactoryMethodSmooth;break}if(e===void 0){let n="unsupported interpolation for "+this.ValueTypeName+" keyframe track named "+this.name;if(this.createInterpolant===void 0)if(t!==this.DefaultInterpolation)this.setInterpolation(this.DefaultInterpolation);else throw new Error(n);return console.warn("THREE.KeyframeTrack:",n),this}return this.createInterpolant=e,this}getInterpolation(){switch(this.createInterpolant){case this.InterpolantFactoryMethodDiscrete:return us;case this.InterpolantFactoryMethodLinear:return Sr;case this.InterpolantFactoryMethodSmooth:return _r}}getValueSize(){return this.values.length/this.times.length}shift(t){if(t!==0){let e=this.times;for(let n=0,s=e.length;n!==s;++n)e[n]+=t}return this}scale(t){if(t!==1){let e=this.times;for(let n=0,s=e.length;n!==s;++n)e[n]*=t}return this}trim(t,e){let n=this.times,s=n.length,r=0,a=s-1;for(;r!==s&&n[r]<t;)++r;for(;a!==-1&&n[a]>e;)--a;if(++a,r!==0||a!==s){r>=a&&(a=Math.max(a,1),r=a-1);let o=this.getValueSize();this.times=n.slice(r,a),this.values=this.values.slice(r*o,a*o)}return this}validate(){let t=!0,e=this.getValueSize();e-Math.floor(e)!==0&&(console.error("THREE.KeyframeTrack: Invalid value size in track.",this),t=!1);let n=this.times,s=this.values,r=n.length;r===0&&(console.error("THREE.KeyframeTrack: Track is empty.",this),t=!1);let a=null;for(let o=0;o!==r;o++){let c=n[o];if(typeof c=="number"&&isNaN(c)){console.error("THREE.KeyframeTrack: Time is not a valid number.",this,o,c),t=!1;break}if(a!==null&&a>c){console.error("THREE.KeyframeTrack: Out of order keys.",this,o,c,a),t=!1;break}a=c}if(s!==void 0&&Uu(s))for(let o=0,c=s.length;o!==c;++o){let l=s[o];if(isNaN(l)){console.error("THREE.KeyframeTrack: Value is not a valid number.",this,o,l),t=!1;break}}return t}optimize(){let t=this.times.slice(),e=this.values.slice(),n=this.getValueSize(),s=this.getInterpolation()===_r,r=t.length-1,a=1;for(let o=1;o<r;++o){let c=!1,l=t[o],u=t[o+1];if(l!==u&&(o!==1||l!==t[0]))if(s)c=!0;else{let h=o*n,f=h-n,d=h+n;for(let y=0;y!==n;++y){let v=e[h+y];if(v!==e[f+y]||v!==e[d+y]){c=!0;break}}}if(c){if(o!==a){t[a]=t[o];let h=o*n,f=a*n;for(let d=0;d!==n;++d)e[f+d]=e[h+d]}++a}}if(r>0){t[a]=t[r];for(let o=r*n,c=a*n,l=0;l!==n;++l)e[c+l]=e[o+l];++a}return a!==t.length?(this.times=t.slice(0,a),this.values=e.slice(0,a*n)):(this.times=t,this.values=e),this}clone(){let t=this.times.slice(),e=this.values.slice(),n=this.constructor,s=new n(this.name,t,e);return s.createInterpolant=this.createInterpolant,s}};Ve.prototype.ValueTypeName="";Ve.prototype.TimeBufferType=Float32Array;Ve.prototype.ValueBufferType=Float32Array;Ve.prototype.DefaultInterpolation=Sr;var Yn=class extends Ve{constructor(t,e,n){super(t,e,n)}};Yn.prototype.ValueTypeName="bool";Yn.prototype.ValueBufferType=Array;Yn.prototype.DefaultInterpolation=us;Yn.prototype.InterpolantFactoryMethodLinear=void 0;Yn.prototype.InterpolantFactoryMethodSmooth=void 0;var kr=class extends Ve{constructor(t,e,n,s){super(t,e,n,s)}};kr.prototype.ValueTypeName="color";var Vr=class extends Ve{constructor(t,e,n,s){super(t,e,n,s)}};Vr.prototype.ValueTypeName="number";var Hr=class extends ui{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t,e,n,s){let r=this.resultBuffer,a=this.sampleValues,o=this.valueSize,c=(n-e)/(s-e),l=t*o;for(let u=l+o;l!==u;l+=4)Sn.slerpFlat(r,0,a,l-o,a,l,c);return r}},Ds=class extends Ve{constructor(t,e,n,s){super(t,e,n,s)}InterpolantFactoryMethodLinear(t){return new Hr(this.times,this.values,this.getValueSize(),t)}};Ds.prototype.ValueTypeName="quaternion";Ds.prototype.InterpolantFactoryMethodSmooth=void 0;var Zn=class extends Ve{constructor(t,e,n){super(t,e,n)}};Zn.prototype.ValueTypeName="string";Zn.prototype.ValueBufferType=Array;Zn.prototype.DefaultInterpolation=us;Zn.prototype.InterpolantFactoryMethodLinear=void 0;Zn.prototype.InterpolantFactoryMethodSmooth=void 0;var Gr=class extends Ve{constructor(t,e,n,s){super(t,e,n,s)}};Gr.prototype.ValueTypeName="vector";var Wr=class{constructor(t,e,n){let s=this,r=!1,a=0,o=0,c,l=[];this.onStart=void 0,this.onLoad=t,this.onProgress=e,this.onError=n,this.abortController=new AbortController,this.itemStart=function(u){o++,r===!1&&s.onStart!==void 0&&s.onStart(u,a,o),r=!0},this.itemEnd=function(u){a++,s.onProgress!==void 0&&s.onProgress(u,a,o),a===o&&(r=!1,s.onLoad!==void 0&&s.onLoad())},this.itemError=function(u){s.onError!==void 0&&s.onError(u)},this.resolveURL=function(u){return c?c(u):u},this.setURLModifier=function(u){return c=u,this},this.addHandler=function(u,h){return l.push(u,h),this},this.removeHandler=function(u){let h=l.indexOf(u);return h!==-1&&l.splice(h,2),this},this.getHandler=function(u){for(let h=0,f=l.length;h<f;h+=2){let d=l[h],y=l[h+1];if(d.global&&(d.lastIndex=0),d.test(u))return y}return null},this.abort=function(){return this.abortController.abort(),this.abortController=new AbortController,this}}},Yc=new Wr,Xr=class{constructor(t){this.manager=t!==void 0?t:Yc,this.crossOrigin="anonymous",this.withCredentials=!1,this.path="",this.resourcePath="",this.requestHeader={}}load(){}loadAsync(t,e){let n=this;return new Promise(function(s,r){n.load(t,s,e,r)})}parse(){}setCrossOrigin(t){return this.crossOrigin=t,this}setWithCredentials(t){return this.withCredentials=t,this}setPath(t){return this.path=t,this}setResourcePath(t){return this.resourcePath=t,this}setRequestHeader(t){return this.requestHeader=t,this}abort(){return this}};Xr.DEFAULT_MATERIAL_NAME="__DEFAULT";var Us=class extends be{constructor(t,e=1){super(),this.isLight=!0,this.type="Light",this.color=new qt(t),this.intensity=e}dispose(){}copy(t,e){return super.copy(t,e),this.color.copy(t.color),this.intensity=t.intensity,this}toJSON(t){let e=super.toJSON(t);return e.object.color=this.color.getHex(),e.object.intensity=this.intensity,this.groundColor!==void 0&&(e.object.groundColor=this.groundColor.getHex()),this.distance!==void 0&&(e.object.distance=this.distance),this.angle!==void 0&&(e.object.angle=this.angle),this.decay!==void 0&&(e.object.decay=this.decay),this.penumbra!==void 0&&(e.object.penumbra=this.penumbra),this.shadow!==void 0&&(e.object.shadow=this.shadow.toJSON()),this.target!==void 0&&(e.object.target=this.target.uuid),e}},di=class extends Us{constructor(t,e,n){super(t,n),this.isHemisphereLight=!0,this.type="HemisphereLight",this.position.copy(be.DEFAULT_UP),this.updateMatrix(),this.groundColor=new qt(e)}copy(t,e){return super.copy(t,e),this.groundColor.copy(t.groundColor),this}},xo=new ue,Zl=new U,Jl=new U,Co=class{constructor(t){this.camera=t,this.intensity=1,this.bias=0,this.normalBias=0,this.radius=1,this.blurSamples=8,this.mapSize=new mt(512,512),this.mapType=nn,this.map=null,this.mapPass=null,this.matrix=new ue,this.autoUpdate=!0,this.needsUpdate=!1,this._frustum=new Vi,this._frameExtents=new mt(1,1),this._viewportCount=1,this._viewports=[new de(0,0,1,1)]}getViewportCount(){return this._viewportCount}getFrustum(){return this._frustum}updateMatrices(t){let e=this.camera,n=this.matrix;Zl.setFromMatrixPosition(t.matrixWorld),e.position.copy(Zl),Jl.setFromMatrixPosition(t.target.matrixWorld),e.lookAt(Jl),e.updateMatrixWorld(),xo.multiplyMatrices(e.projectionMatrix,e.matrixWorldInverse),this._frustum.setFromProjectionMatrix(xo,e.coordinateSystem,e.reversedDepth),e.reversedDepth?n.set(.5,0,0,.5,0,.5,0,.5,0,0,1,0,0,0,0,1):n.set(.5,0,0,.5,0,.5,0,.5,0,0,.5,.5,0,0,0,1),n.multiply(xo)}getViewport(t){return this._viewports[t]}getFrameExtents(){return this._frameExtents}dispose(){this.map&&this.map.dispose(),this.mapPass&&this.mapPass.dispose()}copy(t){return this.camera=t.camera.clone(),this.intensity=t.intensity,this.bias=t.bias,this.radius=t.radius,this.autoUpdate=t.autoUpdate,this.needsUpdate=t.needsUpdate,this.normalBias=t.normalBias,this.blurSamples=t.blurSamples,this.mapSize.copy(t.mapSize),this}clone(){return new this.constructor().copy(this)}toJSON(){let t={};return this.intensity!==1&&(t.intensity=this.intensity),this.bias!==0&&(t.bias=this.bias),this.normalBias!==0&&(t.normalBias=this.normalBias),this.radius!==1&&(t.radius=this.radius),(this.mapSize.x!==512||this.mapSize.y!==512)&&(t.mapSize=this.mapSize.toArray()),t.camera=this.camera.toJSON(!1).object,delete t.camera.matrix,t}};var An=class extends ys{constructor(t=-1,e=1,n=1,s=-1,r=.1,a=2e3){super(),this.isOrthographicCamera=!0,this.type="OrthographicCamera",this.zoom=1,this.view=null,this.left=t,this.right=e,this.top=n,this.bottom=s,this.near=r,this.far=a,this.updateProjectionMatrix()}copy(t,e){return super.copy(t,e),this.left=t.left,this.right=t.right,this.top=t.top,this.bottom=t.bottom,this.near=t.near,this.far=t.far,this.zoom=t.zoom,this.view=t.view===null?null:Object.assign({},t.view),this}setViewOffset(t,e,n,s,r,a){this.view===null&&(this.view={enabled:!0,fullWidth:1,fullHeight:1,offsetX:0,offsetY:0,width:1,height:1}),this.view.enabled=!0,this.view.fullWidth=t,this.view.fullHeight=e,this.view.offsetX=n,this.view.offsetY=s,this.view.width=r,this.view.height=a,this.updateProjectionMatrix()}clearViewOffset(){this.view!==null&&(this.view.enabled=!1),this.updateProjectionMatrix()}updateProjectionMatrix(){let t=(this.right-this.left)/(2*this.zoom),e=(this.top-this.bottom)/(2*this.zoom),n=(this.right+this.left)/2,s=(this.top+this.bottom)/2,r=n-t,a=n+t,o=s+e,c=s-e;if(this.view!==null&&this.view.enabled){let l=(this.right-this.left)/this.view.fullWidth/this.zoom,u=(this.top-this.bottom)/this.view.fullHeight/this.zoom;r+=l*this.view.offsetX,a=r+l*this.view.width,o-=u*this.view.offsetY,c=o-u*this.view.height}this.projectionMatrix.makeOrthographic(r,a,o,c,this.near,this.far,this.coordinateSystem,this.reversedDepth),this.projectionMatrixInverse.copy(this.projectionMatrix).invert()}toJSON(t){let e=super.toJSON(t);return e.object.zoom=this.zoom,e.object.left=this.left,e.object.right=this.right,e.object.top=this.top,e.object.bottom=this.bottom,e.object.near=this.near,e.object.far=this.far,this.view!==null&&(e.object.view=Object.assign({},this.view)),e}},Ro=class extends Co{constructor(){super(new An(-5,5,5,-5,.5,500)),this.isDirectionalLightShadow=!0}},Cn=class extends Us{constructor(t,e){super(t,e),this.isDirectionalLight=!0,this.type="DirectionalLight",this.position.copy(be.DEFAULT_UP),this.updateMatrix(),this.target=new be,this.shadow=new Ro}dispose(){this.shadow.dispose()}copy(t){return super.copy(t),this.target=t.target.clone(),this.shadow=t.shadow.clone(),this}};var qr=class extends Pe{constructor(t=[]){super(),this.isArrayCamera=!0,this.isMultiViewCamera=!1,this.cameras=t}};var jo="\\[\\]\\.:\\/",Nu=new RegExp("["+jo+"]","g"),tl="[^"+jo+"]",Fu="[^"+jo.replace("\\.","")+"]",Ou=/((?:WC+[\/:])*)/.source.replace("WC",tl),Bu=/(WCOD+)?/.source.replace("WCOD",Fu),zu=/(?:\.(WC+)(?:\[(.+)\])?)?/.source.replace("WC",tl),ku=/\.(WC+)(?:\[(.+)\])?/.source.replace("WC",tl),Vu=new RegExp("^"+Ou+Bu+zu+ku+"$"),Hu=["material","materials","bones","map"],Io=class{constructor(t,e,n){let s=n||ae.parseTrackName(e);this._targetGroup=t,this._bindings=t.subscribe_(e,s)}getValue(t,e){this.bind();let n=this._targetGroup.nCachedObjects_,s=this._bindings[n];s!==void 0&&s.getValue(t,e)}setValue(t,e){let n=this._bindings;for(let s=this._targetGroup.nCachedObjects_,r=n.length;s!==r;++s)n[s].setValue(t,e)}bind(){let t=this._bindings;for(let e=this._targetGroup.nCachedObjects_,n=t.length;e!==n;++e)t[e].bind()}unbind(){let t=this._bindings;for(let e=this._targetGroup.nCachedObjects_,n=t.length;e!==n;++e)t[e].unbind()}},ae=class i{constructor(t,e,n){this.path=e,this.parsedPath=n||i.parseTrackName(e),this.node=i.findNode(t,this.parsedPath.nodeName),this.rootNode=t,this.getValue=this._getValue_unbound,this.setValue=this._setValue_unbound}static create(t,e,n){return t&&t.isAnimationObjectGroup?new i.Composite(t,e,n):new i(t,e,n)}static sanitizeNodeName(t){return t.replace(/\s/g,"_").replace(Nu,"")}static parseTrackName(t){let e=Vu.exec(t);if(e===null)throw new Error("PropertyBinding: Cannot parse trackName: "+t);let n={nodeName:e[2],objectName:e[3],objectIndex:e[4],propertyName:e[5],propertyIndex:e[6]},s=n.nodeName&&n.nodeName.lastIndexOf(".");if(s!==void 0&&s!==-1){let r=n.nodeName.substring(s+1);Hu.indexOf(r)!==-1&&(n.nodeName=n.nodeName.substring(0,s),n.objectName=r)}if(n.propertyName===null||n.propertyName.length===0)throw new Error("PropertyBinding: can not parse propertyName from trackName: "+t);return n}static findNode(t,e){if(e===void 0||e===""||e==="."||e===-1||e===t.name||e===t.uuid)return t;if(t.skeleton){let n=t.skeleton.getBoneByName(e);if(n!==void 0)return n}if(t.children){let n=function(r){for(let a=0;a<r.length;a++){let o=r[a];if(o.name===e||o.uuid===e)return o;let c=n(o.children);if(c)return c}return null},s=n(t.children);if(s)return s}return null}_getValue_unavailable(){}_setValue_unavailable(){}_getValue_direct(t,e){t[e]=this.targetObject[this.propertyName]}_getValue_array(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)t[e++]=n[s]}_getValue_arrayElement(t,e){t[e]=this.resolvedProperty[this.propertyIndex]}_getValue_toArray(t,e){this.resolvedProperty.toArray(t,e)}_setValue_direct(t,e){this.targetObject[this.propertyName]=t[e]}_setValue_direct_setNeedsUpdate(t,e){this.targetObject[this.propertyName]=t[e],this.targetObject.needsUpdate=!0}_setValue_direct_setMatrixWorldNeedsUpdate(t,e){this.targetObject[this.propertyName]=t[e],this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_array(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++]}_setValue_array_setNeedsUpdate(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++];this.targetObject.needsUpdate=!0}_setValue_array_setMatrixWorldNeedsUpdate(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++];this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_arrayElement(t,e){this.resolvedProperty[this.propertyIndex]=t[e]}_setValue_arrayElement_setNeedsUpdate(t,e){this.resolvedProperty[this.propertyIndex]=t[e],this.targetObject.needsUpdate=!0}_setValue_arrayElement_setMatrixWorldNeedsUpdate(t,e){this.resolvedProperty[this.propertyIndex]=t[e],this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_fromArray(t,e){this.resolvedProperty.fromArray(t,e)}_setValue_fromArray_setNeedsUpdate(t,e){this.resolvedProperty.fromArray(t,e),this.targetObject.needsUpdate=!0}_setValue_fromArray_setMatrixWorldNeedsUpdate(t,e){this.resolvedProperty.fromArray(t,e),this.targetObject.matrixWorldNeedsUpdate=!0}_getValue_unbound(t,e){this.bind(),this.getValue(t,e)}_setValue_unbound(t,e){this.bind(),this.setValue(t,e)}bind(){let t=this.node,e=this.parsedPath,n=e.objectName,s=e.propertyName,r=e.propertyIndex;if(t||(t=i.findNode(this.rootNode,e.nodeName),this.node=t),this.getValue=this._getValue_unavailable,this.setValue=this._setValue_unavailable,!t){console.warn("THREE.PropertyBinding: No target node found for track: "+this.path+".");return}if(n){let l=e.objectIndex;switch(n){case"materials":if(!t.material){console.error("THREE.PropertyBinding: Can not bind to material as node does not have a material.",this);return}if(!t.material.materials){console.error("THREE.PropertyBinding: Can not bind to material.materials as node.material does not have a materials array.",this);return}t=t.material.materials;break;case"bones":if(!t.skeleton){console.error("THREE.PropertyBinding: Can not bind to bones as node does not have a skeleton.",this);return}t=t.skeleton.bones;for(let u=0;u<t.length;u++)if(t[u].name===l){l=u;break}break;case"map":if("map"in t){t=t.map;break}if(!t.material){console.error("THREE.PropertyBinding: Can not bind to material as node does not have a material.",this);return}if(!t.material.map){console.error("THREE.PropertyBinding: Can not bind to material.map as node.material does not have a map.",this);return}t=t.material.map;break;default:if(t[n]===void 0){console.error("THREE.PropertyBinding: Can not bind to objectName of node undefined.",this);return}t=t[n]}if(l!==void 0){if(t[l]===void 0){console.error("THREE.PropertyBinding: Trying to bind to objectIndex of objectName, but is undefined.",this,t);return}t=t[l]}}let a=t[s];if(a===void 0){let l=e.nodeName;console.error("THREE.PropertyBinding: Trying to update property for track: "+l+"."+s+" but it wasn't found.",t);return}let o=this.Versioning.None;this.targetObject=t,t.isMaterial===!0?o=this.Versioning.NeedsUpdate:t.isObject3D===!0&&(o=this.Versioning.MatrixWorldNeedsUpdate);let c=this.BindingType.Direct;if(r!==void 0){if(s==="morphTargetInfluences"){if(!t.geometry){console.error("THREE.PropertyBinding: Can not bind to morphTargetInfluences because node does not have a geometry.",this);return}if(!t.geometry.morphAttributes){console.error("THREE.PropertyBinding: Can not bind to morphTargetInfluences because node does not have a geometry.morphAttributes.",this);return}t.morphTargetDictionary[r]!==void 0&&(r=t.morphTargetDictionary[r])}c=this.BindingType.ArrayElement,this.resolvedProperty=a,this.propertyIndex=r}else a.fromArray!==void 0&&a.toArray!==void 0?(c=this.BindingType.HasFromToArray,this.resolvedProperty=a):Array.isArray(a)?(c=this.BindingType.EntireArray,this.resolvedProperty=a):this.propertyName=s;this.getValue=this.GetterByBindingType[c],this.setValue=this.SetterByBindingTypeAndVersioning[c][o]}unbind(){this.node=null,this.getValue=this._getValue_unbound,this.setValue=this._setValue_unbound}};ae.Composite=Io;ae.prototype.BindingType={Direct:0,EntireArray:1,ArrayElement:2,HasFromToArray:3};ae.prototype.Versioning={None:0,NeedsUpdate:1,MatrixWorldNeedsUpdate:2};ae.prototype.GetterByBindingType=[ae.prototype._getValue_direct,ae.prototype._getValue_array,ae.prototype._getValue_arrayElement,ae.prototype._getValue_toArray];ae.prototype.SetterByBindingTypeAndVersioning=[[ae.prototype._setValue_direct,ae.prototype._setValue_direct_setNeedsUpdate,ae.prototype._setValue_direct_setMatrixWorldNeedsUpdate],[ae.prototype._setValue_array,ae.prototype._setValue_array_setNeedsUpdate,ae.prototype._setValue_array_setMatrixWorldNeedsUpdate],[ae.prototype._setValue_arrayElement,ae.prototype._setValue_arrayElement_setNeedsUpdate,ae.prototype._setValue_arrayElement_setMatrixWorldNeedsUpdate],[ae.prototype._setValue_fromArray,ae.prototype._setValue_fromArray_setNeedsUpdate,ae.prototype._setValue_fromArray_setMatrixWorldNeedsUpdate]];var Tg=new Float32Array(1);var $l=new ue,Ns=class{constructor(t,e,n=0,s=1/0){this.ray=new gs(t,e),this.near=n,this.far=s,this.camera=null,this.layers=new zi,this.params={Mesh:{},Line:{threshold:1},LOD:{},Points:{threshold:1},Sprite:{}}}set(t,e){this.ray.set(t,e)}setFromCamera(t,e){e.isPerspectiveCamera?(this.ray.origin.setFromMatrixPosition(e.matrixWorld),this.ray.direction.set(t.x,t.y,.5).unproject(e).sub(this.ray.origin).normalize(),this.camera=e):e.isOrthographicCamera?(this.ray.origin.set(t.x,t.y,(e.near+e.far)/(e.near-e.far)).unproject(e),this.ray.direction.set(0,0,-1).transformDirection(e.matrixWorld),this.camera=e):console.error("THREE.Raycaster: Unsupported camera type: "+e.type)}setFromXRController(t){return $l.identity().extractRotation(t.matrixWorld),this.ray.origin.setFromMatrixPosition(t.matrixWorld),this.ray.direction.set(0,0,-1).applyMatrix4($l),this}intersectObject(t,e=!0,n=[]){return Po(t,this,n,e),n.sort(Kl),n}intersectObjects(t,e=!0,n=[]){for(let s=0,r=t.length;s<r;s++)Po(t[s],this,n,e);return n.sort(Kl),n}};function Kl(i,t){return i.distance-t.distance}function Po(i,t,e,n){let s=!0;if(i.layers.test(t.layers)&&i.raycast(t,e)===!1&&(s=!1),s===!0&&n===!0){let r=i.children;for(let a=0,o=r.length;a<o;a++)Po(r[a],t,e,!0)}}function el(i,t,e,n){let s=Gu(n);switch(e){case Go:return i*t;case Xo:return i*t/s.components*s.byteLength;case aa:return i*t/s.components*s.byteLength;case qo:return i*t*2/s.components*s.byteLength;case oa:return i*t*2/s.components*s.byteLength;case Wo:return i*t*3/s.components*s.byteLength;case Ye:return i*t*4/s.components*s.byteLength;case la:return i*t*4/s.components*s.byteLength;case Bs:case zs:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*8;case ks:case Vs:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case ha:case da:return Math.max(i,16)*Math.max(t,8)/4;case ca:case ua:return Math.max(i,8)*Math.max(t,8)/2;case fa:case pa:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*8;case ma:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case ga:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case _a:return Math.floor((i+4)/5)*Math.floor((t+3)/4)*16;case xa:return Math.floor((i+4)/5)*Math.floor((t+4)/5)*16;case ya:return Math.floor((i+5)/6)*Math.floor((t+4)/5)*16;case va:return Math.floor((i+5)/6)*Math.floor((t+5)/6)*16;case Ma:return Math.floor((i+7)/8)*Math.floor((t+4)/5)*16;case Sa:return Math.floor((i+7)/8)*Math.floor((t+5)/6)*16;case ba:return Math.floor((i+7)/8)*Math.floor((t+7)/8)*16;case Ta:return Math.floor((i+9)/10)*Math.floor((t+4)/5)*16;case Ea:return Math.floor((i+9)/10)*Math.floor((t+5)/6)*16;case wa:return Math.floor((i+9)/10)*Math.floor((t+7)/8)*16;case Aa:return Math.floor((i+9)/10)*Math.floor((t+9)/10)*16;case Ca:return Math.floor((i+11)/12)*Math.floor((t+9)/10)*16;case Ra:return Math.floor((i+11)/12)*Math.floor((t+11)/12)*16;case Ia:case Pa:case La:return Math.ceil(i/4)*Math.ceil(t/4)*16;case Da:case Ua:return Math.ceil(i/4)*Math.ceil(t/4)*8;case Na:case Fa:return Math.ceil(i/4)*Math.ceil(t/4)*16}throw new Error(`Unable to determine texture byte length for ${e} format.`)}function Gu(i){switch(i){case nn:case zo:return{byteLength:1,components:1};case Wi:case ko:case Xi:return{byteLength:2,components:1};case sa:case ra:return{byteLength:2,components:4};case $n:case ia:case hn:return{byteLength:4,components:1};case Vo:case Ho:return{byteLength:4,components:3}}throw new Error(`Unknown texture type ${i}.`)}typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("register",{detail:{revision:"180"}}));typeof window<"u"&&(window.__THREE__?console.warn("WARNING: Multiple instances of Three.js being imported."):window.__THREE__="180");/**
 * @license
 * Copyright 2010-2025 Three.js Authors
 * SPDX-License-Identifier: MIT
 */function _h(){let i=null,t=!1,e=null,n=null;function s(r,a){e(r,a),n=i.requestAnimationFrame(s)}return{start:function(){t!==!0&&e!==null&&(n=i.requestAnimationFrame(s),t=!0)},stop:function(){i.cancelAnimationFrame(n),t=!1},setAnimationLoop:function(r){e=r},setContext:function(r){i=r}}}function Xu(i){let t=new WeakMap;function e(o,c){let l=o.array,u=o.usage,h=l.byteLength,f=i.createBuffer();i.bindBuffer(c,f),i.bufferData(c,l,u),o.onUploadCallback();let d;if(l instanceof Float32Array)d=i.FLOAT;else if(typeof Float16Array<"u"&&l instanceof Float16Array)d=i.HALF_FLOAT;else if(l instanceof Uint16Array)o.isFloat16BufferAttribute?d=i.HALF_FLOAT:d=i.UNSIGNED_SHORT;else if(l instanceof Int16Array)d=i.SHORT;else if(l instanceof Uint32Array)d=i.UNSIGNED_INT;else if(l instanceof Int32Array)d=i.INT;else if(l instanceof Int8Array)d=i.BYTE;else if(l instanceof Uint8Array)d=i.UNSIGNED_BYTE;else if(l instanceof Uint8ClampedArray)d=i.UNSIGNED_BYTE;else throw new Error("THREE.WebGLAttributes: Unsupported buffer data format: "+l);return{buffer:f,type:d,bytesPerElement:l.BYTES_PER_ELEMENT,version:o.version,size:h}}function n(o,c,l){let u=c.array,h=c.updateRanges;if(i.bindBuffer(l,o),h.length===0)i.bufferSubData(l,0,u);else{h.sort((d,y)=>d.start-y.start);let f=0;for(let d=1;d<h.length;d++){let y=h[f],v=h[d];v.start<=y.start+y.count+1?y.count=Math.max(y.count,v.start+v.count-y.start):(++f,h[f]=v)}h.length=f+1;for(let d=0,y=h.length;d<y;d++){let v=h[d];i.bufferSubData(l,v.start*u.BYTES_PER_ELEMENT,u,v.start,v.count)}c.clearUpdateRanges()}c.onUploadCallback()}function s(o){return o.isInterleavedBufferAttribute&&(o=o.data),t.get(o)}function r(o){o.isInterleavedBufferAttribute&&(o=o.data);let c=t.get(o);c&&(i.deleteBuffer(c.buffer),t.delete(o))}function a(o,c){if(o.isInterleavedBufferAttribute&&(o=o.data),o.isGLBufferAttribute){let u=t.get(o);(!u||u.version<o.version)&&t.set(o,{buffer:o.buffer,type:o.type,bytesPerElement:o.elementSize,version:o.version});return}let l=t.get(o);if(l===void 0)t.set(o,e(o,c));else if(l.version<o.version){if(l.size!==o.array.byteLength)throw new Error("THREE.WebGLAttributes: The size of the buffer attribute's array buffer does not match the original size. Resizing buffer attributes is not supported.");n(l.buffer,o,c),l.version=o.version}}return{get:s,remove:r,update:a}}var qu=`#ifdef USE_ALPHAHASH
	if ( diffuseColor.a < getAlphaHashThreshold( vPosition ) ) discard;
#endif`,Yu=`#ifdef USE_ALPHAHASH
	const float ALPHA_HASH_SCALE = 0.05;
	float hash2D( vec2 value ) {
		return fract( 1.0e4 * sin( 17.0 * value.x + 0.1 * value.y ) * ( 0.1 + abs( sin( 13.0 * value.y + value.x ) ) ) );
	}
	float hash3D( vec3 value ) {
		return hash2D( vec2( hash2D( value.xy ), value.z ) );
	}
	float getAlphaHashThreshold( vec3 position ) {
		float maxDeriv = max(
			length( dFdx( position.xyz ) ),
			length( dFdy( position.xyz ) )
		);
		float pixScale = 1.0 / ( ALPHA_HASH_SCALE * maxDeriv );
		vec2 pixScales = vec2(
			exp2( floor( log2( pixScale ) ) ),
			exp2( ceil( log2( pixScale ) ) )
		);
		vec2 alpha = vec2(
			hash3D( floor( pixScales.x * position.xyz ) ),
			hash3D( floor( pixScales.y * position.xyz ) )
		);
		float lerpFactor = fract( log2( pixScale ) );
		float x = ( 1.0 - lerpFactor ) * alpha.x + lerpFactor * alpha.y;
		float a = min( lerpFactor, 1.0 - lerpFactor );
		vec3 cases = vec3(
			x * x / ( 2.0 * a * ( 1.0 - a ) ),
			( x - 0.5 * a ) / ( 1.0 - a ),
			1.0 - ( ( 1.0 - x ) * ( 1.0 - x ) / ( 2.0 * a * ( 1.0 - a ) ) )
		);
		float threshold = ( x < ( 1.0 - a ) )
			? ( ( x < a ) ? cases.x : cases.y )
			: cases.z;
		return clamp( threshold , 1.0e-6, 1.0 );
	}
#endif`,Zu=`#ifdef USE_ALPHAMAP
	diffuseColor.a *= texture2D( alphaMap, vAlphaMapUv ).g;
#endif`,Ju=`#ifdef USE_ALPHAMAP
	uniform sampler2D alphaMap;
#endif`,$u=`#ifdef USE_ALPHATEST
	#ifdef ALPHA_TO_COVERAGE
	diffuseColor.a = smoothstep( alphaTest, alphaTest + fwidth( diffuseColor.a ), diffuseColor.a );
	if ( diffuseColor.a == 0.0 ) discard;
	#else
	if ( diffuseColor.a < alphaTest ) discard;
	#endif
#endif`,Ku=`#ifdef USE_ALPHATEST
	uniform float alphaTest;
#endif`,Qu=`#ifdef USE_AOMAP
	float ambientOcclusion = ( texture2D( aoMap, vAoMapUv ).r - 1.0 ) * aoMapIntensity + 1.0;
	reflectedLight.indirectDiffuse *= ambientOcclusion;
	#if defined( USE_CLEARCOAT ) 
		clearcoatSpecularIndirect *= ambientOcclusion;
	#endif
	#if defined( USE_SHEEN ) 
		sheenSpecularIndirect *= ambientOcclusion;
	#endif
	#if defined( USE_ENVMAP ) && defined( STANDARD )
		float dotNV = saturate( dot( geometryNormal, geometryViewDir ) );
		reflectedLight.indirectSpecular *= computeSpecularOcclusion( dotNV, ambientOcclusion, material.roughness );
	#endif
#endif`,ju=`#ifdef USE_AOMAP
	uniform sampler2D aoMap;
	uniform float aoMapIntensity;
#endif`,td=`#ifdef USE_BATCHING
	#if ! defined( GL_ANGLE_multi_draw )
	#define gl_DrawID _gl_DrawID
	uniform int _gl_DrawID;
	#endif
	uniform highp sampler2D batchingTexture;
	uniform highp usampler2D batchingIdTexture;
	mat4 getBatchingMatrix( const in float i ) {
		int size = textureSize( batchingTexture, 0 ).x;
		int j = int( i ) * 4;
		int x = j % size;
		int y = j / size;
		vec4 v1 = texelFetch( batchingTexture, ivec2( x, y ), 0 );
		vec4 v2 = texelFetch( batchingTexture, ivec2( x + 1, y ), 0 );
		vec4 v3 = texelFetch( batchingTexture, ivec2( x + 2, y ), 0 );
		vec4 v4 = texelFetch( batchingTexture, ivec2( x + 3, y ), 0 );
		return mat4( v1, v2, v3, v4 );
	}
	float getIndirectIndex( const in int i ) {
		int size = textureSize( batchingIdTexture, 0 ).x;
		int x = i % size;
		int y = i / size;
		return float( texelFetch( batchingIdTexture, ivec2( x, y ), 0 ).r );
	}
#endif
#ifdef USE_BATCHING_COLOR
	uniform sampler2D batchingColorTexture;
	vec3 getBatchingColor( const in float i ) {
		int size = textureSize( batchingColorTexture, 0 ).x;
		int j = int( i );
		int x = j % size;
		int y = j / size;
		return texelFetch( batchingColorTexture, ivec2( x, y ), 0 ).rgb;
	}
#endif`,ed=`#ifdef USE_BATCHING
	mat4 batchingMatrix = getBatchingMatrix( getIndirectIndex( gl_DrawID ) );
#endif`,nd=`vec3 transformed = vec3( position );
#ifdef USE_ALPHAHASH
	vPosition = vec3( position );
#endif`,id=`vec3 objectNormal = vec3( normal );
#ifdef USE_TANGENT
	vec3 objectTangent = vec3( tangent.xyz );
#endif`,sd=`float G_BlinnPhong_Implicit( ) {
	return 0.25;
}
float D_BlinnPhong( const in float shininess, const in float dotNH ) {
	return RECIPROCAL_PI * ( shininess * 0.5 + 1.0 ) * pow( dotNH, shininess );
}
vec3 BRDF_BlinnPhong( const in vec3 lightDir, const in vec3 viewDir, const in vec3 normal, const in vec3 specularColor, const in float shininess ) {
	vec3 halfDir = normalize( lightDir + viewDir );
	float dotNH = saturate( dot( normal, halfDir ) );
	float dotVH = saturate( dot( viewDir, halfDir ) );
	vec3 F = F_Schlick( specularColor, 1.0, dotVH );
	float G = G_BlinnPhong_Implicit( );
	float D = D_BlinnPhong( shininess, dotNH );
	return F * ( G * D );
} // validated`,rd=`#ifdef USE_IRIDESCENCE
	const mat3 XYZ_TO_REC709 = mat3(
		 3.2404542, -0.9692660,  0.0556434,
		-1.5371385,  1.8760108, -0.2040259,
		-0.4985314,  0.0415560,  1.0572252
	);
	vec3 Fresnel0ToIor( vec3 fresnel0 ) {
		vec3 sqrtF0 = sqrt( fresnel0 );
		return ( vec3( 1.0 ) + sqrtF0 ) / ( vec3( 1.0 ) - sqrtF0 );
	}
	vec3 IorToFresnel0( vec3 transmittedIor, float incidentIor ) {
		return pow2( ( transmittedIor - vec3( incidentIor ) ) / ( transmittedIor + vec3( incidentIor ) ) );
	}
	float IorToFresnel0( float transmittedIor, float incidentIor ) {
		return pow2( ( transmittedIor - incidentIor ) / ( transmittedIor + incidentIor ));
	}
	vec3 evalSensitivity( float OPD, vec3 shift ) {
		float phase = 2.0 * PI * OPD * 1.0e-9;
		vec3 val = vec3( 5.4856e-13, 4.4201e-13, 5.2481e-13 );
		vec3 pos = vec3( 1.6810e+06, 1.7953e+06, 2.2084e+06 );
		vec3 var = vec3( 4.3278e+09, 9.3046e+09, 6.6121e+09 );
		vec3 xyz = val * sqrt( 2.0 * PI * var ) * cos( pos * phase + shift ) * exp( - pow2( phase ) * var );
		xyz.x += 9.7470e-14 * sqrt( 2.0 * PI * 4.5282e+09 ) * cos( 2.2399e+06 * phase + shift[ 0 ] ) * exp( - 4.5282e+09 * pow2( phase ) );
		xyz /= 1.0685e-7;
		vec3 rgb = XYZ_TO_REC709 * xyz;
		return rgb;
	}
	vec3 evalIridescence( float outsideIOR, float eta2, float cosTheta1, float thinFilmThickness, vec3 baseF0 ) {
		vec3 I;
		float iridescenceIOR = mix( outsideIOR, eta2, smoothstep( 0.0, 0.03, thinFilmThickness ) );
		float sinTheta2Sq = pow2( outsideIOR / iridescenceIOR ) * ( 1.0 - pow2( cosTheta1 ) );
		float cosTheta2Sq = 1.0 - sinTheta2Sq;
		if ( cosTheta2Sq < 0.0 ) {
			return vec3( 1.0 );
		}
		float cosTheta2 = sqrt( cosTheta2Sq );
		float R0 = IorToFresnel0( iridescenceIOR, outsideIOR );
		float R12 = F_Schlick( R0, 1.0, cosTheta1 );
		float T121 = 1.0 - R12;
		float phi12 = 0.0;
		if ( iridescenceIOR < outsideIOR ) phi12 = PI;
		float phi21 = PI - phi12;
		vec3 baseIOR = Fresnel0ToIor( clamp( baseF0, 0.0, 0.9999 ) );		vec3 R1 = IorToFresnel0( baseIOR, iridescenceIOR );
		vec3 R23 = F_Schlick( R1, 1.0, cosTheta2 );
		vec3 phi23 = vec3( 0.0 );
		if ( baseIOR[ 0 ] < iridescenceIOR ) phi23[ 0 ] = PI;
		if ( baseIOR[ 1 ] < iridescenceIOR ) phi23[ 1 ] = PI;
		if ( baseIOR[ 2 ] < iridescenceIOR ) phi23[ 2 ] = PI;
		float OPD = 2.0 * iridescenceIOR * thinFilmThickness * cosTheta2;
		vec3 phi = vec3( phi21 ) + phi23;
		vec3 R123 = clamp( R12 * R23, 1e-5, 0.9999 );
		vec3 r123 = sqrt( R123 );
		vec3 Rs = pow2( T121 ) * R23 / ( vec3( 1.0 ) - R123 );
		vec3 C0 = R12 + Rs;
		I = C0;
		vec3 Cm = Rs - T121;
		for ( int m = 1; m <= 2; ++ m ) {
			Cm *= r123;
			vec3 Sm = 2.0 * evalSensitivity( float( m ) * OPD, float( m ) * phi );
			I += Cm * Sm;
		}
		return max( I, vec3( 0.0 ) );
	}
#endif`,ad=`#ifdef USE_BUMPMAP
	uniform sampler2D bumpMap;
	uniform float bumpScale;
	vec2 dHdxy_fwd() {
		vec2 dSTdx = dFdx( vBumpMapUv );
		vec2 dSTdy = dFdy( vBumpMapUv );
		float Hll = bumpScale * texture2D( bumpMap, vBumpMapUv ).x;
		float dBx = bumpScale * texture2D( bumpMap, vBumpMapUv + dSTdx ).x - Hll;
		float dBy = bumpScale * texture2D( bumpMap, vBumpMapUv + dSTdy ).x - Hll;
		return vec2( dBx, dBy );
	}
	vec3 perturbNormalArb( vec3 surf_pos, vec3 surf_norm, vec2 dHdxy, float faceDirection ) {
		vec3 vSigmaX = normalize( dFdx( surf_pos.xyz ) );
		vec3 vSigmaY = normalize( dFdy( surf_pos.xyz ) );
		vec3 vN = surf_norm;
		vec3 R1 = cross( vSigmaY, vN );
		vec3 R2 = cross( vN, vSigmaX );
		float fDet = dot( vSigmaX, R1 ) * faceDirection;
		vec3 vGrad = sign( fDet ) * ( dHdxy.x * R1 + dHdxy.y * R2 );
		return normalize( abs( fDet ) * surf_norm - vGrad );
	}
#endif`,od=`#if NUM_CLIPPING_PLANES > 0
	vec4 plane;
	#ifdef ALPHA_TO_COVERAGE
		float distanceToPlane, distanceGradient;
		float clipOpacity = 1.0;
		#pragma unroll_loop_start
		for ( int i = 0; i < UNION_CLIPPING_PLANES; i ++ ) {
			plane = clippingPlanes[ i ];
			distanceToPlane = - dot( vClipPosition, plane.xyz ) + plane.w;
			distanceGradient = fwidth( distanceToPlane ) / 2.0;
			clipOpacity *= smoothstep( - distanceGradient, distanceGradient, distanceToPlane );
			if ( clipOpacity == 0.0 ) discard;
		}
		#pragma unroll_loop_end
		#if UNION_CLIPPING_PLANES < NUM_CLIPPING_PLANES
			float unionClipOpacity = 1.0;
			#pragma unroll_loop_start
			for ( int i = UNION_CLIPPING_PLANES; i < NUM_CLIPPING_PLANES; i ++ ) {
				plane = clippingPlanes[ i ];
				distanceToPlane = - dot( vClipPosition, plane.xyz ) + plane.w;
				distanceGradient = fwidth( distanceToPlane ) / 2.0;
				unionClipOpacity *= 1.0 - smoothstep( - distanceGradient, distanceGradient, distanceToPlane );
			}
			#pragma unroll_loop_end
			clipOpacity *= 1.0 - unionClipOpacity;
		#endif
		diffuseColor.a *= clipOpacity;
		if ( diffuseColor.a == 0.0 ) discard;
	#else
		#pragma unroll_loop_start
		for ( int i = 0; i < UNION_CLIPPING_PLANES; i ++ ) {
			plane = clippingPlanes[ i ];
			if ( dot( vClipPosition, plane.xyz ) > plane.w ) discard;
		}
		#pragma unroll_loop_end
		#if UNION_CLIPPING_PLANES < NUM_CLIPPING_PLANES
			bool clipped = true;
			#pragma unroll_loop_start
			for ( int i = UNION_CLIPPING_PLANES; i < NUM_CLIPPING_PLANES; i ++ ) {
				plane = clippingPlanes[ i ];
				clipped = ( dot( vClipPosition, plane.xyz ) > plane.w ) && clipped;
			}
			#pragma unroll_loop_end
			if ( clipped ) discard;
		#endif
	#endif
#endif`,ld=`#if NUM_CLIPPING_PLANES > 0
	varying vec3 vClipPosition;
	uniform vec4 clippingPlanes[ NUM_CLIPPING_PLANES ];
#endif`,cd=`#if NUM_CLIPPING_PLANES > 0
	varying vec3 vClipPosition;
#endif`,hd=`#if NUM_CLIPPING_PLANES > 0
	vClipPosition = - mvPosition.xyz;
#endif`,ud=`#if defined( USE_COLOR_ALPHA )
	diffuseColor *= vColor;
#elif defined( USE_COLOR )
	diffuseColor.rgb *= vColor;
#endif`,dd=`#if defined( USE_COLOR_ALPHA )
	varying vec4 vColor;
#elif defined( USE_COLOR )
	varying vec3 vColor;
#endif`,fd=`#if defined( USE_COLOR_ALPHA )
	varying vec4 vColor;
#elif defined( USE_COLOR ) || defined( USE_INSTANCING_COLOR ) || defined( USE_BATCHING_COLOR )
	varying vec3 vColor;
#endif`,pd=`#if defined( USE_COLOR_ALPHA )
	vColor = vec4( 1.0 );
#elif defined( USE_COLOR ) || defined( USE_INSTANCING_COLOR ) || defined( USE_BATCHING_COLOR )
	vColor = vec3( 1.0 );
#endif
#ifdef USE_COLOR
	vColor *= color;
#endif
#ifdef USE_INSTANCING_COLOR
	vColor.xyz *= instanceColor.xyz;
#endif
#ifdef USE_BATCHING_COLOR
	vec3 batchingColor = getBatchingColor( getIndirectIndex( gl_DrawID ) );
	vColor.xyz *= batchingColor.xyz;
#endif`,md=`#define PI 3.141592653589793
#define PI2 6.283185307179586
#define PI_HALF 1.5707963267948966
#define RECIPROCAL_PI 0.3183098861837907
#define RECIPROCAL_PI2 0.15915494309189535
#define EPSILON 1e-6
#ifndef saturate
#define saturate( a ) clamp( a, 0.0, 1.0 )
#endif
#define whiteComplement( a ) ( 1.0 - saturate( a ) )
float pow2( const in float x ) { return x*x; }
vec3 pow2( const in vec3 x ) { return x*x; }
float pow3( const in float x ) { return x*x*x; }
float pow4( const in float x ) { float x2 = x*x; return x2*x2; }
float max3( const in vec3 v ) { return max( max( v.x, v.y ), v.z ); }
float average( const in vec3 v ) { return dot( v, vec3( 0.3333333 ) ); }
highp float rand( const in vec2 uv ) {
	const highp float a = 12.9898, b = 78.233, c = 43758.5453;
	highp float dt = dot( uv.xy, vec2( a,b ) ), sn = mod( dt, PI );
	return fract( sin( sn ) * c );
}
#ifdef HIGH_PRECISION
	float precisionSafeLength( vec3 v ) { return length( v ); }
#else
	float precisionSafeLength( vec3 v ) {
		float maxComponent = max3( abs( v ) );
		return length( v / maxComponent ) * maxComponent;
	}
#endif
struct IncidentLight {
	vec3 color;
	vec3 direction;
	bool visible;
};
struct ReflectedLight {
	vec3 directDiffuse;
	vec3 directSpecular;
	vec3 indirectDiffuse;
	vec3 indirectSpecular;
};
#ifdef USE_ALPHAHASH
	varying vec3 vPosition;
#endif
vec3 transformDirection( in vec3 dir, in mat4 matrix ) {
	return normalize( ( matrix * vec4( dir, 0.0 ) ).xyz );
}
vec3 inverseTransformDirection( in vec3 dir, in mat4 matrix ) {
	return normalize( ( vec4( dir, 0.0 ) * matrix ).xyz );
}
mat3 transposeMat3( const in mat3 m ) {
	mat3 tmp;
	tmp[ 0 ] = vec3( m[ 0 ].x, m[ 1 ].x, m[ 2 ].x );
	tmp[ 1 ] = vec3( m[ 0 ].y, m[ 1 ].y, m[ 2 ].y );
	tmp[ 2 ] = vec3( m[ 0 ].z, m[ 1 ].z, m[ 2 ].z );
	return tmp;
}
bool isPerspectiveMatrix( mat4 m ) {
	return m[ 2 ][ 3 ] == - 1.0;
}
vec2 equirectUv( in vec3 dir ) {
	float u = atan( dir.z, dir.x ) * RECIPROCAL_PI2 + 0.5;
	float v = asin( clamp( dir.y, - 1.0, 1.0 ) ) * RECIPROCAL_PI + 0.5;
	return vec2( u, v );
}
vec3 BRDF_Lambert( const in vec3 diffuseColor ) {
	return RECIPROCAL_PI * diffuseColor;
}
vec3 F_Schlick( const in vec3 f0, const in float f90, const in float dotVH ) {
	float fresnel = exp2( ( - 5.55473 * dotVH - 6.98316 ) * dotVH );
	return f0 * ( 1.0 - fresnel ) + ( f90 * fresnel );
}
float F_Schlick( const in float f0, const in float f90, const in float dotVH ) {
	float fresnel = exp2( ( - 5.55473 * dotVH - 6.98316 ) * dotVH );
	return f0 * ( 1.0 - fresnel ) + ( f90 * fresnel );
} // validated`,gd=`#ifdef ENVMAP_TYPE_CUBE_UV
	#define cubeUV_minMipLevel 4.0
	#define cubeUV_minTileSize 16.0
	float getFace( vec3 direction ) {
		vec3 absDirection = abs( direction );
		float face = - 1.0;
		if ( absDirection.x > absDirection.z ) {
			if ( absDirection.x > absDirection.y )
				face = direction.x > 0.0 ? 0.0 : 3.0;
			else
				face = direction.y > 0.0 ? 1.0 : 4.0;
		} else {
			if ( absDirection.z > absDirection.y )
				face = direction.z > 0.0 ? 2.0 : 5.0;
			else
				face = direction.y > 0.0 ? 1.0 : 4.0;
		}
		return face;
	}
	vec2 getUV( vec3 direction, float face ) {
		vec2 uv;
		if ( face == 0.0 ) {
			uv = vec2( direction.z, direction.y ) / abs( direction.x );
		} else if ( face == 1.0 ) {
			uv = vec2( - direction.x, - direction.z ) / abs( direction.y );
		} else if ( face == 2.0 ) {
			uv = vec2( - direction.x, direction.y ) / abs( direction.z );
		} else if ( face == 3.0 ) {
			uv = vec2( - direction.z, direction.y ) / abs( direction.x );
		} else if ( face == 4.0 ) {
			uv = vec2( - direction.x, direction.z ) / abs( direction.y );
		} else {
			uv = vec2( direction.x, direction.y ) / abs( direction.z );
		}
		return 0.5 * ( uv + 1.0 );
	}
	vec3 bilinearCubeUV( sampler2D envMap, vec3 direction, float mipInt ) {
		float face = getFace( direction );
		float filterInt = max( cubeUV_minMipLevel - mipInt, 0.0 );
		mipInt = max( mipInt, cubeUV_minMipLevel );
		float faceSize = exp2( mipInt );
		highp vec2 uv = getUV( direction, face ) * ( faceSize - 2.0 ) + 1.0;
		if ( face > 2.0 ) {
			uv.y += faceSize;
			face -= 3.0;
		}
		uv.x += face * faceSize;
		uv.x += filterInt * 3.0 * cubeUV_minTileSize;
		uv.y += 4.0 * ( exp2( CUBEUV_MAX_MIP ) - faceSize );
		uv.x *= CUBEUV_TEXEL_WIDTH;
		uv.y *= CUBEUV_TEXEL_HEIGHT;
		#ifdef texture2DGradEXT
			return texture2DGradEXT( envMap, uv, vec2( 0.0 ), vec2( 0.0 ) ).rgb;
		#else
			return texture2D( envMap, uv ).rgb;
		#endif
	}
	#define cubeUV_r0 1.0
	#define cubeUV_m0 - 2.0
	#define cubeUV_r1 0.8
	#define cubeUV_m1 - 1.0
	#define cubeUV_r4 0.4
	#define cubeUV_m4 2.0
	#define cubeUV_r5 0.305
	#define cubeUV_m5 3.0
	#define cubeUV_r6 0.21
	#define cubeUV_m6 4.0
	float roughnessToMip( float roughness ) {
		float mip = 0.0;
		if ( roughness >= cubeUV_r1 ) {
			mip = ( cubeUV_r0 - roughness ) * ( cubeUV_m1 - cubeUV_m0 ) / ( cubeUV_r0 - cubeUV_r1 ) + cubeUV_m0;
		} else if ( roughness >= cubeUV_r4 ) {
			mip = ( cubeUV_r1 - roughness ) * ( cubeUV_m4 - cubeUV_m1 ) / ( cubeUV_r1 - cubeUV_r4 ) + cubeUV_m1;
		} else if ( roughness >= cubeUV_r5 ) {
			mip = ( cubeUV_r4 - roughness ) * ( cubeUV_m5 - cubeUV_m4 ) / ( cubeUV_r4 - cubeUV_r5 ) + cubeUV_m4;
		} else if ( roughness >= cubeUV_r6 ) {
			mip = ( cubeUV_r5 - roughness ) * ( cubeUV_m6 - cubeUV_m5 ) / ( cubeUV_r5 - cubeUV_r6 ) + cubeUV_m5;
		} else {
			mip = - 2.0 * log2( 1.16 * roughness );		}
		return mip;
	}
	vec4 textureCubeUV( sampler2D envMap, vec3 sampleDir, float roughness ) {
		float mip = clamp( roughnessToMip( roughness ), cubeUV_m0, CUBEUV_MAX_MIP );
		float mipF = fract( mip );
		float mipInt = floor( mip );
		vec3 color0 = bilinearCubeUV( envMap, sampleDir, mipInt );
		if ( mipF == 0.0 ) {
			return vec4( color0, 1.0 );
		} else {
			vec3 color1 = bilinearCubeUV( envMap, sampleDir, mipInt + 1.0 );
			return vec4( mix( color0, color1, mipF ), 1.0 );
		}
	}
#endif`,_d=`vec3 transformedNormal = objectNormal;
#ifdef USE_TANGENT
	vec3 transformedTangent = objectTangent;
#endif
#ifdef USE_BATCHING
	mat3 bm = mat3( batchingMatrix );
	transformedNormal /= vec3( dot( bm[ 0 ], bm[ 0 ] ), dot( bm[ 1 ], bm[ 1 ] ), dot( bm[ 2 ], bm[ 2 ] ) );
	transformedNormal = bm * transformedNormal;
	#ifdef USE_TANGENT
		transformedTangent = bm * transformedTangent;
	#endif
#endif
#ifdef USE_INSTANCING
	mat3 im = mat3( instanceMatrix );
	transformedNormal /= vec3( dot( im[ 0 ], im[ 0 ] ), dot( im[ 1 ], im[ 1 ] ), dot( im[ 2 ], im[ 2 ] ) );
	transformedNormal = im * transformedNormal;
	#ifdef USE_TANGENT
		transformedTangent = im * transformedTangent;
	#endif
#endif
transformedNormal = normalMatrix * transformedNormal;
#ifdef FLIP_SIDED
	transformedNormal = - transformedNormal;
#endif
#ifdef USE_TANGENT
	transformedTangent = ( modelViewMatrix * vec4( transformedTangent, 0.0 ) ).xyz;
	#ifdef FLIP_SIDED
		transformedTangent = - transformedTangent;
	#endif
#endif`,xd=`#ifdef USE_DISPLACEMENTMAP
	uniform sampler2D displacementMap;
	uniform float displacementScale;
	uniform float displacementBias;
#endif`,yd=`#ifdef USE_DISPLACEMENTMAP
	transformed += normalize( objectNormal ) * ( texture2D( displacementMap, vDisplacementMapUv ).x * displacementScale + displacementBias );
#endif`,vd=`#ifdef USE_EMISSIVEMAP
	vec4 emissiveColor = texture2D( emissiveMap, vEmissiveMapUv );
	#ifdef DECODE_VIDEO_TEXTURE_EMISSIVE
		emissiveColor = sRGBTransferEOTF( emissiveColor );
	#endif
	totalEmissiveRadiance *= emissiveColor.rgb;
#endif`,Md=`#ifdef USE_EMISSIVEMAP
	uniform sampler2D emissiveMap;
#endif`,Sd="gl_FragColor = linearToOutputTexel( gl_FragColor );",bd=`vec4 LinearTransferOETF( in vec4 value ) {
	return value;
}
vec4 sRGBTransferEOTF( in vec4 value ) {
	return vec4( mix( pow( value.rgb * 0.9478672986 + vec3( 0.0521327014 ), vec3( 2.4 ) ), value.rgb * 0.0773993808, vec3( lessThanEqual( value.rgb, vec3( 0.04045 ) ) ) ), value.a );
}
vec4 sRGBTransferOETF( in vec4 value ) {
	return vec4( mix( pow( value.rgb, vec3( 0.41666 ) ) * 1.055 - vec3( 0.055 ), value.rgb * 12.92, vec3( lessThanEqual( value.rgb, vec3( 0.0031308 ) ) ) ), value.a );
}`,Td=`#ifdef USE_ENVMAP
	#ifdef ENV_WORLDPOS
		vec3 cameraToFrag;
		if ( isOrthographic ) {
			cameraToFrag = normalize( vec3( - viewMatrix[ 0 ][ 2 ], - viewMatrix[ 1 ][ 2 ], - viewMatrix[ 2 ][ 2 ] ) );
		} else {
			cameraToFrag = normalize( vWorldPosition - cameraPosition );
		}
		vec3 worldNormal = inverseTransformDirection( normal, viewMatrix );
		#ifdef ENVMAP_MODE_REFLECTION
			vec3 reflectVec = reflect( cameraToFrag, worldNormal );
		#else
			vec3 reflectVec = refract( cameraToFrag, worldNormal, refractionRatio );
		#endif
	#else
		vec3 reflectVec = vReflect;
	#endif
	#ifdef ENVMAP_TYPE_CUBE
		vec4 envColor = textureCube( envMap, envMapRotation * vec3( flipEnvMap * reflectVec.x, reflectVec.yz ) );
	#else
		vec4 envColor = vec4( 0.0 );
	#endif
	#ifdef ENVMAP_BLENDING_MULTIPLY
		outgoingLight = mix( outgoingLight, outgoingLight * envColor.xyz, specularStrength * reflectivity );
	#elif defined( ENVMAP_BLENDING_MIX )
		outgoingLight = mix( outgoingLight, envColor.xyz, specularStrength * reflectivity );
	#elif defined( ENVMAP_BLENDING_ADD )
		outgoingLight += envColor.xyz * specularStrength * reflectivity;
	#endif
#endif`,Ed=`#ifdef USE_ENVMAP
	uniform float envMapIntensity;
	uniform float flipEnvMap;
	uniform mat3 envMapRotation;
	#ifdef ENVMAP_TYPE_CUBE
		uniform samplerCube envMap;
	#else
		uniform sampler2D envMap;
	#endif
	
#endif`,wd=`#ifdef USE_ENVMAP
	uniform float reflectivity;
	#if defined( USE_BUMPMAP ) || defined( USE_NORMALMAP ) || defined( PHONG ) || defined( LAMBERT )
		#define ENV_WORLDPOS
	#endif
	#ifdef ENV_WORLDPOS
		varying vec3 vWorldPosition;
		uniform float refractionRatio;
	#else
		varying vec3 vReflect;
	#endif
#endif`,Ad=`#ifdef USE_ENVMAP
	#if defined( USE_BUMPMAP ) || defined( USE_NORMALMAP ) || defined( PHONG ) || defined( LAMBERT )
		#define ENV_WORLDPOS
	#endif
	#ifdef ENV_WORLDPOS
		
		varying vec3 vWorldPosition;
	#else
		varying vec3 vReflect;
		uniform float refractionRatio;
	#endif
#endif`,Cd=`#ifdef USE_ENVMAP
	#ifdef ENV_WORLDPOS
		vWorldPosition = worldPosition.xyz;
	#else
		vec3 cameraToVertex;
		if ( isOrthographic ) {
			cameraToVertex = normalize( vec3( - viewMatrix[ 0 ][ 2 ], - viewMatrix[ 1 ][ 2 ], - viewMatrix[ 2 ][ 2 ] ) );
		} else {
			cameraToVertex = normalize( worldPosition.xyz - cameraPosition );
		}
		vec3 worldNormal = inverseTransformDirection( transformedNormal, viewMatrix );
		#ifdef ENVMAP_MODE_REFLECTION
			vReflect = reflect( cameraToVertex, worldNormal );
		#else
			vReflect = refract( cameraToVertex, worldNormal, refractionRatio );
		#endif
	#endif
#endif`,Rd=`#ifdef USE_FOG
	vFogDepth = - mvPosition.z;
#endif`,Id=`#ifdef USE_FOG
	varying float vFogDepth;
#endif`,Pd=`#ifdef USE_FOG
	#ifdef FOG_EXP2
		float fogFactor = 1.0 - exp( - fogDensity * fogDensity * vFogDepth * vFogDepth );
	#else
		float fogFactor = smoothstep( fogNear, fogFar, vFogDepth );
	#endif
	gl_FragColor.rgb = mix( gl_FragColor.rgb, fogColor, fogFactor );
#endif`,Ld=`#ifdef USE_FOG
	uniform vec3 fogColor;
	varying float vFogDepth;
	#ifdef FOG_EXP2
		uniform float fogDensity;
	#else
		uniform float fogNear;
		uniform float fogFar;
	#endif
#endif`,Dd=`#ifdef USE_GRADIENTMAP
	uniform sampler2D gradientMap;
#endif
vec3 getGradientIrradiance( vec3 normal, vec3 lightDirection ) {
	float dotNL = dot( normal, lightDirection );
	vec2 coord = vec2( dotNL * 0.5 + 0.5, 0.0 );
	#ifdef USE_GRADIENTMAP
		return vec3( texture2D( gradientMap, coord ).r );
	#else
		vec2 fw = fwidth( coord ) * 0.5;
		return mix( vec3( 0.7 ), vec3( 1.0 ), smoothstep( 0.7 - fw.x, 0.7 + fw.x, coord.x ) );
	#endif
}`,Ud=`#ifdef USE_LIGHTMAP
	uniform sampler2D lightMap;
	uniform float lightMapIntensity;
#endif`,Nd=`LambertMaterial material;
material.diffuseColor = diffuseColor.rgb;
material.specularStrength = specularStrength;`,Fd=`varying vec3 vViewPosition;
struct LambertMaterial {
	vec3 diffuseColor;
	float specularStrength;
};
void RE_Direct_Lambert( const in IncidentLight directLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in LambertMaterial material, inout ReflectedLight reflectedLight ) {
	float dotNL = saturate( dot( geometryNormal, directLight.direction ) );
	vec3 irradiance = dotNL * directLight.color;
	reflectedLight.directDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
void RE_IndirectDiffuse_Lambert( const in vec3 irradiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in LambertMaterial material, inout ReflectedLight reflectedLight ) {
	reflectedLight.indirectDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
#define RE_Direct				RE_Direct_Lambert
#define RE_IndirectDiffuse		RE_IndirectDiffuse_Lambert`,Od=`uniform bool receiveShadow;
uniform vec3 ambientLightColor;
#if defined( USE_LIGHT_PROBES )
	uniform vec3 lightProbe[ 9 ];
#endif
vec3 shGetIrradianceAt( in vec3 normal, in vec3 shCoefficients[ 9 ] ) {
	float x = normal.x, y = normal.y, z = normal.z;
	vec3 result = shCoefficients[ 0 ] * 0.886227;
	result += shCoefficients[ 1 ] * 2.0 * 0.511664 * y;
	result += shCoefficients[ 2 ] * 2.0 * 0.511664 * z;
	result += shCoefficients[ 3 ] * 2.0 * 0.511664 * x;
	result += shCoefficients[ 4 ] * 2.0 * 0.429043 * x * y;
	result += shCoefficients[ 5 ] * 2.0 * 0.429043 * y * z;
	result += shCoefficients[ 6 ] * ( 0.743125 * z * z - 0.247708 );
	result += shCoefficients[ 7 ] * 2.0 * 0.429043 * x * z;
	result += shCoefficients[ 8 ] * 0.429043 * ( x * x - y * y );
	return result;
}
vec3 getLightProbeIrradiance( const in vec3 lightProbe[ 9 ], const in vec3 normal ) {
	vec3 worldNormal = inverseTransformDirection( normal, viewMatrix );
	vec3 irradiance = shGetIrradianceAt( worldNormal, lightProbe );
	return irradiance;
}
vec3 getAmbientLightIrradiance( const in vec3 ambientLightColor ) {
	vec3 irradiance = ambientLightColor;
	return irradiance;
}
float getDistanceAttenuation( const in float lightDistance, const in float cutoffDistance, const in float decayExponent ) {
	float distanceFalloff = 1.0 / max( pow( lightDistance, decayExponent ), 0.01 );
	if ( cutoffDistance > 0.0 ) {
		distanceFalloff *= pow2( saturate( 1.0 - pow4( lightDistance / cutoffDistance ) ) );
	}
	return distanceFalloff;
}
float getSpotAttenuation( const in float coneCosine, const in float penumbraCosine, const in float angleCosine ) {
	return smoothstep( coneCosine, penumbraCosine, angleCosine );
}
#if NUM_DIR_LIGHTS > 0
	struct DirectionalLight {
		vec3 direction;
		vec3 color;
	};
	uniform DirectionalLight directionalLights[ NUM_DIR_LIGHTS ];
	void getDirectionalLightInfo( const in DirectionalLight directionalLight, out IncidentLight light ) {
		light.color = directionalLight.color;
		light.direction = directionalLight.direction;
		light.visible = true;
	}
#endif
#if NUM_POINT_LIGHTS > 0
	struct PointLight {
		vec3 position;
		vec3 color;
		float distance;
		float decay;
	};
	uniform PointLight pointLights[ NUM_POINT_LIGHTS ];
	void getPointLightInfo( const in PointLight pointLight, const in vec3 geometryPosition, out IncidentLight light ) {
		vec3 lVector = pointLight.position - geometryPosition;
		light.direction = normalize( lVector );
		float lightDistance = length( lVector );
		light.color = pointLight.color;
		light.color *= getDistanceAttenuation( lightDistance, pointLight.distance, pointLight.decay );
		light.visible = ( light.color != vec3( 0.0 ) );
	}
#endif
#if NUM_SPOT_LIGHTS > 0
	struct SpotLight {
		vec3 position;
		vec3 direction;
		vec3 color;
		float distance;
		float decay;
		float coneCos;
		float penumbraCos;
	};
	uniform SpotLight spotLights[ NUM_SPOT_LIGHTS ];
	void getSpotLightInfo( const in SpotLight spotLight, const in vec3 geometryPosition, out IncidentLight light ) {
		vec3 lVector = spotLight.position - geometryPosition;
		light.direction = normalize( lVector );
		float angleCos = dot( light.direction, spotLight.direction );
		float spotAttenuation = getSpotAttenuation( spotLight.coneCos, spotLight.penumbraCos, angleCos );
		if ( spotAttenuation > 0.0 ) {
			float lightDistance = length( lVector );
			light.color = spotLight.color * spotAttenuation;
			light.color *= getDistanceAttenuation( lightDistance, spotLight.distance, spotLight.decay );
			light.visible = ( light.color != vec3( 0.0 ) );
		} else {
			light.color = vec3( 0.0 );
			light.visible = false;
		}
	}
#endif
#if NUM_RECT_AREA_LIGHTS > 0
	struct RectAreaLight {
		vec3 color;
		vec3 position;
		vec3 halfWidth;
		vec3 halfHeight;
	};
	uniform sampler2D ltc_1;	uniform sampler2D ltc_2;
	uniform RectAreaLight rectAreaLights[ NUM_RECT_AREA_LIGHTS ];
#endif
#if NUM_HEMI_LIGHTS > 0
	struct HemisphereLight {
		vec3 direction;
		vec3 skyColor;
		vec3 groundColor;
	};
	uniform HemisphereLight hemisphereLights[ NUM_HEMI_LIGHTS ];
	vec3 getHemisphereLightIrradiance( const in HemisphereLight hemiLight, const in vec3 normal ) {
		float dotNL = dot( normal, hemiLight.direction );
		float hemiDiffuseWeight = 0.5 * dotNL + 0.5;
		vec3 irradiance = mix( hemiLight.groundColor, hemiLight.skyColor, hemiDiffuseWeight );
		return irradiance;
	}
#endif`,Bd=`#ifdef USE_ENVMAP
	vec3 getIBLIrradiance( const in vec3 normal ) {
		#ifdef ENVMAP_TYPE_CUBE_UV
			vec3 worldNormal = inverseTransformDirection( normal, viewMatrix );
			vec4 envMapColor = textureCubeUV( envMap, envMapRotation * worldNormal, 1.0 );
			return PI * envMapColor.rgb * envMapIntensity;
		#else
			return vec3( 0.0 );
		#endif
	}
	vec3 getIBLRadiance( const in vec3 viewDir, const in vec3 normal, const in float roughness ) {
		#ifdef ENVMAP_TYPE_CUBE_UV
			vec3 reflectVec = reflect( - viewDir, normal );
			reflectVec = normalize( mix( reflectVec, normal, roughness * roughness) );
			reflectVec = inverseTransformDirection( reflectVec, viewMatrix );
			vec4 envMapColor = textureCubeUV( envMap, envMapRotation * reflectVec, roughness );
			return envMapColor.rgb * envMapIntensity;
		#else
			return vec3( 0.0 );
		#endif
	}
	#ifdef USE_ANISOTROPY
		vec3 getIBLAnisotropyRadiance( const in vec3 viewDir, const in vec3 normal, const in float roughness, const in vec3 bitangent, const in float anisotropy ) {
			#ifdef ENVMAP_TYPE_CUBE_UV
				vec3 bentNormal = cross( bitangent, viewDir );
				bentNormal = normalize( cross( bentNormal, bitangent ) );
				bentNormal = normalize( mix( bentNormal, normal, pow2( pow2( 1.0 - anisotropy * ( 1.0 - roughness ) ) ) ) );
				return getIBLRadiance( viewDir, bentNormal, roughness );
			#else
				return vec3( 0.0 );
			#endif
		}
	#endif
#endif`,zd=`ToonMaterial material;
material.diffuseColor = diffuseColor.rgb;`,kd=`varying vec3 vViewPosition;
struct ToonMaterial {
	vec3 diffuseColor;
};
void RE_Direct_Toon( const in IncidentLight directLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in ToonMaterial material, inout ReflectedLight reflectedLight ) {
	vec3 irradiance = getGradientIrradiance( geometryNormal, directLight.direction ) * directLight.color;
	reflectedLight.directDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
void RE_IndirectDiffuse_Toon( const in vec3 irradiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in ToonMaterial material, inout ReflectedLight reflectedLight ) {
	reflectedLight.indirectDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
#define RE_Direct				RE_Direct_Toon
#define RE_IndirectDiffuse		RE_IndirectDiffuse_Toon`,Vd=`BlinnPhongMaterial material;
material.diffuseColor = diffuseColor.rgb;
material.specularColor = specular;
material.specularShininess = shininess;
material.specularStrength = specularStrength;`,Hd=`varying vec3 vViewPosition;
struct BlinnPhongMaterial {
	vec3 diffuseColor;
	vec3 specularColor;
	float specularShininess;
	float specularStrength;
};
void RE_Direct_BlinnPhong( const in IncidentLight directLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in BlinnPhongMaterial material, inout ReflectedLight reflectedLight ) {
	float dotNL = saturate( dot( geometryNormal, directLight.direction ) );
	vec3 irradiance = dotNL * directLight.color;
	reflectedLight.directDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
	reflectedLight.directSpecular += irradiance * BRDF_BlinnPhong( directLight.direction, geometryViewDir, geometryNormal, material.specularColor, material.specularShininess ) * material.specularStrength;
}
void RE_IndirectDiffuse_BlinnPhong( const in vec3 irradiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in BlinnPhongMaterial material, inout ReflectedLight reflectedLight ) {
	reflectedLight.indirectDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
#define RE_Direct				RE_Direct_BlinnPhong
#define RE_IndirectDiffuse		RE_IndirectDiffuse_BlinnPhong`,Gd=`PhysicalMaterial material;
material.diffuseColor = diffuseColor.rgb * ( 1.0 - metalnessFactor );
vec3 dxy = max( abs( dFdx( nonPerturbedNormal ) ), abs( dFdy( nonPerturbedNormal ) ) );
float geometryRoughness = max( max( dxy.x, dxy.y ), dxy.z );
material.roughness = max( roughnessFactor, 0.0525 );material.roughness += geometryRoughness;
material.roughness = min( material.roughness, 1.0 );
#ifdef IOR
	material.ior = ior;
	#ifdef USE_SPECULAR
		float specularIntensityFactor = specularIntensity;
		vec3 specularColorFactor = specularColor;
		#ifdef USE_SPECULAR_COLORMAP
			specularColorFactor *= texture2D( specularColorMap, vSpecularColorMapUv ).rgb;
		#endif
		#ifdef USE_SPECULAR_INTENSITYMAP
			specularIntensityFactor *= texture2D( specularIntensityMap, vSpecularIntensityMapUv ).a;
		#endif
		material.specularF90 = mix( specularIntensityFactor, 1.0, metalnessFactor );
	#else
		float specularIntensityFactor = 1.0;
		vec3 specularColorFactor = vec3( 1.0 );
		material.specularF90 = 1.0;
	#endif
	material.specularColor = mix( min( pow2( ( material.ior - 1.0 ) / ( material.ior + 1.0 ) ) * specularColorFactor, vec3( 1.0 ) ) * specularIntensityFactor, diffuseColor.rgb, metalnessFactor );
#else
	material.specularColor = mix( vec3( 0.04 ), diffuseColor.rgb, metalnessFactor );
	material.specularF90 = 1.0;
#endif
#ifdef USE_CLEARCOAT
	material.clearcoat = clearcoat;
	material.clearcoatRoughness = clearcoatRoughness;
	material.clearcoatF0 = vec3( 0.04 );
	material.clearcoatF90 = 1.0;
	#ifdef USE_CLEARCOATMAP
		material.clearcoat *= texture2D( clearcoatMap, vClearcoatMapUv ).x;
	#endif
	#ifdef USE_CLEARCOAT_ROUGHNESSMAP
		material.clearcoatRoughness *= texture2D( clearcoatRoughnessMap, vClearcoatRoughnessMapUv ).y;
	#endif
	material.clearcoat = saturate( material.clearcoat );	material.clearcoatRoughness = max( material.clearcoatRoughness, 0.0525 );
	material.clearcoatRoughness += geometryRoughness;
	material.clearcoatRoughness = min( material.clearcoatRoughness, 1.0 );
#endif
#ifdef USE_DISPERSION
	material.dispersion = dispersion;
#endif
#ifdef USE_IRIDESCENCE
	material.iridescence = iridescence;
	material.iridescenceIOR = iridescenceIOR;
	#ifdef USE_IRIDESCENCEMAP
		material.iridescence *= texture2D( iridescenceMap, vIridescenceMapUv ).r;
	#endif
	#ifdef USE_IRIDESCENCE_THICKNESSMAP
		material.iridescenceThickness = (iridescenceThicknessMaximum - iridescenceThicknessMinimum) * texture2D( iridescenceThicknessMap, vIridescenceThicknessMapUv ).g + iridescenceThicknessMinimum;
	#else
		material.iridescenceThickness = iridescenceThicknessMaximum;
	#endif
#endif
#ifdef USE_SHEEN
	material.sheenColor = sheenColor;
	#ifdef USE_SHEEN_COLORMAP
		material.sheenColor *= texture2D( sheenColorMap, vSheenColorMapUv ).rgb;
	#endif
	material.sheenRoughness = clamp( sheenRoughness, 0.07, 1.0 );
	#ifdef USE_SHEEN_ROUGHNESSMAP
		material.sheenRoughness *= texture2D( sheenRoughnessMap, vSheenRoughnessMapUv ).a;
	#endif
#endif
#ifdef USE_ANISOTROPY
	#ifdef USE_ANISOTROPYMAP
		mat2 anisotropyMat = mat2( anisotropyVector.x, anisotropyVector.y, - anisotropyVector.y, anisotropyVector.x );
		vec3 anisotropyPolar = texture2D( anisotropyMap, vAnisotropyMapUv ).rgb;
		vec2 anisotropyV = anisotropyMat * normalize( 2.0 * anisotropyPolar.rg - vec2( 1.0 ) ) * anisotropyPolar.b;
	#else
		vec2 anisotropyV = anisotropyVector;
	#endif
	material.anisotropy = length( anisotropyV );
	if( material.anisotropy == 0.0 ) {
		anisotropyV = vec2( 1.0, 0.0 );
	} else {
		anisotropyV /= material.anisotropy;
		material.anisotropy = saturate( material.anisotropy );
	}
	material.alphaT = mix( pow2( material.roughness ), 1.0, pow2( material.anisotropy ) );
	material.anisotropyT = tbn[ 0 ] * anisotropyV.x + tbn[ 1 ] * anisotropyV.y;
	material.anisotropyB = tbn[ 1 ] * anisotropyV.x - tbn[ 0 ] * anisotropyV.y;
#endif`,Wd=`struct PhysicalMaterial {
	vec3 diffuseColor;
	float roughness;
	vec3 specularColor;
	float specularF90;
	float dispersion;
	#ifdef USE_CLEARCOAT
		float clearcoat;
		float clearcoatRoughness;
		vec3 clearcoatF0;
		float clearcoatF90;
	#endif
	#ifdef USE_IRIDESCENCE
		float iridescence;
		float iridescenceIOR;
		float iridescenceThickness;
		vec3 iridescenceFresnel;
		vec3 iridescenceF0;
	#endif
	#ifdef USE_SHEEN
		vec3 sheenColor;
		float sheenRoughness;
	#endif
	#ifdef IOR
		float ior;
	#endif
	#ifdef USE_TRANSMISSION
		float transmission;
		float transmissionAlpha;
		float thickness;
		float attenuationDistance;
		vec3 attenuationColor;
	#endif
	#ifdef USE_ANISOTROPY
		float anisotropy;
		float alphaT;
		vec3 anisotropyT;
		vec3 anisotropyB;
	#endif
};
vec3 clearcoatSpecularDirect = vec3( 0.0 );
vec3 clearcoatSpecularIndirect = vec3( 0.0 );
vec3 sheenSpecularDirect = vec3( 0.0 );
vec3 sheenSpecularIndirect = vec3(0.0 );
vec3 Schlick_to_F0( const in vec3 f, const in float f90, const in float dotVH ) {
    float x = clamp( 1.0 - dotVH, 0.0, 1.0 );
    float x2 = x * x;
    float x5 = clamp( x * x2 * x2, 0.0, 0.9999 );
    return ( f - vec3( f90 ) * x5 ) / ( 1.0 - x5 );
}
float V_GGX_SmithCorrelated( const in float alpha, const in float dotNL, const in float dotNV ) {
	float a2 = pow2( alpha );
	float gv = dotNL * sqrt( a2 + ( 1.0 - a2 ) * pow2( dotNV ) );
	float gl = dotNV * sqrt( a2 + ( 1.0 - a2 ) * pow2( dotNL ) );
	return 0.5 / max( gv + gl, EPSILON );
}
float D_GGX( const in float alpha, const in float dotNH ) {
	float a2 = pow2( alpha );
	float denom = pow2( dotNH ) * ( a2 - 1.0 ) + 1.0;
	return RECIPROCAL_PI * a2 / pow2( denom );
}
#ifdef USE_ANISOTROPY
	float V_GGX_SmithCorrelated_Anisotropic( const in float alphaT, const in float alphaB, const in float dotTV, const in float dotBV, const in float dotTL, const in float dotBL, const in float dotNV, const in float dotNL ) {
		float gv = dotNL * length( vec3( alphaT * dotTV, alphaB * dotBV, dotNV ) );
		float gl = dotNV * length( vec3( alphaT * dotTL, alphaB * dotBL, dotNL ) );
		float v = 0.5 / ( gv + gl );
		return saturate(v);
	}
	float D_GGX_Anisotropic( const in float alphaT, const in float alphaB, const in float dotNH, const in float dotTH, const in float dotBH ) {
		float a2 = alphaT * alphaB;
		highp vec3 v = vec3( alphaB * dotTH, alphaT * dotBH, a2 * dotNH );
		highp float v2 = dot( v, v );
		float w2 = a2 / v2;
		return RECIPROCAL_PI * a2 * pow2 ( w2 );
	}
#endif
#ifdef USE_CLEARCOAT
	vec3 BRDF_GGX_Clearcoat( const in vec3 lightDir, const in vec3 viewDir, const in vec3 normal, const in PhysicalMaterial material) {
		vec3 f0 = material.clearcoatF0;
		float f90 = material.clearcoatF90;
		float roughness = material.clearcoatRoughness;
		float alpha = pow2( roughness );
		vec3 halfDir = normalize( lightDir + viewDir );
		float dotNL = saturate( dot( normal, lightDir ) );
		float dotNV = saturate( dot( normal, viewDir ) );
		float dotNH = saturate( dot( normal, halfDir ) );
		float dotVH = saturate( dot( viewDir, halfDir ) );
		vec3 F = F_Schlick( f0, f90, dotVH );
		float V = V_GGX_SmithCorrelated( alpha, dotNL, dotNV );
		float D = D_GGX( alpha, dotNH );
		return F * ( V * D );
	}
#endif
vec3 BRDF_GGX( const in vec3 lightDir, const in vec3 viewDir, const in vec3 normal, const in PhysicalMaterial material ) {
	vec3 f0 = material.specularColor;
	float f90 = material.specularF90;
	float roughness = material.roughness;
	float alpha = pow2( roughness );
	vec3 halfDir = normalize( lightDir + viewDir );
	float dotNL = saturate( dot( normal, lightDir ) );
	float dotNV = saturate( dot( normal, viewDir ) );
	float dotNH = saturate( dot( normal, halfDir ) );
	float dotVH = saturate( dot( viewDir, halfDir ) );
	vec3 F = F_Schlick( f0, f90, dotVH );
	#ifdef USE_IRIDESCENCE
		F = mix( F, material.iridescenceFresnel, material.iridescence );
	#endif
	#ifdef USE_ANISOTROPY
		float dotTL = dot( material.anisotropyT, lightDir );
		float dotTV = dot( material.anisotropyT, viewDir );
		float dotTH = dot( material.anisotropyT, halfDir );
		float dotBL = dot( material.anisotropyB, lightDir );
		float dotBV = dot( material.anisotropyB, viewDir );
		float dotBH = dot( material.anisotropyB, halfDir );
		float V = V_GGX_SmithCorrelated_Anisotropic( material.alphaT, alpha, dotTV, dotBV, dotTL, dotBL, dotNV, dotNL );
		float D = D_GGX_Anisotropic( material.alphaT, alpha, dotNH, dotTH, dotBH );
	#else
		float V = V_GGX_SmithCorrelated( alpha, dotNL, dotNV );
		float D = D_GGX( alpha, dotNH );
	#endif
	return F * ( V * D );
}
vec2 LTC_Uv( const in vec3 N, const in vec3 V, const in float roughness ) {
	const float LUT_SIZE = 64.0;
	const float LUT_SCALE = ( LUT_SIZE - 1.0 ) / LUT_SIZE;
	const float LUT_BIAS = 0.5 / LUT_SIZE;
	float dotNV = saturate( dot( N, V ) );
	vec2 uv = vec2( roughness, sqrt( 1.0 - dotNV ) );
	uv = uv * LUT_SCALE + LUT_BIAS;
	return uv;
}
float LTC_ClippedSphereFormFactor( const in vec3 f ) {
	float l = length( f );
	return max( ( l * l + f.z ) / ( l + 1.0 ), 0.0 );
}
vec3 LTC_EdgeVectorFormFactor( const in vec3 v1, const in vec3 v2 ) {
	float x = dot( v1, v2 );
	float y = abs( x );
	float a = 0.8543985 + ( 0.4965155 + 0.0145206 * y ) * y;
	float b = 3.4175940 + ( 4.1616724 + y ) * y;
	float v = a / b;
	float theta_sintheta = ( x > 0.0 ) ? v : 0.5 * inversesqrt( max( 1.0 - x * x, 1e-7 ) ) - v;
	return cross( v1, v2 ) * theta_sintheta;
}
vec3 LTC_Evaluate( const in vec3 N, const in vec3 V, const in vec3 P, const in mat3 mInv, const in vec3 rectCoords[ 4 ] ) {
	vec3 v1 = rectCoords[ 1 ] - rectCoords[ 0 ];
	vec3 v2 = rectCoords[ 3 ] - rectCoords[ 0 ];
	vec3 lightNormal = cross( v1, v2 );
	if( dot( lightNormal, P - rectCoords[ 0 ] ) < 0.0 ) return vec3( 0.0 );
	vec3 T1, T2;
	T1 = normalize( V - N * dot( V, N ) );
	T2 = - cross( N, T1 );
	mat3 mat = mInv * transposeMat3( mat3( T1, T2, N ) );
	vec3 coords[ 4 ];
	coords[ 0 ] = mat * ( rectCoords[ 0 ] - P );
	coords[ 1 ] = mat * ( rectCoords[ 1 ] - P );
	coords[ 2 ] = mat * ( rectCoords[ 2 ] - P );
	coords[ 3 ] = mat * ( rectCoords[ 3 ] - P );
	coords[ 0 ] = normalize( coords[ 0 ] );
	coords[ 1 ] = normalize( coords[ 1 ] );
	coords[ 2 ] = normalize( coords[ 2 ] );
	coords[ 3 ] = normalize( coords[ 3 ] );
	vec3 vectorFormFactor = vec3( 0.0 );
	vectorFormFactor += LTC_EdgeVectorFormFactor( coords[ 0 ], coords[ 1 ] );
	vectorFormFactor += LTC_EdgeVectorFormFactor( coords[ 1 ], coords[ 2 ] );
	vectorFormFactor += LTC_EdgeVectorFormFactor( coords[ 2 ], coords[ 3 ] );
	vectorFormFactor += LTC_EdgeVectorFormFactor( coords[ 3 ], coords[ 0 ] );
	float result = LTC_ClippedSphereFormFactor( vectorFormFactor );
	return vec3( result );
}
#if defined( USE_SHEEN )
float D_Charlie( float roughness, float dotNH ) {
	float alpha = pow2( roughness );
	float invAlpha = 1.0 / alpha;
	float cos2h = dotNH * dotNH;
	float sin2h = max( 1.0 - cos2h, 0.0078125 );
	return ( 2.0 + invAlpha ) * pow( sin2h, invAlpha * 0.5 ) / ( 2.0 * PI );
}
float V_Neubelt( float dotNV, float dotNL ) {
	return saturate( 1.0 / ( 4.0 * ( dotNL + dotNV - dotNL * dotNV ) ) );
}
vec3 BRDF_Sheen( const in vec3 lightDir, const in vec3 viewDir, const in vec3 normal, vec3 sheenColor, const in float sheenRoughness ) {
	vec3 halfDir = normalize( lightDir + viewDir );
	float dotNL = saturate( dot( normal, lightDir ) );
	float dotNV = saturate( dot( normal, viewDir ) );
	float dotNH = saturate( dot( normal, halfDir ) );
	float D = D_Charlie( sheenRoughness, dotNH );
	float V = V_Neubelt( dotNV, dotNL );
	return sheenColor * ( D * V );
}
#endif
float IBLSheenBRDF( const in vec3 normal, const in vec3 viewDir, const in float roughness ) {
	float dotNV = saturate( dot( normal, viewDir ) );
	float r2 = roughness * roughness;
	float a = roughness < 0.25 ? -339.2 * r2 + 161.4 * roughness - 25.9 : -8.48 * r2 + 14.3 * roughness - 9.95;
	float b = roughness < 0.25 ? 44.0 * r2 - 23.7 * roughness + 3.26 : 1.97 * r2 - 3.27 * roughness + 0.72;
	float DG = exp( a * dotNV + b ) + ( roughness < 0.25 ? 0.0 : 0.1 * ( roughness - 0.25 ) );
	return saturate( DG * RECIPROCAL_PI );
}
vec2 DFGApprox( const in vec3 normal, const in vec3 viewDir, const in float roughness ) {
	float dotNV = saturate( dot( normal, viewDir ) );
	const vec4 c0 = vec4( - 1, - 0.0275, - 0.572, 0.022 );
	const vec4 c1 = vec4( 1, 0.0425, 1.04, - 0.04 );
	vec4 r = roughness * c0 + c1;
	float a004 = min( r.x * r.x, exp2( - 9.28 * dotNV ) ) * r.x + r.y;
	vec2 fab = vec2( - 1.04, 1.04 ) * a004 + r.zw;
	return fab;
}
vec3 EnvironmentBRDF( const in vec3 normal, const in vec3 viewDir, const in vec3 specularColor, const in float specularF90, const in float roughness ) {
	vec2 fab = DFGApprox( normal, viewDir, roughness );
	return specularColor * fab.x + specularF90 * fab.y;
}
#ifdef USE_IRIDESCENCE
void computeMultiscatteringIridescence( const in vec3 normal, const in vec3 viewDir, const in vec3 specularColor, const in float specularF90, const in float iridescence, const in vec3 iridescenceF0, const in float roughness, inout vec3 singleScatter, inout vec3 multiScatter ) {
#else
void computeMultiscattering( const in vec3 normal, const in vec3 viewDir, const in vec3 specularColor, const in float specularF90, const in float roughness, inout vec3 singleScatter, inout vec3 multiScatter ) {
#endif
	vec2 fab = DFGApprox( normal, viewDir, roughness );
	#ifdef USE_IRIDESCENCE
		vec3 Fr = mix( specularColor, iridescenceF0, iridescence );
	#else
		vec3 Fr = specularColor;
	#endif
	vec3 FssEss = Fr * fab.x + specularF90 * fab.y;
	float Ess = fab.x + fab.y;
	float Ems = 1.0 - Ess;
	vec3 Favg = Fr + ( 1.0 - Fr ) * 0.047619;	vec3 Fms = FssEss * Favg / ( 1.0 - Ems * Favg );
	singleScatter += FssEss;
	multiScatter += Fms * Ems;
}
#if NUM_RECT_AREA_LIGHTS > 0
	void RE_Direct_RectArea_Physical( const in RectAreaLight rectAreaLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in PhysicalMaterial material, inout ReflectedLight reflectedLight ) {
		vec3 normal = geometryNormal;
		vec3 viewDir = geometryViewDir;
		vec3 position = geometryPosition;
		vec3 lightPos = rectAreaLight.position;
		vec3 halfWidth = rectAreaLight.halfWidth;
		vec3 halfHeight = rectAreaLight.halfHeight;
		vec3 lightColor = rectAreaLight.color;
		float roughness = material.roughness;
		vec3 rectCoords[ 4 ];
		rectCoords[ 0 ] = lightPos + halfWidth - halfHeight;		rectCoords[ 1 ] = lightPos - halfWidth - halfHeight;
		rectCoords[ 2 ] = lightPos - halfWidth + halfHeight;
		rectCoords[ 3 ] = lightPos + halfWidth + halfHeight;
		vec2 uv = LTC_Uv( normal, viewDir, roughness );
		vec4 t1 = texture2D( ltc_1, uv );
		vec4 t2 = texture2D( ltc_2, uv );
		mat3 mInv = mat3(
			vec3( t1.x, 0, t1.y ),
			vec3(    0, 1,    0 ),
			vec3( t1.z, 0, t1.w )
		);
		vec3 fresnel = ( material.specularColor * t2.x + ( vec3( 1.0 ) - material.specularColor ) * t2.y );
		reflectedLight.directSpecular += lightColor * fresnel * LTC_Evaluate( normal, viewDir, position, mInv, rectCoords );
		reflectedLight.directDiffuse += lightColor * material.diffuseColor * LTC_Evaluate( normal, viewDir, position, mat3( 1.0 ), rectCoords );
	}
#endif
void RE_Direct_Physical( const in IncidentLight directLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in PhysicalMaterial material, inout ReflectedLight reflectedLight ) {
	float dotNL = saturate( dot( geometryNormal, directLight.direction ) );
	vec3 irradiance = dotNL * directLight.color;
	#ifdef USE_CLEARCOAT
		float dotNLcc = saturate( dot( geometryClearcoatNormal, directLight.direction ) );
		vec3 ccIrradiance = dotNLcc * directLight.color;
		clearcoatSpecularDirect += ccIrradiance * BRDF_GGX_Clearcoat( directLight.direction, geometryViewDir, geometryClearcoatNormal, material );
	#endif
	#ifdef USE_SHEEN
		sheenSpecularDirect += irradiance * BRDF_Sheen( directLight.direction, geometryViewDir, geometryNormal, material.sheenColor, material.sheenRoughness );
	#endif
	reflectedLight.directSpecular += irradiance * BRDF_GGX( directLight.direction, geometryViewDir, geometryNormal, material );
	reflectedLight.directDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
void RE_IndirectDiffuse_Physical( const in vec3 irradiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in PhysicalMaterial material, inout ReflectedLight reflectedLight ) {
	reflectedLight.indirectDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
void RE_IndirectSpecular_Physical( const in vec3 radiance, const in vec3 irradiance, const in vec3 clearcoatRadiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in PhysicalMaterial material, inout ReflectedLight reflectedLight) {
	#ifdef USE_CLEARCOAT
		clearcoatSpecularIndirect += clearcoatRadiance * EnvironmentBRDF( geometryClearcoatNormal, geometryViewDir, material.clearcoatF0, material.clearcoatF90, material.clearcoatRoughness );
	#endif
	#ifdef USE_SHEEN
		sheenSpecularIndirect += irradiance * material.sheenColor * IBLSheenBRDF( geometryNormal, geometryViewDir, material.sheenRoughness );
	#endif
	vec3 singleScattering = vec3( 0.0 );
	vec3 multiScattering = vec3( 0.0 );
	vec3 cosineWeightedIrradiance = irradiance * RECIPROCAL_PI;
	#ifdef USE_IRIDESCENCE
		computeMultiscatteringIridescence( geometryNormal, geometryViewDir, material.specularColor, material.specularF90, material.iridescence, material.iridescenceFresnel, material.roughness, singleScattering, multiScattering );
	#else
		computeMultiscattering( geometryNormal, geometryViewDir, material.specularColor, material.specularF90, material.roughness, singleScattering, multiScattering );
	#endif
	vec3 totalScattering = singleScattering + multiScattering;
	vec3 diffuse = material.diffuseColor * ( 1.0 - max( max( totalScattering.r, totalScattering.g ), totalScattering.b ) );
	reflectedLight.indirectSpecular += radiance * singleScattering;
	reflectedLight.indirectSpecular += multiScattering * cosineWeightedIrradiance;
	reflectedLight.indirectDiffuse += diffuse * cosineWeightedIrradiance;
}
#define RE_Direct				RE_Direct_Physical
#define RE_Direct_RectArea		RE_Direct_RectArea_Physical
#define RE_IndirectDiffuse		RE_IndirectDiffuse_Physical
#define RE_IndirectSpecular		RE_IndirectSpecular_Physical
float computeSpecularOcclusion( const in float dotNV, const in float ambientOcclusion, const in float roughness ) {
	return saturate( pow( dotNV + ambientOcclusion, exp2( - 16.0 * roughness - 1.0 ) ) - 1.0 + ambientOcclusion );
}`,Xd=`
vec3 geometryPosition = - vViewPosition;
vec3 geometryNormal = normal;
vec3 geometryViewDir = ( isOrthographic ) ? vec3( 0, 0, 1 ) : normalize( vViewPosition );
vec3 geometryClearcoatNormal = vec3( 0.0 );
#ifdef USE_CLEARCOAT
	geometryClearcoatNormal = clearcoatNormal;
#endif
#ifdef USE_IRIDESCENCE
	float dotNVi = saturate( dot( normal, geometryViewDir ) );
	if ( material.iridescenceThickness == 0.0 ) {
		material.iridescence = 0.0;
	} else {
		material.iridescence = saturate( material.iridescence );
	}
	if ( material.iridescence > 0.0 ) {
		material.iridescenceFresnel = evalIridescence( 1.0, material.iridescenceIOR, dotNVi, material.iridescenceThickness, material.specularColor );
		material.iridescenceF0 = Schlick_to_F0( material.iridescenceFresnel, 1.0, dotNVi );
	}
#endif
IncidentLight directLight;
#if ( NUM_POINT_LIGHTS > 0 ) && defined( RE_Direct )
	PointLight pointLight;
	#if defined( USE_SHADOWMAP ) && NUM_POINT_LIGHT_SHADOWS > 0
	PointLightShadow pointLightShadow;
	#endif
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_POINT_LIGHTS; i ++ ) {
		pointLight = pointLights[ i ];
		getPointLightInfo( pointLight, geometryPosition, directLight );
		#if defined( USE_SHADOWMAP ) && ( UNROLLED_LOOP_INDEX < NUM_POINT_LIGHT_SHADOWS )
		pointLightShadow = pointLightShadows[ i ];
		directLight.color *= ( directLight.visible && receiveShadow ) ? getPointShadow( pointShadowMap[ i ], pointLightShadow.shadowMapSize, pointLightShadow.shadowIntensity, pointLightShadow.shadowBias, pointLightShadow.shadowRadius, vPointShadowCoord[ i ], pointLightShadow.shadowCameraNear, pointLightShadow.shadowCameraFar ) : 1.0;
		#endif
		RE_Direct( directLight, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
	}
	#pragma unroll_loop_end
#endif
#if ( NUM_SPOT_LIGHTS > 0 ) && defined( RE_Direct )
	SpotLight spotLight;
	vec4 spotColor;
	vec3 spotLightCoord;
	bool inSpotLightMap;
	#if defined( USE_SHADOWMAP ) && NUM_SPOT_LIGHT_SHADOWS > 0
	SpotLightShadow spotLightShadow;
	#endif
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_SPOT_LIGHTS; i ++ ) {
		spotLight = spotLights[ i ];
		getSpotLightInfo( spotLight, geometryPosition, directLight );
		#if ( UNROLLED_LOOP_INDEX < NUM_SPOT_LIGHT_SHADOWS_WITH_MAPS )
		#define SPOT_LIGHT_MAP_INDEX UNROLLED_LOOP_INDEX
		#elif ( UNROLLED_LOOP_INDEX < NUM_SPOT_LIGHT_SHADOWS )
		#define SPOT_LIGHT_MAP_INDEX NUM_SPOT_LIGHT_MAPS
		#else
		#define SPOT_LIGHT_MAP_INDEX ( UNROLLED_LOOP_INDEX - NUM_SPOT_LIGHT_SHADOWS + NUM_SPOT_LIGHT_SHADOWS_WITH_MAPS )
		#endif
		#if ( SPOT_LIGHT_MAP_INDEX < NUM_SPOT_LIGHT_MAPS )
			spotLightCoord = vSpotLightCoord[ i ].xyz / vSpotLightCoord[ i ].w;
			inSpotLightMap = all( lessThan( abs( spotLightCoord * 2. - 1. ), vec3( 1.0 ) ) );
			spotColor = texture2D( spotLightMap[ SPOT_LIGHT_MAP_INDEX ], spotLightCoord.xy );
			directLight.color = inSpotLightMap ? directLight.color * spotColor.rgb : directLight.color;
		#endif
		#undef SPOT_LIGHT_MAP_INDEX
		#if defined( USE_SHADOWMAP ) && ( UNROLLED_LOOP_INDEX < NUM_SPOT_LIGHT_SHADOWS )
		spotLightShadow = spotLightShadows[ i ];
		directLight.color *= ( directLight.visible && receiveShadow ) ? getShadow( spotShadowMap[ i ], spotLightShadow.shadowMapSize, spotLightShadow.shadowIntensity, spotLightShadow.shadowBias, spotLightShadow.shadowRadius, vSpotLightCoord[ i ] ) : 1.0;
		#endif
		RE_Direct( directLight, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
	}
	#pragma unroll_loop_end
#endif
#if ( NUM_DIR_LIGHTS > 0 ) && defined( RE_Direct )
	DirectionalLight directionalLight;
	#if defined( USE_SHADOWMAP ) && NUM_DIR_LIGHT_SHADOWS > 0
	DirectionalLightShadow directionalLightShadow;
	#endif
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_DIR_LIGHTS; i ++ ) {
		directionalLight = directionalLights[ i ];
		getDirectionalLightInfo( directionalLight, directLight );
		#if defined( USE_SHADOWMAP ) && ( UNROLLED_LOOP_INDEX < NUM_DIR_LIGHT_SHADOWS )
		directionalLightShadow = directionalLightShadows[ i ];
		directLight.color *= ( directLight.visible && receiveShadow ) ? getShadow( directionalShadowMap[ i ], directionalLightShadow.shadowMapSize, directionalLightShadow.shadowIntensity, directionalLightShadow.shadowBias, directionalLightShadow.shadowRadius, vDirectionalShadowCoord[ i ] ) : 1.0;
		#endif
		RE_Direct( directLight, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
	}
	#pragma unroll_loop_end
#endif
#if ( NUM_RECT_AREA_LIGHTS > 0 ) && defined( RE_Direct_RectArea )
	RectAreaLight rectAreaLight;
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_RECT_AREA_LIGHTS; i ++ ) {
		rectAreaLight = rectAreaLights[ i ];
		RE_Direct_RectArea( rectAreaLight, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
	}
	#pragma unroll_loop_end
#endif
#if defined( RE_IndirectDiffuse )
	vec3 iblIrradiance = vec3( 0.0 );
	vec3 irradiance = getAmbientLightIrradiance( ambientLightColor );
	#if defined( USE_LIGHT_PROBES )
		irradiance += getLightProbeIrradiance( lightProbe, geometryNormal );
	#endif
	#if ( NUM_HEMI_LIGHTS > 0 )
		#pragma unroll_loop_start
		for ( int i = 0; i < NUM_HEMI_LIGHTS; i ++ ) {
			irradiance += getHemisphereLightIrradiance( hemisphereLights[ i ], geometryNormal );
		}
		#pragma unroll_loop_end
	#endif
#endif
#if defined( RE_IndirectSpecular )
	vec3 radiance = vec3( 0.0 );
	vec3 clearcoatRadiance = vec3( 0.0 );
#endif`,qd=`#if defined( RE_IndirectDiffuse )
	#ifdef USE_LIGHTMAP
		vec4 lightMapTexel = texture2D( lightMap, vLightMapUv );
		vec3 lightMapIrradiance = lightMapTexel.rgb * lightMapIntensity;
		irradiance += lightMapIrradiance;
	#endif
	#if defined( USE_ENVMAP ) && defined( STANDARD ) && defined( ENVMAP_TYPE_CUBE_UV )
		iblIrradiance += getIBLIrradiance( geometryNormal );
	#endif
#endif
#if defined( USE_ENVMAP ) && defined( RE_IndirectSpecular )
	#ifdef USE_ANISOTROPY
		radiance += getIBLAnisotropyRadiance( geometryViewDir, geometryNormal, material.roughness, material.anisotropyB, material.anisotropy );
	#else
		radiance += getIBLRadiance( geometryViewDir, geometryNormal, material.roughness );
	#endif
	#ifdef USE_CLEARCOAT
		clearcoatRadiance += getIBLRadiance( geometryViewDir, geometryClearcoatNormal, material.clearcoatRoughness );
	#endif
#endif`,Yd=`#if defined( RE_IndirectDiffuse )
	RE_IndirectDiffuse( irradiance, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
#endif
#if defined( RE_IndirectSpecular )
	RE_IndirectSpecular( radiance, iblIrradiance, clearcoatRadiance, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
#endif`,Zd=`#if defined( USE_LOGARITHMIC_DEPTH_BUFFER )
	gl_FragDepth = vIsPerspective == 0.0 ? gl_FragCoord.z : log2( vFragDepth ) * logDepthBufFC * 0.5;
#endif`,Jd=`#if defined( USE_LOGARITHMIC_DEPTH_BUFFER )
	uniform float logDepthBufFC;
	varying float vFragDepth;
	varying float vIsPerspective;
#endif`,$d=`#ifdef USE_LOGARITHMIC_DEPTH_BUFFER
	varying float vFragDepth;
	varying float vIsPerspective;
#endif`,Kd=`#ifdef USE_LOGARITHMIC_DEPTH_BUFFER
	vFragDepth = 1.0 + gl_Position.w;
	vIsPerspective = float( isPerspectiveMatrix( projectionMatrix ) );
#endif`,Qd=`#ifdef USE_MAP
	vec4 sampledDiffuseColor = texture2D( map, vMapUv );
	#ifdef DECODE_VIDEO_TEXTURE
		sampledDiffuseColor = sRGBTransferEOTF( sampledDiffuseColor );
	#endif
	diffuseColor *= sampledDiffuseColor;
#endif`,jd=`#ifdef USE_MAP
	uniform sampler2D map;
#endif`,tf=`#if defined( USE_MAP ) || defined( USE_ALPHAMAP )
	#if defined( USE_POINTS_UV )
		vec2 uv = vUv;
	#else
		vec2 uv = ( uvTransform * vec3( gl_PointCoord.x, 1.0 - gl_PointCoord.y, 1 ) ).xy;
	#endif
#endif
#ifdef USE_MAP
	diffuseColor *= texture2D( map, uv );
#endif
#ifdef USE_ALPHAMAP
	diffuseColor.a *= texture2D( alphaMap, uv ).g;
#endif`,ef=`#if defined( USE_POINTS_UV )
	varying vec2 vUv;
#else
	#if defined( USE_MAP ) || defined( USE_ALPHAMAP )
		uniform mat3 uvTransform;
	#endif
#endif
#ifdef USE_MAP
	uniform sampler2D map;
#endif
#ifdef USE_ALPHAMAP
	uniform sampler2D alphaMap;
#endif`,nf=`float metalnessFactor = metalness;
#ifdef USE_METALNESSMAP
	vec4 texelMetalness = texture2D( metalnessMap, vMetalnessMapUv );
	metalnessFactor *= texelMetalness.b;
#endif`,sf=`#ifdef USE_METALNESSMAP
	uniform sampler2D metalnessMap;
#endif`,rf=`#ifdef USE_INSTANCING_MORPH
	float morphTargetInfluences[ MORPHTARGETS_COUNT ];
	float morphTargetBaseInfluence = texelFetch( morphTexture, ivec2( 0, gl_InstanceID ), 0 ).r;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		morphTargetInfluences[i] =  texelFetch( morphTexture, ivec2( i + 1, gl_InstanceID ), 0 ).r;
	}
#endif`,af=`#if defined( USE_MORPHCOLORS )
	vColor *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		#if defined( USE_COLOR_ALPHA )
			if ( morphTargetInfluences[ i ] != 0.0 ) vColor += getMorph( gl_VertexID, i, 2 ) * morphTargetInfluences[ i ];
		#elif defined( USE_COLOR )
			if ( morphTargetInfluences[ i ] != 0.0 ) vColor += getMorph( gl_VertexID, i, 2 ).rgb * morphTargetInfluences[ i ];
		#endif
	}
#endif`,of=`#ifdef USE_MORPHNORMALS
	objectNormal *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		if ( morphTargetInfluences[ i ] != 0.0 ) objectNormal += getMorph( gl_VertexID, i, 1 ).xyz * morphTargetInfluences[ i ];
	}
#endif`,lf=`#ifdef USE_MORPHTARGETS
	#ifndef USE_INSTANCING_MORPH
		uniform float morphTargetBaseInfluence;
		uniform float morphTargetInfluences[ MORPHTARGETS_COUNT ];
	#endif
	uniform sampler2DArray morphTargetsTexture;
	uniform ivec2 morphTargetsTextureSize;
	vec4 getMorph( const in int vertexIndex, const in int morphTargetIndex, const in int offset ) {
		int texelIndex = vertexIndex * MORPHTARGETS_TEXTURE_STRIDE + offset;
		int y = texelIndex / morphTargetsTextureSize.x;
		int x = texelIndex - y * morphTargetsTextureSize.x;
		ivec3 morphUV = ivec3( x, y, morphTargetIndex );
		return texelFetch( morphTargetsTexture, morphUV, 0 );
	}
#endif`,cf=`#ifdef USE_MORPHTARGETS
	transformed *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		if ( morphTargetInfluences[ i ] != 0.0 ) transformed += getMorph( gl_VertexID, i, 0 ).xyz * morphTargetInfluences[ i ];
	}
#endif`,hf=`float faceDirection = gl_FrontFacing ? 1.0 : - 1.0;
#ifdef FLAT_SHADED
	vec3 fdx = dFdx( vViewPosition );
	vec3 fdy = dFdy( vViewPosition );
	vec3 normal = normalize( cross( fdx, fdy ) );
#else
	vec3 normal = normalize( vNormal );
	#ifdef DOUBLE_SIDED
		normal *= faceDirection;
	#endif
#endif
#if defined( USE_NORMALMAP_TANGENTSPACE ) || defined( USE_CLEARCOAT_NORMALMAP ) || defined( USE_ANISOTROPY )
	#ifdef USE_TANGENT
		mat3 tbn = mat3( normalize( vTangent ), normalize( vBitangent ), normal );
	#else
		mat3 tbn = getTangentFrame( - vViewPosition, normal,
		#if defined( USE_NORMALMAP )
			vNormalMapUv
		#elif defined( USE_CLEARCOAT_NORMALMAP )
			vClearcoatNormalMapUv
		#else
			vUv
		#endif
		);
	#endif
	#if defined( DOUBLE_SIDED ) && ! defined( FLAT_SHADED )
		tbn[0] *= faceDirection;
		tbn[1] *= faceDirection;
	#endif
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	#ifdef USE_TANGENT
		mat3 tbn2 = mat3( normalize( vTangent ), normalize( vBitangent ), normal );
	#else
		mat3 tbn2 = getTangentFrame( - vViewPosition, normal, vClearcoatNormalMapUv );
	#endif
	#if defined( DOUBLE_SIDED ) && ! defined( FLAT_SHADED )
		tbn2[0] *= faceDirection;
		tbn2[1] *= faceDirection;
	#endif
#endif
vec3 nonPerturbedNormal = normal;`,uf=`#ifdef USE_NORMALMAP_OBJECTSPACE
	normal = texture2D( normalMap, vNormalMapUv ).xyz * 2.0 - 1.0;
	#ifdef FLIP_SIDED
		normal = - normal;
	#endif
	#ifdef DOUBLE_SIDED
		normal = normal * faceDirection;
	#endif
	normal = normalize( normalMatrix * normal );
#elif defined( USE_NORMALMAP_TANGENTSPACE )
	vec3 mapN = texture2D( normalMap, vNormalMapUv ).xyz * 2.0 - 1.0;
	mapN.xy *= normalScale;
	normal = normalize( tbn * mapN );
#elif defined( USE_BUMPMAP )
	normal = perturbNormalArb( - vViewPosition, normal, dHdxy_fwd(), faceDirection );
#endif`,df=`#ifndef FLAT_SHADED
	varying vec3 vNormal;
	#ifdef USE_TANGENT
		varying vec3 vTangent;
		varying vec3 vBitangent;
	#endif
#endif`,ff=`#ifndef FLAT_SHADED
	varying vec3 vNormal;
	#ifdef USE_TANGENT
		varying vec3 vTangent;
		varying vec3 vBitangent;
	#endif
#endif`,pf=`#ifndef FLAT_SHADED
	vNormal = normalize( transformedNormal );
	#ifdef USE_TANGENT
		vTangent = normalize( transformedTangent );
		vBitangent = normalize( cross( vNormal, vTangent ) * tangent.w );
	#endif
#endif`,mf=`#ifdef USE_NORMALMAP
	uniform sampler2D normalMap;
	uniform vec2 normalScale;
#endif
#ifdef USE_NORMALMAP_OBJECTSPACE
	uniform mat3 normalMatrix;
#endif
#if ! defined ( USE_TANGENT ) && ( defined ( USE_NORMALMAP_TANGENTSPACE ) || defined ( USE_CLEARCOAT_NORMALMAP ) || defined( USE_ANISOTROPY ) )
	mat3 getTangentFrame( vec3 eye_pos, vec3 surf_norm, vec2 uv ) {
		vec3 q0 = dFdx( eye_pos.xyz );
		vec3 q1 = dFdy( eye_pos.xyz );
		vec2 st0 = dFdx( uv.st );
		vec2 st1 = dFdy( uv.st );
		vec3 N = surf_norm;
		vec3 q1perp = cross( q1, N );
		vec3 q0perp = cross( N, q0 );
		vec3 T = q1perp * st0.x + q0perp * st1.x;
		vec3 B = q1perp * st0.y + q0perp * st1.y;
		float det = max( dot( T, T ), dot( B, B ) );
		float scale = ( det == 0.0 ) ? 0.0 : inversesqrt( det );
		return mat3( T * scale, B * scale, N );
	}
#endif`,gf=`#ifdef USE_CLEARCOAT
	vec3 clearcoatNormal = nonPerturbedNormal;
#endif`,_f=`#ifdef USE_CLEARCOAT_NORMALMAP
	vec3 clearcoatMapN = texture2D( clearcoatNormalMap, vClearcoatNormalMapUv ).xyz * 2.0 - 1.0;
	clearcoatMapN.xy *= clearcoatNormalScale;
	clearcoatNormal = normalize( tbn2 * clearcoatMapN );
#endif`,xf=`#ifdef USE_CLEARCOATMAP
	uniform sampler2D clearcoatMap;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	uniform sampler2D clearcoatNormalMap;
	uniform vec2 clearcoatNormalScale;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	uniform sampler2D clearcoatRoughnessMap;
#endif`,yf=`#ifdef USE_IRIDESCENCEMAP
	uniform sampler2D iridescenceMap;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	uniform sampler2D iridescenceThicknessMap;
#endif`,vf=`#ifdef OPAQUE
diffuseColor.a = 1.0;
#endif
#ifdef USE_TRANSMISSION
diffuseColor.a *= material.transmissionAlpha;
#endif
gl_FragColor = vec4( outgoingLight, diffuseColor.a );`,Mf=`vec3 packNormalToRGB( const in vec3 normal ) {
	return normalize( normal ) * 0.5 + 0.5;
}
vec3 unpackRGBToNormal( const in vec3 rgb ) {
	return 2.0 * rgb.xyz - 1.0;
}
const float PackUpscale = 256. / 255.;const float UnpackDownscale = 255. / 256.;const float ShiftRight8 = 1. / 256.;
const float Inv255 = 1. / 255.;
const vec4 PackFactors = vec4( 1.0, 256.0, 256.0 * 256.0, 256.0 * 256.0 * 256.0 );
const vec2 UnpackFactors2 = vec2( UnpackDownscale, 1.0 / PackFactors.g );
const vec3 UnpackFactors3 = vec3( UnpackDownscale / PackFactors.rg, 1.0 / PackFactors.b );
const vec4 UnpackFactors4 = vec4( UnpackDownscale / PackFactors.rgb, 1.0 / PackFactors.a );
vec4 packDepthToRGBA( const in float v ) {
	if( v <= 0.0 )
		return vec4( 0., 0., 0., 0. );
	if( v >= 1.0 )
		return vec4( 1., 1., 1., 1. );
	float vuf;
	float af = modf( v * PackFactors.a, vuf );
	float bf = modf( vuf * ShiftRight8, vuf );
	float gf = modf( vuf * ShiftRight8, vuf );
	return vec4( vuf * Inv255, gf * PackUpscale, bf * PackUpscale, af );
}
vec3 packDepthToRGB( const in float v ) {
	if( v <= 0.0 )
		return vec3( 0., 0., 0. );
	if( v >= 1.0 )
		return vec3( 1., 1., 1. );
	float vuf;
	float bf = modf( v * PackFactors.b, vuf );
	float gf = modf( vuf * ShiftRight8, vuf );
	return vec3( vuf * Inv255, gf * PackUpscale, bf );
}
vec2 packDepthToRG( const in float v ) {
	if( v <= 0.0 )
		return vec2( 0., 0. );
	if( v >= 1.0 )
		return vec2( 1., 1. );
	float vuf;
	float gf = modf( v * 256., vuf );
	return vec2( vuf * Inv255, gf );
}
float unpackRGBAToDepth( const in vec4 v ) {
	return dot( v, UnpackFactors4 );
}
float unpackRGBToDepth( const in vec3 v ) {
	return dot( v, UnpackFactors3 );
}
float unpackRGToDepth( const in vec2 v ) {
	return v.r * UnpackFactors2.r + v.g * UnpackFactors2.g;
}
vec4 pack2HalfToRGBA( const in vec2 v ) {
	vec4 r = vec4( v.x, fract( v.x * 255.0 ), v.y, fract( v.y * 255.0 ) );
	return vec4( r.x - r.y / 255.0, r.y, r.z - r.w / 255.0, r.w );
}
vec2 unpackRGBATo2Half( const in vec4 v ) {
	return vec2( v.x + ( v.y / 255.0 ), v.z + ( v.w / 255.0 ) );
}
float viewZToOrthographicDepth( const in float viewZ, const in float near, const in float far ) {
	return ( viewZ + near ) / ( near - far );
}
float orthographicDepthToViewZ( const in float depth, const in float near, const in float far ) {
	return depth * ( near - far ) - near;
}
float viewZToPerspectiveDepth( const in float viewZ, const in float near, const in float far ) {
	return ( ( near + viewZ ) * far ) / ( ( far - near ) * viewZ );
}
float perspectiveDepthToViewZ( const in float depth, const in float near, const in float far ) {
	return ( near * far ) / ( ( far - near ) * depth - far );
}`,Sf=`#ifdef PREMULTIPLIED_ALPHA
	gl_FragColor.rgb *= gl_FragColor.a;
#endif`,bf=`vec4 mvPosition = vec4( transformed, 1.0 );
#ifdef USE_BATCHING
	mvPosition = batchingMatrix * mvPosition;
#endif
#ifdef USE_INSTANCING
	mvPosition = instanceMatrix * mvPosition;
#endif
mvPosition = modelViewMatrix * mvPosition;
gl_Position = projectionMatrix * mvPosition;`,Tf=`#ifdef DITHERING
	gl_FragColor.rgb = dithering( gl_FragColor.rgb );
#endif`,Ef=`#ifdef DITHERING
	vec3 dithering( vec3 color ) {
		float grid_position = rand( gl_FragCoord.xy );
		vec3 dither_shift_RGB = vec3( 0.25 / 255.0, -0.25 / 255.0, 0.25 / 255.0 );
		dither_shift_RGB = mix( 2.0 * dither_shift_RGB, -2.0 * dither_shift_RGB, grid_position );
		return color + dither_shift_RGB;
	}
#endif`,wf=`float roughnessFactor = roughness;
#ifdef USE_ROUGHNESSMAP
	vec4 texelRoughness = texture2D( roughnessMap, vRoughnessMapUv );
	roughnessFactor *= texelRoughness.g;
#endif`,Af=`#ifdef USE_ROUGHNESSMAP
	uniform sampler2D roughnessMap;
#endif`,Cf=`#if NUM_SPOT_LIGHT_COORDS > 0
	varying vec4 vSpotLightCoord[ NUM_SPOT_LIGHT_COORDS ];
#endif
#if NUM_SPOT_LIGHT_MAPS > 0
	uniform sampler2D spotLightMap[ NUM_SPOT_LIGHT_MAPS ];
#endif
#ifdef USE_SHADOWMAP
	#if NUM_DIR_LIGHT_SHADOWS > 0
		uniform sampler2D directionalShadowMap[ NUM_DIR_LIGHT_SHADOWS ];
		varying vec4 vDirectionalShadowCoord[ NUM_DIR_LIGHT_SHADOWS ];
		struct DirectionalLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
		};
		uniform DirectionalLightShadow directionalLightShadows[ NUM_DIR_LIGHT_SHADOWS ];
	#endif
	#if NUM_SPOT_LIGHT_SHADOWS > 0
		uniform sampler2D spotShadowMap[ NUM_SPOT_LIGHT_SHADOWS ];
		struct SpotLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
		};
		uniform SpotLightShadow spotLightShadows[ NUM_SPOT_LIGHT_SHADOWS ];
	#endif
	#if NUM_POINT_LIGHT_SHADOWS > 0
		uniform sampler2D pointShadowMap[ NUM_POINT_LIGHT_SHADOWS ];
		varying vec4 vPointShadowCoord[ NUM_POINT_LIGHT_SHADOWS ];
		struct PointLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
			float shadowCameraNear;
			float shadowCameraFar;
		};
		uniform PointLightShadow pointLightShadows[ NUM_POINT_LIGHT_SHADOWS ];
	#endif
	float texture2DCompare( sampler2D depths, vec2 uv, float compare ) {
		float depth = unpackRGBAToDepth( texture2D( depths, uv ) );
		#ifdef USE_REVERSED_DEPTH_BUFFER
			return step( depth, compare );
		#else
			return step( compare, depth );
		#endif
	}
	vec2 texture2DDistribution( sampler2D shadow, vec2 uv ) {
		return unpackRGBATo2Half( texture2D( shadow, uv ) );
	}
	float VSMShadow( sampler2D shadow, vec2 uv, float compare ) {
		float occlusion = 1.0;
		vec2 distribution = texture2DDistribution( shadow, uv );
		#ifdef USE_REVERSED_DEPTH_BUFFER
			float hard_shadow = step( distribution.x, compare );
		#else
			float hard_shadow = step( compare, distribution.x );
		#endif
		if ( hard_shadow != 1.0 ) {
			float distance = compare - distribution.x;
			float variance = max( 0.00000, distribution.y * distribution.y );
			float softness_probability = variance / (variance + distance * distance );			softness_probability = clamp( ( softness_probability - 0.3 ) / ( 0.95 - 0.3 ), 0.0, 1.0 );			occlusion = clamp( max( hard_shadow, softness_probability ), 0.0, 1.0 );
		}
		return occlusion;
	}
	float getShadow( sampler2D shadowMap, vec2 shadowMapSize, float shadowIntensity, float shadowBias, float shadowRadius, vec4 shadowCoord ) {
		float shadow = 1.0;
		shadowCoord.xyz /= shadowCoord.w;
		shadowCoord.z += shadowBias;
		bool inFrustum = shadowCoord.x >= 0.0 && shadowCoord.x <= 1.0 && shadowCoord.y >= 0.0 && shadowCoord.y <= 1.0;
		bool frustumTest = inFrustum && shadowCoord.z <= 1.0;
		if ( frustumTest ) {
		#if defined( SHADOWMAP_TYPE_PCF )
			vec2 texelSize = vec2( 1.0 ) / shadowMapSize;
			float dx0 = - texelSize.x * shadowRadius;
			float dy0 = - texelSize.y * shadowRadius;
			float dx1 = + texelSize.x * shadowRadius;
			float dy1 = + texelSize.y * shadowRadius;
			float dx2 = dx0 / 2.0;
			float dy2 = dy0 / 2.0;
			float dx3 = dx1 / 2.0;
			float dy3 = dy1 / 2.0;
			shadow = (
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx0, dy0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( 0.0, dy0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx1, dy0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx2, dy2 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( 0.0, dy2 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx3, dy2 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx0, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx2, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy, shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx3, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx1, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx2, dy3 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( 0.0, dy3 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx3, dy3 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx0, dy1 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( 0.0, dy1 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx1, dy1 ), shadowCoord.z )
			) * ( 1.0 / 17.0 );
		#elif defined( SHADOWMAP_TYPE_PCF_SOFT )
			vec2 texelSize = vec2( 1.0 ) / shadowMapSize;
			float dx = texelSize.x;
			float dy = texelSize.y;
			vec2 uv = shadowCoord.xy;
			vec2 f = fract( uv * shadowMapSize + 0.5 );
			uv -= f * texelSize;
			shadow = (
				texture2DCompare( shadowMap, uv, shadowCoord.z ) +
				texture2DCompare( shadowMap, uv + vec2( dx, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, uv + vec2( 0.0, dy ), shadowCoord.z ) +
				texture2DCompare( shadowMap, uv + texelSize, shadowCoord.z ) +
				mix( texture2DCompare( shadowMap, uv + vec2( -dx, 0.0 ), shadowCoord.z ),
					 texture2DCompare( shadowMap, uv + vec2( 2.0 * dx, 0.0 ), shadowCoord.z ),
					 f.x ) +
				mix( texture2DCompare( shadowMap, uv + vec2( -dx, dy ), shadowCoord.z ),
					 texture2DCompare( shadowMap, uv + vec2( 2.0 * dx, dy ), shadowCoord.z ),
					 f.x ) +
				mix( texture2DCompare( shadowMap, uv + vec2( 0.0, -dy ), shadowCoord.z ),
					 texture2DCompare( shadowMap, uv + vec2( 0.0, 2.0 * dy ), shadowCoord.z ),
					 f.y ) +
				mix( texture2DCompare( shadowMap, uv + vec2( dx, -dy ), shadowCoord.z ),
					 texture2DCompare( shadowMap, uv + vec2( dx, 2.0 * dy ), shadowCoord.z ),
					 f.y ) +
				mix( mix( texture2DCompare( shadowMap, uv + vec2( -dx, -dy ), shadowCoord.z ),
						  texture2DCompare( shadowMap, uv + vec2( 2.0 * dx, -dy ), shadowCoord.z ),
						  f.x ),
					 mix( texture2DCompare( shadowMap, uv + vec2( -dx, 2.0 * dy ), shadowCoord.z ),
						  texture2DCompare( shadowMap, uv + vec2( 2.0 * dx, 2.0 * dy ), shadowCoord.z ),
						  f.x ),
					 f.y )
			) * ( 1.0 / 9.0 );
		#elif defined( SHADOWMAP_TYPE_VSM )
			shadow = VSMShadow( shadowMap, shadowCoord.xy, shadowCoord.z );
		#else
			shadow = texture2DCompare( shadowMap, shadowCoord.xy, shadowCoord.z );
		#endif
		}
		return mix( 1.0, shadow, shadowIntensity );
	}
	vec2 cubeToUV( vec3 v, float texelSizeY ) {
		vec3 absV = abs( v );
		float scaleToCube = 1.0 / max( absV.x, max( absV.y, absV.z ) );
		absV *= scaleToCube;
		v *= scaleToCube * ( 1.0 - 2.0 * texelSizeY );
		vec2 planar = v.xy;
		float almostATexel = 1.5 * texelSizeY;
		float almostOne = 1.0 - almostATexel;
		if ( absV.z >= almostOne ) {
			if ( v.z > 0.0 )
				planar.x = 4.0 - v.x;
		} else if ( absV.x >= almostOne ) {
			float signX = sign( v.x );
			planar.x = v.z * signX + 2.0 * signX;
		} else if ( absV.y >= almostOne ) {
			float signY = sign( v.y );
			planar.x = v.x + 2.0 * signY + 2.0;
			planar.y = v.z * signY - 2.0;
		}
		return vec2( 0.125, 0.25 ) * planar + vec2( 0.375, 0.75 );
	}
	float getPointShadow( sampler2D shadowMap, vec2 shadowMapSize, float shadowIntensity, float shadowBias, float shadowRadius, vec4 shadowCoord, float shadowCameraNear, float shadowCameraFar ) {
		float shadow = 1.0;
		vec3 lightToPosition = shadowCoord.xyz;
		
		float lightToPositionLength = length( lightToPosition );
		if ( lightToPositionLength - shadowCameraFar <= 0.0 && lightToPositionLength - shadowCameraNear >= 0.0 ) {
			float dp = ( lightToPositionLength - shadowCameraNear ) / ( shadowCameraFar - shadowCameraNear );			dp += shadowBias;
			vec3 bd3D = normalize( lightToPosition );
			vec2 texelSize = vec2( 1.0 ) / ( shadowMapSize * vec2( 4.0, 2.0 ) );
			#if defined( SHADOWMAP_TYPE_PCF ) || defined( SHADOWMAP_TYPE_PCF_SOFT ) || defined( SHADOWMAP_TYPE_VSM )
				vec2 offset = vec2( - 1, 1 ) * shadowRadius * texelSize.y;
				shadow = (
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.xyy, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.yyy, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.xyx, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.yyx, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.xxy, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.yxy, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.xxx, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.yxx, texelSize.y ), dp )
				) * ( 1.0 / 9.0 );
			#else
				shadow = texture2DCompare( shadowMap, cubeToUV( bd3D, texelSize.y ), dp );
			#endif
		}
		return mix( 1.0, shadow, shadowIntensity );
	}
#endif`,Rf=`#if NUM_SPOT_LIGHT_COORDS > 0
	uniform mat4 spotLightMatrix[ NUM_SPOT_LIGHT_COORDS ];
	varying vec4 vSpotLightCoord[ NUM_SPOT_LIGHT_COORDS ];
#endif
#ifdef USE_SHADOWMAP
	#if NUM_DIR_LIGHT_SHADOWS > 0
		uniform mat4 directionalShadowMatrix[ NUM_DIR_LIGHT_SHADOWS ];
		varying vec4 vDirectionalShadowCoord[ NUM_DIR_LIGHT_SHADOWS ];
		struct DirectionalLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
		};
		uniform DirectionalLightShadow directionalLightShadows[ NUM_DIR_LIGHT_SHADOWS ];
	#endif
	#if NUM_SPOT_LIGHT_SHADOWS > 0
		struct SpotLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
		};
		uniform SpotLightShadow spotLightShadows[ NUM_SPOT_LIGHT_SHADOWS ];
	#endif
	#if NUM_POINT_LIGHT_SHADOWS > 0
		uniform mat4 pointShadowMatrix[ NUM_POINT_LIGHT_SHADOWS ];
		varying vec4 vPointShadowCoord[ NUM_POINT_LIGHT_SHADOWS ];
		struct PointLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
			float shadowCameraNear;
			float shadowCameraFar;
		};
		uniform PointLightShadow pointLightShadows[ NUM_POINT_LIGHT_SHADOWS ];
	#endif
#endif`,If=`#if ( defined( USE_SHADOWMAP ) && ( NUM_DIR_LIGHT_SHADOWS > 0 || NUM_POINT_LIGHT_SHADOWS > 0 ) ) || ( NUM_SPOT_LIGHT_COORDS > 0 )
	vec3 shadowWorldNormal = inverseTransformDirection( transformedNormal, viewMatrix );
	vec4 shadowWorldPosition;
#endif
#if defined( USE_SHADOWMAP )
	#if NUM_DIR_LIGHT_SHADOWS > 0
		#pragma unroll_loop_start
		for ( int i = 0; i < NUM_DIR_LIGHT_SHADOWS; i ++ ) {
			shadowWorldPosition = worldPosition + vec4( shadowWorldNormal * directionalLightShadows[ i ].shadowNormalBias, 0 );
			vDirectionalShadowCoord[ i ] = directionalShadowMatrix[ i ] * shadowWorldPosition;
		}
		#pragma unroll_loop_end
	#endif
	#if NUM_POINT_LIGHT_SHADOWS > 0
		#pragma unroll_loop_start
		for ( int i = 0; i < NUM_POINT_LIGHT_SHADOWS; i ++ ) {
			shadowWorldPosition = worldPosition + vec4( shadowWorldNormal * pointLightShadows[ i ].shadowNormalBias, 0 );
			vPointShadowCoord[ i ] = pointShadowMatrix[ i ] * shadowWorldPosition;
		}
		#pragma unroll_loop_end
	#endif
#endif
#if NUM_SPOT_LIGHT_COORDS > 0
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_SPOT_LIGHT_COORDS; i ++ ) {
		shadowWorldPosition = worldPosition;
		#if ( defined( USE_SHADOWMAP ) && UNROLLED_LOOP_INDEX < NUM_SPOT_LIGHT_SHADOWS )
			shadowWorldPosition.xyz += shadowWorldNormal * spotLightShadows[ i ].shadowNormalBias;
		#endif
		vSpotLightCoord[ i ] = spotLightMatrix[ i ] * shadowWorldPosition;
	}
	#pragma unroll_loop_end
#endif`,Pf=`float getShadowMask() {
	float shadow = 1.0;
	#ifdef USE_SHADOWMAP
	#if NUM_DIR_LIGHT_SHADOWS > 0
	DirectionalLightShadow directionalLight;
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_DIR_LIGHT_SHADOWS; i ++ ) {
		directionalLight = directionalLightShadows[ i ];
		shadow *= receiveShadow ? getShadow( directionalShadowMap[ i ], directionalLight.shadowMapSize, directionalLight.shadowIntensity, directionalLight.shadowBias, directionalLight.shadowRadius, vDirectionalShadowCoord[ i ] ) : 1.0;
	}
	#pragma unroll_loop_end
	#endif
	#if NUM_SPOT_LIGHT_SHADOWS > 0
	SpotLightShadow spotLight;
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_SPOT_LIGHT_SHADOWS; i ++ ) {
		spotLight = spotLightShadows[ i ];
		shadow *= receiveShadow ? getShadow( spotShadowMap[ i ], spotLight.shadowMapSize, spotLight.shadowIntensity, spotLight.shadowBias, spotLight.shadowRadius, vSpotLightCoord[ i ] ) : 1.0;
	}
	#pragma unroll_loop_end
	#endif
	#if NUM_POINT_LIGHT_SHADOWS > 0
	PointLightShadow pointLight;
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_POINT_LIGHT_SHADOWS; i ++ ) {
		pointLight = pointLightShadows[ i ];
		shadow *= receiveShadow ? getPointShadow( pointShadowMap[ i ], pointLight.shadowMapSize, pointLight.shadowIntensity, pointLight.shadowBias, pointLight.shadowRadius, vPointShadowCoord[ i ], pointLight.shadowCameraNear, pointLight.shadowCameraFar ) : 1.0;
	}
	#pragma unroll_loop_end
	#endif
	#endif
	return shadow;
}`,Lf=`#ifdef USE_SKINNING
	mat4 boneMatX = getBoneMatrix( skinIndex.x );
	mat4 boneMatY = getBoneMatrix( skinIndex.y );
	mat4 boneMatZ = getBoneMatrix( skinIndex.z );
	mat4 boneMatW = getBoneMatrix( skinIndex.w );
#endif`,Df=`#ifdef USE_SKINNING
	uniform mat4 bindMatrix;
	uniform mat4 bindMatrixInverse;
	uniform highp sampler2D boneTexture;
	mat4 getBoneMatrix( const in float i ) {
		int size = textureSize( boneTexture, 0 ).x;
		int j = int( i ) * 4;
		int x = j % size;
		int y = j / size;
		vec4 v1 = texelFetch( boneTexture, ivec2( x, y ), 0 );
		vec4 v2 = texelFetch( boneTexture, ivec2( x + 1, y ), 0 );
		vec4 v3 = texelFetch( boneTexture, ivec2( x + 2, y ), 0 );
		vec4 v4 = texelFetch( boneTexture, ivec2( x + 3, y ), 0 );
		return mat4( v1, v2, v3, v4 );
	}
#endif`,Uf=`#ifdef USE_SKINNING
	vec4 skinVertex = bindMatrix * vec4( transformed, 1.0 );
	vec4 skinned = vec4( 0.0 );
	skinned += boneMatX * skinVertex * skinWeight.x;
	skinned += boneMatY * skinVertex * skinWeight.y;
	skinned += boneMatZ * skinVertex * skinWeight.z;
	skinned += boneMatW * skinVertex * skinWeight.w;
	transformed = ( bindMatrixInverse * skinned ).xyz;
#endif`,Nf=`#ifdef USE_SKINNING
	mat4 skinMatrix = mat4( 0.0 );
	skinMatrix += skinWeight.x * boneMatX;
	skinMatrix += skinWeight.y * boneMatY;
	skinMatrix += skinWeight.z * boneMatZ;
	skinMatrix += skinWeight.w * boneMatW;
	skinMatrix = bindMatrixInverse * skinMatrix * bindMatrix;
	objectNormal = vec4( skinMatrix * vec4( objectNormal, 0.0 ) ).xyz;
	#ifdef USE_TANGENT
		objectTangent = vec4( skinMatrix * vec4( objectTangent, 0.0 ) ).xyz;
	#endif
#endif`,Ff=`float specularStrength;
#ifdef USE_SPECULARMAP
	vec4 texelSpecular = texture2D( specularMap, vSpecularMapUv );
	specularStrength = texelSpecular.r;
#else
	specularStrength = 1.0;
#endif`,Of=`#ifdef USE_SPECULARMAP
	uniform sampler2D specularMap;
#endif`,Bf=`#if defined( TONE_MAPPING )
	gl_FragColor.rgb = toneMapping( gl_FragColor.rgb );
#endif`,zf=`#ifndef saturate
#define saturate( a ) clamp( a, 0.0, 1.0 )
#endif
uniform float toneMappingExposure;
vec3 LinearToneMapping( vec3 color ) {
	return saturate( toneMappingExposure * color );
}
vec3 ReinhardToneMapping( vec3 color ) {
	color *= toneMappingExposure;
	return saturate( color / ( vec3( 1.0 ) + color ) );
}
vec3 CineonToneMapping( vec3 color ) {
	color *= toneMappingExposure;
	color = max( vec3( 0.0 ), color - 0.004 );
	return pow( ( color * ( 6.2 * color + 0.5 ) ) / ( color * ( 6.2 * color + 1.7 ) + 0.06 ), vec3( 2.2 ) );
}
vec3 RRTAndODTFit( vec3 v ) {
	vec3 a = v * ( v + 0.0245786 ) - 0.000090537;
	vec3 b = v * ( 0.983729 * v + 0.4329510 ) + 0.238081;
	return a / b;
}
vec3 ACESFilmicToneMapping( vec3 color ) {
	const mat3 ACESInputMat = mat3(
		vec3( 0.59719, 0.07600, 0.02840 ),		vec3( 0.35458, 0.90834, 0.13383 ),
		vec3( 0.04823, 0.01566, 0.83777 )
	);
	const mat3 ACESOutputMat = mat3(
		vec3(  1.60475, -0.10208, -0.00327 ),		vec3( -0.53108,  1.10813, -0.07276 ),
		vec3( -0.07367, -0.00605,  1.07602 )
	);
	color *= toneMappingExposure / 0.6;
	color = ACESInputMat * color;
	color = RRTAndODTFit( color );
	color = ACESOutputMat * color;
	return saturate( color );
}
const mat3 LINEAR_REC2020_TO_LINEAR_SRGB = mat3(
	vec3( 1.6605, - 0.1246, - 0.0182 ),
	vec3( - 0.5876, 1.1329, - 0.1006 ),
	vec3( - 0.0728, - 0.0083, 1.1187 )
);
const mat3 LINEAR_SRGB_TO_LINEAR_REC2020 = mat3(
	vec3( 0.6274, 0.0691, 0.0164 ),
	vec3( 0.3293, 0.9195, 0.0880 ),
	vec3( 0.0433, 0.0113, 0.8956 )
);
vec3 agxDefaultContrastApprox( vec3 x ) {
	vec3 x2 = x * x;
	vec3 x4 = x2 * x2;
	return + 15.5 * x4 * x2
		- 40.14 * x4 * x
		+ 31.96 * x4
		- 6.868 * x2 * x
		+ 0.4298 * x2
		+ 0.1191 * x
		- 0.00232;
}
vec3 AgXToneMapping( vec3 color ) {
	const mat3 AgXInsetMatrix = mat3(
		vec3( 0.856627153315983, 0.137318972929847, 0.11189821299995 ),
		vec3( 0.0951212405381588, 0.761241990602591, 0.0767994186031903 ),
		vec3( 0.0482516061458583, 0.101439036467562, 0.811302368396859 )
	);
	const mat3 AgXOutsetMatrix = mat3(
		vec3( 1.1271005818144368, - 0.1413297634984383, - 0.14132976349843826 ),
		vec3( - 0.11060664309660323, 1.157823702216272, - 0.11060664309660294 ),
		vec3( - 0.016493938717834573, - 0.016493938717834257, 1.2519364065950405 )
	);
	const float AgxMinEv = - 12.47393;	const float AgxMaxEv = 4.026069;
	color *= toneMappingExposure;
	color = LINEAR_SRGB_TO_LINEAR_REC2020 * color;
	color = AgXInsetMatrix * color;
	color = max( color, 1e-10 );	color = log2( color );
	color = ( color - AgxMinEv ) / ( AgxMaxEv - AgxMinEv );
	color = clamp( color, 0.0, 1.0 );
	color = agxDefaultContrastApprox( color );
	color = AgXOutsetMatrix * color;
	color = pow( max( vec3( 0.0 ), color ), vec3( 2.2 ) );
	color = LINEAR_REC2020_TO_LINEAR_SRGB * color;
	color = clamp( color, 0.0, 1.0 );
	return color;
}
vec3 NeutralToneMapping( vec3 color ) {
	const float StartCompression = 0.8 - 0.04;
	const float Desaturation = 0.15;
	color *= toneMappingExposure;
	float x = min( color.r, min( color.g, color.b ) );
	float offset = x < 0.08 ? x - 6.25 * x * x : 0.04;
	color -= offset;
	float peak = max( color.r, max( color.g, color.b ) );
	if ( peak < StartCompression ) return color;
	float d = 1. - StartCompression;
	float newPeak = 1. - d * d / ( peak + d - StartCompression );
	color *= newPeak / peak;
	float g = 1. - 1. / ( Desaturation * ( peak - newPeak ) + 1. );
	return mix( color, vec3( newPeak ), g );
}
vec3 CustomToneMapping( vec3 color ) { return color; }`,kf=`#ifdef USE_TRANSMISSION
	material.transmission = transmission;
	material.transmissionAlpha = 1.0;
	material.thickness = thickness;
	material.attenuationDistance = attenuationDistance;
	material.attenuationColor = attenuationColor;
	#ifdef USE_TRANSMISSIONMAP
		material.transmission *= texture2D( transmissionMap, vTransmissionMapUv ).r;
	#endif
	#ifdef USE_THICKNESSMAP
		material.thickness *= texture2D( thicknessMap, vThicknessMapUv ).g;
	#endif
	vec3 pos = vWorldPosition;
	vec3 v = normalize( cameraPosition - pos );
	vec3 n = inverseTransformDirection( normal, viewMatrix );
	vec4 transmitted = getIBLVolumeRefraction(
		n, v, material.roughness, material.diffuseColor, material.specularColor, material.specularF90,
		pos, modelMatrix, viewMatrix, projectionMatrix, material.dispersion, material.ior, material.thickness,
		material.attenuationColor, material.attenuationDistance );
	material.transmissionAlpha = mix( material.transmissionAlpha, transmitted.a, material.transmission );
	totalDiffuse = mix( totalDiffuse, transmitted.rgb, material.transmission );
#endif`,Vf=`#ifdef USE_TRANSMISSION
	uniform float transmission;
	uniform float thickness;
	uniform float attenuationDistance;
	uniform vec3 attenuationColor;
	#ifdef USE_TRANSMISSIONMAP
		uniform sampler2D transmissionMap;
	#endif
	#ifdef USE_THICKNESSMAP
		uniform sampler2D thicknessMap;
	#endif
	uniform vec2 transmissionSamplerSize;
	uniform sampler2D transmissionSamplerMap;
	uniform mat4 modelMatrix;
	uniform mat4 projectionMatrix;
	varying vec3 vWorldPosition;
	float w0( float a ) {
		return ( 1.0 / 6.0 ) * ( a * ( a * ( - a + 3.0 ) - 3.0 ) + 1.0 );
	}
	float w1( float a ) {
		return ( 1.0 / 6.0 ) * ( a *  a * ( 3.0 * a - 6.0 ) + 4.0 );
	}
	float w2( float a ){
		return ( 1.0 / 6.0 ) * ( a * ( a * ( - 3.0 * a + 3.0 ) + 3.0 ) + 1.0 );
	}
	float w3( float a ) {
		return ( 1.0 / 6.0 ) * ( a * a * a );
	}
	float g0( float a ) {
		return w0( a ) + w1( a );
	}
	float g1( float a ) {
		return w2( a ) + w3( a );
	}
	float h0( float a ) {
		return - 1.0 + w1( a ) / ( w0( a ) + w1( a ) );
	}
	float h1( float a ) {
		return 1.0 + w3( a ) / ( w2( a ) + w3( a ) );
	}
	vec4 bicubic( sampler2D tex, vec2 uv, vec4 texelSize, float lod ) {
		uv = uv * texelSize.zw + 0.5;
		vec2 iuv = floor( uv );
		vec2 fuv = fract( uv );
		float g0x = g0( fuv.x );
		float g1x = g1( fuv.x );
		float h0x = h0( fuv.x );
		float h1x = h1( fuv.x );
		float h0y = h0( fuv.y );
		float h1y = h1( fuv.y );
		vec2 p0 = ( vec2( iuv.x + h0x, iuv.y + h0y ) - 0.5 ) * texelSize.xy;
		vec2 p1 = ( vec2( iuv.x + h1x, iuv.y + h0y ) - 0.5 ) * texelSize.xy;
		vec2 p2 = ( vec2( iuv.x + h0x, iuv.y + h1y ) - 0.5 ) * texelSize.xy;
		vec2 p3 = ( vec2( iuv.x + h1x, iuv.y + h1y ) - 0.5 ) * texelSize.xy;
		return g0( fuv.y ) * ( g0x * textureLod( tex, p0, lod ) + g1x * textureLod( tex, p1, lod ) ) +
			g1( fuv.y ) * ( g0x * textureLod( tex, p2, lod ) + g1x * textureLod( tex, p3, lod ) );
	}
	vec4 textureBicubic( sampler2D sampler, vec2 uv, float lod ) {
		vec2 fLodSize = vec2( textureSize( sampler, int( lod ) ) );
		vec2 cLodSize = vec2( textureSize( sampler, int( lod + 1.0 ) ) );
		vec2 fLodSizeInv = 1.0 / fLodSize;
		vec2 cLodSizeInv = 1.0 / cLodSize;
		vec4 fSample = bicubic( sampler, uv, vec4( fLodSizeInv, fLodSize ), floor( lod ) );
		vec4 cSample = bicubic( sampler, uv, vec4( cLodSizeInv, cLodSize ), ceil( lod ) );
		return mix( fSample, cSample, fract( lod ) );
	}
	vec3 getVolumeTransmissionRay( const in vec3 n, const in vec3 v, const in float thickness, const in float ior, const in mat4 modelMatrix ) {
		vec3 refractionVector = refract( - v, normalize( n ), 1.0 / ior );
		vec3 modelScale;
		modelScale.x = length( vec3( modelMatrix[ 0 ].xyz ) );
		modelScale.y = length( vec3( modelMatrix[ 1 ].xyz ) );
		modelScale.z = length( vec3( modelMatrix[ 2 ].xyz ) );
		return normalize( refractionVector ) * thickness * modelScale;
	}
	float applyIorToRoughness( const in float roughness, const in float ior ) {
		return roughness * clamp( ior * 2.0 - 2.0, 0.0, 1.0 );
	}
	vec4 getTransmissionSample( const in vec2 fragCoord, const in float roughness, const in float ior ) {
		float lod = log2( transmissionSamplerSize.x ) * applyIorToRoughness( roughness, ior );
		return textureBicubic( transmissionSamplerMap, fragCoord.xy, lod );
	}
	vec3 volumeAttenuation( const in float transmissionDistance, const in vec3 attenuationColor, const in float attenuationDistance ) {
		if ( isinf( attenuationDistance ) ) {
			return vec3( 1.0 );
		} else {
			vec3 attenuationCoefficient = -log( attenuationColor ) / attenuationDistance;
			vec3 transmittance = exp( - attenuationCoefficient * transmissionDistance );			return transmittance;
		}
	}
	vec4 getIBLVolumeRefraction( const in vec3 n, const in vec3 v, const in float roughness, const in vec3 diffuseColor,
		const in vec3 specularColor, const in float specularF90, const in vec3 position, const in mat4 modelMatrix,
		const in mat4 viewMatrix, const in mat4 projMatrix, const in float dispersion, const in float ior, const in float thickness,
		const in vec3 attenuationColor, const in float attenuationDistance ) {
		vec4 transmittedLight;
		vec3 transmittance;
		#ifdef USE_DISPERSION
			float halfSpread = ( ior - 1.0 ) * 0.025 * dispersion;
			vec3 iors = vec3( ior - halfSpread, ior, ior + halfSpread );
			for ( int i = 0; i < 3; i ++ ) {
				vec3 transmissionRay = getVolumeTransmissionRay( n, v, thickness, iors[ i ], modelMatrix );
				vec3 refractedRayExit = position + transmissionRay;
				vec4 ndcPos = projMatrix * viewMatrix * vec4( refractedRayExit, 1.0 );
				vec2 refractionCoords = ndcPos.xy / ndcPos.w;
				refractionCoords += 1.0;
				refractionCoords /= 2.0;
				vec4 transmissionSample = getTransmissionSample( refractionCoords, roughness, iors[ i ] );
				transmittedLight[ i ] = transmissionSample[ i ];
				transmittedLight.a += transmissionSample.a;
				transmittance[ i ] = diffuseColor[ i ] * volumeAttenuation( length( transmissionRay ), attenuationColor, attenuationDistance )[ i ];
			}
			transmittedLight.a /= 3.0;
		#else
			vec3 transmissionRay = getVolumeTransmissionRay( n, v, thickness, ior, modelMatrix );
			vec3 refractedRayExit = position + transmissionRay;
			vec4 ndcPos = projMatrix * viewMatrix * vec4( refractedRayExit, 1.0 );
			vec2 refractionCoords = ndcPos.xy / ndcPos.w;
			refractionCoords += 1.0;
			refractionCoords /= 2.0;
			transmittedLight = getTransmissionSample( refractionCoords, roughness, ior );
			transmittance = diffuseColor * volumeAttenuation( length( transmissionRay ), attenuationColor, attenuationDistance );
		#endif
		vec3 attenuatedColor = transmittance * transmittedLight.rgb;
		vec3 F = EnvironmentBRDF( n, v, specularColor, specularF90, roughness );
		float transmittanceFactor = ( transmittance.r + transmittance.g + transmittance.b ) / 3.0;
		return vec4( ( 1.0 - F ) * attenuatedColor, 1.0 - ( 1.0 - transmittedLight.a ) * transmittanceFactor );
	}
#endif`,Hf=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
	varying vec2 vUv;
#endif
#ifdef USE_MAP
	varying vec2 vMapUv;
#endif
#ifdef USE_ALPHAMAP
	varying vec2 vAlphaMapUv;
#endif
#ifdef USE_LIGHTMAP
	varying vec2 vLightMapUv;
#endif
#ifdef USE_AOMAP
	varying vec2 vAoMapUv;
#endif
#ifdef USE_BUMPMAP
	varying vec2 vBumpMapUv;
#endif
#ifdef USE_NORMALMAP
	varying vec2 vNormalMapUv;
#endif
#ifdef USE_EMISSIVEMAP
	varying vec2 vEmissiveMapUv;
#endif
#ifdef USE_METALNESSMAP
	varying vec2 vMetalnessMapUv;
#endif
#ifdef USE_ROUGHNESSMAP
	varying vec2 vRoughnessMapUv;
#endif
#ifdef USE_ANISOTROPYMAP
	varying vec2 vAnisotropyMapUv;
#endif
#ifdef USE_CLEARCOATMAP
	varying vec2 vClearcoatMapUv;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	varying vec2 vClearcoatNormalMapUv;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	varying vec2 vClearcoatRoughnessMapUv;
#endif
#ifdef USE_IRIDESCENCEMAP
	varying vec2 vIridescenceMapUv;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	varying vec2 vIridescenceThicknessMapUv;
#endif
#ifdef USE_SHEEN_COLORMAP
	varying vec2 vSheenColorMapUv;
#endif
#ifdef USE_SHEEN_ROUGHNESSMAP
	varying vec2 vSheenRoughnessMapUv;
#endif
#ifdef USE_SPECULARMAP
	varying vec2 vSpecularMapUv;
#endif
#ifdef USE_SPECULAR_COLORMAP
	varying vec2 vSpecularColorMapUv;
#endif
#ifdef USE_SPECULAR_INTENSITYMAP
	varying vec2 vSpecularIntensityMapUv;
#endif
#ifdef USE_TRANSMISSIONMAP
	uniform mat3 transmissionMapTransform;
	varying vec2 vTransmissionMapUv;
#endif
#ifdef USE_THICKNESSMAP
	uniform mat3 thicknessMapTransform;
	varying vec2 vThicknessMapUv;
#endif`,Gf=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
	varying vec2 vUv;
#endif
#ifdef USE_MAP
	uniform mat3 mapTransform;
	varying vec2 vMapUv;
#endif
#ifdef USE_ALPHAMAP
	uniform mat3 alphaMapTransform;
	varying vec2 vAlphaMapUv;
#endif
#ifdef USE_LIGHTMAP
	uniform mat3 lightMapTransform;
	varying vec2 vLightMapUv;
#endif
#ifdef USE_AOMAP
	uniform mat3 aoMapTransform;
	varying vec2 vAoMapUv;
#endif
#ifdef USE_BUMPMAP
	uniform mat3 bumpMapTransform;
	varying vec2 vBumpMapUv;
#endif
#ifdef USE_NORMALMAP
	uniform mat3 normalMapTransform;
	varying vec2 vNormalMapUv;
#endif
#ifdef USE_DISPLACEMENTMAP
	uniform mat3 displacementMapTransform;
	varying vec2 vDisplacementMapUv;
#endif
#ifdef USE_EMISSIVEMAP
	uniform mat3 emissiveMapTransform;
	varying vec2 vEmissiveMapUv;
#endif
#ifdef USE_METALNESSMAP
	uniform mat3 metalnessMapTransform;
	varying vec2 vMetalnessMapUv;
#endif
#ifdef USE_ROUGHNESSMAP
	uniform mat3 roughnessMapTransform;
	varying vec2 vRoughnessMapUv;
#endif
#ifdef USE_ANISOTROPYMAP
	uniform mat3 anisotropyMapTransform;
	varying vec2 vAnisotropyMapUv;
#endif
#ifdef USE_CLEARCOATMAP
	uniform mat3 clearcoatMapTransform;
	varying vec2 vClearcoatMapUv;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	uniform mat3 clearcoatNormalMapTransform;
	varying vec2 vClearcoatNormalMapUv;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	uniform mat3 clearcoatRoughnessMapTransform;
	varying vec2 vClearcoatRoughnessMapUv;
#endif
#ifdef USE_SHEEN_COLORMAP
	uniform mat3 sheenColorMapTransform;
	varying vec2 vSheenColorMapUv;
#endif
#ifdef USE_SHEEN_ROUGHNESSMAP
	uniform mat3 sheenRoughnessMapTransform;
	varying vec2 vSheenRoughnessMapUv;
#endif
#ifdef USE_IRIDESCENCEMAP
	uniform mat3 iridescenceMapTransform;
	varying vec2 vIridescenceMapUv;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	uniform mat3 iridescenceThicknessMapTransform;
	varying vec2 vIridescenceThicknessMapUv;
#endif
#ifdef USE_SPECULARMAP
	uniform mat3 specularMapTransform;
	varying vec2 vSpecularMapUv;
#endif
#ifdef USE_SPECULAR_COLORMAP
	uniform mat3 specularColorMapTransform;
	varying vec2 vSpecularColorMapUv;
#endif
#ifdef USE_SPECULAR_INTENSITYMAP
	uniform mat3 specularIntensityMapTransform;
	varying vec2 vSpecularIntensityMapUv;
#endif
#ifdef USE_TRANSMISSIONMAP
	uniform mat3 transmissionMapTransform;
	varying vec2 vTransmissionMapUv;
#endif
#ifdef USE_THICKNESSMAP
	uniform mat3 thicknessMapTransform;
	varying vec2 vThicknessMapUv;
#endif`,Wf=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
	vUv = vec3( uv, 1 ).xy;
#endif
#ifdef USE_MAP
	vMapUv = ( mapTransform * vec3( MAP_UV, 1 ) ).xy;
#endif
#ifdef USE_ALPHAMAP
	vAlphaMapUv = ( alphaMapTransform * vec3( ALPHAMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_LIGHTMAP
	vLightMapUv = ( lightMapTransform * vec3( LIGHTMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_AOMAP
	vAoMapUv = ( aoMapTransform * vec3( AOMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_BUMPMAP
	vBumpMapUv = ( bumpMapTransform * vec3( BUMPMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_NORMALMAP
	vNormalMapUv = ( normalMapTransform * vec3( NORMALMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_DISPLACEMENTMAP
	vDisplacementMapUv = ( displacementMapTransform * vec3( DISPLACEMENTMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_EMISSIVEMAP
	vEmissiveMapUv = ( emissiveMapTransform * vec3( EMISSIVEMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_METALNESSMAP
	vMetalnessMapUv = ( metalnessMapTransform * vec3( METALNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_ROUGHNESSMAP
	vRoughnessMapUv = ( roughnessMapTransform * vec3( ROUGHNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_ANISOTROPYMAP
	vAnisotropyMapUv = ( anisotropyMapTransform * vec3( ANISOTROPYMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_CLEARCOATMAP
	vClearcoatMapUv = ( clearcoatMapTransform * vec3( CLEARCOATMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	vClearcoatNormalMapUv = ( clearcoatNormalMapTransform * vec3( CLEARCOAT_NORMALMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	vClearcoatRoughnessMapUv = ( clearcoatRoughnessMapTransform * vec3( CLEARCOAT_ROUGHNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_IRIDESCENCEMAP
	vIridescenceMapUv = ( iridescenceMapTransform * vec3( IRIDESCENCEMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	vIridescenceThicknessMapUv = ( iridescenceThicknessMapTransform * vec3( IRIDESCENCE_THICKNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SHEEN_COLORMAP
	vSheenColorMapUv = ( sheenColorMapTransform * vec3( SHEEN_COLORMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SHEEN_ROUGHNESSMAP
	vSheenRoughnessMapUv = ( sheenRoughnessMapTransform * vec3( SHEEN_ROUGHNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SPECULARMAP
	vSpecularMapUv = ( specularMapTransform * vec3( SPECULARMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SPECULAR_COLORMAP
	vSpecularColorMapUv = ( specularColorMapTransform * vec3( SPECULAR_COLORMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SPECULAR_INTENSITYMAP
	vSpecularIntensityMapUv = ( specularIntensityMapTransform * vec3( SPECULAR_INTENSITYMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_TRANSMISSIONMAP
	vTransmissionMapUv = ( transmissionMapTransform * vec3( TRANSMISSIONMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_THICKNESSMAP
	vThicknessMapUv = ( thicknessMapTransform * vec3( THICKNESSMAP_UV, 1 ) ).xy;
#endif`,Xf=`#if defined( USE_ENVMAP ) || defined( DISTANCE ) || defined ( USE_SHADOWMAP ) || defined ( USE_TRANSMISSION ) || NUM_SPOT_LIGHT_COORDS > 0
	vec4 worldPosition = vec4( transformed, 1.0 );
	#ifdef USE_BATCHING
		worldPosition = batchingMatrix * worldPosition;
	#endif
	#ifdef USE_INSTANCING
		worldPosition = instanceMatrix * worldPosition;
	#endif
	worldPosition = modelMatrix * worldPosition;
#endif`,qf=`varying vec2 vUv;
uniform mat3 uvTransform;
void main() {
	vUv = ( uvTransform * vec3( uv, 1 ) ).xy;
	gl_Position = vec4( position.xy, 1.0, 1.0 );
}`,Yf=`uniform sampler2D t2D;
uniform float backgroundIntensity;
varying vec2 vUv;
void main() {
	vec4 texColor = texture2D( t2D, vUv );
	#ifdef DECODE_VIDEO_TEXTURE
		texColor = vec4( mix( pow( texColor.rgb * 0.9478672986 + vec3( 0.0521327014 ), vec3( 2.4 ) ), texColor.rgb * 0.0773993808, vec3( lessThanEqual( texColor.rgb, vec3( 0.04045 ) ) ) ), texColor.w );
	#endif
	texColor.rgb *= backgroundIntensity;
	gl_FragColor = texColor;
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,Zf=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
	gl_Position.z = gl_Position.w;
}`,Jf=`#ifdef ENVMAP_TYPE_CUBE
	uniform samplerCube envMap;
#elif defined( ENVMAP_TYPE_CUBE_UV )
	uniform sampler2D envMap;
#endif
uniform float flipEnvMap;
uniform float backgroundBlurriness;
uniform float backgroundIntensity;
uniform mat3 backgroundRotation;
varying vec3 vWorldDirection;
#include <cube_uv_reflection_fragment>
void main() {
	#ifdef ENVMAP_TYPE_CUBE
		vec4 texColor = textureCube( envMap, backgroundRotation * vec3( flipEnvMap * vWorldDirection.x, vWorldDirection.yz ) );
	#elif defined( ENVMAP_TYPE_CUBE_UV )
		vec4 texColor = textureCubeUV( envMap, backgroundRotation * vWorldDirection, backgroundBlurriness );
	#else
		vec4 texColor = vec4( 0.0, 0.0, 0.0, 1.0 );
	#endif
	texColor.rgb *= backgroundIntensity;
	gl_FragColor = texColor;
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,$f=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
	gl_Position.z = gl_Position.w;
}`,Kf=`uniform samplerCube tCube;
uniform float tFlip;
uniform float opacity;
varying vec3 vWorldDirection;
void main() {
	vec4 texColor = textureCube( tCube, vec3( tFlip * vWorldDirection.x, vWorldDirection.yz ) );
	gl_FragColor = texColor;
	gl_FragColor.a *= opacity;
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,Qf=`#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
varying vec2 vHighPrecisionZW;
void main() {
	#include <uv_vertex>
	#include <batching_vertex>
	#include <skinbase_vertex>
	#include <morphinstance_vertex>
	#ifdef USE_DISPLACEMENTMAP
		#include <beginnormal_vertex>
		#include <morphnormal_vertex>
		#include <skinnormal_vertex>
	#endif
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vHighPrecisionZW = gl_Position.zw;
}`,jf=`#if DEPTH_PACKING == 3200
	uniform float opacity;
#endif
#include <common>
#include <packing>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
varying vec2 vHighPrecisionZW;
void main() {
	vec4 diffuseColor = vec4( 1.0 );
	#include <clipping_planes_fragment>
	#if DEPTH_PACKING == 3200
		diffuseColor.a = opacity;
	#endif
	#include <map_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <logdepthbuf_fragment>
	#ifdef USE_REVERSED_DEPTH_BUFFER
		float fragCoordZ = vHighPrecisionZW[ 0 ] / vHighPrecisionZW[ 1 ];
	#else
		float fragCoordZ = 0.5 * vHighPrecisionZW[ 0 ] / vHighPrecisionZW[ 1 ] + 0.5;
	#endif
	#if DEPTH_PACKING == 3200
		gl_FragColor = vec4( vec3( 1.0 - fragCoordZ ), opacity );
	#elif DEPTH_PACKING == 3201
		gl_FragColor = packDepthToRGBA( fragCoordZ );
	#elif DEPTH_PACKING == 3202
		gl_FragColor = vec4( packDepthToRGB( fragCoordZ ), 1.0 );
	#elif DEPTH_PACKING == 3203
		gl_FragColor = vec4( packDepthToRG( fragCoordZ ), 0.0, 1.0 );
	#endif
}`,tp=`#define DISTANCE
varying vec3 vWorldPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <batching_vertex>
	#include <skinbase_vertex>
	#include <morphinstance_vertex>
	#ifdef USE_DISPLACEMENTMAP
		#include <beginnormal_vertex>
		#include <morphnormal_vertex>
		#include <skinnormal_vertex>
	#endif
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <worldpos_vertex>
	#include <clipping_planes_vertex>
	vWorldPosition = worldPosition.xyz;
}`,ep=`#define DISTANCE
uniform vec3 referencePosition;
uniform float nearDistance;
uniform float farDistance;
varying vec3 vWorldPosition;
#include <common>
#include <packing>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <clipping_planes_pars_fragment>
void main () {
	vec4 diffuseColor = vec4( 1.0 );
	#include <clipping_planes_fragment>
	#include <map_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	float dist = length( vWorldPosition - referencePosition );
	dist = ( dist - nearDistance ) / ( farDistance - nearDistance );
	dist = saturate( dist );
	gl_FragColor = packDepthToRGBA( dist );
}`,np=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
}`,ip=`uniform sampler2D tEquirect;
varying vec3 vWorldDirection;
#include <common>
void main() {
	vec3 direction = normalize( vWorldDirection );
	vec2 sampleUV = equirectUv( direction );
	gl_FragColor = texture2D( tEquirect, sampleUV );
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,sp=`uniform float scale;
attribute float lineDistance;
varying float vLineDistance;
#include <common>
#include <uv_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <morphtarget_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	vLineDistance = scale * lineDistance;
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <fog_vertex>
}`,rp=`uniform vec3 diffuse;
uniform float opacity;
uniform float dashSize;
uniform float totalSize;
varying float vLineDistance;
#include <common>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <fog_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	if ( mod( vLineDistance, totalSize ) > dashSize ) {
		discard;
	}
	vec3 outgoingLight = vec3( 0.0 );
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	outgoingLight = diffuseColor.rgb;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
}`,ap=`#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <envmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#if defined ( USE_ENVMAP ) || defined ( USE_SKINNING )
		#include <beginnormal_vertex>
		#include <morphnormal_vertex>
		#include <skinbase_vertex>
		#include <skinnormal_vertex>
		#include <defaultnormal_vertex>
	#endif
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <worldpos_vertex>
	#include <envmap_vertex>
	#include <fog_vertex>
}`,op=`uniform vec3 diffuse;
uniform float opacity;
#ifndef FLAT_SHADED
	varying vec3 vNormal;
#endif
#include <common>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <envmap_common_pars_fragment>
#include <envmap_pars_fragment>
#include <fog_pars_fragment>
#include <specularmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <specularmap_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	#ifdef USE_LIGHTMAP
		vec4 lightMapTexel = texture2D( lightMap, vLightMapUv );
		reflectedLight.indirectDiffuse += lightMapTexel.rgb * lightMapIntensity * RECIPROCAL_PI;
	#else
		reflectedLight.indirectDiffuse += vec3( 1.0 );
	#endif
	#include <aomap_fragment>
	reflectedLight.indirectDiffuse *= diffuseColor.rgb;
	vec3 outgoingLight = reflectedLight.indirectDiffuse;
	#include <envmap_fragment>
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,lp=`#define LAMBERT
varying vec3 vViewPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <envmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <shadowmap_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vViewPosition = - mvPosition.xyz;
	#include <worldpos_vertex>
	#include <envmap_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
}`,cp=`#define LAMBERT
uniform vec3 diffuse;
uniform vec3 emissive;
uniform float opacity;
#include <common>
#include <packing>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <emissivemap_pars_fragment>
#include <envmap_common_pars_fragment>
#include <envmap_pars_fragment>
#include <fog_pars_fragment>
#include <bsdfs>
#include <lights_pars_begin>
#include <normal_pars_fragment>
#include <lights_lambert_pars_fragment>
#include <shadowmap_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <specularmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	vec3 totalEmissiveRadiance = emissive;
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <specularmap_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	#include <emissivemap_fragment>
	#include <lights_lambert_fragment>
	#include <lights_fragment_begin>
	#include <lights_fragment_maps>
	#include <lights_fragment_end>
	#include <aomap_fragment>
	vec3 outgoingLight = reflectedLight.directDiffuse + reflectedLight.indirectDiffuse + totalEmissiveRadiance;
	#include <envmap_fragment>
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,hp=`#define MATCAP
varying vec3 vViewPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <color_pars_vertex>
#include <displacementmap_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <fog_vertex>
	vViewPosition = - mvPosition.xyz;
}`,up=`#define MATCAP
uniform vec3 diffuse;
uniform float opacity;
uniform sampler2D matcap;
varying vec3 vViewPosition;
#include <common>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <fog_pars_fragment>
#include <normal_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	vec3 viewDir = normalize( vViewPosition );
	vec3 x = normalize( vec3( viewDir.z, 0.0, - viewDir.x ) );
	vec3 y = cross( viewDir, x );
	vec2 uv = vec2( dot( x, normal ), dot( y, normal ) ) * 0.495 + 0.5;
	#ifdef USE_MATCAP
		vec4 matcapColor = texture2D( matcap, uv );
	#else
		vec4 matcapColor = vec4( vec3( mix( 0.2, 0.8, uv.y ) ), 1.0 );
	#endif
	vec3 outgoingLight = diffuseColor.rgb * matcapColor.rgb;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,dp=`#define NORMAL
#if defined( FLAT_SHADED ) || defined( USE_BUMPMAP ) || defined( USE_NORMALMAP_TANGENTSPACE )
	varying vec3 vViewPosition;
#endif
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphinstance_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
#if defined( FLAT_SHADED ) || defined( USE_BUMPMAP ) || defined( USE_NORMALMAP_TANGENTSPACE )
	vViewPosition = - mvPosition.xyz;
#endif
}`,fp=`#define NORMAL
uniform float opacity;
#if defined( FLAT_SHADED ) || defined( USE_BUMPMAP ) || defined( USE_NORMALMAP_TANGENTSPACE )
	varying vec3 vViewPosition;
#endif
#include <packing>
#include <uv_pars_fragment>
#include <normal_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( 0.0, 0.0, 0.0, opacity );
	#include <clipping_planes_fragment>
	#include <logdepthbuf_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	gl_FragColor = vec4( packNormalToRGB( normal ), diffuseColor.a );
	#ifdef OPAQUE
		gl_FragColor.a = 1.0;
	#endif
}`,pp=`#define PHONG
varying vec3 vViewPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <envmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <shadowmap_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphinstance_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vViewPosition = - mvPosition.xyz;
	#include <worldpos_vertex>
	#include <envmap_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
}`,mp=`#define PHONG
uniform vec3 diffuse;
uniform vec3 emissive;
uniform vec3 specular;
uniform float shininess;
uniform float opacity;
#include <common>
#include <packing>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <emissivemap_pars_fragment>
#include <envmap_common_pars_fragment>
#include <envmap_pars_fragment>
#include <fog_pars_fragment>
#include <bsdfs>
#include <lights_pars_begin>
#include <normal_pars_fragment>
#include <lights_phong_pars_fragment>
#include <shadowmap_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <specularmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	vec3 totalEmissiveRadiance = emissive;
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <specularmap_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	#include <emissivemap_fragment>
	#include <lights_phong_fragment>
	#include <lights_fragment_begin>
	#include <lights_fragment_maps>
	#include <lights_fragment_end>
	#include <aomap_fragment>
	vec3 outgoingLight = reflectedLight.directDiffuse + reflectedLight.indirectDiffuse + reflectedLight.directSpecular + reflectedLight.indirectSpecular + totalEmissiveRadiance;
	#include <envmap_fragment>
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,gp=`#define STANDARD
varying vec3 vViewPosition;
#ifdef USE_TRANSMISSION
	varying vec3 vWorldPosition;
#endif
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <shadowmap_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vViewPosition = - mvPosition.xyz;
	#include <worldpos_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
#ifdef USE_TRANSMISSION
	vWorldPosition = worldPosition.xyz;
#endif
}`,_p=`#define STANDARD
#ifdef PHYSICAL
	#define IOR
	#define USE_SPECULAR
#endif
uniform vec3 diffuse;
uniform vec3 emissive;
uniform float roughness;
uniform float metalness;
uniform float opacity;
#ifdef IOR
	uniform float ior;
#endif
#ifdef USE_SPECULAR
	uniform float specularIntensity;
	uniform vec3 specularColor;
	#ifdef USE_SPECULAR_COLORMAP
		uniform sampler2D specularColorMap;
	#endif
	#ifdef USE_SPECULAR_INTENSITYMAP
		uniform sampler2D specularIntensityMap;
	#endif
#endif
#ifdef USE_CLEARCOAT
	uniform float clearcoat;
	uniform float clearcoatRoughness;
#endif
#ifdef USE_DISPERSION
	uniform float dispersion;
#endif
#ifdef USE_IRIDESCENCE
	uniform float iridescence;
	uniform float iridescenceIOR;
	uniform float iridescenceThicknessMinimum;
	uniform float iridescenceThicknessMaximum;
#endif
#ifdef USE_SHEEN
	uniform vec3 sheenColor;
	uniform float sheenRoughness;
	#ifdef USE_SHEEN_COLORMAP
		uniform sampler2D sheenColorMap;
	#endif
	#ifdef USE_SHEEN_ROUGHNESSMAP
		uniform sampler2D sheenRoughnessMap;
	#endif
#endif
#ifdef USE_ANISOTROPY
	uniform vec2 anisotropyVector;
	#ifdef USE_ANISOTROPYMAP
		uniform sampler2D anisotropyMap;
	#endif
#endif
varying vec3 vViewPosition;
#include <common>
#include <packing>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <emissivemap_pars_fragment>
#include <iridescence_fragment>
#include <cube_uv_reflection_fragment>
#include <envmap_common_pars_fragment>
#include <envmap_physical_pars_fragment>
#include <fog_pars_fragment>
#include <lights_pars_begin>
#include <normal_pars_fragment>
#include <lights_physical_pars_fragment>
#include <transmission_pars_fragment>
#include <shadowmap_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <clearcoat_pars_fragment>
#include <iridescence_pars_fragment>
#include <roughnessmap_pars_fragment>
#include <metalnessmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	vec3 totalEmissiveRadiance = emissive;
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <roughnessmap_fragment>
	#include <metalnessmap_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	#include <clearcoat_normal_fragment_begin>
	#include <clearcoat_normal_fragment_maps>
	#include <emissivemap_fragment>
	#include <lights_physical_fragment>
	#include <lights_fragment_begin>
	#include <lights_fragment_maps>
	#include <lights_fragment_end>
	#include <aomap_fragment>
	vec3 totalDiffuse = reflectedLight.directDiffuse + reflectedLight.indirectDiffuse;
	vec3 totalSpecular = reflectedLight.directSpecular + reflectedLight.indirectSpecular;
	#include <transmission_fragment>
	vec3 outgoingLight = totalDiffuse + totalSpecular + totalEmissiveRadiance;
	#ifdef USE_SHEEN
		float sheenEnergyComp = 1.0 - 0.157 * max3( material.sheenColor );
		outgoingLight = outgoingLight * sheenEnergyComp + sheenSpecularDirect + sheenSpecularIndirect;
	#endif
	#ifdef USE_CLEARCOAT
		float dotNVcc = saturate( dot( geometryClearcoatNormal, geometryViewDir ) );
		vec3 Fcc = F_Schlick( material.clearcoatF0, material.clearcoatF90, dotNVcc );
		outgoingLight = outgoingLight * ( 1.0 - material.clearcoat * Fcc ) + ( clearcoatSpecularDirect + clearcoatSpecularIndirect ) * material.clearcoat;
	#endif
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,xp=`#define TOON
varying vec3 vViewPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <shadowmap_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vViewPosition = - mvPosition.xyz;
	#include <worldpos_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
}`,yp=`#define TOON
uniform vec3 diffuse;
uniform vec3 emissive;
uniform float opacity;
#include <common>
#include <packing>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <emissivemap_pars_fragment>
#include <gradientmap_pars_fragment>
#include <fog_pars_fragment>
#include <bsdfs>
#include <lights_pars_begin>
#include <normal_pars_fragment>
#include <lights_toon_pars_fragment>
#include <shadowmap_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	vec3 totalEmissiveRadiance = emissive;
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	#include <emissivemap_fragment>
	#include <lights_toon_fragment>
	#include <lights_fragment_begin>
	#include <lights_fragment_maps>
	#include <lights_fragment_end>
	#include <aomap_fragment>
	vec3 outgoingLight = reflectedLight.directDiffuse + reflectedLight.indirectDiffuse + totalEmissiveRadiance;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,vp=`uniform float size;
uniform float scale;
#include <common>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <morphtarget_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
#ifdef USE_POINTS_UV
	varying vec2 vUv;
	uniform mat3 uvTransform;
#endif
void main() {
	#ifdef USE_POINTS_UV
		vUv = ( uvTransform * vec3( uv, 1 ) ).xy;
	#endif
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <project_vertex>
	gl_PointSize = size;
	#ifdef USE_SIZEATTENUATION
		bool isPerspective = isPerspectiveMatrix( projectionMatrix );
		if ( isPerspective ) gl_PointSize *= ( scale / - mvPosition.z );
	#endif
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <worldpos_vertex>
	#include <fog_vertex>
}`,Mp=`uniform vec3 diffuse;
uniform float opacity;
#include <common>
#include <color_pars_fragment>
#include <map_particle_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <fog_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	vec3 outgoingLight = vec3( 0.0 );
	#include <logdepthbuf_fragment>
	#include <map_particle_fragment>
	#include <color_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	outgoingLight = diffuseColor.rgb;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
}`,Sp=`#include <common>
#include <batching_pars_vertex>
#include <fog_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <shadowmap_pars_vertex>
void main() {
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphinstance_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <worldpos_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
}`,bp=`uniform vec3 color;
uniform float opacity;
#include <common>
#include <packing>
#include <fog_pars_fragment>
#include <bsdfs>
#include <lights_pars_begin>
#include <logdepthbuf_pars_fragment>
#include <shadowmap_pars_fragment>
#include <shadowmask_pars_fragment>
void main() {
	#include <logdepthbuf_fragment>
	gl_FragColor = vec4( color, opacity * ( 1.0 - getShadowMask() ) );
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
}`,Tp=`uniform float rotation;
uniform vec2 center;
#include <common>
#include <uv_pars_vertex>
#include <fog_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	vec4 mvPosition = modelViewMatrix[ 3 ];
	vec2 scale = vec2( length( modelMatrix[ 0 ].xyz ), length( modelMatrix[ 1 ].xyz ) );
	#ifndef USE_SIZEATTENUATION
		bool isPerspective = isPerspectiveMatrix( projectionMatrix );
		if ( isPerspective ) scale *= - mvPosition.z;
	#endif
	vec2 alignedPosition = ( position.xy - ( center - vec2( 0.5 ) ) ) * scale;
	vec2 rotatedPosition;
	rotatedPosition.x = cos( rotation ) * alignedPosition.x - sin( rotation ) * alignedPosition.y;
	rotatedPosition.y = sin( rotation ) * alignedPosition.x + cos( rotation ) * alignedPosition.y;
	mvPosition.xy += rotatedPosition;
	gl_Position = projectionMatrix * mvPosition;
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <fog_vertex>
}`,Ep=`uniform vec3 diffuse;
uniform float opacity;
#include <common>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <fog_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	vec3 outgoingLight = vec3( 0.0 );
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	outgoingLight = diffuseColor.rgb;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
}`,Xt={alphahash_fragment:qu,alphahash_pars_fragment:Yu,alphamap_fragment:Zu,alphamap_pars_fragment:Ju,alphatest_fragment:$u,alphatest_pars_fragment:Ku,aomap_fragment:Qu,aomap_pars_fragment:ju,batching_pars_vertex:td,batching_vertex:ed,begin_vertex:nd,beginnormal_vertex:id,bsdfs:sd,iridescence_fragment:rd,bumpmap_pars_fragment:ad,clipping_planes_fragment:od,clipping_planes_pars_fragment:ld,clipping_planes_pars_vertex:cd,clipping_planes_vertex:hd,color_fragment:ud,color_pars_fragment:dd,color_pars_vertex:fd,color_vertex:pd,common:md,cube_uv_reflection_fragment:gd,defaultnormal_vertex:_d,displacementmap_pars_vertex:xd,displacementmap_vertex:yd,emissivemap_fragment:vd,emissivemap_pars_fragment:Md,colorspace_fragment:Sd,colorspace_pars_fragment:bd,envmap_fragment:Td,envmap_common_pars_fragment:Ed,envmap_pars_fragment:wd,envmap_pars_vertex:Ad,envmap_physical_pars_fragment:Bd,envmap_vertex:Cd,fog_vertex:Rd,fog_pars_vertex:Id,fog_fragment:Pd,fog_pars_fragment:Ld,gradientmap_pars_fragment:Dd,lightmap_pars_fragment:Ud,lights_lambert_fragment:Nd,lights_lambert_pars_fragment:Fd,lights_pars_begin:Od,lights_toon_fragment:zd,lights_toon_pars_fragment:kd,lights_phong_fragment:Vd,lights_phong_pars_fragment:Hd,lights_physical_fragment:Gd,lights_physical_pars_fragment:Wd,lights_fragment_begin:Xd,lights_fragment_maps:qd,lights_fragment_end:Yd,logdepthbuf_fragment:Zd,logdepthbuf_pars_fragment:Jd,logdepthbuf_pars_vertex:$d,logdepthbuf_vertex:Kd,map_fragment:Qd,map_pars_fragment:jd,map_particle_fragment:tf,map_particle_pars_fragment:ef,metalnessmap_fragment:nf,metalnessmap_pars_fragment:sf,morphinstance_vertex:rf,morphcolor_vertex:af,morphnormal_vertex:of,morphtarget_pars_vertex:lf,morphtarget_vertex:cf,normal_fragment_begin:hf,normal_fragment_maps:uf,normal_pars_fragment:df,normal_pars_vertex:ff,normal_vertex:pf,normalmap_pars_fragment:mf,clearcoat_normal_fragment_begin:gf,clearcoat_normal_fragment_maps:_f,clearcoat_pars_fragment:xf,iridescence_pars_fragment:yf,opaque_fragment:vf,packing:Mf,premultiplied_alpha_fragment:Sf,project_vertex:bf,dithering_fragment:Tf,dithering_pars_fragment:Ef,roughnessmap_fragment:wf,roughnessmap_pars_fragment:Af,shadowmap_pars_fragment:Cf,shadowmap_pars_vertex:Rf,shadowmap_vertex:If,shadowmask_pars_fragment:Pf,skinbase_vertex:Lf,skinning_pars_vertex:Df,skinning_vertex:Uf,skinnormal_vertex:Nf,specularmap_fragment:Ff,specularmap_pars_fragment:Of,tonemapping_fragment:Bf,tonemapping_pars_fragment:zf,transmission_fragment:kf,transmission_pars_fragment:Vf,uv_pars_fragment:Hf,uv_pars_vertex:Gf,uv_vertex:Wf,worldpos_vertex:Xf,background_vert:qf,background_frag:Yf,backgroundCube_vert:Zf,backgroundCube_frag:Jf,cube_vert:$f,cube_frag:Kf,depth_vert:Qf,depth_frag:jf,distanceRGBA_vert:tp,distanceRGBA_frag:ep,equirect_vert:np,equirect_frag:ip,linedashed_vert:sp,linedashed_frag:rp,meshbasic_vert:ap,meshbasic_frag:op,meshlambert_vert:lp,meshlambert_frag:cp,meshmatcap_vert:hp,meshmatcap_frag:up,meshnormal_vert:dp,meshnormal_frag:fp,meshphong_vert:pp,meshphong_frag:mp,meshphysical_vert:gp,meshphysical_frag:_p,meshtoon_vert:xp,meshtoon_frag:yp,points_vert:vp,points_frag:Mp,shadow_vert:Sp,shadow_frag:bp,sprite_vert:Tp,sprite_frag:Ep},pt={common:{diffuse:{value:new qt(16777215)},opacity:{value:1},map:{value:null},mapTransform:{value:new Gt},alphaMap:{value:null},alphaMapTransform:{value:new Gt},alphaTest:{value:0}},specularmap:{specularMap:{value:null},specularMapTransform:{value:new Gt}},envmap:{envMap:{value:null},envMapRotation:{value:new Gt},flipEnvMap:{value:-1},reflectivity:{value:1},ior:{value:1.5},refractionRatio:{value:.98}},aomap:{aoMap:{value:null},aoMapIntensity:{value:1},aoMapTransform:{value:new Gt}},lightmap:{lightMap:{value:null},lightMapIntensity:{value:1},lightMapTransform:{value:new Gt}},bumpmap:{bumpMap:{value:null},bumpMapTransform:{value:new Gt},bumpScale:{value:1}},normalmap:{normalMap:{value:null},normalMapTransform:{value:new Gt},normalScale:{value:new mt(1,1)}},displacementmap:{displacementMap:{value:null},displacementMapTransform:{value:new Gt},displacementScale:{value:1},displacementBias:{value:0}},emissivemap:{emissiveMap:{value:null},emissiveMapTransform:{value:new Gt}},metalnessmap:{metalnessMap:{value:null},metalnessMapTransform:{value:new Gt}},roughnessmap:{roughnessMap:{value:null},roughnessMapTransform:{value:new Gt}},gradientmap:{gradientMap:{value:null}},fog:{fogDensity:{value:25e-5},fogNear:{value:1},fogFar:{value:2e3},fogColor:{value:new qt(16777215)}},lights:{ambientLightColor:{value:[]},lightProbe:{value:[]},directionalLights:{value:[],properties:{direction:{},color:{}}},directionalLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{}}},directionalShadowMap:{value:[]},directionalShadowMatrix:{value:[]},spotLights:{value:[],properties:{color:{},position:{},direction:{},distance:{},coneCos:{},penumbraCos:{},decay:{}}},spotLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{}}},spotLightMap:{value:[]},spotShadowMap:{value:[]},spotLightMatrix:{value:[]},pointLights:{value:[],properties:{color:{},position:{},decay:{},distance:{}}},pointLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{},shadowCameraNear:{},shadowCameraFar:{}}},pointShadowMap:{value:[]},pointShadowMatrix:{value:[]},hemisphereLights:{value:[],properties:{direction:{},skyColor:{},groundColor:{}}},rectAreaLights:{value:[],properties:{color:{},position:{},width:{},height:{}}},ltc_1:{value:null},ltc_2:{value:null}},points:{diffuse:{value:new qt(16777215)},opacity:{value:1},size:{value:1},scale:{value:1},map:{value:null},alphaMap:{value:null},alphaMapTransform:{value:new Gt},alphaTest:{value:0},uvTransform:{value:new Gt}},sprite:{diffuse:{value:new qt(16777215)},opacity:{value:1},center:{value:new mt(.5,.5)},rotation:{value:0},map:{value:null},mapTransform:{value:new Gt},alphaMap:{value:null},alphaMapTransform:{value:new Gt},alphaTest:{value:0}}},un={basic:{uniforms:Te([pt.common,pt.specularmap,pt.envmap,pt.aomap,pt.lightmap,pt.fog]),vertexShader:Xt.meshbasic_vert,fragmentShader:Xt.meshbasic_frag},lambert:{uniforms:Te([pt.common,pt.specularmap,pt.envmap,pt.aomap,pt.lightmap,pt.emissivemap,pt.bumpmap,pt.normalmap,pt.displacementmap,pt.fog,pt.lights,{emissive:{value:new qt(0)}}]),vertexShader:Xt.meshlambert_vert,fragmentShader:Xt.meshlambert_frag},phong:{uniforms:Te([pt.common,pt.specularmap,pt.envmap,pt.aomap,pt.lightmap,pt.emissivemap,pt.bumpmap,pt.normalmap,pt.displacementmap,pt.fog,pt.lights,{emissive:{value:new qt(0)},specular:{value:new qt(1118481)},shininess:{value:30}}]),vertexShader:Xt.meshphong_vert,fragmentShader:Xt.meshphong_frag},standard:{uniforms:Te([pt.common,pt.envmap,pt.aomap,pt.lightmap,pt.emissivemap,pt.bumpmap,pt.normalmap,pt.displacementmap,pt.roughnessmap,pt.metalnessmap,pt.fog,pt.lights,{emissive:{value:new qt(0)},roughness:{value:1},metalness:{value:0},envMapIntensity:{value:1}}]),vertexShader:Xt.meshphysical_vert,fragmentShader:Xt.meshphysical_frag},toon:{uniforms:Te([pt.common,pt.aomap,pt.lightmap,pt.emissivemap,pt.bumpmap,pt.normalmap,pt.displacementmap,pt.gradientmap,pt.fog,pt.lights,{emissive:{value:new qt(0)}}]),vertexShader:Xt.meshtoon_vert,fragmentShader:Xt.meshtoon_frag},matcap:{uniforms:Te([pt.common,pt.bumpmap,pt.normalmap,pt.displacementmap,pt.fog,{matcap:{value:null}}]),vertexShader:Xt.meshmatcap_vert,fragmentShader:Xt.meshmatcap_frag},points:{uniforms:Te([pt.points,pt.fog]),vertexShader:Xt.points_vert,fragmentShader:Xt.points_frag},dashed:{uniforms:Te([pt.common,pt.fog,{scale:{value:1},dashSize:{value:1},totalSize:{value:2}}]),vertexShader:Xt.linedashed_vert,fragmentShader:Xt.linedashed_frag},depth:{uniforms:Te([pt.common,pt.displacementmap]),vertexShader:Xt.depth_vert,fragmentShader:Xt.depth_frag},normal:{uniforms:Te([pt.common,pt.bumpmap,pt.normalmap,pt.displacementmap,{opacity:{value:1}}]),vertexShader:Xt.meshnormal_vert,fragmentShader:Xt.meshnormal_frag},sprite:{uniforms:Te([pt.sprite,pt.fog]),vertexShader:Xt.sprite_vert,fragmentShader:Xt.sprite_frag},background:{uniforms:{uvTransform:{value:new Gt},t2D:{value:null},backgroundIntensity:{value:1}},vertexShader:Xt.background_vert,fragmentShader:Xt.background_frag},backgroundCube:{uniforms:{envMap:{value:null},flipEnvMap:{value:-1},backgroundBlurriness:{value:0},backgroundIntensity:{value:1},backgroundRotation:{value:new Gt}},vertexShader:Xt.backgroundCube_vert,fragmentShader:Xt.backgroundCube_frag},cube:{uniforms:{tCube:{value:null},tFlip:{value:-1},opacity:{value:1}},vertexShader:Xt.cube_vert,fragmentShader:Xt.cube_frag},equirect:{uniforms:{tEquirect:{value:null}},vertexShader:Xt.equirect_vert,fragmentShader:Xt.equirect_frag},distanceRGBA:{uniforms:Te([pt.common,pt.displacementmap,{referencePosition:{value:new U},nearDistance:{value:1},farDistance:{value:1e3}}]),vertexShader:Xt.distanceRGBA_vert,fragmentShader:Xt.distanceRGBA_frag},shadow:{uniforms:Te([pt.lights,pt.fog,{color:{value:new qt(0)},opacity:{value:1}}]),vertexShader:Xt.shadow_vert,fragmentShader:Xt.shadow_frag}};un.physical={uniforms:Te([un.standard.uniforms,{clearcoat:{value:0},clearcoatMap:{value:null},clearcoatMapTransform:{value:new Gt},clearcoatNormalMap:{value:null},clearcoatNormalMapTransform:{value:new Gt},clearcoatNormalScale:{value:new mt(1,1)},clearcoatRoughness:{value:0},clearcoatRoughnessMap:{value:null},clearcoatRoughnessMapTransform:{value:new Gt},dispersion:{value:0},iridescence:{value:0},iridescenceMap:{value:null},iridescenceMapTransform:{value:new Gt},iridescenceIOR:{value:1.3},iridescenceThicknessMinimum:{value:100},iridescenceThicknessMaximum:{value:400},iridescenceThicknessMap:{value:null},iridescenceThicknessMapTransform:{value:new Gt},sheen:{value:0},sheenColor:{value:new qt(0)},sheenColorMap:{value:null},sheenColorMapTransform:{value:new Gt},sheenRoughness:{value:1},sheenRoughnessMap:{value:null},sheenRoughnessMapTransform:{value:new Gt},transmission:{value:0},transmissionMap:{value:null},transmissionMapTransform:{value:new Gt},transmissionSamplerSize:{value:new mt},transmissionSamplerMap:{value:null},thickness:{value:0},thicknessMap:{value:null},thicknessMapTransform:{value:new Gt},attenuationDistance:{value:0},attenuationColor:{value:new qt(0)},specularColor:{value:new qt(1,1,1)},specularColorMap:{value:null},specularColorMapTransform:{value:new Gt},specularIntensity:{value:1},specularIntensityMap:{value:null},specularIntensityMapTransform:{value:new Gt},anisotropyVector:{value:new mt},anisotropyMap:{value:null},anisotropyMapTransform:{value:new Gt}}]),vertexShader:Xt.meshphysical_vert,fragmentShader:Xt.meshphysical_frag};var Oa={r:0,b:0,g:0},gi=new tn,wp=new ue;function Ap(i,t,e,n,s,r,a){let o=new qt(0),c=r===!0?0:1,l,u,h=null,f=0,d=null;function y(_){let x=_.isScene===!0?_.background:null;return x&&x.isTexture&&(x=(_.backgroundBlurriness>0?e:t).get(x)),x}function v(_){let x=!1,E=y(_);E===null?p(o,c):E&&E.isColor&&(p(E,1),x=!0);let T=i.xr.getEnvironmentBlendMode();T==="additive"?n.buffers.color.setClear(0,0,0,1,a):T==="alpha-blend"&&n.buffers.color.setClear(0,0,0,0,a),(i.autoClear||x)&&(n.buffers.depth.setTest(!0),n.buffers.depth.setMask(!0),n.buffers.color.setMask(!0),i.clear(i.autoClearColor,i.autoClearDepth,i.autoClearStencil))}function m(_,x){let E=y(x);E&&(E.isCubeTexture||E.mapping===Fs)?(u===void 0&&(u=new ge(new Wn(1,1,1),new en({name:"BackgroundCubeMaterial",uniforms:mi(un.backgroundCube.uniforms),vertexShader:un.backgroundCube.vertexShader,fragmentShader:un.backgroundCube.fragmentShader,side:Ce,depthTest:!1,depthWrite:!1,fog:!1,allowOverride:!1})),u.geometry.deleteAttribute("normal"),u.geometry.deleteAttribute("uv"),u.onBeforeRender=function(T,A,I){this.matrixWorld.copyPosition(I.matrixWorld)},Object.defineProperty(u.material,"envMap",{get:function(){return this.uniforms.envMap.value}}),s.update(u)),gi.copy(x.backgroundRotation),gi.x*=-1,gi.y*=-1,gi.z*=-1,E.isCubeTexture&&E.isRenderTargetTexture===!1&&(gi.y*=-1,gi.z*=-1),u.material.uniforms.envMap.value=E,u.material.uniforms.flipEnvMap.value=E.isCubeTexture&&E.isRenderTargetTexture===!1?-1:1,u.material.uniforms.backgroundBlurriness.value=x.backgroundBlurriness,u.material.uniforms.backgroundIntensity.value=x.backgroundIntensity,u.material.uniforms.backgroundRotation.value.setFromMatrix4(wp.makeRotationFromEuler(gi)),u.material.toneMapped=$t.getTransfer(E.colorSpace)!==jt,(h!==E||f!==E.version||d!==i.toneMapping)&&(u.material.needsUpdate=!0,h=E,f=E.version,d=i.toneMapping),u.layers.enableAll(),_.unshift(u,u.geometry,u.material,0,0,null)):E&&E.isTexture&&(l===void 0&&(l=new ge(new wn(2,2),new en({name:"BackgroundMaterial",uniforms:mi(un.background.uniforms),vertexShader:un.background.vertexShader,fragmentShader:un.background.fragmentShader,side:vn,depthTest:!1,depthWrite:!1,fog:!1,allowOverride:!1})),l.geometry.deleteAttribute("normal"),Object.defineProperty(l.material,"map",{get:function(){return this.uniforms.t2D.value}}),s.update(l)),l.material.uniforms.t2D.value=E,l.material.uniforms.backgroundIntensity.value=x.backgroundIntensity,l.material.toneMapped=$t.getTransfer(E.colorSpace)!==jt,E.matrixAutoUpdate===!0&&E.updateMatrix(),l.material.uniforms.uvTransform.value.copy(E.matrix),(h!==E||f!==E.version||d!==i.toneMapping)&&(l.material.needsUpdate=!0,h=E,f=E.version,d=i.toneMapping),l.layers.enableAll(),_.unshift(l,l.geometry,l.material,0,0,null))}function p(_,x){_.getRGB(Oa,Ko(i)),n.buffers.color.setClear(Oa.r,Oa.g,Oa.b,x,a)}function g(){u!==void 0&&(u.geometry.dispose(),u.material.dispose(),u=void 0),l!==void 0&&(l.geometry.dispose(),l.material.dispose(),l=void 0)}return{getClearColor:function(){return o},setClearColor:function(_,x=1){o.set(_),c=x,p(o,c)},getClearAlpha:function(){return c},setClearAlpha:function(_){c=_,p(o,c)},render:v,addToRenderList:m,dispose:g}}function Cp(i,t){let e=i.getParameter(i.MAX_VERTEX_ATTRIBS),n={},s=f(null),r=s,a=!1;function o(S,R,N,D,O){let V=!1,k=h(D,N,R);r!==k&&(r=k,l(r.object)),V=d(S,D,N,O),V&&y(S,D,N,O),O!==null&&t.update(O,i.ELEMENT_ARRAY_BUFFER),(V||a)&&(a=!1,x(S,R,N,D),O!==null&&i.bindBuffer(i.ELEMENT_ARRAY_BUFFER,t.get(O).buffer))}function c(){return i.createVertexArray()}function l(S){return i.bindVertexArray(S)}function u(S){return i.deleteVertexArray(S)}function h(S,R,N){let D=N.wireframe===!0,O=n[S.id];O===void 0&&(O={},n[S.id]=O);let V=O[R.id];V===void 0&&(V={},O[R.id]=V);let k=V[D];return k===void 0&&(k=f(c()),V[D]=k),k}function f(S){let R=[],N=[],D=[];for(let O=0;O<e;O++)R[O]=0,N[O]=0,D[O]=0;return{geometry:null,program:null,wireframe:!1,newAttributes:R,enabledAttributes:N,attributeDivisors:D,object:S,attributes:{},index:null}}function d(S,R,N,D){let O=r.attributes,V=R.attributes,k=0,$=N.getAttributes();for(let H in $)if($[H].location>=0){let ft=O[H],vt=V[H];if(vt===void 0&&(H==="instanceMatrix"&&S.instanceMatrix&&(vt=S.instanceMatrix),H==="instanceColor"&&S.instanceColor&&(vt=S.instanceColor)),ft===void 0||ft.attribute!==vt||vt&&ft.data!==vt.data)return!0;k++}return r.attributesNum!==k||r.index!==D}function y(S,R,N,D){let O={},V=R.attributes,k=0,$=N.getAttributes();for(let H in $)if($[H].location>=0){let ft=V[H];ft===void 0&&(H==="instanceMatrix"&&S.instanceMatrix&&(ft=S.instanceMatrix),H==="instanceColor"&&S.instanceColor&&(ft=S.instanceColor));let vt={};vt.attribute=ft,ft&&ft.data&&(vt.data=ft.data),O[H]=vt,k++}r.attributes=O,r.attributesNum=k,r.index=D}function v(){let S=r.newAttributes;for(let R=0,N=S.length;R<N;R++)S[R]=0}function m(S){p(S,0)}function p(S,R){let N=r.newAttributes,D=r.enabledAttributes,O=r.attributeDivisors;N[S]=1,D[S]===0&&(i.enableVertexAttribArray(S),D[S]=1),O[S]!==R&&(i.vertexAttribDivisor(S,R),O[S]=R)}function g(){let S=r.newAttributes,R=r.enabledAttributes;for(let N=0,D=R.length;N<D;N++)R[N]!==S[N]&&(i.disableVertexAttribArray(N),R[N]=0)}function _(S,R,N,D,O,V,k){k===!0?i.vertexAttribIPointer(S,R,N,O,V):i.vertexAttribPointer(S,R,N,D,O,V)}function x(S,R,N,D){v();let O=D.attributes,V=N.getAttributes(),k=R.defaultAttributeValues;for(let $ in V){let H=V[$];if(H.location>=0){let lt=O[$];if(lt===void 0&&($==="instanceMatrix"&&S.instanceMatrix&&(lt=S.instanceMatrix),$==="instanceColor"&&S.instanceColor&&(lt=S.instanceColor)),lt!==void 0){let ft=lt.normalized,vt=lt.itemSize,tt=t.get(lt);if(tt===void 0)continue;let St=tt.buffer,Dt=tt.type,Ft=tt.bytesPerElement,Y=Dt===i.INT||Dt===i.UNSIGNED_INT||lt.gpuType===ia;if(lt.isInterleavedBufferAttribute){let j=lt.data,yt=j.stride,Pt=lt.offset;if(j.isInstancedInterleavedBuffer){for(let Et=0;Et<H.locationSize;Et++)p(H.location+Et,j.meshPerAttribute);S.isInstancedMesh!==!0&&D._maxInstanceCount===void 0&&(D._maxInstanceCount=j.meshPerAttribute*j.count)}else for(let Et=0;Et<H.locationSize;Et++)m(H.location+Et);i.bindBuffer(i.ARRAY_BUFFER,St);for(let Et=0;Et<H.locationSize;Et++)_(H.location+Et,vt/H.locationSize,Dt,ft,yt*Ft,(Pt+vt/H.locationSize*Et)*Ft,Y)}else{if(lt.isInstancedBufferAttribute){for(let j=0;j<H.locationSize;j++)p(H.location+j,lt.meshPerAttribute);S.isInstancedMesh!==!0&&D._maxInstanceCount===void 0&&(D._maxInstanceCount=lt.meshPerAttribute*lt.count)}else for(let j=0;j<H.locationSize;j++)m(H.location+j);i.bindBuffer(i.ARRAY_BUFFER,St);for(let j=0;j<H.locationSize;j++)_(H.location+j,vt/H.locationSize,Dt,ft,vt*Ft,vt/H.locationSize*j*Ft,Y)}}else if(k!==void 0){let ft=k[$];if(ft!==void 0)switch(ft.length){case 2:i.vertexAttrib2fv(H.location,ft);break;case 3:i.vertexAttrib3fv(H.location,ft);break;case 4:i.vertexAttrib4fv(H.location,ft);break;default:i.vertexAttrib1fv(H.location,ft)}}}}g()}function E(){I();for(let S in n){let R=n[S];for(let N in R){let D=R[N];for(let O in D)u(D[O].object),delete D[O];delete R[N]}delete n[S]}}function T(S){if(n[S.id]===void 0)return;let R=n[S.id];for(let N in R){let D=R[N];for(let O in D)u(D[O].object),delete D[O];delete R[N]}delete n[S.id]}function A(S){for(let R in n){let N=n[R];if(N[S.id]===void 0)continue;let D=N[S.id];for(let O in D)u(D[O].object),delete D[O];delete N[S.id]}}function I(){b(),a=!0,r!==s&&(r=s,l(r.object))}function b(){s.geometry=null,s.program=null,s.wireframe=!1}return{setup:o,reset:I,resetDefaultState:b,dispose:E,releaseStatesOfGeometry:T,releaseStatesOfProgram:A,initAttributes:v,enableAttribute:m,disableUnusedAttributes:g}}function Rp(i,t,e){let n;function s(l){n=l}function r(l,u){i.drawArrays(n,l,u),e.update(u,n,1)}function a(l,u,h){h!==0&&(i.drawArraysInstanced(n,l,u,h),e.update(u,n,h))}function o(l,u,h){if(h===0)return;t.get("WEBGL_multi_draw").multiDrawArraysWEBGL(n,l,0,u,0,h);let d=0;for(let y=0;y<h;y++)d+=u[y];e.update(d,n,1)}function c(l,u,h,f){if(h===0)return;let d=t.get("WEBGL_multi_draw");if(d===null)for(let y=0;y<l.length;y++)a(l[y],u[y],f[y]);else{d.multiDrawArraysInstancedWEBGL(n,l,0,u,0,f,0,h);let y=0;for(let v=0;v<h;v++)y+=u[v]*f[v];e.update(y,n,1)}}this.setMode=s,this.render=r,this.renderInstances=a,this.renderMultiDraw=o,this.renderMultiDrawInstances=c}function Ip(i,t,e,n){let s;function r(){if(s!==void 0)return s;if(t.has("EXT_texture_filter_anisotropic")===!0){let A=t.get("EXT_texture_filter_anisotropic");s=i.getParameter(A.MAX_TEXTURE_MAX_ANISOTROPY_EXT)}else s=0;return s}function a(A){return!(A!==Ye&&n.convert(A)!==i.getParameter(i.IMPLEMENTATION_COLOR_READ_FORMAT))}function o(A){let I=A===Xi&&(t.has("EXT_color_buffer_half_float")||t.has("EXT_color_buffer_float"));return!(A!==nn&&n.convert(A)!==i.getParameter(i.IMPLEMENTATION_COLOR_READ_TYPE)&&A!==hn&&!I)}function c(A){if(A==="highp"){if(i.getShaderPrecisionFormat(i.VERTEX_SHADER,i.HIGH_FLOAT).precision>0&&i.getShaderPrecisionFormat(i.FRAGMENT_SHADER,i.HIGH_FLOAT).precision>0)return"highp";A="mediump"}return A==="mediump"&&i.getShaderPrecisionFormat(i.VERTEX_SHADER,i.MEDIUM_FLOAT).precision>0&&i.getShaderPrecisionFormat(i.FRAGMENT_SHADER,i.MEDIUM_FLOAT).precision>0?"mediump":"lowp"}let l=e.precision!==void 0?e.precision:"highp",u=c(l);u!==l&&(console.warn("THREE.WebGLRenderer:",l,"not supported, using",u,"instead."),l=u);let h=e.logarithmicDepthBuffer===!0,f=e.reversedDepthBuffer===!0&&t.has("EXT_clip_control"),d=i.getParameter(i.MAX_TEXTURE_IMAGE_UNITS),y=i.getParameter(i.MAX_VERTEX_TEXTURE_IMAGE_UNITS),v=i.getParameter(i.MAX_TEXTURE_SIZE),m=i.getParameter(i.MAX_CUBE_MAP_TEXTURE_SIZE),p=i.getParameter(i.MAX_VERTEX_ATTRIBS),g=i.getParameter(i.MAX_VERTEX_UNIFORM_VECTORS),_=i.getParameter(i.MAX_VARYING_VECTORS),x=i.getParameter(i.MAX_FRAGMENT_UNIFORM_VECTORS),E=y>0,T=i.getParameter(i.MAX_SAMPLES);return{isWebGL2:!0,getMaxAnisotropy:r,getMaxPrecision:c,textureFormatReadable:a,textureTypeReadable:o,precision:l,logarithmicDepthBuffer:h,reversedDepthBuffer:f,maxTextures:d,maxVertexTextures:y,maxTextureSize:v,maxCubemapSize:m,maxAttributes:p,maxVertexUniforms:g,maxVaryings:_,maxFragmentUniforms:x,vertexTextures:E,maxSamples:T}}function Pp(i){let t=this,e=null,n=0,s=!1,r=!1,a=new an,o=new Gt,c={value:null,needsUpdate:!1};this.uniform=c,this.numPlanes=0,this.numIntersection=0,this.init=function(h,f){let d=h.length!==0||f||n!==0||s;return s=f,n=h.length,d},this.beginShadows=function(){r=!0,u(null)},this.endShadows=function(){r=!1},this.setGlobalState=function(h,f){e=u(h,f,0)},this.setState=function(h,f,d){let y=h.clippingPlanes,v=h.clipIntersection,m=h.clipShadows,p=i.get(h);if(!s||y===null||y.length===0||r&&!m)r?u(null):l();else{let g=r?0:n,_=g*4,x=p.clippingState||null;c.value=x,x=u(y,f,_,d);for(let E=0;E!==_;++E)x[E]=e[E];p.clippingState=x,this.numIntersection=v?this.numPlanes:0,this.numPlanes+=g}};function l(){c.value!==e&&(c.value=e,c.needsUpdate=n>0),t.numPlanes=n,t.numIntersection=0}function u(h,f,d,y){let v=h!==null?h.length:0,m=null;if(v!==0){if(m=c.value,y!==!0||m===null){let p=d+v*4,g=f.matrixWorldInverse;o.getNormalMatrix(g),(m===null||m.length<p)&&(m=new Float32Array(p));for(let _=0,x=d;_!==v;++_,x+=4)a.copy(h[_]).applyMatrix4(g,o),a.normal.toArray(m,x),m[x+3]=a.constant}c.value=m,c.needsUpdate=!0}return t.numPlanes=v,t.numIntersection=0,m}}function Lp(i){let t=new WeakMap;function e(a,o){return o===ta?a.mapping=fi:o===ea&&(a.mapping=pi),a}function n(a){if(a&&a.isTexture){let o=a.mapping;if(o===ta||o===ea)if(t.has(a)){let c=t.get(a).texture;return e(c,a.mapping)}else{let c=a.image;if(c&&c.height>0){let l=new Cr(c.height);return l.fromEquirectangularTexture(i,a),t.set(a,l),a.addEventListener("dispose",s),e(l.texture,a.mapping)}else return null}}return a}function s(a){let o=a.target;o.removeEventListener("dispose",s);let c=t.get(o);c!==void 0&&(t.delete(o),c.dispose())}function r(){t=new WeakMap}return{get:n,dispose:r}}var $i=4,Zc=[.125,.215,.35,.446,.526,.582],yi=20,nl=new An,Jc=new qt,il=null,sl=0,rl=0,al=!1,xi=(1+Math.sqrt(5))/2,Ji=1/xi,$c=[new U(-xi,Ji,0),new U(xi,Ji,0),new U(-Ji,0,xi),new U(Ji,0,xi),new U(0,xi,-Ji),new U(0,xi,Ji),new U(-1,1,-1),new U(1,1,-1),new U(-1,1,1),new U(1,1,1)],Dp=new U,ka=class{constructor(t){this._renderer=t,this._pingPongRenderTarget=null,this._lodMax=0,this._cubeSize=0,this._lodPlanes=[],this._sizeLods=[],this._sigmas=[],this._blurMaterial=null,this._cubemapMaterial=null,this._equirectMaterial=null,this._compileMaterial(this._blurMaterial)}fromScene(t,e=0,n=.1,s=100,r={}){let{size:a=256,position:o=Dp}=r;il=this._renderer.getRenderTarget(),sl=this._renderer.getActiveCubeFace(),rl=this._renderer.getActiveMipmapLevel(),al=this._renderer.xr.enabled,this._renderer.xr.enabled=!1,this._setSize(a);let c=this._allocateTargets();return c.depthBuffer=!0,this._sceneToCubeUV(t,n,s,c,o),e>0&&this._blur(c,0,0,e),this._applyPMREM(c),this._cleanup(c),c}fromEquirectangular(t,e=null){return this._fromTexture(t,e)}fromCubemap(t,e=null){return this._fromTexture(t,e)}compileCubemapShader(){this._cubemapMaterial===null&&(this._cubemapMaterial=jc(),this._compileMaterial(this._cubemapMaterial))}compileEquirectangularShader(){this._equirectMaterial===null&&(this._equirectMaterial=Qc(),this._compileMaterial(this._equirectMaterial))}dispose(){this._dispose(),this._cubemapMaterial!==null&&this._cubemapMaterial.dispose(),this._equirectMaterial!==null&&this._equirectMaterial.dispose()}_setSize(t){this._lodMax=Math.floor(Math.log2(t)),this._cubeSize=Math.pow(2,this._lodMax)}_dispose(){this._blurMaterial!==null&&this._blurMaterial.dispose(),this._pingPongRenderTarget!==null&&this._pingPongRenderTarget.dispose();for(let t=0;t<this._lodPlanes.length;t++)this._lodPlanes[t].dispose()}_cleanup(t){this._renderer.setRenderTarget(il,sl,rl),this._renderer.xr.enabled=al,t.scissorTest=!1,Ba(t,0,0,t.width,t.height)}_fromTexture(t,e){t.mapping===fi||t.mapping===pi?this._setSize(t.image.length===0?16:t.image[0].width||t.image[0].image.width):this._setSize(t.image.width/4),il=this._renderer.getRenderTarget(),sl=this._renderer.getActiveCubeFace(),rl=this._renderer.getActiveMipmapLevel(),al=this._renderer.xr.enabled,this._renderer.xr.enabled=!1;let n=e||this._allocateTargets();return this._textureToCubeUV(t,n),this._applyPMREM(n),this._cleanup(n),n}_allocateTargets(){let t=3*Math.max(this._cubeSize,112),e=4*this._cubeSize,n={magFilter:je,minFilter:je,generateMipmaps:!1,type:Xi,format:Ye,colorSpace:oi,depthBuffer:!1},s=Kc(t,e,n);if(this._pingPongRenderTarget===null||this._pingPongRenderTarget.width!==t||this._pingPongRenderTarget.height!==e){this._pingPongRenderTarget!==null&&this._dispose(),this._pingPongRenderTarget=Kc(t,e,n);let{_lodMax:r}=this;({sizeLods:this._sizeLods,lodPlanes:this._lodPlanes,sigmas:this._sigmas}=Up(r)),this._blurMaterial=Np(r,t,e)}return s}_compileMaterial(t){let e=new ge(this._lodPlanes[0],t);this._renderer.compile(e,nl)}_sceneToCubeUV(t,e,n,s,r){let c=new Pe(90,1,e,n),l=[1,-1,1,1,1,1],u=[1,1,1,-1,-1,-1],h=this._renderer,f=h.autoClear,d=h.toneMapping;h.getClearColor(Jc),h.toneMapping=In,h.autoClear=!1,h.state.buffers.depth.getReversed()&&(h.setRenderTarget(s),h.clearDepth(),h.setRenderTarget(null));let v=new bn({name:"PMREM.Background",side:Ce,depthWrite:!1,depthTest:!1}),m=new ge(new Wn,v),p=!1,g=t.background;g?g.isColor&&(v.color.copy(g),t.background=null,p=!0):(v.color.copy(Jc),p=!0);for(let _=0;_<6;_++){let x=_%3;x===0?(c.up.set(0,l[_],0),c.position.set(r.x,r.y,r.z),c.lookAt(r.x+u[_],r.y,r.z)):x===1?(c.up.set(0,0,l[_]),c.position.set(r.x,r.y,r.z),c.lookAt(r.x,r.y+u[_],r.z)):(c.up.set(0,l[_],0),c.position.set(r.x,r.y,r.z),c.lookAt(r.x,r.y,r.z+u[_]));let E=this._cubeSize;Ba(s,x*E,_>2?E:0,E,E),h.setRenderTarget(s),p&&h.render(m,c),h.render(t,c)}m.geometry.dispose(),m.material.dispose(),h.toneMapping=d,h.autoClear=f,t.background=g}_textureToCubeUV(t,e){let n=this._renderer,s=t.mapping===fi||t.mapping===pi;s?(this._cubemapMaterial===null&&(this._cubemapMaterial=jc()),this._cubemapMaterial.uniforms.flipEnvMap.value=t.isRenderTargetTexture===!1?-1:1):this._equirectMaterial===null&&(this._equirectMaterial=Qc());let r=s?this._cubemapMaterial:this._equirectMaterial,a=new ge(this._lodPlanes[0],r),o=r.uniforms;o.envMap.value=t;let c=this._cubeSize;Ba(e,0,0,3*c,2*c),n.setRenderTarget(e),n.render(a,nl)}_applyPMREM(t){let e=this._renderer,n=e.autoClear;e.autoClear=!1;let s=this._lodPlanes.length;for(let r=1;r<s;r++){let a=Math.sqrt(this._sigmas[r]*this._sigmas[r]-this._sigmas[r-1]*this._sigmas[r-1]),o=$c[(s-r-1)%$c.length];this._blur(t,r-1,r,a,o)}e.autoClear=n}_blur(t,e,n,s,r){let a=this._pingPongRenderTarget;this._halfBlur(t,a,e,n,s,"latitudinal",r),this._halfBlur(a,t,n,n,s,"longitudinal",r)}_halfBlur(t,e,n,s,r,a,o){let c=this._renderer,l=this._blurMaterial;a!=="latitudinal"&&a!=="longitudinal"&&console.error("blur direction must be either latitudinal or longitudinal!");let u=3,h=new ge(this._lodPlanes[s],l),f=l.uniforms,d=this._sizeLods[n]-1,y=isFinite(r)?Math.PI/(2*d):2*Math.PI/(2*yi-1),v=r/y,m=isFinite(r)?1+Math.floor(u*v):yi;m>yi&&console.warn(`sigmaRadians, ${r}, is too large and will clip, as it requested ${m} samples when the maximum is set to ${yi}`);let p=[],g=0;for(let A=0;A<yi;++A){let I=A/v,b=Math.exp(-I*I/2);p.push(b),A===0?g+=b:A<m&&(g+=2*b)}for(let A=0;A<p.length;A++)p[A]=p[A]/g;f.envMap.value=t.texture,f.samples.value=m,f.weights.value=p,f.latitudinal.value=a==="latitudinal",o&&(f.poleAxis.value=o);let{_lodMax:_}=this;f.dTheta.value=y,f.mipInt.value=_-n;let x=this._sizeLods[s],E=3*x*(s>_-$i?s-_+$i:0),T=4*(this._cubeSize-x);Ba(e,E,T,3*x,2*x),c.setRenderTarget(e),c.render(h,nl)}};function Up(i){let t=[],e=[],n=[],s=i,r=i-$i+1+Zc.length;for(let a=0;a<r;a++){let o=Math.pow(2,s);e.push(o);let c=1/o;a>i-$i?c=Zc[a-i+$i-1]:a===0&&(c=0),n.push(c);let l=1/(o-2),u=-l,h=1+l,f=[u,u,h,u,h,h,u,u,h,h,u,h],d=6,y=6,v=3,m=2,p=1,g=new Float32Array(v*y*d),_=new Float32Array(m*y*d),x=new Float32Array(p*y*d);for(let T=0;T<d;T++){let A=T%3*2/3-1,I=T>2?0:-1,b=[A,I,0,A+2/3,I,0,A+2/3,I+1,0,A,I,0,A+2/3,I+1,0,A,I+1,0];g.set(b,v*y*T),_.set(f,m*y*T);let S=[T,T,T,T,T,T];x.set(S,p*y*T)}let E=new qe;E.setAttribute("position",new ze(g,v)),E.setAttribute("uv",new ze(_,m)),E.setAttribute("faceIndex",new ze(x,p)),t.push(E),s>$i&&s--}return{lodPlanes:t,sizeLods:e,sigmas:n}}function Kc(i,t,e){let n=new on(i,t,e);return n.texture.mapping=Fs,n.texture.name="PMREM.cubeUv",n.scissorTest=!0,n}function Ba(i,t,e,n,s){i.viewport.set(t,e,n,s),i.scissor.set(t,e,n,s)}function Np(i,t,e){let n=new Float32Array(yi),s=new U(0,1,0);return new en({name:"SphericalGaussianBlur",defines:{n:yi,CUBEUV_TEXEL_WIDTH:1/t,CUBEUV_TEXEL_HEIGHT:1/e,CUBEUV_MAX_MIP:`${i}.0`},uniforms:{envMap:{value:null},samples:{value:1},weights:{value:n},latitudinal:{value:!1},dTheta:{value:0},mipInt:{value:0},poleAxis:{value:s}},vertexShader:gl(),fragmentShader:`

			precision mediump float;
			precision mediump int;

			varying vec3 vOutputDirection;

			uniform sampler2D envMap;
			uniform int samples;
			uniform float weights[ n ];
			uniform bool latitudinal;
			uniform float dTheta;
			uniform float mipInt;
			uniform vec3 poleAxis;

			#define ENVMAP_TYPE_CUBE_UV
			#include <cube_uv_reflection_fragment>

			vec3 getSample( float theta, vec3 axis ) {

				float cosTheta = cos( theta );
				// Rodrigues' axis-angle rotation
				vec3 sampleDirection = vOutputDirection * cosTheta
					+ cross( axis, vOutputDirection ) * sin( theta )
					+ axis * dot( axis, vOutputDirection ) * ( 1.0 - cosTheta );

				return bilinearCubeUV( envMap, sampleDirection, mipInt );

			}

			void main() {

				vec3 axis = latitudinal ? poleAxis : cross( poleAxis, vOutputDirection );

				if ( all( equal( axis, vec3( 0.0 ) ) ) ) {

					axis = vec3( vOutputDirection.z, 0.0, - vOutputDirection.x );

				}

				axis = normalize( axis );

				gl_FragColor = vec4( 0.0, 0.0, 0.0, 1.0 );
				gl_FragColor.rgb += weights[ 0 ] * getSample( 0.0, axis );

				for ( int i = 1; i < n; i++ ) {

					if ( i >= samples ) {

						break;

					}

					float theta = dTheta * float( i );
					gl_FragColor.rgb += weights[ i ] * getSample( -1.0 * theta, axis );
					gl_FragColor.rgb += weights[ i ] * getSample( theta, axis );

				}

			}
		`,blending:Rn,depthTest:!1,depthWrite:!1})}function Qc(){return new en({name:"EquirectangularToCubeUV",uniforms:{envMap:{value:null}},vertexShader:gl(),fragmentShader:`

			precision mediump float;
			precision mediump int;

			varying vec3 vOutputDirection;

			uniform sampler2D envMap;

			#include <common>

			void main() {

				vec3 outputDirection = normalize( vOutputDirection );
				vec2 uv = equirectUv( outputDirection );

				gl_FragColor = vec4( texture2D ( envMap, uv ).rgb, 1.0 );

			}
		`,blending:Rn,depthTest:!1,depthWrite:!1})}function jc(){return new en({name:"CubemapToCubeUV",uniforms:{envMap:{value:null},flipEnvMap:{value:-1}},vertexShader:gl(),fragmentShader:`

			precision mediump float;
			precision mediump int;

			uniform float flipEnvMap;

			varying vec3 vOutputDirection;

			uniform samplerCube envMap;

			void main() {

				gl_FragColor = textureCube( envMap, vec3( flipEnvMap * vOutputDirection.x, vOutputDirection.yz ) );

			}
		`,blending:Rn,depthTest:!1,depthWrite:!1})}function gl(){return`

		precision mediump float;
		precision mediump int;

		attribute float faceIndex;

		varying vec3 vOutputDirection;

		// RH coordinate system; PMREM face-indexing convention
		vec3 getDirection( vec2 uv, float face ) {

			uv = 2.0 * uv - 1.0;

			vec3 direction = vec3( uv, 1.0 );

			if ( face == 0.0 ) {

				direction = direction.zyx; // ( 1, v, u ) pos x

			} else if ( face == 1.0 ) {

				direction = direction.xzy;
				direction.xz *= -1.0; // ( -u, 1, -v ) pos y

			} else if ( face == 2.0 ) {

				direction.x *= -1.0; // ( -u, v, 1 ) pos z

			} else if ( face == 3.0 ) {

				direction = direction.zyx;
				direction.xz *= -1.0; // ( -1, v, -u ) neg x

			} else if ( face == 4.0 ) {

				direction = direction.xzy;
				direction.xy *= -1.0; // ( -u, -1, v ) neg y

			} else if ( face == 5.0 ) {

				direction.z *= -1.0; // ( u, v, -1 ) neg z

			}

			return direction;

		}

		void main() {

			vOutputDirection = getDirection( uv, faceIndex );
			gl_Position = vec4( position, 1.0 );

		}
	`}function Fp(i){let t=new WeakMap,e=null;function n(o){if(o&&o.isTexture){let c=o.mapping,l=c===ta||c===ea,u=c===fi||c===pi;if(l||u){let h=t.get(o),f=h!==void 0?h.texture.pmremVersion:0;if(o.isRenderTargetTexture&&o.pmremVersion!==f)return e===null&&(e=new ka(i)),h=l?e.fromEquirectangular(o,h):e.fromCubemap(o,h),h.texture.pmremVersion=o.pmremVersion,t.set(o,h),h.texture;if(h!==void 0)return h.texture;{let d=o.image;return l&&d&&d.height>0||u&&d&&s(d)?(e===null&&(e=new ka(i)),h=l?e.fromEquirectangular(o):e.fromCubemap(o),h.texture.pmremVersion=o.pmremVersion,t.set(o,h),o.addEventListener("dispose",r),h.texture):null}}}return o}function s(o){let c=0,l=6;for(let u=0;u<l;u++)o[u]!==void 0&&c++;return c===l}function r(o){let c=o.target;c.removeEventListener("dispose",r);let l=t.get(c);l!==void 0&&(t.delete(c),l.dispose())}function a(){t=new WeakMap,e!==null&&(e.dispose(),e=null)}return{get:n,dispose:a}}function Op(i){let t={};function e(n){if(t[n]!==void 0)return t[n];let s;switch(n){case"WEBGL_depth_texture":s=i.getExtension("WEBGL_depth_texture")||i.getExtension("MOZ_WEBGL_depth_texture")||i.getExtension("WEBKIT_WEBGL_depth_texture");break;case"EXT_texture_filter_anisotropic":s=i.getExtension("EXT_texture_filter_anisotropic")||i.getExtension("MOZ_EXT_texture_filter_anisotropic")||i.getExtension("WEBKIT_EXT_texture_filter_anisotropic");break;case"WEBGL_compressed_texture_s3tc":s=i.getExtension("WEBGL_compressed_texture_s3tc")||i.getExtension("MOZ_WEBGL_compressed_texture_s3tc")||i.getExtension("WEBKIT_WEBGL_compressed_texture_s3tc");break;case"WEBGL_compressed_texture_pvrtc":s=i.getExtension("WEBGL_compressed_texture_pvrtc")||i.getExtension("WEBKIT_WEBGL_compressed_texture_pvrtc");break;default:s=i.getExtension(n)}return t[n]=s,s}return{has:function(n){return e(n)!==null},init:function(){e("EXT_color_buffer_float"),e("WEBGL_clip_cull_distance"),e("OES_texture_float_linear"),e("EXT_color_buffer_half_float"),e("WEBGL_multisampled_render_to_texture"),e("WEBGL_render_shared_exponent")},get:function(n){let s=e(n);return s===null&&Fi("THREE.WebGLRenderer: "+n+" extension not supported."),s}}}function Bp(i,t,e,n){let s={},r=new WeakMap;function a(h){let f=h.target;f.index!==null&&t.remove(f.index);for(let y in f.attributes)t.remove(f.attributes[y]);f.removeEventListener("dispose",a),delete s[f.id];let d=r.get(f);d&&(t.remove(d),r.delete(f)),n.releaseStatesOfGeometry(f),f.isInstancedBufferGeometry===!0&&delete f._maxInstanceCount,e.memory.geometries--}function o(h,f){return s[f.id]===!0||(f.addEventListener("dispose",a),s[f.id]=!0,e.memory.geometries++),f}function c(h){let f=h.attributes;for(let d in f)t.update(f[d],i.ARRAY_BUFFER)}function l(h){let f=[],d=h.index,y=h.attributes.position,v=0;if(d!==null){let g=d.array;v=d.version;for(let _=0,x=g.length;_<x;_+=3){let E=g[_+0],T=g[_+1],A=g[_+2];f.push(E,T,T,A,A,E)}}else if(y!==void 0){let g=y.array;v=y.version;for(let _=0,x=g.length/3-1;_<x;_+=3){let E=_+0,T=_+1,A=_+2;f.push(E,T,T,A,A,E)}}else return;let m=new($o(f)?xs:_s)(f,1);m.version=v;let p=r.get(h);p&&t.remove(p),r.set(h,m)}function u(h){let f=r.get(h);if(f){let d=h.index;d!==null&&f.version<d.version&&l(h)}else l(h);return r.get(h)}return{get:o,update:c,getWireframeAttribute:u}}function zp(i,t,e){let n;function s(f){n=f}let r,a;function o(f){r=f.type,a=f.bytesPerElement}function c(f,d){i.drawElements(n,d,r,f*a),e.update(d,n,1)}function l(f,d,y){y!==0&&(i.drawElementsInstanced(n,d,r,f*a,y),e.update(d,n,y))}function u(f,d,y){if(y===0)return;t.get("WEBGL_multi_draw").multiDrawElementsWEBGL(n,d,0,r,f,0,y);let m=0;for(let p=0;p<y;p++)m+=d[p];e.update(m,n,1)}function h(f,d,y,v){if(y===0)return;let m=t.get("WEBGL_multi_draw");if(m===null)for(let p=0;p<f.length;p++)l(f[p]/a,d[p],v[p]);else{m.multiDrawElementsInstancedWEBGL(n,d,0,r,f,0,v,0,y);let p=0;for(let g=0;g<y;g++)p+=d[g]*v[g];e.update(p,n,1)}}this.setMode=s,this.setIndex=o,this.render=c,this.renderInstances=l,this.renderMultiDraw=u,this.renderMultiDrawInstances=h}function kp(i){let t={geometries:0,textures:0},e={frame:0,calls:0,triangles:0,points:0,lines:0};function n(r,a,o){switch(e.calls++,a){case i.TRIANGLES:e.triangles+=o*(r/3);break;case i.LINES:e.lines+=o*(r/2);break;case i.LINE_STRIP:e.lines+=o*(r-1);break;case i.LINE_LOOP:e.lines+=o*r;break;case i.POINTS:e.points+=o*r;break;default:console.error("THREE.WebGLInfo: Unknown draw mode:",a);break}}function s(){e.calls=0,e.triangles=0,e.points=0,e.lines=0}return{memory:t,render:e,programs:null,autoReset:!0,reset:s,update:n}}function Vp(i,t,e){let n=new WeakMap,s=new de;function r(a,o,c){let l=a.morphTargetInfluences,u=o.morphAttributes.position||o.morphAttributes.normal||o.morphAttributes.color,h=u!==void 0?u.length:0,f=n.get(o);if(f===void 0||f.count!==h){let b=function(){A.dispose(),n.delete(o),o.removeEventListener("dispose",b)};f!==void 0&&f.texture.dispose();let d=o.morphAttributes.position!==void 0,y=o.morphAttributes.normal!==void 0,v=o.morphAttributes.color!==void 0,m=o.morphAttributes.position||[],p=o.morphAttributes.normal||[],g=o.morphAttributes.color||[],_=0;d===!0&&(_=1),y===!0&&(_=2),v===!0&&(_=3);let x=o.attributes.position.count*_,E=1;x>t.maxTextureSize&&(E=Math.ceil(x/t.maxTextureSize),x=t.maxTextureSize);let T=new Float32Array(x*E*4*h),A=new ms(T,x,E,h);A.type=hn,A.needsUpdate=!0;let I=_*4;for(let S=0;S<h;S++){let R=m[S],N=p[S],D=g[S],O=x*E*4*S;for(let V=0;V<R.count;V++){let k=V*I;d===!0&&(s.fromBufferAttribute(R,V),T[O+k+0]=s.x,T[O+k+1]=s.y,T[O+k+2]=s.z,T[O+k+3]=0),y===!0&&(s.fromBufferAttribute(N,V),T[O+k+4]=s.x,T[O+k+5]=s.y,T[O+k+6]=s.z,T[O+k+7]=0),v===!0&&(s.fromBufferAttribute(D,V),T[O+k+8]=s.x,T[O+k+9]=s.y,T[O+k+10]=s.z,T[O+k+11]=D.itemSize===4?s.w:1)}}f={count:h,texture:A,size:new mt(x,E)},n.set(o,f),o.addEventListener("dispose",b)}if(a.isInstancedMesh===!0&&a.morphTexture!==null)c.getUniforms().setValue(i,"morphTexture",a.morphTexture,e);else{let d=0;for(let v=0;v<l.length;v++)d+=l[v];let y=o.morphTargetsRelative?1:1-d;c.getUniforms().setValue(i,"morphTargetBaseInfluence",y),c.getUniforms().setValue(i,"morphTargetInfluences",l)}c.getUniforms().setValue(i,"morphTargetsTexture",f.texture,e),c.getUniforms().setValue(i,"morphTargetsTextureSize",f.size)}return{update:r}}function Hp(i,t,e,n){let s=new WeakMap;function r(c){let l=n.render.frame,u=c.geometry,h=t.get(c,u);if(s.get(h)!==l&&(t.update(h),s.set(h,l)),c.isInstancedMesh&&(c.hasEventListener("dispose",o)===!1&&c.addEventListener("dispose",o),s.get(c)!==l&&(e.update(c.instanceMatrix,i.ARRAY_BUFFER),c.instanceColor!==null&&e.update(c.instanceColor,i.ARRAY_BUFFER),s.set(c,l))),c.isSkinnedMesh){let f=c.skeleton;s.get(f)!==l&&(f.update(),s.set(f,l))}return h}function a(){s=new WeakMap}function o(c){let l=c.target;l.removeEventListener("dispose",o),e.remove(l.instanceMatrix),l.instanceColor!==null&&e.remove(l.instanceColor)}return{update:r,dispose:a}}var xh=new Le,th=new Ms(1,1),yh=new ms,vh=new wr,Mh=new vs,eh=[],nh=[],ih=new Float32Array(16),sh=new Float32Array(9),rh=new Float32Array(4);function ji(i,t,e){let n=i[0];if(n<=0||n>0)return i;let s=t*e,r=eh[s];if(r===void 0&&(r=new Float32Array(s),eh[s]=r),t!==0){n.toArray(r,0);for(let a=1,o=0;a!==t;++a)o+=e,i[a].toArray(r,o)}return r}function _e(i,t){if(i.length!==t.length)return!1;for(let e=0,n=i.length;e<n;e++)if(i[e]!==t[e])return!1;return!0}function xe(i,t){for(let e=0,n=t.length;e<n;e++)i[e]=t[e]}function Va(i,t){let e=nh[t];e===void 0&&(e=new Int32Array(t),nh[t]=e);for(let n=0;n!==t;++n)e[n]=i.allocateTextureUnit();return e}function Gp(i,t){let e=this.cache;e[0]!==t&&(i.uniform1f(this.addr,t),e[0]=t)}function Wp(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2f(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(_e(e,t))return;i.uniform2fv(this.addr,t),xe(e,t)}}function Xp(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3f(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else if(t.r!==void 0)(e[0]!==t.r||e[1]!==t.g||e[2]!==t.b)&&(i.uniform3f(this.addr,t.r,t.g,t.b),e[0]=t.r,e[1]=t.g,e[2]=t.b);else{if(_e(e,t))return;i.uniform3fv(this.addr,t),xe(e,t)}}function qp(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4f(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(_e(e,t))return;i.uniform4fv(this.addr,t),xe(e,t)}}function Yp(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(_e(e,t))return;i.uniformMatrix2fv(this.addr,!1,t),xe(e,t)}else{if(_e(e,n))return;rh.set(n),i.uniformMatrix2fv(this.addr,!1,rh),xe(e,n)}}function Zp(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(_e(e,t))return;i.uniformMatrix3fv(this.addr,!1,t),xe(e,t)}else{if(_e(e,n))return;sh.set(n),i.uniformMatrix3fv(this.addr,!1,sh),xe(e,n)}}function Jp(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(_e(e,t))return;i.uniformMatrix4fv(this.addr,!1,t),xe(e,t)}else{if(_e(e,n))return;ih.set(n),i.uniformMatrix4fv(this.addr,!1,ih),xe(e,n)}}function $p(i,t){let e=this.cache;e[0]!==t&&(i.uniform1i(this.addr,t),e[0]=t)}function Kp(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2i(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(_e(e,t))return;i.uniform2iv(this.addr,t),xe(e,t)}}function Qp(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3i(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else{if(_e(e,t))return;i.uniform3iv(this.addr,t),xe(e,t)}}function jp(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4i(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(_e(e,t))return;i.uniform4iv(this.addr,t),xe(e,t)}}function tm(i,t){let e=this.cache;e[0]!==t&&(i.uniform1ui(this.addr,t),e[0]=t)}function em(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2ui(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(_e(e,t))return;i.uniform2uiv(this.addr,t),xe(e,t)}}function nm(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3ui(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else{if(_e(e,t))return;i.uniform3uiv(this.addr,t),xe(e,t)}}function im(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4ui(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(_e(e,t))return;i.uniform4uiv(this.addr,t),xe(e,t)}}function sm(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s);let r;this.type===i.SAMPLER_2D_SHADOW?(th.compareFunction=Zo,r=th):r=xh,e.setTexture2D(t||r,s)}function rm(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTexture3D(t||vh,s)}function am(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTextureCube(t||Mh,s)}function om(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTexture2DArray(t||yh,s)}function lm(i){switch(i){case 5126:return Gp;case 35664:return Wp;case 35665:return Xp;case 35666:return qp;case 35674:return Yp;case 35675:return Zp;case 35676:return Jp;case 5124:case 35670:return $p;case 35667:case 35671:return Kp;case 35668:case 35672:return Qp;case 35669:case 35673:return jp;case 5125:return tm;case 36294:return em;case 36295:return nm;case 36296:return im;case 35678:case 36198:case 36298:case 36306:case 35682:return sm;case 35679:case 36299:case 36307:return rm;case 35680:case 36300:case 36308:case 36293:return am;case 36289:case 36303:case 36311:case 36292:return om}}function cm(i,t){i.uniform1fv(this.addr,t)}function hm(i,t){let e=ji(t,this.size,2);i.uniform2fv(this.addr,e)}function um(i,t){let e=ji(t,this.size,3);i.uniform3fv(this.addr,e)}function dm(i,t){let e=ji(t,this.size,4);i.uniform4fv(this.addr,e)}function fm(i,t){let e=ji(t,this.size,4);i.uniformMatrix2fv(this.addr,!1,e)}function pm(i,t){let e=ji(t,this.size,9);i.uniformMatrix3fv(this.addr,!1,e)}function mm(i,t){let e=ji(t,this.size,16);i.uniformMatrix4fv(this.addr,!1,e)}function gm(i,t){i.uniform1iv(this.addr,t)}function _m(i,t){i.uniform2iv(this.addr,t)}function xm(i,t){i.uniform3iv(this.addr,t)}function ym(i,t){i.uniform4iv(this.addr,t)}function vm(i,t){i.uniform1uiv(this.addr,t)}function Mm(i,t){i.uniform2uiv(this.addr,t)}function Sm(i,t){i.uniform3uiv(this.addr,t)}function bm(i,t){i.uniform4uiv(this.addr,t)}function Tm(i,t,e){let n=this.cache,s=t.length,r=Va(e,s);_e(n,r)||(i.uniform1iv(this.addr,r),xe(n,r));for(let a=0;a!==s;++a)e.setTexture2D(t[a]||xh,r[a])}function Em(i,t,e){let n=this.cache,s=t.length,r=Va(e,s);_e(n,r)||(i.uniform1iv(this.addr,r),xe(n,r));for(let a=0;a!==s;++a)e.setTexture3D(t[a]||vh,r[a])}function wm(i,t,e){let n=this.cache,s=t.length,r=Va(e,s);_e(n,r)||(i.uniform1iv(this.addr,r),xe(n,r));for(let a=0;a!==s;++a)e.setTextureCube(t[a]||Mh,r[a])}function Am(i,t,e){let n=this.cache,s=t.length,r=Va(e,s);_e(n,r)||(i.uniform1iv(this.addr,r),xe(n,r));for(let a=0;a!==s;++a)e.setTexture2DArray(t[a]||yh,r[a])}function Cm(i){switch(i){case 5126:return cm;case 35664:return hm;case 35665:return um;case 35666:return dm;case 35674:return fm;case 35675:return pm;case 35676:return mm;case 5124:case 35670:return gm;case 35667:case 35671:return _m;case 35668:case 35672:return xm;case 35669:case 35673:return ym;case 5125:return vm;case 36294:return Mm;case 36295:return Sm;case 36296:return bm;case 35678:case 36198:case 36298:case 36306:case 35682:return Tm;case 35679:case 36299:case 36307:return Em;case 35680:case 36300:case 36308:case 36293:return wm;case 36289:case 36303:case 36311:case 36292:return Am}}var ll=class{constructor(t,e,n){this.id=t,this.addr=n,this.cache=[],this.type=e.type,this.setValue=lm(e.type)}},cl=class{constructor(t,e,n){this.id=t,this.addr=n,this.cache=[],this.type=e.type,this.size=e.size,this.setValue=Cm(e.type)}},hl=class{constructor(t){this.id=t,this.seq=[],this.map={}}setValue(t,e,n){let s=this.seq;for(let r=0,a=s.length;r!==a;++r){let o=s[r];o.setValue(t,e[o.id],n)}}},ol=/(\w+)(\])?(\[|\.)?/g;function ah(i,t){i.seq.push(t),i.map[t.id]=t}function Rm(i,t,e){let n=i.name,s=n.length;for(ol.lastIndex=0;;){let r=ol.exec(n),a=ol.lastIndex,o=r[1],c=r[2]==="]",l=r[3];if(c&&(o=o|0),l===void 0||l==="["&&a+2===s){ah(e,l===void 0?new ll(o,i,t):new cl(o,i,t));break}else{let h=e.map[o];h===void 0&&(h=new hl(o),ah(e,h)),e=h}}}var Ki=class{constructor(t,e){this.seq=[],this.map={};let n=t.getProgramParameter(e,t.ACTIVE_UNIFORMS);for(let s=0;s<n;++s){let r=t.getActiveUniform(e,s),a=t.getUniformLocation(e,r.name);Rm(r,a,this)}}setValue(t,e,n,s){let r=this.map[e];r!==void 0&&r.setValue(t,n,s)}setOptional(t,e,n){let s=e[n];s!==void 0&&this.setValue(t,n,s)}static upload(t,e,n,s){for(let r=0,a=e.length;r!==a;++r){let o=e[r],c=n[o.id];c.needsUpdate!==!1&&o.setValue(t,c.value,s)}}static seqWithValue(t,e){let n=[];for(let s=0,r=t.length;s!==r;++s){let a=t[s];a.id in e&&n.push(a)}return n}};function oh(i,t,e){let n=i.createShader(t);return i.shaderSource(n,e),i.compileShader(n),n}var Im=37297,Pm=0;function Lm(i,t){let e=i.split(`
`),n=[],s=Math.max(t-6,0),r=Math.min(t+6,e.length);for(let a=s;a<r;a++){let o=a+1;n.push(`${o===t?">":" "} ${o}: ${e[a]}`)}return n.join(`
`)}var lh=new Gt;function Dm(i){$t._getMatrix(lh,$t.workingColorSpace,i);let t=`mat3( ${lh.elements.map(e=>e.toFixed(4))} )`;switch($t.getTransfer(i)){case ds:return[t,"LinearTransferOETF"];case jt:return[t,"sRGBTransferOETF"];default:return console.warn("THREE.WebGLProgram: Unsupported color space: ",i),[t,"LinearTransferOETF"]}}function ch(i,t,e){let n=i.getShaderParameter(t,i.COMPILE_STATUS),r=(i.getShaderInfoLog(t)||"").trim();if(n&&r==="")return"";let a=/ERROR: 0:(\d+)/.exec(r);if(a){let o=parseInt(a[1]);return e.toUpperCase()+`

`+r+`

`+Lm(i.getShaderSource(t),o)}else return r}function Um(i,t){let e=Dm(t);return[`vec4 ${i}( vec4 value ) {`,`	return ${e[1]}( vec4( value.rgb * ${e[0]}, value.a ) );`,"}"].join(`
`)}function Nm(i,t){let e;switch(t){case Mc:e="Linear";break;case Sc:e="Reinhard";break;case bc:e="Cineon";break;case Tc:e="ACESFilmic";break;case wc:e="AgX";break;case Ac:e="Neutral";break;case Ec:e="Custom";break;default:console.warn("THREE.WebGLProgram: Unsupported toneMapping:",t),e="Linear"}return"vec3 "+i+"( vec3 color ) { return "+e+"ToneMapping( color ); }"}var za=new U;function Fm(){$t.getLuminanceCoefficients(za);let i=za.x.toFixed(4),t=za.y.toFixed(4),e=za.z.toFixed(4);return["float luminance( const in vec3 rgb ) {",`	const vec3 weights = vec3( ${i}, ${t}, ${e} );`,"	return dot( weights, rgb );","}"].join(`
`)}function Om(i){return[i.extensionClipCullDistance?"#extension GL_ANGLE_clip_cull_distance : require":"",i.extensionMultiDraw?"#extension GL_ANGLE_multi_draw : require":""].filter(Hs).join(`
`)}function Bm(i){let t=[];for(let e in i){let n=i[e];n!==!1&&t.push("#define "+e+" "+n)}return t.join(`
`)}function zm(i,t){let e={},n=i.getProgramParameter(t,i.ACTIVE_ATTRIBUTES);for(let s=0;s<n;s++){let r=i.getActiveAttrib(t,s),a=r.name,o=1;r.type===i.FLOAT_MAT2&&(o=2),r.type===i.FLOAT_MAT3&&(o=3),r.type===i.FLOAT_MAT4&&(o=4),e[a]={type:r.type,location:i.getAttribLocation(t,a),locationSize:o}}return e}function Hs(i){return i!==""}function hh(i,t){let e=t.numSpotLightShadows+t.numSpotLightMaps-t.numSpotLightShadowsWithMaps;return i.replace(/NUM_DIR_LIGHTS/g,t.numDirLights).replace(/NUM_SPOT_LIGHTS/g,t.numSpotLights).replace(/NUM_SPOT_LIGHT_MAPS/g,t.numSpotLightMaps).replace(/NUM_SPOT_LIGHT_COORDS/g,e).replace(/NUM_RECT_AREA_LIGHTS/g,t.numRectAreaLights).replace(/NUM_POINT_LIGHTS/g,t.numPointLights).replace(/NUM_HEMI_LIGHTS/g,t.numHemiLights).replace(/NUM_DIR_LIGHT_SHADOWS/g,t.numDirLightShadows).replace(/NUM_SPOT_LIGHT_SHADOWS_WITH_MAPS/g,t.numSpotLightShadowsWithMaps).replace(/NUM_SPOT_LIGHT_SHADOWS/g,t.numSpotLightShadows).replace(/NUM_POINT_LIGHT_SHADOWS/g,t.numPointLightShadows)}function uh(i,t){return i.replace(/NUM_CLIPPING_PLANES/g,t.numClippingPlanes).replace(/UNION_CLIPPING_PLANES/g,t.numClippingPlanes-t.numClipIntersection)}var km=/^[ \t]*#include +<([\w\d./]+)>/gm;function ul(i){return i.replace(km,Hm)}var Vm=new Map;function Hm(i,t){let e=Xt[t];if(e===void 0){let n=Vm.get(t);if(n!==void 0)e=Xt[n],console.warn('THREE.WebGLRenderer: Shader chunk "%s" has been deprecated. Use "%s" instead.',t,n);else throw new Error("Can not resolve #include <"+t+">")}return ul(e)}var Gm=/#pragma unroll_loop_start\s+for\s*\(\s*int\s+i\s*=\s*(\d+)\s*;\s*i\s*<\s*(\d+)\s*;\s*i\s*\+\+\s*\)\s*{([\s\S]+?)}\s+#pragma unroll_loop_end/g;function dh(i){return i.replace(Gm,Wm)}function Wm(i,t,e,n){let s="";for(let r=parseInt(t);r<parseInt(e);r++)s+=n.replace(/\[\s*i\s*\]/g,"[ "+r+" ]").replace(/UNROLLED_LOOP_INDEX/g,r);return s}function fh(i){let t=`precision ${i.precision} float;
	precision ${i.precision} int;
	precision ${i.precision} sampler2D;
	precision ${i.precision} samplerCube;
	precision ${i.precision} sampler3D;
	precision ${i.precision} sampler2DArray;
	precision ${i.precision} sampler2DShadow;
	precision ${i.precision} samplerCubeShadow;
	precision ${i.precision} sampler2DArrayShadow;
	precision ${i.precision} isampler2D;
	precision ${i.precision} isampler3D;
	precision ${i.precision} isamplerCube;
	precision ${i.precision} isampler2DArray;
	precision ${i.precision} usampler2D;
	precision ${i.precision} usampler3D;
	precision ${i.precision} usamplerCube;
	precision ${i.precision} usampler2DArray;
	`;return i.precision==="highp"?t+=`
#define HIGH_PRECISION`:i.precision==="mediump"?t+=`
#define MEDIUM_PRECISION`:i.precision==="lowp"&&(t+=`
#define LOW_PRECISION`),t}function Xm(i){let t="SHADOWMAP_TYPE_BASIC";return i.shadowMapType===Do?t="SHADOWMAP_TYPE_PCF":i.shadowMapType===tc?t="SHADOWMAP_TYPE_PCF_SOFT":i.shadowMapType===ln&&(t="SHADOWMAP_TYPE_VSM"),t}function qm(i){let t="ENVMAP_TYPE_CUBE";if(i.envMap)switch(i.envMapMode){case fi:case pi:t="ENVMAP_TYPE_CUBE";break;case Fs:t="ENVMAP_TYPE_CUBE_UV";break}return t}function Ym(i){let t="ENVMAP_MODE_REFLECTION";return i.envMap&&i.envMapMode===pi&&(t="ENVMAP_MODE_REFRACTION"),t}function Zm(i){let t="ENVMAP_BLENDING_NONE";if(i.envMap)switch(i.combine){case Oo:t="ENVMAP_BLENDING_MULTIPLY";break;case yc:t="ENVMAP_BLENDING_MIX";break;case vc:t="ENVMAP_BLENDING_ADD";break}return t}function Jm(i){let t=i.envMapCubeUVHeight;if(t===null)return null;let e=Math.log2(t)-2,n=1/t;return{texelWidth:1/(3*Math.max(Math.pow(2,e),112)),texelHeight:n,maxMip:e}}function $m(i,t,e,n){let s=i.getContext(),r=e.defines,a=e.vertexShader,o=e.fragmentShader,c=Xm(e),l=qm(e),u=Ym(e),h=Zm(e),f=Jm(e),d=Om(e),y=Bm(r),v=s.createProgram(),m,p,g=e.glslVersion?"#version "+e.glslVersion+`
`:"";e.isRawShaderMaterial?(m=["#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,y].filter(Hs).join(`
`),m.length>0&&(m+=`
`),p=["#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,y].filter(Hs).join(`
`),p.length>0&&(p+=`
`)):(m=[fh(e),"#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,y,e.extensionClipCullDistance?"#define USE_CLIP_DISTANCE":"",e.batching?"#define USE_BATCHING":"",e.batchingColor?"#define USE_BATCHING_COLOR":"",e.instancing?"#define USE_INSTANCING":"",e.instancingColor?"#define USE_INSTANCING_COLOR":"",e.instancingMorph?"#define USE_INSTANCING_MORPH":"",e.useFog&&e.fog?"#define USE_FOG":"",e.useFog&&e.fogExp2?"#define FOG_EXP2":"",e.map?"#define USE_MAP":"",e.envMap?"#define USE_ENVMAP":"",e.envMap?"#define "+u:"",e.lightMap?"#define USE_LIGHTMAP":"",e.aoMap?"#define USE_AOMAP":"",e.bumpMap?"#define USE_BUMPMAP":"",e.normalMap?"#define USE_NORMALMAP":"",e.normalMapObjectSpace?"#define USE_NORMALMAP_OBJECTSPACE":"",e.normalMapTangentSpace?"#define USE_NORMALMAP_TANGENTSPACE":"",e.displacementMap?"#define USE_DISPLACEMENTMAP":"",e.emissiveMap?"#define USE_EMISSIVEMAP":"",e.anisotropy?"#define USE_ANISOTROPY":"",e.anisotropyMap?"#define USE_ANISOTROPYMAP":"",e.clearcoatMap?"#define USE_CLEARCOATMAP":"",e.clearcoatRoughnessMap?"#define USE_CLEARCOAT_ROUGHNESSMAP":"",e.clearcoatNormalMap?"#define USE_CLEARCOAT_NORMALMAP":"",e.iridescenceMap?"#define USE_IRIDESCENCEMAP":"",e.iridescenceThicknessMap?"#define USE_IRIDESCENCE_THICKNESSMAP":"",e.specularMap?"#define USE_SPECULARMAP":"",e.specularColorMap?"#define USE_SPECULAR_COLORMAP":"",e.specularIntensityMap?"#define USE_SPECULAR_INTENSITYMAP":"",e.roughnessMap?"#define USE_ROUGHNESSMAP":"",e.metalnessMap?"#define USE_METALNESSMAP":"",e.alphaMap?"#define USE_ALPHAMAP":"",e.alphaHash?"#define USE_ALPHAHASH":"",e.transmission?"#define USE_TRANSMISSION":"",e.transmissionMap?"#define USE_TRANSMISSIONMAP":"",e.thicknessMap?"#define USE_THICKNESSMAP":"",e.sheenColorMap?"#define USE_SHEEN_COLORMAP":"",e.sheenRoughnessMap?"#define USE_SHEEN_ROUGHNESSMAP":"",e.mapUv?"#define MAP_UV "+e.mapUv:"",e.alphaMapUv?"#define ALPHAMAP_UV "+e.alphaMapUv:"",e.lightMapUv?"#define LIGHTMAP_UV "+e.lightMapUv:"",e.aoMapUv?"#define AOMAP_UV "+e.aoMapUv:"",e.emissiveMapUv?"#define EMISSIVEMAP_UV "+e.emissiveMapUv:"",e.bumpMapUv?"#define BUMPMAP_UV "+e.bumpMapUv:"",e.normalMapUv?"#define NORMALMAP_UV "+e.normalMapUv:"",e.displacementMapUv?"#define DISPLACEMENTMAP_UV "+e.displacementMapUv:"",e.metalnessMapUv?"#define METALNESSMAP_UV "+e.metalnessMapUv:"",e.roughnessMapUv?"#define ROUGHNESSMAP_UV "+e.roughnessMapUv:"",e.anisotropyMapUv?"#define ANISOTROPYMAP_UV "+e.anisotropyMapUv:"",e.clearcoatMapUv?"#define CLEARCOATMAP_UV "+e.clearcoatMapUv:"",e.clearcoatNormalMapUv?"#define CLEARCOAT_NORMALMAP_UV "+e.clearcoatNormalMapUv:"",e.clearcoatRoughnessMapUv?"#define CLEARCOAT_ROUGHNESSMAP_UV "+e.clearcoatRoughnessMapUv:"",e.iridescenceMapUv?"#define IRIDESCENCEMAP_UV "+e.iridescenceMapUv:"",e.iridescenceThicknessMapUv?"#define IRIDESCENCE_THICKNESSMAP_UV "+e.iridescenceThicknessMapUv:"",e.sheenColorMapUv?"#define SHEEN_COLORMAP_UV "+e.sheenColorMapUv:"",e.sheenRoughnessMapUv?"#define SHEEN_ROUGHNESSMAP_UV "+e.sheenRoughnessMapUv:"",e.specularMapUv?"#define SPECULARMAP_UV "+e.specularMapUv:"",e.specularColorMapUv?"#define SPECULAR_COLORMAP_UV "+e.specularColorMapUv:"",e.specularIntensityMapUv?"#define SPECULAR_INTENSITYMAP_UV "+e.specularIntensityMapUv:"",e.transmissionMapUv?"#define TRANSMISSIONMAP_UV "+e.transmissionMapUv:"",e.thicknessMapUv?"#define THICKNESSMAP_UV "+e.thicknessMapUv:"",e.vertexTangents&&e.flatShading===!1?"#define USE_TANGENT":"",e.vertexColors?"#define USE_COLOR":"",e.vertexAlphas?"#define USE_COLOR_ALPHA":"",e.vertexUv1s?"#define USE_UV1":"",e.vertexUv2s?"#define USE_UV2":"",e.vertexUv3s?"#define USE_UV3":"",e.pointsUvs?"#define USE_POINTS_UV":"",e.flatShading?"#define FLAT_SHADED":"",e.skinning?"#define USE_SKINNING":"",e.morphTargets?"#define USE_MORPHTARGETS":"",e.morphNormals&&e.flatShading===!1?"#define USE_MORPHNORMALS":"",e.morphColors?"#define USE_MORPHCOLORS":"",e.morphTargetsCount>0?"#define MORPHTARGETS_TEXTURE_STRIDE "+e.morphTextureStride:"",e.morphTargetsCount>0?"#define MORPHTARGETS_COUNT "+e.morphTargetsCount:"",e.doubleSided?"#define DOUBLE_SIDED":"",e.flipSided?"#define FLIP_SIDED":"",e.shadowMapEnabled?"#define USE_SHADOWMAP":"",e.shadowMapEnabled?"#define "+c:"",e.sizeAttenuation?"#define USE_SIZEATTENUATION":"",e.numLightProbes>0?"#define USE_LIGHT_PROBES":"",e.logarithmicDepthBuffer?"#define USE_LOGARITHMIC_DEPTH_BUFFER":"",e.reversedDepthBuffer?"#define USE_REVERSED_DEPTH_BUFFER":"","uniform mat4 modelMatrix;","uniform mat4 modelViewMatrix;","uniform mat4 projectionMatrix;","uniform mat4 viewMatrix;","uniform mat3 normalMatrix;","uniform vec3 cameraPosition;","uniform bool isOrthographic;","#ifdef USE_INSTANCING","	attribute mat4 instanceMatrix;","#endif","#ifdef USE_INSTANCING_COLOR","	attribute vec3 instanceColor;","#endif","#ifdef USE_INSTANCING_MORPH","	uniform sampler2D morphTexture;","#endif","attribute vec3 position;","attribute vec3 normal;","attribute vec2 uv;","#ifdef USE_UV1","	attribute vec2 uv1;","#endif","#ifdef USE_UV2","	attribute vec2 uv2;","#endif","#ifdef USE_UV3","	attribute vec2 uv3;","#endif","#ifdef USE_TANGENT","	attribute vec4 tangent;","#endif","#if defined( USE_COLOR_ALPHA )","	attribute vec4 color;","#elif defined( USE_COLOR )","	attribute vec3 color;","#endif","#ifdef USE_SKINNING","	attribute vec4 skinIndex;","	attribute vec4 skinWeight;","#endif",`
`].filter(Hs).join(`
`),p=[fh(e),"#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,y,e.useFog&&e.fog?"#define USE_FOG":"",e.useFog&&e.fogExp2?"#define FOG_EXP2":"",e.alphaToCoverage?"#define ALPHA_TO_COVERAGE":"",e.map?"#define USE_MAP":"",e.matcap?"#define USE_MATCAP":"",e.envMap?"#define USE_ENVMAP":"",e.envMap?"#define "+l:"",e.envMap?"#define "+u:"",e.envMap?"#define "+h:"",f?"#define CUBEUV_TEXEL_WIDTH "+f.texelWidth:"",f?"#define CUBEUV_TEXEL_HEIGHT "+f.texelHeight:"",f?"#define CUBEUV_MAX_MIP "+f.maxMip+".0":"",e.lightMap?"#define USE_LIGHTMAP":"",e.aoMap?"#define USE_AOMAP":"",e.bumpMap?"#define USE_BUMPMAP":"",e.normalMap?"#define USE_NORMALMAP":"",e.normalMapObjectSpace?"#define USE_NORMALMAP_OBJECTSPACE":"",e.normalMapTangentSpace?"#define USE_NORMALMAP_TANGENTSPACE":"",e.emissiveMap?"#define USE_EMISSIVEMAP":"",e.anisotropy?"#define USE_ANISOTROPY":"",e.anisotropyMap?"#define USE_ANISOTROPYMAP":"",e.clearcoat?"#define USE_CLEARCOAT":"",e.clearcoatMap?"#define USE_CLEARCOATMAP":"",e.clearcoatRoughnessMap?"#define USE_CLEARCOAT_ROUGHNESSMAP":"",e.clearcoatNormalMap?"#define USE_CLEARCOAT_NORMALMAP":"",e.dispersion?"#define USE_DISPERSION":"",e.iridescence?"#define USE_IRIDESCENCE":"",e.iridescenceMap?"#define USE_IRIDESCENCEMAP":"",e.iridescenceThicknessMap?"#define USE_IRIDESCENCE_THICKNESSMAP":"",e.specularMap?"#define USE_SPECULARMAP":"",e.specularColorMap?"#define USE_SPECULAR_COLORMAP":"",e.specularIntensityMap?"#define USE_SPECULAR_INTENSITYMAP":"",e.roughnessMap?"#define USE_ROUGHNESSMAP":"",e.metalnessMap?"#define USE_METALNESSMAP":"",e.alphaMap?"#define USE_ALPHAMAP":"",e.alphaTest?"#define USE_ALPHATEST":"",e.alphaHash?"#define USE_ALPHAHASH":"",e.sheen?"#define USE_SHEEN":"",e.sheenColorMap?"#define USE_SHEEN_COLORMAP":"",e.sheenRoughnessMap?"#define USE_SHEEN_ROUGHNESSMAP":"",e.transmission?"#define USE_TRANSMISSION":"",e.transmissionMap?"#define USE_TRANSMISSIONMAP":"",e.thicknessMap?"#define USE_THICKNESSMAP":"",e.vertexTangents&&e.flatShading===!1?"#define USE_TANGENT":"",e.vertexColors||e.instancingColor||e.batchingColor?"#define USE_COLOR":"",e.vertexAlphas?"#define USE_COLOR_ALPHA":"",e.vertexUv1s?"#define USE_UV1":"",e.vertexUv2s?"#define USE_UV2":"",e.vertexUv3s?"#define USE_UV3":"",e.pointsUvs?"#define USE_POINTS_UV":"",e.gradientMap?"#define USE_GRADIENTMAP":"",e.flatShading?"#define FLAT_SHADED":"",e.doubleSided?"#define DOUBLE_SIDED":"",e.flipSided?"#define FLIP_SIDED":"",e.shadowMapEnabled?"#define USE_SHADOWMAP":"",e.shadowMapEnabled?"#define "+c:"",e.premultipliedAlpha?"#define PREMULTIPLIED_ALPHA":"",e.numLightProbes>0?"#define USE_LIGHT_PROBES":"",e.decodeVideoTexture?"#define DECODE_VIDEO_TEXTURE":"",e.decodeVideoTextureEmissive?"#define DECODE_VIDEO_TEXTURE_EMISSIVE":"",e.logarithmicDepthBuffer?"#define USE_LOGARITHMIC_DEPTH_BUFFER":"",e.reversedDepthBuffer?"#define USE_REVERSED_DEPTH_BUFFER":"","uniform mat4 viewMatrix;","uniform vec3 cameraPosition;","uniform bool isOrthographic;",e.toneMapping!==In?"#define TONE_MAPPING":"",e.toneMapping!==In?Xt.tonemapping_pars_fragment:"",e.toneMapping!==In?Nm("toneMapping",e.toneMapping):"",e.dithering?"#define DITHERING":"",e.opaque?"#define OPAQUE":"",Xt.colorspace_pars_fragment,Um("linearToOutputTexel",e.outputColorSpace),Fm(),e.useDepthPacking?"#define DEPTH_PACKING "+e.depthPacking:"",`
`].filter(Hs).join(`
`)),a=ul(a),a=hh(a,e),a=uh(a,e),o=ul(o),o=hh(o,e),o=uh(o,e),a=dh(a),o=dh(o),e.isRawShaderMaterial!==!0&&(g=`#version 300 es
`,m=[d,"#define attribute in","#define varying out","#define texture2D texture"].join(`
`)+`
`+m,p=["#define varying in",e.glslVersion===Jo?"":"layout(location = 0) out highp vec4 pc_fragColor;",e.glslVersion===Jo?"":"#define gl_FragColor pc_fragColor","#define gl_FragDepthEXT gl_FragDepth","#define texture2D texture","#define textureCube texture","#define texture2DProj textureProj","#define texture2DLodEXT textureLod","#define texture2DProjLodEXT textureProjLod","#define textureCubeLodEXT textureLod","#define texture2DGradEXT textureGrad","#define texture2DProjGradEXT textureProjGrad","#define textureCubeGradEXT textureGrad"].join(`
`)+`
`+p);let _=g+m+a,x=g+p+o,E=oh(s,s.VERTEX_SHADER,_),T=oh(s,s.FRAGMENT_SHADER,x);s.attachShader(v,E),s.attachShader(v,T),e.index0AttributeName!==void 0?s.bindAttribLocation(v,0,e.index0AttributeName):e.morphTargets===!0&&s.bindAttribLocation(v,0,"position"),s.linkProgram(v);function A(R){if(i.debug.checkShaderErrors){let N=s.getProgramInfoLog(v)||"",D=s.getShaderInfoLog(E)||"",O=s.getShaderInfoLog(T)||"",V=N.trim(),k=D.trim(),$=O.trim(),H=!0,lt=!0;if(s.getProgramParameter(v,s.LINK_STATUS)===!1)if(H=!1,typeof i.debug.onShaderError=="function")i.debug.onShaderError(s,v,E,T);else{let ft=ch(s,E,"vertex"),vt=ch(s,T,"fragment");console.error("THREE.WebGLProgram: Shader Error "+s.getError()+" - VALIDATE_STATUS "+s.getProgramParameter(v,s.VALIDATE_STATUS)+`

Material Name: `+R.name+`
Material Type: `+R.type+`

Program Info Log: `+V+`
`+ft+`
`+vt)}else V!==""?console.warn("THREE.WebGLProgram: Program Info Log:",V):(k===""||$==="")&&(lt=!1);lt&&(R.diagnostics={runnable:H,programLog:V,vertexShader:{log:k,prefix:m},fragmentShader:{log:$,prefix:p}})}s.deleteShader(E),s.deleteShader(T),I=new Ki(s,v),b=zm(s,v)}let I;this.getUniforms=function(){return I===void 0&&A(this),I};let b;this.getAttributes=function(){return b===void 0&&A(this),b};let S=e.rendererExtensionParallelShaderCompile===!1;return this.isReady=function(){return S===!1&&(S=s.getProgramParameter(v,Im)),S},this.destroy=function(){n.releaseStatesOfProgram(this),s.deleteProgram(v),this.program=void 0},this.type=e.shaderType,this.name=e.shaderName,this.id=Pm++,this.cacheKey=t,this.usedTimes=1,this.program=v,this.vertexShader=E,this.fragmentShader=T,this}var Km=0,dl=class{constructor(){this.shaderCache=new Map,this.materialCache=new Map}update(t){let e=t.vertexShader,n=t.fragmentShader,s=this._getShaderStage(e),r=this._getShaderStage(n),a=this._getShaderCacheForMaterial(t);return a.has(s)===!1&&(a.add(s),s.usedTimes++),a.has(r)===!1&&(a.add(r),r.usedTimes++),this}remove(t){let e=this.materialCache.get(t);for(let n of e)n.usedTimes--,n.usedTimes===0&&this.shaderCache.delete(n.code);return this.materialCache.delete(t),this}getVertexShaderID(t){return this._getShaderStage(t.vertexShader).id}getFragmentShaderID(t){return this._getShaderStage(t.fragmentShader).id}dispose(){this.shaderCache.clear(),this.materialCache.clear()}_getShaderCacheForMaterial(t){let e=this.materialCache,n=e.get(t);return n===void 0&&(n=new Set,e.set(t,n)),n}_getShaderStage(t){let e=this.shaderCache,n=e.get(t);return n===void 0&&(n=new fl(t),e.set(t,n)),n}},fl=class{constructor(t){this.id=Km++,this.code=t,this.usedTimes=0}};function Qm(i,t,e,n,s,r,a){let o=new zi,c=new dl,l=new Set,u=[],h=s.logarithmicDepthBuffer,f=s.vertexTextures,d=s.precision,y={MeshDepthMaterial:"depth",MeshDistanceMaterial:"distanceRGBA",MeshNormalMaterial:"normal",MeshBasicMaterial:"basic",MeshLambertMaterial:"lambert",MeshPhongMaterial:"phong",MeshToonMaterial:"toon",MeshStandardMaterial:"physical",MeshPhysicalMaterial:"physical",MeshMatcapMaterial:"matcap",LineBasicMaterial:"basic",LineDashedMaterial:"dashed",PointsMaterial:"points",ShadowMaterial:"shadow",SpriteMaterial:"sprite"};function v(b){return l.add(b),b===0?"uv":`uv${b}`}function m(b,S,R,N,D){let O=N.fog,V=D.geometry,k=b.isMeshStandardMaterial?N.environment:null,$=(b.isMeshStandardMaterial?e:t).get(b.envMap||k),H=$&&$.mapping===Fs?$.image.height:null,lt=y[b.type];b.precision!==null&&(d=s.getMaxPrecision(b.precision),d!==b.precision&&console.warn("THREE.WebGLProgram.getParameters:",b.precision,"not supported, using",d,"instead."));let ft=V.morphAttributes.position||V.morphAttributes.normal||V.morphAttributes.color,vt=ft!==void 0?ft.length:0,tt=0;V.morphAttributes.position!==void 0&&(tt=1),V.morphAttributes.normal!==void 0&&(tt=2),V.morphAttributes.color!==void 0&&(tt=3);let St,Dt,Ft,Y;if(lt){let Qt=un[lt];St=Qt.vertexShader,Dt=Qt.fragmentShader}else St=b.vertexShader,Dt=b.fragmentShader,c.update(b),Ft=c.getVertexShaderID(b),Y=c.getFragmentShaderID(b);let j=i.getRenderTarget(),yt=i.state.buffers.depth.getReversed(),Pt=D.isInstancedMesh===!0,Et=D.isBatchedMesh===!0,Zt=!!b.map,ie=!!b.matcap,P=!!$,nt=!!b.aoMap,K=!!b.lightMap,J=!!b.bumpMap,Z=!!b.normalMap,ht=!!b.displacementMap,it=!!b.emissiveMap,ut=!!b.metalnessMap,Vt=!!b.roughnessMap,kt=b.anisotropy>0,C=b.clearcoat>0,M=b.dispersion>0,z=b.iridescence>0,X=b.sheen>0,et=b.transmission>0,q=kt&&!!b.anisotropyMap,Rt=C&&!!b.clearcoatMap,ct=C&&!!b.clearcoatNormalMap,wt=C&&!!b.clearcoatRoughnessMap,At=z&&!!b.iridescenceMap,st=z&&!!b.iridescenceThicknessMap,xt=X&&!!b.sheenColorMap,Bt=X&&!!b.sheenRoughnessMap,It=!!b.specularMap,gt=!!b.specularColorMap,Wt=!!b.specularIntensityMap,L=et&&!!b.transmissionMap,ot=et&&!!b.thicknessMap,dt=!!b.gradientMap,bt=!!b.alphaMap,rt=b.alphaTest>0,Q=!!b.alphaHash,Ct=!!b.extensions,Ht=In;b.toneMapped&&(j===null||j.isXRRenderTarget===!0)&&(Ht=i.toneMapping);let se={shaderID:lt,shaderType:b.type,shaderName:b.name,vertexShader:St,fragmentShader:Dt,defines:b.defines,customVertexShaderID:Ft,customFragmentShaderID:Y,isRawShaderMaterial:b.isRawShaderMaterial===!0,glslVersion:b.glslVersion,precision:d,batching:Et,batchingColor:Et&&D._colorsTexture!==null,instancing:Pt,instancingColor:Pt&&D.instanceColor!==null,instancingMorph:Pt&&D.morphTexture!==null,supportsVertexTextures:f,outputColorSpace:j===null?i.outputColorSpace:j.isXRRenderTarget===!0?j.texture.colorSpace:oi,alphaToCoverage:!!b.alphaToCoverage,map:Zt,matcap:ie,envMap:P,envMapMode:P&&$.mapping,envMapCubeUVHeight:H,aoMap:nt,lightMap:K,bumpMap:J,normalMap:Z,displacementMap:f&&ht,emissiveMap:it,normalMapObjectSpace:Z&&b.normalMapType===Pc,normalMapTangentSpace:Z&&b.normalMapType===Yo,metalnessMap:ut,roughnessMap:Vt,anisotropy:kt,anisotropyMap:q,clearcoat:C,clearcoatMap:Rt,clearcoatNormalMap:ct,clearcoatRoughnessMap:wt,dispersion:M,iridescence:z,iridescenceMap:At,iridescenceThicknessMap:st,sheen:X,sheenColorMap:xt,sheenRoughnessMap:Bt,specularMap:It,specularColorMap:gt,specularIntensityMap:Wt,transmission:et,transmissionMap:L,thicknessMap:ot,gradientMap:dt,opaque:b.transparent===!1&&b.blending===ri&&b.alphaToCoverage===!1,alphaMap:bt,alphaTest:rt,alphaHash:Q,combine:b.combine,mapUv:Zt&&v(b.map.channel),aoMapUv:nt&&v(b.aoMap.channel),lightMapUv:K&&v(b.lightMap.channel),bumpMapUv:J&&v(b.bumpMap.channel),normalMapUv:Z&&v(b.normalMap.channel),displacementMapUv:ht&&v(b.displacementMap.channel),emissiveMapUv:it&&v(b.emissiveMap.channel),metalnessMapUv:ut&&v(b.metalnessMap.channel),roughnessMapUv:Vt&&v(b.roughnessMap.channel),anisotropyMapUv:q&&v(b.anisotropyMap.channel),clearcoatMapUv:Rt&&v(b.clearcoatMap.channel),clearcoatNormalMapUv:ct&&v(b.clearcoatNormalMap.channel),clearcoatRoughnessMapUv:wt&&v(b.clearcoatRoughnessMap.channel),iridescenceMapUv:At&&v(b.iridescenceMap.channel),iridescenceThicknessMapUv:st&&v(b.iridescenceThicknessMap.channel),sheenColorMapUv:xt&&v(b.sheenColorMap.channel),sheenRoughnessMapUv:Bt&&v(b.sheenRoughnessMap.channel),specularMapUv:It&&v(b.specularMap.channel),specularColorMapUv:gt&&v(b.specularColorMap.channel),specularIntensityMapUv:Wt&&v(b.specularIntensityMap.channel),transmissionMapUv:L&&v(b.transmissionMap.channel),thicknessMapUv:ot&&v(b.thicknessMap.channel),alphaMapUv:bt&&v(b.alphaMap.channel),vertexTangents:!!V.attributes.tangent&&(Z||kt),vertexColors:b.vertexColors,vertexAlphas:b.vertexColors===!0&&!!V.attributes.color&&V.attributes.color.itemSize===4,pointsUvs:D.isPoints===!0&&!!V.attributes.uv&&(Zt||bt),fog:!!O,useFog:b.fog===!0,fogExp2:!!O&&O.isFogExp2,flatShading:b.flatShading===!0&&b.wireframe===!1,sizeAttenuation:b.sizeAttenuation===!0,logarithmicDepthBuffer:h,reversedDepthBuffer:yt,skinning:D.isSkinnedMesh===!0,morphTargets:V.morphAttributes.position!==void 0,morphNormals:V.morphAttributes.normal!==void 0,morphColors:V.morphAttributes.color!==void 0,morphTargetsCount:vt,morphTextureStride:tt,numDirLights:S.directional.length,numPointLights:S.point.length,numSpotLights:S.spot.length,numSpotLightMaps:S.spotLightMap.length,numRectAreaLights:S.rectArea.length,numHemiLights:S.hemi.length,numDirLightShadows:S.directionalShadowMap.length,numPointLightShadows:S.pointShadowMap.length,numSpotLightShadows:S.spotShadowMap.length,numSpotLightShadowsWithMaps:S.numSpotLightShadowsWithMaps,numLightProbes:S.numLightProbes,numClippingPlanes:a.numPlanes,numClipIntersection:a.numIntersection,dithering:b.dithering,shadowMapEnabled:i.shadowMap.enabled&&R.length>0,shadowMapType:i.shadowMap.type,toneMapping:Ht,decodeVideoTexture:Zt&&b.map.isVideoTexture===!0&&$t.getTransfer(b.map.colorSpace)===jt,decodeVideoTextureEmissive:it&&b.emissiveMap.isVideoTexture===!0&&$t.getTransfer(b.emissiveMap.colorSpace)===jt,premultipliedAlpha:b.premultipliedAlpha,doubleSided:b.side===cn,flipSided:b.side===Ce,useDepthPacking:b.depthPacking>=0,depthPacking:b.depthPacking||0,index0AttributeName:b.index0AttributeName,extensionClipCullDistance:Ct&&b.extensions.clipCullDistance===!0&&n.has("WEBGL_clip_cull_distance"),extensionMultiDraw:(Ct&&b.extensions.multiDraw===!0||Et)&&n.has("WEBGL_multi_draw"),rendererExtensionParallelShaderCompile:n.has("KHR_parallel_shader_compile"),customProgramCacheKey:b.customProgramCacheKey()};return se.vertexUv1s=l.has(1),se.vertexUv2s=l.has(2),se.vertexUv3s=l.has(3),l.clear(),se}function p(b){let S=[];if(b.shaderID?S.push(b.shaderID):(S.push(b.customVertexShaderID),S.push(b.customFragmentShaderID)),b.defines!==void 0)for(let R in b.defines)S.push(R),S.push(b.defines[R]);return b.isRawShaderMaterial===!1&&(g(S,b),_(S,b),S.push(i.outputColorSpace)),S.push(b.customProgramCacheKey),S.join()}function g(b,S){b.push(S.precision),b.push(S.outputColorSpace),b.push(S.envMapMode),b.push(S.envMapCubeUVHeight),b.push(S.mapUv),b.push(S.alphaMapUv),b.push(S.lightMapUv),b.push(S.aoMapUv),b.push(S.bumpMapUv),b.push(S.normalMapUv),b.push(S.displacementMapUv),b.push(S.emissiveMapUv),b.push(S.metalnessMapUv),b.push(S.roughnessMapUv),b.push(S.anisotropyMapUv),b.push(S.clearcoatMapUv),b.push(S.clearcoatNormalMapUv),b.push(S.clearcoatRoughnessMapUv),b.push(S.iridescenceMapUv),b.push(S.iridescenceThicknessMapUv),b.push(S.sheenColorMapUv),b.push(S.sheenRoughnessMapUv),b.push(S.specularMapUv),b.push(S.specularColorMapUv),b.push(S.specularIntensityMapUv),b.push(S.transmissionMapUv),b.push(S.thicknessMapUv),b.push(S.combine),b.push(S.fogExp2),b.push(S.sizeAttenuation),b.push(S.morphTargetsCount),b.push(S.morphAttributeCount),b.push(S.numDirLights),b.push(S.numPointLights),b.push(S.numSpotLights),b.push(S.numSpotLightMaps),b.push(S.numHemiLights),b.push(S.numRectAreaLights),b.push(S.numDirLightShadows),b.push(S.numPointLightShadows),b.push(S.numSpotLightShadows),b.push(S.numSpotLightShadowsWithMaps),b.push(S.numLightProbes),b.push(S.shadowMapType),b.push(S.toneMapping),b.push(S.numClippingPlanes),b.push(S.numClipIntersection),b.push(S.depthPacking)}function _(b,S){o.disableAll(),S.supportsVertexTextures&&o.enable(0),S.instancing&&o.enable(1),S.instancingColor&&o.enable(2),S.instancingMorph&&o.enable(3),S.matcap&&o.enable(4),S.envMap&&o.enable(5),S.normalMapObjectSpace&&o.enable(6),S.normalMapTangentSpace&&o.enable(7),S.clearcoat&&o.enable(8),S.iridescence&&o.enable(9),S.alphaTest&&o.enable(10),S.vertexColors&&o.enable(11),S.vertexAlphas&&o.enable(12),S.vertexUv1s&&o.enable(13),S.vertexUv2s&&o.enable(14),S.vertexUv3s&&o.enable(15),S.vertexTangents&&o.enable(16),S.anisotropy&&o.enable(17),S.alphaHash&&o.enable(18),S.batching&&o.enable(19),S.dispersion&&o.enable(20),S.batchingColor&&o.enable(21),S.gradientMap&&o.enable(22),b.push(o.mask),o.disableAll(),S.fog&&o.enable(0),S.useFog&&o.enable(1),S.flatShading&&o.enable(2),S.logarithmicDepthBuffer&&o.enable(3),S.reversedDepthBuffer&&o.enable(4),S.skinning&&o.enable(5),S.morphTargets&&o.enable(6),S.morphNormals&&o.enable(7),S.morphColors&&o.enable(8),S.premultipliedAlpha&&o.enable(9),S.shadowMapEnabled&&o.enable(10),S.doubleSided&&o.enable(11),S.flipSided&&o.enable(12),S.useDepthPacking&&o.enable(13),S.dithering&&o.enable(14),S.transmission&&o.enable(15),S.sheen&&o.enable(16),S.opaque&&o.enable(17),S.pointsUvs&&o.enable(18),S.decodeVideoTexture&&o.enable(19),S.decodeVideoTextureEmissive&&o.enable(20),S.alphaToCoverage&&o.enable(21),b.push(o.mask)}function x(b){let S=y[b.type],R;if(S){let N=un[S];R=Hc.clone(N.uniforms)}else R=b.uniforms;return R}function E(b,S){let R;for(let N=0,D=u.length;N<D;N++){let O=u[N];if(O.cacheKey===S){R=O,++R.usedTimes;break}}return R===void 0&&(R=new $m(i,S,b,r),u.push(R)),R}function T(b){if(--b.usedTimes===0){let S=u.indexOf(b);u[S]=u[u.length-1],u.pop(),b.destroy()}}function A(b){c.remove(b)}function I(){c.dispose()}return{getParameters:m,getProgramCacheKey:p,getUniforms:x,acquireProgram:E,releaseProgram:T,releaseShaderCache:A,programs:u,dispose:I}}function jm(){let i=new WeakMap;function t(a){return i.has(a)}function e(a){let o=i.get(a);return o===void 0&&(o={},i.set(a,o)),o}function n(a){i.delete(a)}function s(a,o,c){i.get(a)[o]=c}function r(){i=new WeakMap}return{has:t,get:e,remove:n,update:s,dispose:r}}function tg(i,t){return i.groupOrder!==t.groupOrder?i.groupOrder-t.groupOrder:i.renderOrder!==t.renderOrder?i.renderOrder-t.renderOrder:i.material.id!==t.material.id?i.material.id-t.material.id:i.z!==t.z?i.z-t.z:i.id-t.id}function ph(i,t){return i.groupOrder!==t.groupOrder?i.groupOrder-t.groupOrder:i.renderOrder!==t.renderOrder?i.renderOrder-t.renderOrder:i.z!==t.z?t.z-i.z:i.id-t.id}function mh(){let i=[],t=0,e=[],n=[],s=[];function r(){t=0,e.length=0,n.length=0,s.length=0}function a(h,f,d,y,v,m){let p=i[t];return p===void 0?(p={id:h.id,object:h,geometry:f,material:d,groupOrder:y,renderOrder:h.renderOrder,z:v,group:m},i[t]=p):(p.id=h.id,p.object=h,p.geometry=f,p.material=d,p.groupOrder=y,p.renderOrder=h.renderOrder,p.z=v,p.group=m),t++,p}function o(h,f,d,y,v,m){let p=a(h,f,d,y,v,m);d.transmission>0?n.push(p):d.transparent===!0?s.push(p):e.push(p)}function c(h,f,d,y,v,m){let p=a(h,f,d,y,v,m);d.transmission>0?n.unshift(p):d.transparent===!0?s.unshift(p):e.unshift(p)}function l(h,f){e.length>1&&e.sort(h||tg),n.length>1&&n.sort(f||ph),s.length>1&&s.sort(f||ph)}function u(){for(let h=t,f=i.length;h<f;h++){let d=i[h];if(d.id===null)break;d.id=null,d.object=null,d.geometry=null,d.material=null,d.group=null}}return{opaque:e,transmissive:n,transparent:s,init:r,push:o,unshift:c,finish:u,sort:l}}function eg(){let i=new WeakMap;function t(n,s){let r=i.get(n),a;return r===void 0?(a=new mh,i.set(n,[a])):s>=r.length?(a=new mh,r.push(a)):a=r[s],a}function e(){i=new WeakMap}return{get:t,dispose:e}}function ng(){let i={};return{get:function(t){if(i[t.id]!==void 0)return i[t.id];let e;switch(t.type){case"DirectionalLight":e={direction:new U,color:new qt};break;case"SpotLight":e={position:new U,direction:new U,color:new qt,distance:0,coneCos:0,penumbraCos:0,decay:0};break;case"PointLight":e={position:new U,color:new qt,distance:0,decay:0};break;case"HemisphereLight":e={direction:new U,skyColor:new qt,groundColor:new qt};break;case"RectAreaLight":e={color:new qt,position:new U,halfWidth:new U,halfHeight:new U};break}return i[t.id]=e,e}}}function ig(){let i={};return{get:function(t){if(i[t.id]!==void 0)return i[t.id];let e;switch(t.type){case"DirectionalLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new mt};break;case"SpotLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new mt};break;case"PointLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new mt,shadowCameraNear:1,shadowCameraFar:1e3};break}return i[t.id]=e,e}}}var sg=0;function rg(i,t){return(t.castShadow?2:0)-(i.castShadow?2:0)+(t.map?1:0)-(i.map?1:0)}function ag(i){let t=new ng,e=ig(),n={version:0,hash:{directionalLength:-1,pointLength:-1,spotLength:-1,rectAreaLength:-1,hemiLength:-1,numDirectionalShadows:-1,numPointShadows:-1,numSpotShadows:-1,numSpotMaps:-1,numLightProbes:-1},ambient:[0,0,0],probe:[],directional:[],directionalShadow:[],directionalShadowMap:[],directionalShadowMatrix:[],spot:[],spotLightMap:[],spotShadow:[],spotShadowMap:[],spotLightMatrix:[],rectArea:[],rectAreaLTC1:null,rectAreaLTC2:null,point:[],pointShadow:[],pointShadowMap:[],pointShadowMatrix:[],hemi:[],numSpotLightShadowsWithMaps:0,numLightProbes:0};for(let l=0;l<9;l++)n.probe.push(new U);let s=new U,r=new ue,a=new ue;function o(l){let u=0,h=0,f=0;for(let b=0;b<9;b++)n.probe[b].set(0,0,0);let d=0,y=0,v=0,m=0,p=0,g=0,_=0,x=0,E=0,T=0,A=0;l.sort(rg);for(let b=0,S=l.length;b<S;b++){let R=l[b],N=R.color,D=R.intensity,O=R.distance,V=R.shadow&&R.shadow.map?R.shadow.map.texture:null;if(R.isAmbientLight)u+=N.r*D,h+=N.g*D,f+=N.b*D;else if(R.isLightProbe){for(let k=0;k<9;k++)n.probe[k].addScaledVector(R.sh.coefficients[k],D);A++}else if(R.isDirectionalLight){let k=t.get(R);if(k.color.copy(R.color).multiplyScalar(R.intensity),R.castShadow){let $=R.shadow,H=e.get(R);H.shadowIntensity=$.intensity,H.shadowBias=$.bias,H.shadowNormalBias=$.normalBias,H.shadowRadius=$.radius,H.shadowMapSize=$.mapSize,n.directionalShadow[d]=H,n.directionalShadowMap[d]=V,n.directionalShadowMatrix[d]=R.shadow.matrix,g++}n.directional[d]=k,d++}else if(R.isSpotLight){let k=t.get(R);k.position.setFromMatrixPosition(R.matrixWorld),k.color.copy(N).multiplyScalar(D),k.distance=O,k.coneCos=Math.cos(R.angle),k.penumbraCos=Math.cos(R.angle*(1-R.penumbra)),k.decay=R.decay,n.spot[v]=k;let $=R.shadow;if(R.map&&(n.spotLightMap[E]=R.map,E++,$.updateMatrices(R),R.castShadow&&T++),n.spotLightMatrix[v]=$.matrix,R.castShadow){let H=e.get(R);H.shadowIntensity=$.intensity,H.shadowBias=$.bias,H.shadowNormalBias=$.normalBias,H.shadowRadius=$.radius,H.shadowMapSize=$.mapSize,n.spotShadow[v]=H,n.spotShadowMap[v]=V,x++}v++}else if(R.isRectAreaLight){let k=t.get(R);k.color.copy(N).multiplyScalar(D),k.halfWidth.set(R.width*.5,0,0),k.halfHeight.set(0,R.height*.5,0),n.rectArea[m]=k,m++}else if(R.isPointLight){let k=t.get(R);if(k.color.copy(R.color).multiplyScalar(R.intensity),k.distance=R.distance,k.decay=R.decay,R.castShadow){let $=R.shadow,H=e.get(R);H.shadowIntensity=$.intensity,H.shadowBias=$.bias,H.shadowNormalBias=$.normalBias,H.shadowRadius=$.radius,H.shadowMapSize=$.mapSize,H.shadowCameraNear=$.camera.near,H.shadowCameraFar=$.camera.far,n.pointShadow[y]=H,n.pointShadowMap[y]=V,n.pointShadowMatrix[y]=R.shadow.matrix,_++}n.point[y]=k,y++}else if(R.isHemisphereLight){let k=t.get(R);k.skyColor.copy(R.color).multiplyScalar(D),k.groundColor.copy(R.groundColor).multiplyScalar(D),n.hemi[p]=k,p++}}m>0&&(i.has("OES_texture_float_linear")===!0?(n.rectAreaLTC1=pt.LTC_FLOAT_1,n.rectAreaLTC2=pt.LTC_FLOAT_2):(n.rectAreaLTC1=pt.LTC_HALF_1,n.rectAreaLTC2=pt.LTC_HALF_2)),n.ambient[0]=u,n.ambient[1]=h,n.ambient[2]=f;let I=n.hash;(I.directionalLength!==d||I.pointLength!==y||I.spotLength!==v||I.rectAreaLength!==m||I.hemiLength!==p||I.numDirectionalShadows!==g||I.numPointShadows!==_||I.numSpotShadows!==x||I.numSpotMaps!==E||I.numLightProbes!==A)&&(n.directional.length=d,n.spot.length=v,n.rectArea.length=m,n.point.length=y,n.hemi.length=p,n.directionalShadow.length=g,n.directionalShadowMap.length=g,n.pointShadow.length=_,n.pointShadowMap.length=_,n.spotShadow.length=x,n.spotShadowMap.length=x,n.directionalShadowMatrix.length=g,n.pointShadowMatrix.length=_,n.spotLightMatrix.length=x+E-T,n.spotLightMap.length=E,n.numSpotLightShadowsWithMaps=T,n.numLightProbes=A,I.directionalLength=d,I.pointLength=y,I.spotLength=v,I.rectAreaLength=m,I.hemiLength=p,I.numDirectionalShadows=g,I.numPointShadows=_,I.numSpotShadows=x,I.numSpotMaps=E,I.numLightProbes=A,n.version=sg++)}function c(l,u){let h=0,f=0,d=0,y=0,v=0,m=u.matrixWorldInverse;for(let p=0,g=l.length;p<g;p++){let _=l[p];if(_.isDirectionalLight){let x=n.directional[h];x.direction.setFromMatrixPosition(_.matrixWorld),s.setFromMatrixPosition(_.target.matrixWorld),x.direction.sub(s),x.direction.transformDirection(m),h++}else if(_.isSpotLight){let x=n.spot[d];x.position.setFromMatrixPosition(_.matrixWorld),x.position.applyMatrix4(m),x.direction.setFromMatrixPosition(_.matrixWorld),s.setFromMatrixPosition(_.target.matrixWorld),x.direction.sub(s),x.direction.transformDirection(m),d++}else if(_.isRectAreaLight){let x=n.rectArea[y];x.position.setFromMatrixPosition(_.matrixWorld),x.position.applyMatrix4(m),a.identity(),r.copy(_.matrixWorld),r.premultiply(m),a.extractRotation(r),x.halfWidth.set(_.width*.5,0,0),x.halfHeight.set(0,_.height*.5,0),x.halfWidth.applyMatrix4(a),x.halfHeight.applyMatrix4(a),y++}else if(_.isPointLight){let x=n.point[f];x.position.setFromMatrixPosition(_.matrixWorld),x.position.applyMatrix4(m),f++}else if(_.isHemisphereLight){let x=n.hemi[v];x.direction.setFromMatrixPosition(_.matrixWorld),x.direction.transformDirection(m),v++}}}return{setup:o,setupView:c,state:n}}function gh(i){let t=new ag(i),e=[],n=[];function s(u){l.camera=u,e.length=0,n.length=0}function r(u){e.push(u)}function a(u){n.push(u)}function o(){t.setup(e)}function c(u){t.setupView(e,u)}let l={lightsArray:e,shadowsArray:n,camera:null,lights:t,transmissionRenderTarget:{}};return{init:s,state:l,setupLights:o,setupLightsView:c,pushLight:r,pushShadow:a}}function og(i){let t=new WeakMap;function e(s,r=0){let a=t.get(s),o;return a===void 0?(o=new gh(i),t.set(s,[o])):r>=a.length?(o=new gh(i),a.push(o)):o=a[r],o}function n(){t=new WeakMap}return{get:e,dispose:n}}var lg=`void main() {
	gl_Position = vec4( position, 1.0 );
}`,cg=`uniform sampler2D shadow_pass;
uniform vec2 resolution;
uniform float radius;
#include <packing>
void main() {
	const float samples = float( VSM_SAMPLES );
	float mean = 0.0;
	float squared_mean = 0.0;
	float uvStride = samples <= 1.0 ? 0.0 : 2.0 / ( samples - 1.0 );
	float uvStart = samples <= 1.0 ? 0.0 : - 1.0;
	for ( float i = 0.0; i < samples; i ++ ) {
		float uvOffset = uvStart + i * uvStride;
		#ifdef HORIZONTAL_PASS
			vec2 distribution = unpackRGBATo2Half( texture2D( shadow_pass, ( gl_FragCoord.xy + vec2( uvOffset, 0.0 ) * radius ) / resolution ) );
			mean += distribution.x;
			squared_mean += distribution.y * distribution.y + distribution.x * distribution.x;
		#else
			float depth = unpackRGBAToDepth( texture2D( shadow_pass, ( gl_FragCoord.xy + vec2( 0.0, uvOffset ) * radius ) / resolution ) );
			mean += depth;
			squared_mean += depth * depth;
		#endif
	}
	mean = mean / samples;
	squared_mean = squared_mean / samples;
	float std_dev = sqrt( squared_mean - mean * mean );
	gl_FragColor = pack2HalfToRGBA( vec2( mean, std_dev ) );
}`;function hg(i,t,e){let n=new Vi,s=new mt,r=new mt,a=new de,o=new Nr({depthPacking:Ic}),c=new Fr,l={},u=e.maxTextureSize,h={[vn]:Ce,[Ce]:vn,[cn]:cn},f=new en({defines:{VSM_SAMPLES:8},uniforms:{shadow_pass:{value:null},resolution:{value:new mt},radius:{value:4}},vertexShader:lg,fragmentShader:cg}),d=f.clone();d.defines.HORIZONTAL_PASS=1;let y=new qe;y.setAttribute("position",new ze(new Float32Array([-1,-1,.5,3,-1,.5,-1,3,.5]),3));let v=new ge(y,f),m=this;this.enabled=!1,this.autoUpdate=!0,this.needsUpdate=!1,this.type=Do;let p=this.type;this.render=function(T,A,I){if(m.enabled===!1||m.autoUpdate===!1&&m.needsUpdate===!1||T.length===0)return;let b=i.getRenderTarget(),S=i.getActiveCubeFace(),R=i.getActiveMipmapLevel(),N=i.state;N.setBlending(Rn),N.buffers.depth.getReversed()===!0?N.buffers.color.setClear(0,0,0,0):N.buffers.color.setClear(1,1,1,1),N.buffers.depth.setTest(!0),N.setScissorTest(!1);let D=p!==ln&&this.type===ln,O=p===ln&&this.type!==ln;for(let V=0,k=T.length;V<k;V++){let $=T[V],H=$.shadow;if(H===void 0){console.warn("THREE.WebGLShadowMap:",$,"has no shadow.");continue}if(H.autoUpdate===!1&&H.needsUpdate===!1)continue;s.copy(H.mapSize);let lt=H.getFrameExtents();if(s.multiply(lt),r.copy(H.mapSize),(s.x>u||s.y>u)&&(s.x>u&&(r.x=Math.floor(u/lt.x),s.x=r.x*lt.x,H.mapSize.x=r.x),s.y>u&&(r.y=Math.floor(u/lt.y),s.y=r.y*lt.y,H.mapSize.y=r.y)),H.map===null||D===!0||O===!0){let vt=this.type!==ln?{minFilter:Xe,magFilter:Xe}:{};H.map!==null&&H.map.dispose(),H.map=new on(s.x,s.y,vt),H.map.texture.name=$.name+".shadowMap",H.camera.updateProjectionMatrix()}i.setRenderTarget(H.map),i.clear();let ft=H.getViewportCount();for(let vt=0;vt<ft;vt++){let tt=H.getViewport(vt);a.set(r.x*tt.x,r.y*tt.y,r.x*tt.z,r.y*tt.w),N.viewport(a),H.updateMatrices($,vt),n=H.getFrustum(),x(A,I,H.camera,$,this.type)}H.isPointLightShadow!==!0&&this.type===ln&&g(H,I),H.needsUpdate=!1}p=this.type,m.needsUpdate=!1,i.setRenderTarget(b,S,R)};function g(T,A){let I=t.update(v);f.defines.VSM_SAMPLES!==T.blurSamples&&(f.defines.VSM_SAMPLES=T.blurSamples,d.defines.VSM_SAMPLES=T.blurSamples,f.needsUpdate=!0,d.needsUpdate=!0),T.mapPass===null&&(T.mapPass=new on(s.x,s.y)),f.uniforms.shadow_pass.value=T.map.texture,f.uniforms.resolution.value=T.mapSize,f.uniforms.radius.value=T.radius,i.setRenderTarget(T.mapPass),i.clear(),i.renderBufferDirect(A,null,I,f,v,null),d.uniforms.shadow_pass.value=T.mapPass.texture,d.uniforms.resolution.value=T.mapSize,d.uniforms.radius.value=T.radius,i.setRenderTarget(T.map),i.clear(),i.renderBufferDirect(A,null,I,d,v,null)}function _(T,A,I,b){let S=null,R=I.isPointLight===!0?T.customDistanceMaterial:T.customDepthMaterial;if(R!==void 0)S=R;else if(S=I.isPointLight===!0?c:o,i.localClippingEnabled&&A.clipShadows===!0&&Array.isArray(A.clippingPlanes)&&A.clippingPlanes.length!==0||A.displacementMap&&A.displacementScale!==0||A.alphaMap&&A.alphaTest>0||A.map&&A.alphaTest>0||A.alphaToCoverage===!0){let N=S.uuid,D=A.uuid,O=l[N];O===void 0&&(O={},l[N]=O);let V=O[D];V===void 0&&(V=S.clone(),O[D]=V,A.addEventListener("dispose",E)),S=V}if(S.visible=A.visible,S.wireframe=A.wireframe,b===ln?S.side=A.shadowSide!==null?A.shadowSide:A.side:S.side=A.shadowSide!==null?A.shadowSide:h[A.side],S.alphaMap=A.alphaMap,S.alphaTest=A.alphaToCoverage===!0?.5:A.alphaTest,S.map=A.map,S.clipShadows=A.clipShadows,S.clippingPlanes=A.clippingPlanes,S.clipIntersection=A.clipIntersection,S.displacementMap=A.displacementMap,S.displacementScale=A.displacementScale,S.displacementBias=A.displacementBias,S.wireframeLinewidth=A.wireframeLinewidth,S.linewidth=A.linewidth,I.isPointLight===!0&&S.isMeshDistanceMaterial===!0){let N=i.properties.get(S);N.light=I}return S}function x(T,A,I,b,S){if(T.visible===!1)return;if(T.layers.test(A.layers)&&(T.isMesh||T.isLine||T.isPoints)&&(T.castShadow||T.receiveShadow&&S===ln)&&(!T.frustumCulled||n.intersectsObject(T))){T.modelViewMatrix.multiplyMatrices(I.matrixWorldInverse,T.matrixWorld);let D=t.update(T),O=T.material;if(Array.isArray(O)){let V=D.groups;for(let k=0,$=V.length;k<$;k++){let H=V[k],lt=O[H.materialIndex];if(lt&&lt.visible){let ft=_(T,lt,b,S);T.onBeforeShadow(i,T,A,I,D,ft,H),i.renderBufferDirect(I,null,D,ft,T,H),T.onAfterShadow(i,T,A,I,D,ft,H)}}}else if(O.visible){let V=_(T,O,b,S);T.onBeforeShadow(i,T,A,I,D,V,null),i.renderBufferDirect(I,null,D,V,T,null),T.onAfterShadow(i,T,A,I,D,V,null)}}let N=T.children;for(let D=0,O=N.length;D<O;D++)x(N[D],A,I,b,S)}function E(T){T.target.removeEventListener("dispose",E);for(let I in l){let b=l[I],S=T.target.uuid;S in b&&(b[S].dispose(),delete b[S])}}}var ug={[Yr]:Zr,[Jr]:Qr,[$r]:jr,[ai]:Kr,[Zr]:Yr,[Qr]:Jr,[jr]:$r,[Kr]:ai};function dg(i,t){function e(){let L=!1,ot=new de,dt=null,bt=new de(0,0,0,0);return{setMask:function(rt){dt!==rt&&!L&&(i.colorMask(rt,rt,rt,rt),dt=rt)},setLocked:function(rt){L=rt},setClear:function(rt,Q,Ct,Ht,se){se===!0&&(rt*=Ht,Q*=Ht,Ct*=Ht),ot.set(rt,Q,Ct,Ht),bt.equals(ot)===!1&&(i.clearColor(rt,Q,Ct,Ht),bt.copy(ot))},reset:function(){L=!1,dt=null,bt.set(-1,0,0,0)}}}function n(){let L=!1,ot=!1,dt=null,bt=null,rt=null;return{setReversed:function(Q){if(ot!==Q){let Ct=t.get("EXT_clip_control");Q?Ct.clipControlEXT(Ct.LOWER_LEFT_EXT,Ct.ZERO_TO_ONE_EXT):Ct.clipControlEXT(Ct.LOWER_LEFT_EXT,Ct.NEGATIVE_ONE_TO_ONE_EXT),ot=Q;let Ht=rt;rt=null,this.setClear(Ht)}},getReversed:function(){return ot},setTest:function(Q){Q?j(i.DEPTH_TEST):yt(i.DEPTH_TEST)},setMask:function(Q){dt!==Q&&!L&&(i.depthMask(Q),dt=Q)},setFunc:function(Q){if(ot&&(Q=ug[Q]),bt!==Q){switch(Q){case Yr:i.depthFunc(i.NEVER);break;case Zr:i.depthFunc(i.ALWAYS);break;case Jr:i.depthFunc(i.LESS);break;case ai:i.depthFunc(i.LEQUAL);break;case $r:i.depthFunc(i.EQUAL);break;case Kr:i.depthFunc(i.GEQUAL);break;case Qr:i.depthFunc(i.GREATER);break;case jr:i.depthFunc(i.NOTEQUAL);break;default:i.depthFunc(i.LEQUAL)}bt=Q}},setLocked:function(Q){L=Q},setClear:function(Q){rt!==Q&&(ot&&(Q=1-Q),i.clearDepth(Q),rt=Q)},reset:function(){L=!1,dt=null,bt=null,rt=null,ot=!1}}}function s(){let L=!1,ot=null,dt=null,bt=null,rt=null,Q=null,Ct=null,Ht=null,se=null;return{setTest:function(Qt){L||(Qt?j(i.STENCIL_TEST):yt(i.STENCIL_TEST))},setMask:function(Qt){ot!==Qt&&!L&&(i.stencilMask(Qt),ot=Qt)},setFunc:function(Qt,dn,rn){(dt!==Qt||bt!==dn||rt!==rn)&&(i.stencilFunc(Qt,dn,rn),dt=Qt,bt=dn,rt=rn)},setOp:function(Qt,dn,rn){(Q!==Qt||Ct!==dn||Ht!==rn)&&(i.stencilOp(Qt,dn,rn),Q=Qt,Ct=dn,Ht=rn)},setLocked:function(Qt){L=Qt},setClear:function(Qt){se!==Qt&&(i.clearStencil(Qt),se=Qt)},reset:function(){L=!1,ot=null,dt=null,bt=null,rt=null,Q=null,Ct=null,Ht=null,se=null}}}let r=new e,a=new n,o=new s,c=new WeakMap,l=new WeakMap,u={},h={},f=new WeakMap,d=[],y=null,v=!1,m=null,p=null,g=null,_=null,x=null,E=null,T=null,A=new qt(0,0,0),I=0,b=!1,S=null,R=null,N=null,D=null,O=null,V=i.getParameter(i.MAX_COMBINED_TEXTURE_IMAGE_UNITS),k=!1,$=0,H=i.getParameter(i.VERSION);H.indexOf("WebGL")!==-1?($=parseFloat(/^WebGL (\d)/.exec(H)[1]),k=$>=1):H.indexOf("OpenGL ES")!==-1&&($=parseFloat(/^OpenGL ES (\d)/.exec(H)[1]),k=$>=2);let lt=null,ft={},vt=i.getParameter(i.SCISSOR_BOX),tt=i.getParameter(i.VIEWPORT),St=new de().fromArray(vt),Dt=new de().fromArray(tt);function Ft(L,ot,dt,bt){let rt=new Uint8Array(4),Q=i.createTexture();i.bindTexture(L,Q),i.texParameteri(L,i.TEXTURE_MIN_FILTER,i.NEAREST),i.texParameteri(L,i.TEXTURE_MAG_FILTER,i.NEAREST);for(let Ct=0;Ct<dt;Ct++)L===i.TEXTURE_3D||L===i.TEXTURE_2D_ARRAY?i.texImage3D(ot,0,i.RGBA,1,1,bt,0,i.RGBA,i.UNSIGNED_BYTE,rt):i.texImage2D(ot+Ct,0,i.RGBA,1,1,0,i.RGBA,i.UNSIGNED_BYTE,rt);return Q}let Y={};Y[i.TEXTURE_2D]=Ft(i.TEXTURE_2D,i.TEXTURE_2D,1),Y[i.TEXTURE_CUBE_MAP]=Ft(i.TEXTURE_CUBE_MAP,i.TEXTURE_CUBE_MAP_POSITIVE_X,6),Y[i.TEXTURE_2D_ARRAY]=Ft(i.TEXTURE_2D_ARRAY,i.TEXTURE_2D_ARRAY,1,1),Y[i.TEXTURE_3D]=Ft(i.TEXTURE_3D,i.TEXTURE_3D,1,1),r.setClear(0,0,0,1),a.setClear(1),o.setClear(0),j(i.DEPTH_TEST),a.setFunc(ai),J(!1),Z(Lo),j(i.CULL_FACE),nt(Rn);function j(L){u[L]!==!0&&(i.enable(L),u[L]=!0)}function yt(L){u[L]!==!1&&(i.disable(L),u[L]=!1)}function Pt(L,ot){return h[L]!==ot?(i.bindFramebuffer(L,ot),h[L]=ot,L===i.DRAW_FRAMEBUFFER&&(h[i.FRAMEBUFFER]=ot),L===i.FRAMEBUFFER&&(h[i.DRAW_FRAMEBUFFER]=ot),!0):!1}function Et(L,ot){let dt=d,bt=!1;if(L){dt=f.get(ot),dt===void 0&&(dt=[],f.set(ot,dt));let rt=L.textures;if(dt.length!==rt.length||dt[0]!==i.COLOR_ATTACHMENT0){for(let Q=0,Ct=rt.length;Q<Ct;Q++)dt[Q]=i.COLOR_ATTACHMENT0+Q;dt.length=rt.length,bt=!0}}else dt[0]!==i.BACK&&(dt[0]=i.BACK,bt=!0);bt&&i.drawBuffers(dt)}function Zt(L){return y!==L?(i.useProgram(L),y=L,!0):!1}let ie={[Vn]:i.FUNC_ADD,[nc]:i.FUNC_SUBTRACT,[ic]:i.FUNC_REVERSE_SUBTRACT};ie[sc]=i.MIN,ie[rc]=i.MAX;let P={[ac]:i.ZERO,[oc]:i.ONE,[lc]:i.SRC_COLOR,[xr]:i.SRC_ALPHA,[pc]:i.SRC_ALPHA_SATURATE,[dc]:i.DST_COLOR,[hc]:i.DST_ALPHA,[cc]:i.ONE_MINUS_SRC_COLOR,[yr]:i.ONE_MINUS_SRC_ALPHA,[fc]:i.ONE_MINUS_DST_COLOR,[uc]:i.ONE_MINUS_DST_ALPHA,[mc]:i.CONSTANT_COLOR,[gc]:i.ONE_MINUS_CONSTANT_COLOR,[_c]:i.CONSTANT_ALPHA,[xc]:i.ONE_MINUS_CONSTANT_ALPHA};function nt(L,ot,dt,bt,rt,Q,Ct,Ht,se,Qt){if(L===Rn){v===!0&&(yt(i.BLEND),v=!1);return}if(v===!1&&(j(i.BLEND),v=!0),L!==ec){if(L!==m||Qt!==b){if((p!==Vn||x!==Vn)&&(i.blendEquation(i.FUNC_ADD),p=Vn,x=Vn),Qt)switch(L){case ri:i.blendFuncSeparate(i.ONE,i.ONE_MINUS_SRC_ALPHA,i.ONE,i.ONE_MINUS_SRC_ALPHA);break;case Uo:i.blendFunc(i.ONE,i.ONE);break;case No:i.blendFuncSeparate(i.ZERO,i.ONE_MINUS_SRC_COLOR,i.ZERO,i.ONE);break;case Fo:i.blendFuncSeparate(i.DST_COLOR,i.ONE_MINUS_SRC_ALPHA,i.ZERO,i.ONE);break;default:console.error("THREE.WebGLState: Invalid blending: ",L);break}else switch(L){case ri:i.blendFuncSeparate(i.SRC_ALPHA,i.ONE_MINUS_SRC_ALPHA,i.ONE,i.ONE_MINUS_SRC_ALPHA);break;case Uo:i.blendFuncSeparate(i.SRC_ALPHA,i.ONE,i.ONE,i.ONE);break;case No:console.error("THREE.WebGLState: SubtractiveBlending requires material.premultipliedAlpha = true");break;case Fo:console.error("THREE.WebGLState: MultiplyBlending requires material.premultipliedAlpha = true");break;default:console.error("THREE.WebGLState: Invalid blending: ",L);break}g=null,_=null,E=null,T=null,A.set(0,0,0),I=0,m=L,b=Qt}return}rt=rt||ot,Q=Q||dt,Ct=Ct||bt,(ot!==p||rt!==x)&&(i.blendEquationSeparate(ie[ot],ie[rt]),p=ot,x=rt),(dt!==g||bt!==_||Q!==E||Ct!==T)&&(i.blendFuncSeparate(P[dt],P[bt],P[Q],P[Ct]),g=dt,_=bt,E=Q,T=Ct),(Ht.equals(A)===!1||se!==I)&&(i.blendColor(Ht.r,Ht.g,Ht.b,se),A.copy(Ht),I=se),m=L,b=!1}function K(L,ot){L.side===cn?yt(i.CULL_FACE):j(i.CULL_FACE);let dt=L.side===Ce;ot&&(dt=!dt),J(dt),L.blending===ri&&L.transparent===!1?nt(Rn):nt(L.blending,L.blendEquation,L.blendSrc,L.blendDst,L.blendEquationAlpha,L.blendSrcAlpha,L.blendDstAlpha,L.blendColor,L.blendAlpha,L.premultipliedAlpha),a.setFunc(L.depthFunc),a.setTest(L.depthTest),a.setMask(L.depthWrite),r.setMask(L.colorWrite);let bt=L.stencilWrite;o.setTest(bt),bt&&(o.setMask(L.stencilWriteMask),o.setFunc(L.stencilFunc,L.stencilRef,L.stencilFuncMask),o.setOp(L.stencilFail,L.stencilZFail,L.stencilZPass)),it(L.polygonOffset,L.polygonOffsetFactor,L.polygonOffsetUnits),L.alphaToCoverage===!0?j(i.SAMPLE_ALPHA_TO_COVERAGE):yt(i.SAMPLE_ALPHA_TO_COVERAGE)}function J(L){S!==L&&(L?i.frontFace(i.CW):i.frontFace(i.CCW),S=L)}function Z(L){L!==Ql?(j(i.CULL_FACE),L!==R&&(L===Lo?i.cullFace(i.BACK):L===jl?i.cullFace(i.FRONT):i.cullFace(i.FRONT_AND_BACK))):yt(i.CULL_FACE),R=L}function ht(L){L!==N&&(k&&i.lineWidth(L),N=L)}function it(L,ot,dt){L?(j(i.POLYGON_OFFSET_FILL),(D!==ot||O!==dt)&&(i.polygonOffset(ot,dt),D=ot,O=dt)):yt(i.POLYGON_OFFSET_FILL)}function ut(L){L?j(i.SCISSOR_TEST):yt(i.SCISSOR_TEST)}function Vt(L){L===void 0&&(L=i.TEXTURE0+V-1),lt!==L&&(i.activeTexture(L),lt=L)}function kt(L,ot,dt){dt===void 0&&(lt===null?dt=i.TEXTURE0+V-1:dt=lt);let bt=ft[dt];bt===void 0&&(bt={type:void 0,texture:void 0},ft[dt]=bt),(bt.type!==L||bt.texture!==ot)&&(lt!==dt&&(i.activeTexture(dt),lt=dt),i.bindTexture(L,ot||Y[L]),bt.type=L,bt.texture=ot)}function C(){let L=ft[lt];L!==void 0&&L.type!==void 0&&(i.bindTexture(L.type,null),L.type=void 0,L.texture=void 0)}function M(){try{i.compressedTexImage2D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function z(){try{i.compressedTexImage3D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function X(){try{i.texSubImage2D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function et(){try{i.texSubImage3D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function q(){try{i.compressedTexSubImage2D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function Rt(){try{i.compressedTexSubImage3D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function ct(){try{i.texStorage2D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function wt(){try{i.texStorage3D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function At(){try{i.texImage2D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function st(){try{i.texImage3D(...arguments)}catch(L){console.error("THREE.WebGLState:",L)}}function xt(L){St.equals(L)===!1&&(i.scissor(L.x,L.y,L.z,L.w),St.copy(L))}function Bt(L){Dt.equals(L)===!1&&(i.viewport(L.x,L.y,L.z,L.w),Dt.copy(L))}function It(L,ot){let dt=l.get(ot);dt===void 0&&(dt=new WeakMap,l.set(ot,dt));let bt=dt.get(L);bt===void 0&&(bt=i.getUniformBlockIndex(ot,L.name),dt.set(L,bt))}function gt(L,ot){let bt=l.get(ot).get(L);c.get(ot)!==bt&&(i.uniformBlockBinding(ot,bt,L.__bindingPointIndex),c.set(ot,bt))}function Wt(){i.disable(i.BLEND),i.disable(i.CULL_FACE),i.disable(i.DEPTH_TEST),i.disable(i.POLYGON_OFFSET_FILL),i.disable(i.SCISSOR_TEST),i.disable(i.STENCIL_TEST),i.disable(i.SAMPLE_ALPHA_TO_COVERAGE),i.blendEquation(i.FUNC_ADD),i.blendFunc(i.ONE,i.ZERO),i.blendFuncSeparate(i.ONE,i.ZERO,i.ONE,i.ZERO),i.blendColor(0,0,0,0),i.colorMask(!0,!0,!0,!0),i.clearColor(0,0,0,0),i.depthMask(!0),i.depthFunc(i.LESS),a.setReversed(!1),i.clearDepth(1),i.stencilMask(4294967295),i.stencilFunc(i.ALWAYS,0,4294967295),i.stencilOp(i.KEEP,i.KEEP,i.KEEP),i.clearStencil(0),i.cullFace(i.BACK),i.frontFace(i.CCW),i.polygonOffset(0,0),i.activeTexture(i.TEXTURE0),i.bindFramebuffer(i.FRAMEBUFFER,null),i.bindFramebuffer(i.DRAW_FRAMEBUFFER,null),i.bindFramebuffer(i.READ_FRAMEBUFFER,null),i.useProgram(null),i.lineWidth(1),i.scissor(0,0,i.canvas.width,i.canvas.height),i.viewport(0,0,i.canvas.width,i.canvas.height),u={},lt=null,ft={},h={},f=new WeakMap,d=[],y=null,v=!1,m=null,p=null,g=null,_=null,x=null,E=null,T=null,A=new qt(0,0,0),I=0,b=!1,S=null,R=null,N=null,D=null,O=null,St.set(0,0,i.canvas.width,i.canvas.height),Dt.set(0,0,i.canvas.width,i.canvas.height),r.reset(),a.reset(),o.reset()}return{buffers:{color:r,depth:a,stencil:o},enable:j,disable:yt,bindFramebuffer:Pt,drawBuffers:Et,useProgram:Zt,setBlending:nt,setMaterial:K,setFlipSided:J,setCullFace:Z,setLineWidth:ht,setPolygonOffset:it,setScissorTest:ut,activeTexture:Vt,bindTexture:kt,unbindTexture:C,compressedTexImage2D:M,compressedTexImage3D:z,texImage2D:At,texImage3D:st,updateUBOMapping:It,uniformBlockBinding:gt,texStorage2D:ct,texStorage3D:wt,texSubImage2D:X,texSubImage3D:et,compressedTexSubImage2D:q,compressedTexSubImage3D:Rt,scissor:xt,viewport:Bt,reset:Wt}}function fg(i,t,e,n,s,r,a){let o=t.has("WEBGL_multisampled_render_to_texture")?t.get("WEBGL_multisampled_render_to_texture"):null,c=typeof navigator>"u"?!1:/OculusBrowser/g.test(navigator.userAgent),l=new mt,u=new WeakMap,h,f=new WeakMap,d=!1;try{d=typeof OffscreenCanvas<"u"&&new OffscreenCanvas(1,1).getContext("2d")!==null}catch{}function y(C,M){return d?new OffscreenCanvas(C,M):ps("canvas")}function v(C,M,z){let X=1,et=kt(C);if((et.width>z||et.height>z)&&(X=z/Math.max(et.width,et.height)),X<1)if(typeof HTMLImageElement<"u"&&C instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&C instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&C instanceof ImageBitmap||typeof VideoFrame<"u"&&C instanceof VideoFrame){let q=Math.floor(X*et.width),Rt=Math.floor(X*et.height);h===void 0&&(h=y(q,Rt));let ct=M?y(q,Rt):h;return ct.width=q,ct.height=Rt,ct.getContext("2d").drawImage(C,0,0,q,Rt),console.warn("THREE.WebGLRenderer: Texture has been resized from ("+et.width+"x"+et.height+") to ("+q+"x"+Rt+")."),ct}else return"data"in C&&console.warn("THREE.WebGLRenderer: Image in DataTexture is too big ("+et.width+"x"+et.height+")."),C;return C}function m(C){return C.generateMipmaps}function p(C){i.generateMipmap(C)}function g(C){return C.isWebGLCubeRenderTarget?i.TEXTURE_CUBE_MAP:C.isWebGL3DRenderTarget?i.TEXTURE_3D:C.isWebGLArrayRenderTarget||C.isCompressedArrayTexture?i.TEXTURE_2D_ARRAY:i.TEXTURE_2D}function _(C,M,z,X,et=!1){if(C!==null){if(i[C]!==void 0)return i[C];console.warn("THREE.WebGLRenderer: Attempt to use non-existing WebGL internal format '"+C+"'")}let q=M;if(M===i.RED&&(z===i.FLOAT&&(q=i.R32F),z===i.HALF_FLOAT&&(q=i.R16F),z===i.UNSIGNED_BYTE&&(q=i.R8)),M===i.RED_INTEGER&&(z===i.UNSIGNED_BYTE&&(q=i.R8UI),z===i.UNSIGNED_SHORT&&(q=i.R16UI),z===i.UNSIGNED_INT&&(q=i.R32UI),z===i.BYTE&&(q=i.R8I),z===i.SHORT&&(q=i.R16I),z===i.INT&&(q=i.R32I)),M===i.RG&&(z===i.FLOAT&&(q=i.RG32F),z===i.HALF_FLOAT&&(q=i.RG16F),z===i.UNSIGNED_BYTE&&(q=i.RG8)),M===i.RG_INTEGER&&(z===i.UNSIGNED_BYTE&&(q=i.RG8UI),z===i.UNSIGNED_SHORT&&(q=i.RG16UI),z===i.UNSIGNED_INT&&(q=i.RG32UI),z===i.BYTE&&(q=i.RG8I),z===i.SHORT&&(q=i.RG16I),z===i.INT&&(q=i.RG32I)),M===i.RGB_INTEGER&&(z===i.UNSIGNED_BYTE&&(q=i.RGB8UI),z===i.UNSIGNED_SHORT&&(q=i.RGB16UI),z===i.UNSIGNED_INT&&(q=i.RGB32UI),z===i.BYTE&&(q=i.RGB8I),z===i.SHORT&&(q=i.RGB16I),z===i.INT&&(q=i.RGB32I)),M===i.RGBA_INTEGER&&(z===i.UNSIGNED_BYTE&&(q=i.RGBA8UI),z===i.UNSIGNED_SHORT&&(q=i.RGBA16UI),z===i.UNSIGNED_INT&&(q=i.RGBA32UI),z===i.BYTE&&(q=i.RGBA8I),z===i.SHORT&&(q=i.RGBA16I),z===i.INT&&(q=i.RGBA32I)),M===i.RGB&&(z===i.UNSIGNED_INT_5_9_9_9_REV&&(q=i.RGB9_E5),z===i.UNSIGNED_INT_10F_11F_11F_REV&&(q=i.R11F_G11F_B10F)),M===i.RGBA){let Rt=et?ds:$t.getTransfer(X);z===i.FLOAT&&(q=i.RGBA32F),z===i.HALF_FLOAT&&(q=i.RGBA16F),z===i.UNSIGNED_BYTE&&(q=Rt===jt?i.SRGB8_ALPHA8:i.RGBA8),z===i.UNSIGNED_SHORT_4_4_4_4&&(q=i.RGBA4),z===i.UNSIGNED_SHORT_5_5_5_1&&(q=i.RGB5_A1)}return(q===i.R16F||q===i.R32F||q===i.RG16F||q===i.RG32F||q===i.RGBA16F||q===i.RGBA32F)&&t.get("EXT_color_buffer_float"),q}function x(C,M){let z;return C?M===null||M===$n||M===qi?z=i.DEPTH24_STENCIL8:M===hn?z=i.DEPTH32F_STENCIL8:M===Wi&&(z=i.DEPTH24_STENCIL8,console.warn("DepthTexture: 16 bit depth attachment is not supported with stencil. Using 24-bit attachment.")):M===null||M===$n||M===qi?z=i.DEPTH_COMPONENT24:M===hn?z=i.DEPTH_COMPONENT32F:M===Wi&&(z=i.DEPTH_COMPONENT16),z}function E(C,M){return m(C)===!0||C.isFramebufferTexture&&C.minFilter!==Xe&&C.minFilter!==je?Math.log2(Math.max(M.width,M.height))+1:C.mipmaps!==void 0&&C.mipmaps.length>0?C.mipmaps.length:C.isCompressedTexture&&Array.isArray(C.image)?M.mipmaps.length:1}function T(C){let M=C.target;M.removeEventListener("dispose",T),I(M),M.isVideoTexture&&u.delete(M)}function A(C){let M=C.target;M.removeEventListener("dispose",A),S(M)}function I(C){let M=n.get(C);if(M.__webglInit===void 0)return;let z=C.source,X=f.get(z);if(X){let et=X[M.__cacheKey];et.usedTimes--,et.usedTimes===0&&b(C),Object.keys(X).length===0&&f.delete(z)}n.remove(C)}function b(C){let M=n.get(C);i.deleteTexture(M.__webglTexture);let z=C.source,X=f.get(z);delete X[M.__cacheKey],a.memory.textures--}function S(C){let M=n.get(C);if(C.depthTexture&&(C.depthTexture.dispose(),n.remove(C.depthTexture)),C.isWebGLCubeRenderTarget)for(let X=0;X<6;X++){if(Array.isArray(M.__webglFramebuffer[X]))for(let et=0;et<M.__webglFramebuffer[X].length;et++)i.deleteFramebuffer(M.__webglFramebuffer[X][et]);else i.deleteFramebuffer(M.__webglFramebuffer[X]);M.__webglDepthbuffer&&i.deleteRenderbuffer(M.__webglDepthbuffer[X])}else{if(Array.isArray(M.__webglFramebuffer))for(let X=0;X<M.__webglFramebuffer.length;X++)i.deleteFramebuffer(M.__webglFramebuffer[X]);else i.deleteFramebuffer(M.__webglFramebuffer);if(M.__webglDepthbuffer&&i.deleteRenderbuffer(M.__webglDepthbuffer),M.__webglMultisampledFramebuffer&&i.deleteFramebuffer(M.__webglMultisampledFramebuffer),M.__webglColorRenderbuffer)for(let X=0;X<M.__webglColorRenderbuffer.length;X++)M.__webglColorRenderbuffer[X]&&i.deleteRenderbuffer(M.__webglColorRenderbuffer[X]);M.__webglDepthRenderbuffer&&i.deleteRenderbuffer(M.__webglDepthRenderbuffer)}let z=C.textures;for(let X=0,et=z.length;X<et;X++){let q=n.get(z[X]);q.__webglTexture&&(i.deleteTexture(q.__webglTexture),a.memory.textures--),n.remove(z[X])}n.remove(C)}let R=0;function N(){R=0}function D(){let C=R;return C>=s.maxTextures&&console.warn("THREE.WebGLTextures: Trying to use "+C+" texture units while this GPU supports only "+s.maxTextures),R+=1,C}function O(C){let M=[];return M.push(C.wrapS),M.push(C.wrapT),M.push(C.wrapR||0),M.push(C.magFilter),M.push(C.minFilter),M.push(C.anisotropy),M.push(C.internalFormat),M.push(C.format),M.push(C.type),M.push(C.generateMipmaps),M.push(C.premultiplyAlpha),M.push(C.flipY),M.push(C.unpackAlignment),M.push(C.colorSpace),M.join()}function V(C,M){let z=n.get(C);if(C.isVideoTexture&&ut(C),C.isRenderTargetTexture===!1&&C.isExternalTexture!==!0&&C.version>0&&z.__version!==C.version){let X=C.image;if(X===null)console.warn("THREE.WebGLRenderer: Texture marked for update but no image data found.");else if(X.complete===!1)console.warn("THREE.WebGLRenderer: Texture marked for update but image is incomplete");else{Y(z,C,M);return}}else C.isExternalTexture&&(z.__webglTexture=C.sourceTexture?C.sourceTexture:null);e.bindTexture(i.TEXTURE_2D,z.__webglTexture,i.TEXTURE0+M)}function k(C,M){let z=n.get(C);if(C.isRenderTargetTexture===!1&&C.version>0&&z.__version!==C.version){Y(z,C,M);return}e.bindTexture(i.TEXTURE_2D_ARRAY,z.__webglTexture,i.TEXTURE0+M)}function $(C,M){let z=n.get(C);if(C.isRenderTargetTexture===!1&&C.version>0&&z.__version!==C.version){Y(z,C,M);return}e.bindTexture(i.TEXTURE_3D,z.__webglTexture,i.TEXTURE0+M)}function H(C,M){let z=n.get(C);if(C.version>0&&z.__version!==C.version){j(z,C,M);return}e.bindTexture(i.TEXTURE_CUBE_MAP,z.__webglTexture,i.TEXTURE0+M)}let lt={[vr]:i.REPEAT,[kn]:i.CLAMP_TO_EDGE,[Mr]:i.MIRRORED_REPEAT},ft={[Xe]:i.NEAREST,[Cc]:i.NEAREST_MIPMAP_NEAREST,[Os]:i.NEAREST_MIPMAP_LINEAR,[je]:i.LINEAR,[na]:i.LINEAR_MIPMAP_NEAREST,[Jn]:i.LINEAR_MIPMAP_LINEAR},vt={[Lc]:i.NEVER,[Bc]:i.ALWAYS,[Dc]:i.LESS,[Zo]:i.LEQUAL,[Uc]:i.EQUAL,[Oc]:i.GEQUAL,[Nc]:i.GREATER,[Fc]:i.NOTEQUAL};function tt(C,M){if(M.type===hn&&t.has("OES_texture_float_linear")===!1&&(M.magFilter===je||M.magFilter===na||M.magFilter===Os||M.magFilter===Jn||M.minFilter===je||M.minFilter===na||M.minFilter===Os||M.minFilter===Jn)&&console.warn("THREE.WebGLRenderer: Unable to use linear filtering with floating point textures. OES_texture_float_linear not supported on this device."),i.texParameteri(C,i.TEXTURE_WRAP_S,lt[M.wrapS]),i.texParameteri(C,i.TEXTURE_WRAP_T,lt[M.wrapT]),(C===i.TEXTURE_3D||C===i.TEXTURE_2D_ARRAY)&&i.texParameteri(C,i.TEXTURE_WRAP_R,lt[M.wrapR]),i.texParameteri(C,i.TEXTURE_MAG_FILTER,ft[M.magFilter]),i.texParameteri(C,i.TEXTURE_MIN_FILTER,ft[M.minFilter]),M.compareFunction&&(i.texParameteri(C,i.TEXTURE_COMPARE_MODE,i.COMPARE_REF_TO_TEXTURE),i.texParameteri(C,i.TEXTURE_COMPARE_FUNC,vt[M.compareFunction])),t.has("EXT_texture_filter_anisotropic")===!0){if(M.magFilter===Xe||M.minFilter!==Os&&M.minFilter!==Jn||M.type===hn&&t.has("OES_texture_float_linear")===!1)return;if(M.anisotropy>1||n.get(M).__currentAnisotropy){let z=t.get("EXT_texture_filter_anisotropic");i.texParameterf(C,z.TEXTURE_MAX_ANISOTROPY_EXT,Math.min(M.anisotropy,s.getMaxAnisotropy())),n.get(M).__currentAnisotropy=M.anisotropy}}}function St(C,M){let z=!1;C.__webglInit===void 0&&(C.__webglInit=!0,M.addEventListener("dispose",T));let X=M.source,et=f.get(X);et===void 0&&(et={},f.set(X,et));let q=O(M);if(q!==C.__cacheKey){et[q]===void 0&&(et[q]={texture:i.createTexture(),usedTimes:0},a.memory.textures++,z=!0),et[q].usedTimes++;let Rt=et[C.__cacheKey];Rt!==void 0&&(et[C.__cacheKey].usedTimes--,Rt.usedTimes===0&&b(M)),C.__cacheKey=q,C.__webglTexture=et[q].texture}return z}function Dt(C,M,z){return Math.floor(Math.floor(C/z)/M)}function Ft(C,M,z,X){let q=C.updateRanges;if(q.length===0)e.texSubImage2D(i.TEXTURE_2D,0,0,0,M.width,M.height,z,X,M.data);else{q.sort((st,xt)=>st.start-xt.start);let Rt=0;for(let st=1;st<q.length;st++){let xt=q[Rt],Bt=q[st],It=xt.start+xt.count,gt=Dt(Bt.start,M.width,4),Wt=Dt(xt.start,M.width,4);Bt.start<=It+1&&gt===Wt&&Dt(Bt.start+Bt.count-1,M.width,4)===gt?xt.count=Math.max(xt.count,Bt.start+Bt.count-xt.start):(++Rt,q[Rt]=Bt)}q.length=Rt+1;let ct=i.getParameter(i.UNPACK_ROW_LENGTH),wt=i.getParameter(i.UNPACK_SKIP_PIXELS),At=i.getParameter(i.UNPACK_SKIP_ROWS);i.pixelStorei(i.UNPACK_ROW_LENGTH,M.width);for(let st=0,xt=q.length;st<xt;st++){let Bt=q[st],It=Math.floor(Bt.start/4),gt=Math.ceil(Bt.count/4),Wt=It%M.width,L=Math.floor(It/M.width),ot=gt,dt=1;i.pixelStorei(i.UNPACK_SKIP_PIXELS,Wt),i.pixelStorei(i.UNPACK_SKIP_ROWS,L),e.texSubImage2D(i.TEXTURE_2D,0,Wt,L,ot,dt,z,X,M.data)}C.clearUpdateRanges(),i.pixelStorei(i.UNPACK_ROW_LENGTH,ct),i.pixelStorei(i.UNPACK_SKIP_PIXELS,wt),i.pixelStorei(i.UNPACK_SKIP_ROWS,At)}}function Y(C,M,z){let X=i.TEXTURE_2D;(M.isDataArrayTexture||M.isCompressedArrayTexture)&&(X=i.TEXTURE_2D_ARRAY),M.isData3DTexture&&(X=i.TEXTURE_3D);let et=St(C,M),q=M.source;e.bindTexture(X,C.__webglTexture,i.TEXTURE0+z);let Rt=n.get(q);if(q.version!==Rt.__version||et===!0){e.activeTexture(i.TEXTURE0+z);let ct=$t.getPrimaries($t.workingColorSpace),wt=M.colorSpace===Pn?null:$t.getPrimaries(M.colorSpace),At=M.colorSpace===Pn||ct===wt?i.NONE:i.BROWSER_DEFAULT_WEBGL;i.pixelStorei(i.UNPACK_FLIP_Y_WEBGL,M.flipY),i.pixelStorei(i.UNPACK_PREMULTIPLY_ALPHA_WEBGL,M.premultiplyAlpha),i.pixelStorei(i.UNPACK_ALIGNMENT,M.unpackAlignment),i.pixelStorei(i.UNPACK_COLORSPACE_CONVERSION_WEBGL,At);let st=v(M.image,!1,s.maxTextureSize);st=Vt(M,st);let xt=r.convert(M.format,M.colorSpace),Bt=r.convert(M.type),It=_(M.internalFormat,xt,Bt,M.colorSpace,M.isVideoTexture);tt(X,M);let gt,Wt=M.mipmaps,L=M.isVideoTexture!==!0,ot=Rt.__version===void 0||et===!0,dt=q.dataReady,bt=E(M,st);if(M.isDepthTexture)It=x(M.format===Yi,M.type),ot&&(L?e.texStorage2D(i.TEXTURE_2D,1,It,st.width,st.height):e.texImage2D(i.TEXTURE_2D,0,It,st.width,st.height,0,xt,Bt,null));else if(M.isDataTexture)if(Wt.length>0){L&&ot&&e.texStorage2D(i.TEXTURE_2D,bt,It,Wt[0].width,Wt[0].height);for(let rt=0,Q=Wt.length;rt<Q;rt++)gt=Wt[rt],L?dt&&e.texSubImage2D(i.TEXTURE_2D,rt,0,0,gt.width,gt.height,xt,Bt,gt.data):e.texImage2D(i.TEXTURE_2D,rt,It,gt.width,gt.height,0,xt,Bt,gt.data);M.generateMipmaps=!1}else L?(ot&&e.texStorage2D(i.TEXTURE_2D,bt,It,st.width,st.height),dt&&Ft(M,st,xt,Bt)):e.texImage2D(i.TEXTURE_2D,0,It,st.width,st.height,0,xt,Bt,st.data);else if(M.isCompressedTexture)if(M.isCompressedArrayTexture){L&&ot&&e.texStorage3D(i.TEXTURE_2D_ARRAY,bt,It,Wt[0].width,Wt[0].height,st.depth);for(let rt=0,Q=Wt.length;rt<Q;rt++)if(gt=Wt[rt],M.format!==Ye)if(xt!==null)if(L){if(dt)if(M.layerUpdates.size>0){let Ct=el(gt.width,gt.height,M.format,M.type);for(let Ht of M.layerUpdates){let se=gt.data.subarray(Ht*Ct/gt.data.BYTES_PER_ELEMENT,(Ht+1)*Ct/gt.data.BYTES_PER_ELEMENT);e.compressedTexSubImage3D(i.TEXTURE_2D_ARRAY,rt,0,0,Ht,gt.width,gt.height,1,xt,se)}M.clearLayerUpdates()}else e.compressedTexSubImage3D(i.TEXTURE_2D_ARRAY,rt,0,0,0,gt.width,gt.height,st.depth,xt,gt.data)}else e.compressedTexImage3D(i.TEXTURE_2D_ARRAY,rt,It,gt.width,gt.height,st.depth,0,gt.data,0,0);else console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .uploadTexture()");else L?dt&&e.texSubImage3D(i.TEXTURE_2D_ARRAY,rt,0,0,0,gt.width,gt.height,st.depth,xt,Bt,gt.data):e.texImage3D(i.TEXTURE_2D_ARRAY,rt,It,gt.width,gt.height,st.depth,0,xt,Bt,gt.data)}else{L&&ot&&e.texStorage2D(i.TEXTURE_2D,bt,It,Wt[0].width,Wt[0].height);for(let rt=0,Q=Wt.length;rt<Q;rt++)gt=Wt[rt],M.format!==Ye?xt!==null?L?dt&&e.compressedTexSubImage2D(i.TEXTURE_2D,rt,0,0,gt.width,gt.height,xt,gt.data):e.compressedTexImage2D(i.TEXTURE_2D,rt,It,gt.width,gt.height,0,gt.data):console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .uploadTexture()"):L?dt&&e.texSubImage2D(i.TEXTURE_2D,rt,0,0,gt.width,gt.height,xt,Bt,gt.data):e.texImage2D(i.TEXTURE_2D,rt,It,gt.width,gt.height,0,xt,Bt,gt.data)}else if(M.isDataArrayTexture)if(L){if(ot&&e.texStorage3D(i.TEXTURE_2D_ARRAY,bt,It,st.width,st.height,st.depth),dt)if(M.layerUpdates.size>0){let rt=el(st.width,st.height,M.format,M.type);for(let Q of M.layerUpdates){let Ct=st.data.subarray(Q*rt/st.data.BYTES_PER_ELEMENT,(Q+1)*rt/st.data.BYTES_PER_ELEMENT);e.texSubImage3D(i.TEXTURE_2D_ARRAY,0,0,0,Q,st.width,st.height,1,xt,Bt,Ct)}M.clearLayerUpdates()}else e.texSubImage3D(i.TEXTURE_2D_ARRAY,0,0,0,0,st.width,st.height,st.depth,xt,Bt,st.data)}else e.texImage3D(i.TEXTURE_2D_ARRAY,0,It,st.width,st.height,st.depth,0,xt,Bt,st.data);else if(M.isData3DTexture)L?(ot&&e.texStorage3D(i.TEXTURE_3D,bt,It,st.width,st.height,st.depth),dt&&e.texSubImage3D(i.TEXTURE_3D,0,0,0,0,st.width,st.height,st.depth,xt,Bt,st.data)):e.texImage3D(i.TEXTURE_3D,0,It,st.width,st.height,st.depth,0,xt,Bt,st.data);else if(M.isFramebufferTexture){if(ot)if(L)e.texStorage2D(i.TEXTURE_2D,bt,It,st.width,st.height);else{let rt=st.width,Q=st.height;for(let Ct=0;Ct<bt;Ct++)e.texImage2D(i.TEXTURE_2D,Ct,It,rt,Q,0,xt,Bt,null),rt>>=1,Q>>=1}}else if(Wt.length>0){if(L&&ot){let rt=kt(Wt[0]);e.texStorage2D(i.TEXTURE_2D,bt,It,rt.width,rt.height)}for(let rt=0,Q=Wt.length;rt<Q;rt++)gt=Wt[rt],L?dt&&e.texSubImage2D(i.TEXTURE_2D,rt,0,0,xt,Bt,gt):e.texImage2D(i.TEXTURE_2D,rt,It,xt,Bt,gt);M.generateMipmaps=!1}else if(L){if(ot){let rt=kt(st);e.texStorage2D(i.TEXTURE_2D,bt,It,rt.width,rt.height)}dt&&e.texSubImage2D(i.TEXTURE_2D,0,0,0,xt,Bt,st)}else e.texImage2D(i.TEXTURE_2D,0,It,xt,Bt,st);m(M)&&p(X),Rt.__version=q.version,M.onUpdate&&M.onUpdate(M)}C.__version=M.version}function j(C,M,z){if(M.image.length!==6)return;let X=St(C,M),et=M.source;e.bindTexture(i.TEXTURE_CUBE_MAP,C.__webglTexture,i.TEXTURE0+z);let q=n.get(et);if(et.version!==q.__version||X===!0){e.activeTexture(i.TEXTURE0+z);let Rt=$t.getPrimaries($t.workingColorSpace),ct=M.colorSpace===Pn?null:$t.getPrimaries(M.colorSpace),wt=M.colorSpace===Pn||Rt===ct?i.NONE:i.BROWSER_DEFAULT_WEBGL;i.pixelStorei(i.UNPACK_FLIP_Y_WEBGL,M.flipY),i.pixelStorei(i.UNPACK_PREMULTIPLY_ALPHA_WEBGL,M.premultiplyAlpha),i.pixelStorei(i.UNPACK_ALIGNMENT,M.unpackAlignment),i.pixelStorei(i.UNPACK_COLORSPACE_CONVERSION_WEBGL,wt);let At=M.isCompressedTexture||M.image[0].isCompressedTexture,st=M.image[0]&&M.image[0].isDataTexture,xt=[];for(let Q=0;Q<6;Q++)!At&&!st?xt[Q]=v(M.image[Q],!0,s.maxCubemapSize):xt[Q]=st?M.image[Q].image:M.image[Q],xt[Q]=Vt(M,xt[Q]);let Bt=xt[0],It=r.convert(M.format,M.colorSpace),gt=r.convert(M.type),Wt=_(M.internalFormat,It,gt,M.colorSpace),L=M.isVideoTexture!==!0,ot=q.__version===void 0||X===!0,dt=et.dataReady,bt=E(M,Bt);tt(i.TEXTURE_CUBE_MAP,M);let rt;if(At){L&&ot&&e.texStorage2D(i.TEXTURE_CUBE_MAP,bt,Wt,Bt.width,Bt.height);for(let Q=0;Q<6;Q++){rt=xt[Q].mipmaps;for(let Ct=0;Ct<rt.length;Ct++){let Ht=rt[Ct];M.format!==Ye?It!==null?L?dt&&e.compressedTexSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,Ct,0,0,Ht.width,Ht.height,It,Ht.data):e.compressedTexImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,Ct,Wt,Ht.width,Ht.height,0,Ht.data):console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .setTextureCube()"):L?dt&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,Ct,0,0,Ht.width,Ht.height,It,gt,Ht.data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,Ct,Wt,Ht.width,Ht.height,0,It,gt,Ht.data)}}}else{if(rt=M.mipmaps,L&&ot){rt.length>0&&bt++;let Q=kt(xt[0]);e.texStorage2D(i.TEXTURE_CUBE_MAP,bt,Wt,Q.width,Q.height)}for(let Q=0;Q<6;Q++)if(st){L?dt&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,0,0,0,xt[Q].width,xt[Q].height,It,gt,xt[Q].data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,0,Wt,xt[Q].width,xt[Q].height,0,It,gt,xt[Q].data);for(let Ct=0;Ct<rt.length;Ct++){let se=rt[Ct].image[Q].image;L?dt&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,Ct+1,0,0,se.width,se.height,It,gt,se.data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,Ct+1,Wt,se.width,se.height,0,It,gt,se.data)}}else{L?dt&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,0,0,0,It,gt,xt[Q]):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,0,Wt,It,gt,xt[Q]);for(let Ct=0;Ct<rt.length;Ct++){let Ht=rt[Ct];L?dt&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,Ct+1,0,0,It,gt,Ht.image[Q]):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+Q,Ct+1,Wt,It,gt,Ht.image[Q])}}}m(M)&&p(i.TEXTURE_CUBE_MAP),q.__version=et.version,M.onUpdate&&M.onUpdate(M)}C.__version=M.version}function yt(C,M,z,X,et,q){let Rt=r.convert(z.format,z.colorSpace),ct=r.convert(z.type),wt=_(z.internalFormat,Rt,ct,z.colorSpace),At=n.get(M),st=n.get(z);if(st.__renderTarget=M,!At.__hasExternalTextures){let xt=Math.max(1,M.width>>q),Bt=Math.max(1,M.height>>q);et===i.TEXTURE_3D||et===i.TEXTURE_2D_ARRAY?e.texImage3D(et,q,wt,xt,Bt,M.depth,0,Rt,ct,null):e.texImage2D(et,q,wt,xt,Bt,0,Rt,ct,null)}e.bindFramebuffer(i.FRAMEBUFFER,C),it(M)?o.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,X,et,st.__webglTexture,0,ht(M)):(et===i.TEXTURE_2D||et>=i.TEXTURE_CUBE_MAP_POSITIVE_X&&et<=i.TEXTURE_CUBE_MAP_NEGATIVE_Z)&&i.framebufferTexture2D(i.FRAMEBUFFER,X,et,st.__webglTexture,q),e.bindFramebuffer(i.FRAMEBUFFER,null)}function Pt(C,M,z){if(i.bindRenderbuffer(i.RENDERBUFFER,C),M.depthBuffer){let X=M.depthTexture,et=X&&X.isDepthTexture?X.type:null,q=x(M.stencilBuffer,et),Rt=M.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,ct=ht(M);it(M)?o.renderbufferStorageMultisampleEXT(i.RENDERBUFFER,ct,q,M.width,M.height):z?i.renderbufferStorageMultisample(i.RENDERBUFFER,ct,q,M.width,M.height):i.renderbufferStorage(i.RENDERBUFFER,q,M.width,M.height),i.framebufferRenderbuffer(i.FRAMEBUFFER,Rt,i.RENDERBUFFER,C)}else{let X=M.textures;for(let et=0;et<X.length;et++){let q=X[et],Rt=r.convert(q.format,q.colorSpace),ct=r.convert(q.type),wt=_(q.internalFormat,Rt,ct,q.colorSpace),At=ht(M);z&&it(M)===!1?i.renderbufferStorageMultisample(i.RENDERBUFFER,At,wt,M.width,M.height):it(M)?o.renderbufferStorageMultisampleEXT(i.RENDERBUFFER,At,wt,M.width,M.height):i.renderbufferStorage(i.RENDERBUFFER,wt,M.width,M.height)}}i.bindRenderbuffer(i.RENDERBUFFER,null)}function Et(C,M){if(M&&M.isWebGLCubeRenderTarget)throw new Error("Depth Texture with cube render targets is not supported");if(e.bindFramebuffer(i.FRAMEBUFFER,C),!(M.depthTexture&&M.depthTexture.isDepthTexture))throw new Error("renderTarget.depthTexture must be an instance of THREE.DepthTexture");let X=n.get(M.depthTexture);X.__renderTarget=M,(!X.__webglTexture||M.depthTexture.image.width!==M.width||M.depthTexture.image.height!==M.height)&&(M.depthTexture.image.width=M.width,M.depthTexture.image.height=M.height,M.depthTexture.needsUpdate=!0),V(M.depthTexture,0);let et=X.__webglTexture,q=ht(M);if(M.depthTexture.format===Ni)it(M)?o.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,i.DEPTH_ATTACHMENT,i.TEXTURE_2D,et,0,q):i.framebufferTexture2D(i.FRAMEBUFFER,i.DEPTH_ATTACHMENT,i.TEXTURE_2D,et,0);else if(M.depthTexture.format===Yi)it(M)?o.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,i.DEPTH_STENCIL_ATTACHMENT,i.TEXTURE_2D,et,0,q):i.framebufferTexture2D(i.FRAMEBUFFER,i.DEPTH_STENCIL_ATTACHMENT,i.TEXTURE_2D,et,0);else throw new Error("Unknown depthTexture format")}function Zt(C){let M=n.get(C),z=C.isWebGLCubeRenderTarget===!0;if(M.__boundDepthTexture!==C.depthTexture){let X=C.depthTexture;if(M.__depthDisposeCallback&&M.__depthDisposeCallback(),X){let et=()=>{delete M.__boundDepthTexture,delete M.__depthDisposeCallback,X.removeEventListener("dispose",et)};X.addEventListener("dispose",et),M.__depthDisposeCallback=et}M.__boundDepthTexture=X}if(C.depthTexture&&!M.__autoAllocateDepthBuffer){if(z)throw new Error("target.depthTexture not supported in Cube render targets");let X=C.texture.mipmaps;X&&X.length>0?Et(M.__webglFramebuffer[0],C):Et(M.__webglFramebuffer,C)}else if(z){M.__webglDepthbuffer=[];for(let X=0;X<6;X++)if(e.bindFramebuffer(i.FRAMEBUFFER,M.__webglFramebuffer[X]),M.__webglDepthbuffer[X]===void 0)M.__webglDepthbuffer[X]=i.createRenderbuffer(),Pt(M.__webglDepthbuffer[X],C,!1);else{let et=C.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,q=M.__webglDepthbuffer[X];i.bindRenderbuffer(i.RENDERBUFFER,q),i.framebufferRenderbuffer(i.FRAMEBUFFER,et,i.RENDERBUFFER,q)}}else{let X=C.texture.mipmaps;if(X&&X.length>0?e.bindFramebuffer(i.FRAMEBUFFER,M.__webglFramebuffer[0]):e.bindFramebuffer(i.FRAMEBUFFER,M.__webglFramebuffer),M.__webglDepthbuffer===void 0)M.__webglDepthbuffer=i.createRenderbuffer(),Pt(M.__webglDepthbuffer,C,!1);else{let et=C.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,q=M.__webglDepthbuffer;i.bindRenderbuffer(i.RENDERBUFFER,q),i.framebufferRenderbuffer(i.FRAMEBUFFER,et,i.RENDERBUFFER,q)}}e.bindFramebuffer(i.FRAMEBUFFER,null)}function ie(C,M,z){let X=n.get(C);M!==void 0&&yt(X.__webglFramebuffer,C,C.texture,i.COLOR_ATTACHMENT0,i.TEXTURE_2D,0),z!==void 0&&Zt(C)}function P(C){let M=C.texture,z=n.get(C),X=n.get(M);C.addEventListener("dispose",A);let et=C.textures,q=C.isWebGLCubeRenderTarget===!0,Rt=et.length>1;if(Rt||(X.__webglTexture===void 0&&(X.__webglTexture=i.createTexture()),X.__version=M.version,a.memory.textures++),q){z.__webglFramebuffer=[];for(let ct=0;ct<6;ct++)if(M.mipmaps&&M.mipmaps.length>0){z.__webglFramebuffer[ct]=[];for(let wt=0;wt<M.mipmaps.length;wt++)z.__webglFramebuffer[ct][wt]=i.createFramebuffer()}else z.__webglFramebuffer[ct]=i.createFramebuffer()}else{if(M.mipmaps&&M.mipmaps.length>0){z.__webglFramebuffer=[];for(let ct=0;ct<M.mipmaps.length;ct++)z.__webglFramebuffer[ct]=i.createFramebuffer()}else z.__webglFramebuffer=i.createFramebuffer();if(Rt)for(let ct=0,wt=et.length;ct<wt;ct++){let At=n.get(et[ct]);At.__webglTexture===void 0&&(At.__webglTexture=i.createTexture(),a.memory.textures++)}if(C.samples>0&&it(C)===!1){z.__webglMultisampledFramebuffer=i.createFramebuffer(),z.__webglColorRenderbuffer=[],e.bindFramebuffer(i.FRAMEBUFFER,z.__webglMultisampledFramebuffer);for(let ct=0;ct<et.length;ct++){let wt=et[ct];z.__webglColorRenderbuffer[ct]=i.createRenderbuffer(),i.bindRenderbuffer(i.RENDERBUFFER,z.__webglColorRenderbuffer[ct]);let At=r.convert(wt.format,wt.colorSpace),st=r.convert(wt.type),xt=_(wt.internalFormat,At,st,wt.colorSpace,C.isXRRenderTarget===!0),Bt=ht(C);i.renderbufferStorageMultisample(i.RENDERBUFFER,Bt,xt,C.width,C.height),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+ct,i.RENDERBUFFER,z.__webglColorRenderbuffer[ct])}i.bindRenderbuffer(i.RENDERBUFFER,null),C.depthBuffer&&(z.__webglDepthRenderbuffer=i.createRenderbuffer(),Pt(z.__webglDepthRenderbuffer,C,!0)),e.bindFramebuffer(i.FRAMEBUFFER,null)}}if(q){e.bindTexture(i.TEXTURE_CUBE_MAP,X.__webglTexture),tt(i.TEXTURE_CUBE_MAP,M);for(let ct=0;ct<6;ct++)if(M.mipmaps&&M.mipmaps.length>0)for(let wt=0;wt<M.mipmaps.length;wt++)yt(z.__webglFramebuffer[ct][wt],C,M,i.COLOR_ATTACHMENT0,i.TEXTURE_CUBE_MAP_POSITIVE_X+ct,wt);else yt(z.__webglFramebuffer[ct],C,M,i.COLOR_ATTACHMENT0,i.TEXTURE_CUBE_MAP_POSITIVE_X+ct,0);m(M)&&p(i.TEXTURE_CUBE_MAP),e.unbindTexture()}else if(Rt){for(let ct=0,wt=et.length;ct<wt;ct++){let At=et[ct],st=n.get(At),xt=i.TEXTURE_2D;(C.isWebGL3DRenderTarget||C.isWebGLArrayRenderTarget)&&(xt=C.isWebGL3DRenderTarget?i.TEXTURE_3D:i.TEXTURE_2D_ARRAY),e.bindTexture(xt,st.__webglTexture),tt(xt,At),yt(z.__webglFramebuffer,C,At,i.COLOR_ATTACHMENT0+ct,xt,0),m(At)&&p(xt)}e.unbindTexture()}else{let ct=i.TEXTURE_2D;if((C.isWebGL3DRenderTarget||C.isWebGLArrayRenderTarget)&&(ct=C.isWebGL3DRenderTarget?i.TEXTURE_3D:i.TEXTURE_2D_ARRAY),e.bindTexture(ct,X.__webglTexture),tt(ct,M),M.mipmaps&&M.mipmaps.length>0)for(let wt=0;wt<M.mipmaps.length;wt++)yt(z.__webglFramebuffer[wt],C,M,i.COLOR_ATTACHMENT0,ct,wt);else yt(z.__webglFramebuffer,C,M,i.COLOR_ATTACHMENT0,ct,0);m(M)&&p(ct),e.unbindTexture()}C.depthBuffer&&Zt(C)}function nt(C){let M=C.textures;for(let z=0,X=M.length;z<X;z++){let et=M[z];if(m(et)){let q=g(C),Rt=n.get(et).__webglTexture;e.bindTexture(q,Rt),p(q),e.unbindTexture()}}}let K=[],J=[];function Z(C){if(C.samples>0){if(it(C)===!1){let M=C.textures,z=C.width,X=C.height,et=i.COLOR_BUFFER_BIT,q=C.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,Rt=n.get(C),ct=M.length>1;if(ct)for(let At=0;At<M.length;At++)e.bindFramebuffer(i.FRAMEBUFFER,Rt.__webglMultisampledFramebuffer),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+At,i.RENDERBUFFER,null),e.bindFramebuffer(i.FRAMEBUFFER,Rt.__webglFramebuffer),i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0+At,i.TEXTURE_2D,null,0);e.bindFramebuffer(i.READ_FRAMEBUFFER,Rt.__webglMultisampledFramebuffer);let wt=C.texture.mipmaps;wt&&wt.length>0?e.bindFramebuffer(i.DRAW_FRAMEBUFFER,Rt.__webglFramebuffer[0]):e.bindFramebuffer(i.DRAW_FRAMEBUFFER,Rt.__webglFramebuffer);for(let At=0;At<M.length;At++){if(C.resolveDepthBuffer&&(C.depthBuffer&&(et|=i.DEPTH_BUFFER_BIT),C.stencilBuffer&&C.resolveStencilBuffer&&(et|=i.STENCIL_BUFFER_BIT)),ct){i.framebufferRenderbuffer(i.READ_FRAMEBUFFER,i.COLOR_ATTACHMENT0,i.RENDERBUFFER,Rt.__webglColorRenderbuffer[At]);let st=n.get(M[At]).__webglTexture;i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0,i.TEXTURE_2D,st,0)}i.blitFramebuffer(0,0,z,X,0,0,z,X,et,i.NEAREST),c===!0&&(K.length=0,J.length=0,K.push(i.COLOR_ATTACHMENT0+At),C.depthBuffer&&C.resolveDepthBuffer===!1&&(K.push(q),J.push(q),i.invalidateFramebuffer(i.DRAW_FRAMEBUFFER,J)),i.invalidateFramebuffer(i.READ_FRAMEBUFFER,K))}if(e.bindFramebuffer(i.READ_FRAMEBUFFER,null),e.bindFramebuffer(i.DRAW_FRAMEBUFFER,null),ct)for(let At=0;At<M.length;At++){e.bindFramebuffer(i.FRAMEBUFFER,Rt.__webglMultisampledFramebuffer),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+At,i.RENDERBUFFER,Rt.__webglColorRenderbuffer[At]);let st=n.get(M[At]).__webglTexture;e.bindFramebuffer(i.FRAMEBUFFER,Rt.__webglFramebuffer),i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0+At,i.TEXTURE_2D,st,0)}e.bindFramebuffer(i.DRAW_FRAMEBUFFER,Rt.__webglMultisampledFramebuffer)}else if(C.depthBuffer&&C.resolveDepthBuffer===!1&&c){let M=C.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT;i.invalidateFramebuffer(i.DRAW_FRAMEBUFFER,[M])}}}function ht(C){return Math.min(s.maxSamples,C.samples)}function it(C){let M=n.get(C);return C.samples>0&&t.has("WEBGL_multisampled_render_to_texture")===!0&&M.__useRenderToTexture!==!1}function ut(C){let M=a.render.frame;u.get(C)!==M&&(u.set(C,M),C.update())}function Vt(C,M){let z=C.colorSpace,X=C.format,et=C.type;return C.isCompressedTexture===!0||C.isVideoTexture===!0||z!==oi&&z!==Pn&&($t.getTransfer(z)===jt?(X!==Ye||et!==nn)&&console.warn("THREE.WebGLTextures: sRGB encoded textures have to use RGBAFormat and UnsignedByteType."):console.error("THREE.WebGLTextures: Unsupported texture color space:",z)),M}function kt(C){return typeof HTMLImageElement<"u"&&C instanceof HTMLImageElement?(l.width=C.naturalWidth||C.width,l.height=C.naturalHeight||C.height):typeof VideoFrame<"u"&&C instanceof VideoFrame?(l.width=C.displayWidth,l.height=C.displayHeight):(l.width=C.width,l.height=C.height),l}this.allocateTextureUnit=D,this.resetTextureUnits=N,this.setTexture2D=V,this.setTexture2DArray=k,this.setTexture3D=$,this.setTextureCube=H,this.rebindTextures=ie,this.setupRenderTarget=P,this.updateRenderTargetMipmap=nt,this.updateMultisampleRenderTarget=Z,this.setupDepthRenderbuffer=Zt,this.setupFrameBufferTexture=yt,this.useMultisampledRTT=it}function pg(i,t){function e(n,s=Pn){let r,a=$t.getTransfer(s);if(n===nn)return i.UNSIGNED_BYTE;if(n===sa)return i.UNSIGNED_SHORT_4_4_4_4;if(n===ra)return i.UNSIGNED_SHORT_5_5_5_1;if(n===Vo)return i.UNSIGNED_INT_5_9_9_9_REV;if(n===Ho)return i.UNSIGNED_INT_10F_11F_11F_REV;if(n===zo)return i.BYTE;if(n===ko)return i.SHORT;if(n===Wi)return i.UNSIGNED_SHORT;if(n===ia)return i.INT;if(n===$n)return i.UNSIGNED_INT;if(n===hn)return i.FLOAT;if(n===Xi)return i.HALF_FLOAT;if(n===Go)return i.ALPHA;if(n===Wo)return i.RGB;if(n===Ye)return i.RGBA;if(n===Ni)return i.DEPTH_COMPONENT;if(n===Yi)return i.DEPTH_STENCIL;if(n===Xo)return i.RED;if(n===aa)return i.RED_INTEGER;if(n===qo)return i.RG;if(n===oa)return i.RG_INTEGER;if(n===la)return i.RGBA_INTEGER;if(n===Bs||n===zs||n===ks||n===Vs)if(a===jt)if(r=t.get("WEBGL_compressed_texture_s3tc_srgb"),r!==null){if(n===Bs)return r.COMPRESSED_SRGB_S3TC_DXT1_EXT;if(n===zs)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT;if(n===ks)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT;if(n===Vs)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT}else return null;else if(r=t.get("WEBGL_compressed_texture_s3tc"),r!==null){if(n===Bs)return r.COMPRESSED_RGB_S3TC_DXT1_EXT;if(n===zs)return r.COMPRESSED_RGBA_S3TC_DXT1_EXT;if(n===ks)return r.COMPRESSED_RGBA_S3TC_DXT3_EXT;if(n===Vs)return r.COMPRESSED_RGBA_S3TC_DXT5_EXT}else return null;if(n===ca||n===ha||n===ua||n===da)if(r=t.get("WEBGL_compressed_texture_pvrtc"),r!==null){if(n===ca)return r.COMPRESSED_RGB_PVRTC_4BPPV1_IMG;if(n===ha)return r.COMPRESSED_RGB_PVRTC_2BPPV1_IMG;if(n===ua)return r.COMPRESSED_RGBA_PVRTC_4BPPV1_IMG;if(n===da)return r.COMPRESSED_RGBA_PVRTC_2BPPV1_IMG}else return null;if(n===fa||n===pa||n===ma)if(r=t.get("WEBGL_compressed_texture_etc"),r!==null){if(n===fa||n===pa)return a===jt?r.COMPRESSED_SRGB8_ETC2:r.COMPRESSED_RGB8_ETC2;if(n===ma)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ETC2_EAC:r.COMPRESSED_RGBA8_ETC2_EAC}else return null;if(n===ga||n===_a||n===xa||n===ya||n===va||n===Ma||n===Sa||n===ba||n===Ta||n===Ea||n===wa||n===Aa||n===Ca||n===Ra)if(r=t.get("WEBGL_compressed_texture_astc"),r!==null){if(n===ga)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_4x4_KHR:r.COMPRESSED_RGBA_ASTC_4x4_KHR;if(n===_a)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_5x4_KHR:r.COMPRESSED_RGBA_ASTC_5x4_KHR;if(n===xa)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_5x5_KHR:r.COMPRESSED_RGBA_ASTC_5x5_KHR;if(n===ya)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_6x5_KHR:r.COMPRESSED_RGBA_ASTC_6x5_KHR;if(n===va)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_6x6_KHR:r.COMPRESSED_RGBA_ASTC_6x6_KHR;if(n===Ma)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x5_KHR:r.COMPRESSED_RGBA_ASTC_8x5_KHR;if(n===Sa)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x6_KHR:r.COMPRESSED_RGBA_ASTC_8x6_KHR;if(n===ba)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x8_KHR:r.COMPRESSED_RGBA_ASTC_8x8_KHR;if(n===Ta)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x5_KHR:r.COMPRESSED_RGBA_ASTC_10x5_KHR;if(n===Ea)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x6_KHR:r.COMPRESSED_RGBA_ASTC_10x6_KHR;if(n===wa)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x8_KHR:r.COMPRESSED_RGBA_ASTC_10x8_KHR;if(n===Aa)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x10_KHR:r.COMPRESSED_RGBA_ASTC_10x10_KHR;if(n===Ca)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_12x10_KHR:r.COMPRESSED_RGBA_ASTC_12x10_KHR;if(n===Ra)return a===jt?r.COMPRESSED_SRGB8_ALPHA8_ASTC_12x12_KHR:r.COMPRESSED_RGBA_ASTC_12x12_KHR}else return null;if(n===Ia||n===Pa||n===La)if(r=t.get("EXT_texture_compression_bptc"),r!==null){if(n===Ia)return a===jt?r.COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT:r.COMPRESSED_RGBA_BPTC_UNORM_EXT;if(n===Pa)return r.COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT;if(n===La)return r.COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT}else return null;if(n===Da||n===Ua||n===Na||n===Fa)if(r=t.get("EXT_texture_compression_rgtc"),r!==null){if(n===Da)return r.COMPRESSED_RED_RGTC1_EXT;if(n===Ua)return r.COMPRESSED_SIGNED_RED_RGTC1_EXT;if(n===Na)return r.COMPRESSED_RED_GREEN_RGTC2_EXT;if(n===Fa)return r.COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT}else return null;return n===qi?i.UNSIGNED_INT_24_8:i[n]!==void 0?i[n]:null}return{convert:e}}var mg=`
void main() {

	gl_Position = vec4( position, 1.0 );

}`,gg=`
uniform sampler2DArray depthColor;
uniform float depthWidth;
uniform float depthHeight;

void main() {

	vec2 coord = vec2( gl_FragCoord.x / depthWidth, gl_FragCoord.y / depthHeight );

	if ( coord.x >= 1.0 ) {

		gl_FragDepth = texture( depthColor, vec3( coord.x - 1.0, coord.y, 1 ) ).r;

	} else {

		gl_FragDepth = texture( depthColor, vec3( coord.x, coord.y, 0 ) ).r;

	}

}`,pl=class{constructor(){this.texture=null,this.mesh=null,this.depthNear=0,this.depthFar=0}init(t,e){if(this.texture===null){let n=new Ss(t.texture);(t.depthNear!==e.depthNear||t.depthFar!==e.depthFar)&&(this.depthNear=t.depthNear,this.depthFar=t.depthFar),this.texture=n}}getMesh(t){if(this.texture!==null&&this.mesh===null){let e=t.cameras[0].viewport,n=new en({vertexShader:mg,fragmentShader:gg,uniforms:{depthColor:{value:this.texture},depthWidth:{value:e.z},depthHeight:{value:e.w}}});this.mesh=new ge(new wn(20,20),n)}return this.mesh}reset(){this.texture=null,this.mesh=null}getDepthTexture(){return this.texture}},ml=class extends Mn{constructor(t,e){super();let n=this,s=null,r=1,a=null,o="local-floor",c=1,l=null,u=null,h=null,f=null,d=null,y=null,v=typeof XRWebGLBinding<"u",m=new pl,p={},g=e.getContextAttributes(),_=null,x=null,E=[],T=[],A=new mt,I=null,b=new Pe;b.viewport=new de;let S=new Pe;S.viewport=new de;let R=[b,S],N=new qr,D=null,O=null;this.cameraAutoUpdate=!0,this.enabled=!1,this.isPresenting=!1,this.getController=function(Y){let j=E[Y];return j===void 0&&(j=new ki,E[Y]=j),j.getTargetRaySpace()},this.getControllerGrip=function(Y){let j=E[Y];return j===void 0&&(j=new ki,E[Y]=j),j.getGripSpace()},this.getHand=function(Y){let j=E[Y];return j===void 0&&(j=new ki,E[Y]=j),j.getHandSpace()};function V(Y){let j=T.indexOf(Y.inputSource);if(j===-1)return;let yt=E[j];yt!==void 0&&(yt.update(Y.inputSource,Y.frame,l||a),yt.dispatchEvent({type:Y.type,data:Y.inputSource}))}function k(){s.removeEventListener("select",V),s.removeEventListener("selectstart",V),s.removeEventListener("selectend",V),s.removeEventListener("squeeze",V),s.removeEventListener("squeezestart",V),s.removeEventListener("squeezeend",V),s.removeEventListener("end",k),s.removeEventListener("inputsourceschange",$);for(let Y=0;Y<E.length;Y++){let j=T[Y];j!==null&&(T[Y]=null,E[Y].disconnect(j))}D=null,O=null,m.reset();for(let Y in p)delete p[Y];t.setRenderTarget(_),d=null,f=null,h=null,s=null,x=null,Ft.stop(),n.isPresenting=!1,t.setPixelRatio(I),t.setSize(A.width,A.height,!1),n.dispatchEvent({type:"sessionend"})}this.setFramebufferScaleFactor=function(Y){r=Y,n.isPresenting===!0&&console.warn("THREE.WebXRManager: Cannot change framebuffer scale while presenting.")},this.setReferenceSpaceType=function(Y){o=Y,n.isPresenting===!0&&console.warn("THREE.WebXRManager: Cannot change reference space type while presenting.")},this.getReferenceSpace=function(){return l||a},this.setReferenceSpace=function(Y){l=Y},this.getBaseLayer=function(){return f!==null?f:d},this.getBinding=function(){return h===null&&v&&(h=new XRWebGLBinding(s,e)),h},this.getFrame=function(){return y},this.getSession=function(){return s},this.setSession=async function(Y){if(s=Y,s!==null){if(_=t.getRenderTarget(),s.addEventListener("select",V),s.addEventListener("selectstart",V),s.addEventListener("selectend",V),s.addEventListener("squeeze",V),s.addEventListener("squeezestart",V),s.addEventListener("squeezeend",V),s.addEventListener("end",k),s.addEventListener("inputsourceschange",$),g.xrCompatible!==!0&&await e.makeXRCompatible(),I=t.getPixelRatio(),t.getSize(A),v&&"createProjectionLayer"in XRWebGLBinding.prototype){let yt=null,Pt=null,Et=null;g.depth&&(Et=g.stencil?e.DEPTH24_STENCIL8:e.DEPTH_COMPONENT24,yt=g.stencil?Yi:Ni,Pt=g.stencil?qi:$n);let Zt={colorFormat:e.RGBA8,depthFormat:Et,scaleFactor:r};h=this.getBinding(),f=h.createProjectionLayer(Zt),s.updateRenderState({layers:[f]}),t.setPixelRatio(1),t.setSize(f.textureWidth,f.textureHeight,!1),x=new on(f.textureWidth,f.textureHeight,{format:Ye,type:nn,depthTexture:new Ms(f.textureWidth,f.textureHeight,Pt,void 0,void 0,void 0,void 0,void 0,void 0,yt),stencilBuffer:g.stencil,colorSpace:t.outputColorSpace,samples:g.antialias?4:0,resolveDepthBuffer:f.ignoreDepthValues===!1,resolveStencilBuffer:f.ignoreDepthValues===!1})}else{let yt={antialias:g.antialias,alpha:!0,depth:g.depth,stencil:g.stencil,framebufferScaleFactor:r};d=new XRWebGLLayer(s,e,yt),s.updateRenderState({baseLayer:d}),t.setPixelRatio(1),t.setSize(d.framebufferWidth,d.framebufferHeight,!1),x=new on(d.framebufferWidth,d.framebufferHeight,{format:Ye,type:nn,colorSpace:t.outputColorSpace,stencilBuffer:g.stencil,resolveDepthBuffer:d.ignoreDepthValues===!1,resolveStencilBuffer:d.ignoreDepthValues===!1})}x.isXRRenderTarget=!0,this.setFoveation(c),l=null,a=await s.requestReferenceSpace(o),Ft.setContext(s),Ft.start(),n.isPresenting=!0,n.dispatchEvent({type:"sessionstart"})}},this.getEnvironmentBlendMode=function(){if(s!==null)return s.environmentBlendMode},this.getDepthTexture=function(){return m.getDepthTexture()};function $(Y){for(let j=0;j<Y.removed.length;j++){let yt=Y.removed[j],Pt=T.indexOf(yt);Pt>=0&&(T[Pt]=null,E[Pt].disconnect(yt))}for(let j=0;j<Y.added.length;j++){let yt=Y.added[j],Pt=T.indexOf(yt);if(Pt===-1){for(let Zt=0;Zt<E.length;Zt++)if(Zt>=T.length){T.push(yt),Pt=Zt;break}else if(T[Zt]===null){T[Zt]=yt,Pt=Zt;break}if(Pt===-1)break}let Et=E[Pt];Et&&Et.connect(yt)}}let H=new U,lt=new U;function ft(Y,j,yt){H.setFromMatrixPosition(j.matrixWorld),lt.setFromMatrixPosition(yt.matrixWorld);let Pt=H.distanceTo(lt),Et=j.projectionMatrix.elements,Zt=yt.projectionMatrix.elements,ie=Et[14]/(Et[10]-1),P=Et[14]/(Et[10]+1),nt=(Et[9]+1)/Et[5],K=(Et[9]-1)/Et[5],J=(Et[8]-1)/Et[0],Z=(Zt[8]+1)/Zt[0],ht=ie*J,it=ie*Z,ut=Pt/(-J+Z),Vt=ut*-J;if(j.matrixWorld.decompose(Y.position,Y.quaternion,Y.scale),Y.translateX(Vt),Y.translateZ(ut),Y.matrixWorld.compose(Y.position,Y.quaternion,Y.scale),Y.matrixWorldInverse.copy(Y.matrixWorld).invert(),Et[10]===-1)Y.projectionMatrix.copy(j.projectionMatrix),Y.projectionMatrixInverse.copy(j.projectionMatrixInverse);else{let kt=ie+ut,C=P+ut,M=ht-Vt,z=it+(Pt-Vt),X=nt*P/C*kt,et=K*P/C*kt;Y.projectionMatrix.makePerspective(M,z,X,et,kt,C),Y.projectionMatrixInverse.copy(Y.projectionMatrix).invert()}}function vt(Y,j){j===null?Y.matrixWorld.copy(Y.matrix):Y.matrixWorld.multiplyMatrices(j.matrixWorld,Y.matrix),Y.matrixWorldInverse.copy(Y.matrixWorld).invert()}this.updateCamera=function(Y){if(s===null)return;let j=Y.near,yt=Y.far;m.texture!==null&&(m.depthNear>0&&(j=m.depthNear),m.depthFar>0&&(yt=m.depthFar)),N.near=S.near=b.near=j,N.far=S.far=b.far=yt,(D!==N.near||O!==N.far)&&(s.updateRenderState({depthNear:N.near,depthFar:N.far}),D=N.near,O=N.far),N.layers.mask=Y.layers.mask|6,b.layers.mask=N.layers.mask&3,S.layers.mask=N.layers.mask&5;let Pt=Y.parent,Et=N.cameras;vt(N,Pt);for(let Zt=0;Zt<Et.length;Zt++)vt(Et[Zt],Pt);Et.length===2?ft(N,b,S):N.projectionMatrix.copy(b.projectionMatrix),tt(Y,N,Pt)};function tt(Y,j,yt){yt===null?Y.matrix.copy(j.matrixWorld):(Y.matrix.copy(yt.matrixWorld),Y.matrix.invert(),Y.matrix.multiply(j.matrixWorld)),Y.matrix.decompose(Y.position,Y.quaternion,Y.scale),Y.updateMatrixWorld(!0),Y.projectionMatrix.copy(j.projectionMatrix),Y.projectionMatrixInverse.copy(j.projectionMatrixInverse),Y.isPerspectiveCamera&&(Y.fov=br*2*Math.atan(1/Y.projectionMatrix.elements[5]),Y.zoom=1)}this.getCamera=function(){return N},this.getFoveation=function(){if(!(f===null&&d===null))return c},this.setFoveation=function(Y){c=Y,f!==null&&(f.fixedFoveation=Y),d!==null&&d.fixedFoveation!==void 0&&(d.fixedFoveation=Y)},this.hasDepthSensing=function(){return m.texture!==null},this.getDepthSensingMesh=function(){return m.getMesh(N)},this.getCameraTexture=function(Y){return p[Y]};let St=null;function Dt(Y,j){if(u=j.getViewerPose(l||a),y=j,u!==null){let yt=u.views;d!==null&&(t.setRenderTargetFramebuffer(x,d.framebuffer),t.setRenderTarget(x));let Pt=!1;yt.length!==N.cameras.length&&(N.cameras.length=0,Pt=!0);for(let P=0;P<yt.length;P++){let nt=yt[P],K=null;if(d!==null)K=d.getViewport(nt);else{let Z=h.getViewSubImage(f,nt);K=Z.viewport,P===0&&(t.setRenderTargetTextures(x,Z.colorTexture,Z.depthStencilTexture),t.setRenderTarget(x))}let J=R[P];J===void 0&&(J=new Pe,J.layers.enable(P),J.viewport=new de,R[P]=J),J.matrix.fromArray(nt.transform.matrix),J.matrix.decompose(J.position,J.quaternion,J.scale),J.projectionMatrix.fromArray(nt.projectionMatrix),J.projectionMatrixInverse.copy(J.projectionMatrix).invert(),J.viewport.set(K.x,K.y,K.width,K.height),P===0&&(N.matrix.copy(J.matrix),N.matrix.decompose(N.position,N.quaternion,N.scale)),Pt===!0&&N.cameras.push(J)}let Et=s.enabledFeatures;if(Et&&Et.includes("depth-sensing")&&s.depthUsage=="gpu-optimized"&&v){h=n.getBinding();let P=h.getDepthInformation(yt[0]);P&&P.isValid&&P.texture&&m.init(P,s.renderState)}if(Et&&Et.includes("camera-access")&&v){t.state.unbindTexture(),h=n.getBinding();for(let P=0;P<yt.length;P++){let nt=yt[P].camera;if(nt){let K=p[nt];K||(K=new Ss,p[nt]=K);let J=h.getCameraImage(nt);K.sourceTexture=J}}}}for(let yt=0;yt<E.length;yt++){let Pt=T[yt],Et=E[yt];Pt!==null&&Et!==void 0&&Et.update(Pt,j,l||a)}St&&St(Y,j),j.detectedPlanes&&n.dispatchEvent({type:"planesdetected",data:j}),y=null}let Ft=new _h;Ft.setAnimationLoop(Dt),this.setAnimationLoop=function(Y){St=Y},this.dispose=function(){}}},_i=new tn,_g=new ue;function xg(i,t){function e(m,p){m.matrixAutoUpdate===!0&&m.updateMatrix(),p.value.copy(m.matrix)}function n(m,p){p.color.getRGB(m.fogColor.value,Ko(i)),p.isFog?(m.fogNear.value=p.near,m.fogFar.value=p.far):p.isFogExp2&&(m.fogDensity.value=p.density)}function s(m,p,g,_,x){p.isMeshBasicMaterial||p.isMeshLambertMaterial?r(m,p):p.isMeshToonMaterial?(r(m,p),h(m,p)):p.isMeshPhongMaterial?(r(m,p),u(m,p)):p.isMeshStandardMaterial?(r(m,p),f(m,p),p.isMeshPhysicalMaterial&&d(m,p,x)):p.isMeshMatcapMaterial?(r(m,p),y(m,p)):p.isMeshDepthMaterial?r(m,p):p.isMeshDistanceMaterial?(r(m,p),v(m,p)):p.isMeshNormalMaterial?r(m,p):p.isLineBasicMaterial?(a(m,p),p.isLineDashedMaterial&&o(m,p)):p.isPointsMaterial?c(m,p,g,_):p.isSpriteMaterial?l(m,p):p.isShadowMaterial?(m.color.value.copy(p.color),m.opacity.value=p.opacity):p.isShaderMaterial&&(p.uniformsNeedUpdate=!1)}function r(m,p){m.opacity.value=p.opacity,p.color&&m.diffuse.value.copy(p.color),p.emissive&&m.emissive.value.copy(p.emissive).multiplyScalar(p.emissiveIntensity),p.map&&(m.map.value=p.map,e(p.map,m.mapTransform)),p.alphaMap&&(m.alphaMap.value=p.alphaMap,e(p.alphaMap,m.alphaMapTransform)),p.bumpMap&&(m.bumpMap.value=p.bumpMap,e(p.bumpMap,m.bumpMapTransform),m.bumpScale.value=p.bumpScale,p.side===Ce&&(m.bumpScale.value*=-1)),p.normalMap&&(m.normalMap.value=p.normalMap,e(p.normalMap,m.normalMapTransform),m.normalScale.value.copy(p.normalScale),p.side===Ce&&m.normalScale.value.negate()),p.displacementMap&&(m.displacementMap.value=p.displacementMap,e(p.displacementMap,m.displacementMapTransform),m.displacementScale.value=p.displacementScale,m.displacementBias.value=p.displacementBias),p.emissiveMap&&(m.emissiveMap.value=p.emissiveMap,e(p.emissiveMap,m.emissiveMapTransform)),p.specularMap&&(m.specularMap.value=p.specularMap,e(p.specularMap,m.specularMapTransform)),p.alphaTest>0&&(m.alphaTest.value=p.alphaTest);let g=t.get(p),_=g.envMap,x=g.envMapRotation;_&&(m.envMap.value=_,_i.copy(x),_i.x*=-1,_i.y*=-1,_i.z*=-1,_.isCubeTexture&&_.isRenderTargetTexture===!1&&(_i.y*=-1,_i.z*=-1),m.envMapRotation.value.setFromMatrix4(_g.makeRotationFromEuler(_i)),m.flipEnvMap.value=_.isCubeTexture&&_.isRenderTargetTexture===!1?-1:1,m.reflectivity.value=p.reflectivity,m.ior.value=p.ior,m.refractionRatio.value=p.refractionRatio),p.lightMap&&(m.lightMap.value=p.lightMap,m.lightMapIntensity.value=p.lightMapIntensity,e(p.lightMap,m.lightMapTransform)),p.aoMap&&(m.aoMap.value=p.aoMap,m.aoMapIntensity.value=p.aoMapIntensity,e(p.aoMap,m.aoMapTransform))}function a(m,p){m.diffuse.value.copy(p.color),m.opacity.value=p.opacity,p.map&&(m.map.value=p.map,e(p.map,m.mapTransform))}function o(m,p){m.dashSize.value=p.dashSize,m.totalSize.value=p.dashSize+p.gapSize,m.scale.value=p.scale}function c(m,p,g,_){m.diffuse.value.copy(p.color),m.opacity.value=p.opacity,m.size.value=p.size*g,m.scale.value=_*.5,p.map&&(m.map.value=p.map,e(p.map,m.uvTransform)),p.alphaMap&&(m.alphaMap.value=p.alphaMap,e(p.alphaMap,m.alphaMapTransform)),p.alphaTest>0&&(m.alphaTest.value=p.alphaTest)}function l(m,p){m.diffuse.value.copy(p.color),m.opacity.value=p.opacity,m.rotation.value=p.rotation,p.map&&(m.map.value=p.map,e(p.map,m.mapTransform)),p.alphaMap&&(m.alphaMap.value=p.alphaMap,e(p.alphaMap,m.alphaMapTransform)),p.alphaTest>0&&(m.alphaTest.value=p.alphaTest)}function u(m,p){m.specular.value.copy(p.specular),m.shininess.value=Math.max(p.shininess,1e-4)}function h(m,p){p.gradientMap&&(m.gradientMap.value=p.gradientMap)}function f(m,p){m.metalness.value=p.metalness,p.metalnessMap&&(m.metalnessMap.value=p.metalnessMap,e(p.metalnessMap,m.metalnessMapTransform)),m.roughness.value=p.roughness,p.roughnessMap&&(m.roughnessMap.value=p.roughnessMap,e(p.roughnessMap,m.roughnessMapTransform)),p.envMap&&(m.envMapIntensity.value=p.envMapIntensity)}function d(m,p,g){m.ior.value=p.ior,p.sheen>0&&(m.sheenColor.value.copy(p.sheenColor).multiplyScalar(p.sheen),m.sheenRoughness.value=p.sheenRoughness,p.sheenColorMap&&(m.sheenColorMap.value=p.sheenColorMap,e(p.sheenColorMap,m.sheenColorMapTransform)),p.sheenRoughnessMap&&(m.sheenRoughnessMap.value=p.sheenRoughnessMap,e(p.sheenRoughnessMap,m.sheenRoughnessMapTransform))),p.clearcoat>0&&(m.clearcoat.value=p.clearcoat,m.clearcoatRoughness.value=p.clearcoatRoughness,p.clearcoatMap&&(m.clearcoatMap.value=p.clearcoatMap,e(p.clearcoatMap,m.clearcoatMapTransform)),p.clearcoatRoughnessMap&&(m.clearcoatRoughnessMap.value=p.clearcoatRoughnessMap,e(p.clearcoatRoughnessMap,m.clearcoatRoughnessMapTransform)),p.clearcoatNormalMap&&(m.clearcoatNormalMap.value=p.clearcoatNormalMap,e(p.clearcoatNormalMap,m.clearcoatNormalMapTransform),m.clearcoatNormalScale.value.copy(p.clearcoatNormalScale),p.side===Ce&&m.clearcoatNormalScale.value.negate())),p.dispersion>0&&(m.dispersion.value=p.dispersion),p.iridescence>0&&(m.iridescence.value=p.iridescence,m.iridescenceIOR.value=p.iridescenceIOR,m.iridescenceThicknessMinimum.value=p.iridescenceThicknessRange[0],m.iridescenceThicknessMaximum.value=p.iridescenceThicknessRange[1],p.iridescenceMap&&(m.iridescenceMap.value=p.iridescenceMap,e(p.iridescenceMap,m.iridescenceMapTransform)),p.iridescenceThicknessMap&&(m.iridescenceThicknessMap.value=p.iridescenceThicknessMap,e(p.iridescenceThicknessMap,m.iridescenceThicknessMapTransform))),p.transmission>0&&(m.transmission.value=p.transmission,m.transmissionSamplerMap.value=g.texture,m.transmissionSamplerSize.value.set(g.width,g.height),p.transmissionMap&&(m.transmissionMap.value=p.transmissionMap,e(p.transmissionMap,m.transmissionMapTransform)),m.thickness.value=p.thickness,p.thicknessMap&&(m.thicknessMap.value=p.thicknessMap,e(p.thicknessMap,m.thicknessMapTransform)),m.attenuationDistance.value=p.attenuationDistance,m.attenuationColor.value.copy(p.attenuationColor)),p.anisotropy>0&&(m.anisotropyVector.value.set(p.anisotropy*Math.cos(p.anisotropyRotation),p.anisotropy*Math.sin(p.anisotropyRotation)),p.anisotropyMap&&(m.anisotropyMap.value=p.anisotropyMap,e(p.anisotropyMap,m.anisotropyMapTransform))),m.specularIntensity.value=p.specularIntensity,m.specularColor.value.copy(p.specularColor),p.specularColorMap&&(m.specularColorMap.value=p.specularColorMap,e(p.specularColorMap,m.specularColorMapTransform)),p.specularIntensityMap&&(m.specularIntensityMap.value=p.specularIntensityMap,e(p.specularIntensityMap,m.specularIntensityMapTransform))}function y(m,p){p.matcap&&(m.matcap.value=p.matcap)}function v(m,p){let g=t.get(p).light;m.referencePosition.value.setFromMatrixPosition(g.matrixWorld),m.nearDistance.value=g.shadow.camera.near,m.farDistance.value=g.shadow.camera.far}return{refreshFogUniforms:n,refreshMaterialUniforms:s}}function yg(i,t,e,n){let s={},r={},a=[],o=i.getParameter(i.MAX_UNIFORM_BUFFER_BINDINGS);function c(g,_){let x=_.program;n.uniformBlockBinding(g,x)}function l(g,_){let x=s[g.id];x===void 0&&(y(g),x=u(g),s[g.id]=x,g.addEventListener("dispose",m));let E=_.program;n.updateUBOMapping(g,E);let T=t.render.frame;r[g.id]!==T&&(f(g),r[g.id]=T)}function u(g){let _=h();g.__bindingPointIndex=_;let x=i.createBuffer(),E=g.__size,T=g.usage;return i.bindBuffer(i.UNIFORM_BUFFER,x),i.bufferData(i.UNIFORM_BUFFER,E,T),i.bindBuffer(i.UNIFORM_BUFFER,null),i.bindBufferBase(i.UNIFORM_BUFFER,_,x),x}function h(){for(let g=0;g<o;g++)if(a.indexOf(g)===-1)return a.push(g),g;return console.error("THREE.WebGLRenderer: Maximum number of simultaneously usable uniforms groups reached."),0}function f(g){let _=s[g.id],x=g.uniforms,E=g.__cache;i.bindBuffer(i.UNIFORM_BUFFER,_);for(let T=0,A=x.length;T<A;T++){let I=Array.isArray(x[T])?x[T]:[x[T]];for(let b=0,S=I.length;b<S;b++){let R=I[b];if(d(R,T,b,E)===!0){let N=R.__offset,D=Array.isArray(R.value)?R.value:[R.value],O=0;for(let V=0;V<D.length;V++){let k=D[V],$=v(k);typeof k=="number"||typeof k=="boolean"?(R.__data[0]=k,i.bufferSubData(i.UNIFORM_BUFFER,N+O,R.__data)):k.isMatrix3?(R.__data[0]=k.elements[0],R.__data[1]=k.elements[1],R.__data[2]=k.elements[2],R.__data[3]=0,R.__data[4]=k.elements[3],R.__data[5]=k.elements[4],R.__data[6]=k.elements[5],R.__data[7]=0,R.__data[8]=k.elements[6],R.__data[9]=k.elements[7],R.__data[10]=k.elements[8],R.__data[11]=0):(k.toArray(R.__data,O),O+=$.storage/Float32Array.BYTES_PER_ELEMENT)}i.bufferSubData(i.UNIFORM_BUFFER,N,R.__data)}}}i.bindBuffer(i.UNIFORM_BUFFER,null)}function d(g,_,x,E){let T=g.value,A=_+"_"+x;if(E[A]===void 0)return typeof T=="number"||typeof T=="boolean"?E[A]=T:E[A]=T.clone(),!0;{let I=E[A];if(typeof T=="number"||typeof T=="boolean"){if(I!==T)return E[A]=T,!0}else if(I.equals(T)===!1)return I.copy(T),!0}return!1}function y(g){let _=g.uniforms,x=0,E=16;for(let A=0,I=_.length;A<I;A++){let b=Array.isArray(_[A])?_[A]:[_[A]];for(let S=0,R=b.length;S<R;S++){let N=b[S],D=Array.isArray(N.value)?N.value:[N.value];for(let O=0,V=D.length;O<V;O++){let k=D[O],$=v(k),H=x%E,lt=H%$.boundary,ft=H+lt;x+=lt,ft!==0&&E-ft<$.storage&&(x+=E-ft),N.__data=new Float32Array($.storage/Float32Array.BYTES_PER_ELEMENT),N.__offset=x,x+=$.storage}}}let T=x%E;return T>0&&(x+=E-T),g.__size=x,g.__cache={},this}function v(g){let _={boundary:0,storage:0};return typeof g=="number"||typeof g=="boolean"?(_.boundary=4,_.storage=4):g.isVector2?(_.boundary=8,_.storage=8):g.isVector3||g.isColor?(_.boundary=16,_.storage=12):g.isVector4?(_.boundary=16,_.storage=16):g.isMatrix3?(_.boundary=48,_.storage=48):g.isMatrix4?(_.boundary=64,_.storage=64):g.isTexture?console.warn("THREE.WebGLRenderer: Texture samplers can not be part of an uniforms group."):console.warn("THREE.WebGLRenderer: Unsupported uniform value type.",g),_}function m(g){let _=g.target;_.removeEventListener("dispose",m);let x=a.indexOf(_.__bindingPointIndex);a.splice(x,1),i.deleteBuffer(s[_.id]),delete s[_.id],delete r[_.id]}function p(){for(let g in s)i.deleteBuffer(s[g]);a=[],s={},r={}}return{bind:c,update:l,dispose:p}}var Qi=class{constructor(t={}){let{canvas:e=zc(),context:n=null,depth:s=!0,stencil:r=!1,alpha:a=!1,antialias:o=!1,premultipliedAlpha:c=!0,preserveDrawingBuffer:l=!1,powerPreference:u="default",failIfMajorPerformanceCaveat:h=!1,reversedDepthBuffer:f=!1}=t;this.isWebGLRenderer=!0;let d;if(n!==null){if(typeof WebGLRenderingContext<"u"&&n instanceof WebGLRenderingContext)throw new Error("THREE.WebGLRenderer: WebGL 1 is not supported since r163.");d=n.getContextAttributes().alpha}else d=a;let y=new Uint32Array(4),v=new Int32Array(4),m=null,p=null,g=[],_=[];this.domElement=e,this.debug={checkShaderErrors:!0,onShaderError:null},this.autoClear=!0,this.autoClearColor=!0,this.autoClearDepth=!0,this.autoClearStencil=!0,this.sortObjects=!0,this.clippingPlanes=[],this.localClippingEnabled=!1,this.toneMapping=In,this.toneMappingExposure=1,this.transmissionResolutionScale=1;let x=this,E=!1;this._outputColorSpace=ve;let T=0,A=0,I=null,b=-1,S=null,R=new de,N=new de,D=null,O=new qt(0),V=0,k=e.width,$=e.height,H=1,lt=null,ft=null,vt=new de(0,0,k,$),tt=new de(0,0,k,$),St=!1,Dt=new Vi,Ft=!1,Y=!1,j=new ue,yt=new U,Pt=new de,Et={background:null,fog:null,environment:null,overrideMaterial:null,isScene:!0},Zt=!1;function ie(){return I===null?H:1}let P=n;function nt(w,F){return e.getContext(w,F)}try{let w={alpha:!0,depth:s,stencil:r,antialias:o,premultipliedAlpha:c,preserveDrawingBuffer:l,powerPreference:u,failIfMajorPerformanceCaveat:h};if("setAttribute"in e&&e.setAttribute("data-engine",`three.js r${"180"}`),e.addEventListener("webglcontextlost",dt,!1),e.addEventListener("webglcontextrestored",bt,!1),e.addEventListener("webglcontextcreationerror",rt,!1),P===null){let F="webgl2";if(P=nt(F,w),P===null)throw nt(F)?new Error("Error creating WebGL context with your selected attributes."):new Error("Error creating WebGL context.")}}catch(w){throw console.error("THREE.WebGLRenderer: "+w.message),w}let K,J,Z,ht,it,ut,Vt,kt,C,M,z,X,et,q,Rt,ct,wt,At,st,xt,Bt,It,gt,Wt;function L(){K=new Op(P),K.init(),It=new pg(P,K),J=new Ip(P,K,t,It),Z=new dg(P,K),J.reversedDepthBuffer&&f&&Z.buffers.depth.setReversed(!0),ht=new kp(P),it=new jm,ut=new fg(P,K,Z,it,J,It,ht),Vt=new Lp(x),kt=new Fp(x),C=new Xu(P),gt=new Cp(P,C),M=new Bp(P,C,ht,gt),z=new Hp(P,M,C,ht),st=new Vp(P,J,ut),ct=new Pp(it),X=new Qm(x,Vt,kt,K,J,gt,ct),et=new xg(x,it),q=new eg,Rt=new og(K),At=new Ap(x,Vt,kt,Z,z,d,c),wt=new hg(x,z,J),Wt=new yg(P,ht,J,Z),xt=new Rp(P,K,ht),Bt=new zp(P,K,ht),ht.programs=X.programs,x.capabilities=J,x.extensions=K,x.properties=it,x.renderLists=q,x.shadowMap=wt,x.state=Z,x.info=ht}L();let ot=new ml(x,P);this.xr=ot,this.getContext=function(){return P},this.getContextAttributes=function(){return P.getContextAttributes()},this.forceContextLoss=function(){let w=K.get("WEBGL_lose_context");w&&w.loseContext()},this.forceContextRestore=function(){let w=K.get("WEBGL_lose_context");w&&w.restoreContext()},this.getPixelRatio=function(){return H},this.setPixelRatio=function(w){w!==void 0&&(H=w,this.setSize(k,$,!1))},this.getSize=function(w){return w.set(k,$)},this.setSize=function(w,F,G=!0){if(ot.isPresenting){console.warn("THREE.WebGLRenderer: Can't change size while VR device is presenting.");return}k=w,$=F,e.width=Math.floor(w*H),e.height=Math.floor(F*H),G===!0&&(e.style.width=w+"px",e.style.height=F+"px"),this.setViewport(0,0,w,F)},this.getDrawingBufferSize=function(w){return w.set(k*H,$*H).floor()},this.setDrawingBufferSize=function(w,F,G){k=w,$=F,H=G,e.width=Math.floor(w*G),e.height=Math.floor(F*G),this.setViewport(0,0,w,F)},this.getCurrentViewport=function(w){return w.copy(R)},this.getViewport=function(w){return w.copy(vt)},this.setViewport=function(w,F,G,W){w.isVector4?vt.set(w.x,w.y,w.z,w.w):vt.set(w,F,G,W),Z.viewport(R.copy(vt).multiplyScalar(H).round())},this.getScissor=function(w){return w.copy(tt)},this.setScissor=function(w,F,G,W){w.isVector4?tt.set(w.x,w.y,w.z,w.w):tt.set(w,F,G,W),Z.scissor(N.copy(tt).multiplyScalar(H).round())},this.getScissorTest=function(){return St},this.setScissorTest=function(w){Z.setScissorTest(St=w)},this.setOpaqueSort=function(w){lt=w},this.setTransparentSort=function(w){ft=w},this.getClearColor=function(w){return w.copy(At.getClearColor())},this.setClearColor=function(){At.setClearColor(...arguments)},this.getClearAlpha=function(){return At.getClearAlpha()},this.setClearAlpha=function(){At.setClearAlpha(...arguments)},this.clear=function(w=!0,F=!0,G=!0){let W=0;if(w){let B=!1;if(I!==null){let at=I.texture.format;B=at===la||at===oa||at===aa}if(B){let at=I.texture.type,_t=at===nn||at===$n||at===Wi||at===qi||at===sa||at===ra,Tt=At.getClearColor(),Mt=At.getClearAlpha(),Ot=Tt.r,zt=Tt.g,Lt=Tt.b;_t?(y[0]=Ot,y[1]=zt,y[2]=Lt,y[3]=Mt,P.clearBufferuiv(P.COLOR,0,y)):(v[0]=Ot,v[1]=zt,v[2]=Lt,v[3]=Mt,P.clearBufferiv(P.COLOR,0,v))}else W|=P.COLOR_BUFFER_BIT}F&&(W|=P.DEPTH_BUFFER_BIT),G&&(W|=P.STENCIL_BUFFER_BIT,this.state.buffers.stencil.setMask(4294967295)),P.clear(W)},this.clearColor=function(){this.clear(!0,!1,!1)},this.clearDepth=function(){this.clear(!1,!0,!1)},this.clearStencil=function(){this.clear(!1,!1,!0)},this.dispose=function(){e.removeEventListener("webglcontextlost",dt,!1),e.removeEventListener("webglcontextrestored",bt,!1),e.removeEventListener("webglcontextcreationerror",rt,!1),At.dispose(),q.dispose(),Rt.dispose(),it.dispose(),Vt.dispose(),kt.dispose(),z.dispose(),gt.dispose(),Wt.dispose(),X.dispose(),ot.dispose(),ot.removeEventListener("sessionstart",rn),ot.removeEventListener("sessionend",vl),Kn.stop()};function dt(w){w.preventDefault(),console.log("THREE.WebGLRenderer: Context Lost."),E=!0}function bt(){console.log("THREE.WebGLRenderer: Context Restored."),E=!1;let w=ht.autoReset,F=wt.enabled,G=wt.autoUpdate,W=wt.needsUpdate,B=wt.type;L(),ht.autoReset=w,wt.enabled=F,wt.autoUpdate=G,wt.needsUpdate=W,wt.type=B}function rt(w){console.error("THREE.WebGLRenderer: A WebGL context could not be created. Reason: ",w.statusMessage)}function Q(w){let F=w.target;F.removeEventListener("dispose",Q),Ct(F)}function Ct(w){Ht(w),it.remove(w)}function Ht(w){let F=it.get(w).programs;F!==void 0&&(F.forEach(function(G){X.releaseProgram(G)}),w.isShaderMaterial&&X.releaseShaderCache(w))}this.renderBufferDirect=function(w,F,G,W,B,at){F===null&&(F=Et);let _t=B.isMesh&&B.matrixWorld.determinant()<0,Tt=Rh(w,F,G,W,B);Z.setMaterial(W,_t);let Mt=G.index,Ot=1;if(W.wireframe===!0){if(Mt=M.getWireframeAttribute(G),Mt===void 0)return;Ot=2}let zt=G.drawRange,Lt=G.attributes.position,Jt=zt.start*Ot,ee=(zt.start+zt.count)*Ot;at!==null&&(Jt=Math.max(Jt,at.start*Ot),ee=Math.min(ee,(at.start+at.count)*Ot)),Mt!==null?(Jt=Math.max(Jt,0),ee=Math.min(ee,Mt.count)):Lt!=null&&(Jt=Math.max(Jt,0),ee=Math.min(ee,Lt.count));let fe=ee-Jt;if(fe<0||fe===1/0)return;gt.setup(B,W,Tt,G,Mt);let re,ne=xt;if(Mt!==null&&(re=C.get(Mt),ne=Bt,ne.setIndex(re)),B.isMesh)W.wireframe===!0?(Z.setLineWidth(W.wireframeLinewidth*ie()),ne.setMode(P.LINES)):ne.setMode(P.TRIANGLES);else if(B.isLine){let Nt=W.linewidth;Nt===void 0&&(Nt=1),Z.setLineWidth(Nt*ie()),B.isLineSegments?ne.setMode(P.LINES):B.isLineLoop?ne.setMode(P.LINE_LOOP):ne.setMode(P.LINE_STRIP)}else B.isPoints?ne.setMode(P.POINTS):B.isSprite&&ne.setMode(P.TRIANGLES);if(B.isBatchedMesh)if(B._multiDrawInstances!==null)Fi("THREE.WebGLRenderer: renderMultiDrawInstances has been deprecated and will be removed in r184. Append to renderMultiDraw arguments and use indirection."),ne.renderMultiDrawInstances(B._multiDrawStarts,B._multiDrawCounts,B._multiDrawCount,B._multiDrawInstances);else if(K.get("WEBGL_multi_draw"))ne.renderMultiDraw(B._multiDrawStarts,B._multiDrawCounts,B._multiDrawCount);else{let Nt=B._multiDrawStarts,le=B._multiDrawCounts,Kt=B._multiDrawCount,Ne=Mt?C.get(Mt).bytesPerElement:1,Mi=it.get(W).currentProgram.getUniforms();for(let Fe=0;Fe<Kt;Fe++)Mi.setValue(P,"_gl_DrawID",Fe),ne.render(Nt[Fe]/Ne,le[Fe])}else if(B.isInstancedMesh)ne.renderInstances(Jt,fe,B.count);else if(G.isInstancedBufferGeometry){let Nt=G._maxInstanceCount!==void 0?G._maxInstanceCount:1/0,le=Math.min(G.instanceCount,Nt);ne.renderInstances(Jt,fe,le)}else ne.render(Jt,fe)};function se(w,F,G){w.transparent===!0&&w.side===cn&&w.forceSinglePass===!1?(w.side=Ce,w.needsUpdate=!0,Ys(w,F,G),w.side=vn,w.needsUpdate=!0,Ys(w,F,G),w.side=cn):Ys(w,F,G)}this.compile=function(w,F,G=null){G===null&&(G=w),p=Rt.get(G),p.init(F),_.push(p),G.traverseVisible(function(B){B.isLight&&B.layers.test(F.layers)&&(p.pushLight(B),B.castShadow&&p.pushShadow(B))}),w!==G&&w.traverseVisible(function(B){B.isLight&&B.layers.test(F.layers)&&(p.pushLight(B),B.castShadow&&p.pushShadow(B))}),p.setupLights();let W=new Set;return w.traverse(function(B){if(!(B.isMesh||B.isPoints||B.isLine||B.isSprite))return;let at=B.material;if(at)if(Array.isArray(at))for(let _t=0;_t<at.length;_t++){let Tt=at[_t];se(Tt,G,B),W.add(Tt)}else se(at,G,B),W.add(at)}),p=_.pop(),W},this.compileAsync=function(w,F,G=null){let W=this.compile(w,F,G);return new Promise(B=>{function at(){if(W.forEach(function(_t){it.get(_t).currentProgram.isReady()&&W.delete(_t)}),W.size===0){B(w);return}setTimeout(at,10)}K.get("KHR_parallel_shader_compile")!==null?at():setTimeout(at,10)})};let Qt=null;function dn(w){Qt&&Qt(w)}function rn(){Kn.stop()}function vl(){Kn.start()}let Kn=new _h;Kn.setAnimationLoop(dn),typeof self<"u"&&Kn.setContext(self),this.setAnimationLoop=function(w){Qt=w,ot.setAnimationLoop(w),w===null?Kn.stop():Kn.start()},ot.addEventListener("sessionstart",rn),ot.addEventListener("sessionend",vl),this.render=function(w,F){if(F!==void 0&&F.isCamera!==!0){console.error("THREE.WebGLRenderer.render: camera is not an instance of THREE.Camera.");return}if(E===!0)return;if(w.matrixWorldAutoUpdate===!0&&w.updateMatrixWorld(),F.parent===null&&F.matrixWorldAutoUpdate===!0&&F.updateMatrixWorld(),ot.enabled===!0&&ot.isPresenting===!0&&(ot.cameraAutoUpdate===!0&&ot.updateCamera(F),F=ot.getCamera()),w.isScene===!0&&w.onBeforeRender(x,w,F,I),p=Rt.get(w,_.length),p.init(F),_.push(p),j.multiplyMatrices(F.projectionMatrix,F.matrixWorldInverse),Dt.setFromProjectionMatrix(j,Qe,F.reversedDepth),Y=this.localClippingEnabled,Ft=ct.init(this.clippingPlanes,Y),m=q.get(w,g.length),m.init(),g.push(m),ot.enabled===!0&&ot.isPresenting===!0){let at=x.xr.getDepthSensingMesh();at!==null&&Ga(at,F,-1/0,x.sortObjects)}Ga(w,F,0,x.sortObjects),m.finish(),x.sortObjects===!0&&m.sort(lt,ft),Zt=ot.enabled===!1||ot.isPresenting===!1||ot.hasDepthSensing()===!1,Zt&&At.addToRenderList(m,w),this.info.render.frame++,Ft===!0&&ct.beginShadows();let G=p.state.shadowsArray;wt.render(G,w,F),Ft===!0&&ct.endShadows(),this.info.autoReset===!0&&this.info.reset();let W=m.opaque,B=m.transmissive;if(p.setupLights(),F.isArrayCamera){let at=F.cameras;if(B.length>0)for(let _t=0,Tt=at.length;_t<Tt;_t++){let Mt=at[_t];Sl(W,B,w,Mt)}Zt&&At.render(w);for(let _t=0,Tt=at.length;_t<Tt;_t++){let Mt=at[_t];Ml(m,w,Mt,Mt.viewport)}}else B.length>0&&Sl(W,B,w,F),Zt&&At.render(w),Ml(m,w,F);I!==null&&A===0&&(ut.updateMultisampleRenderTarget(I),ut.updateRenderTargetMipmap(I)),w.isScene===!0&&w.onAfterRender(x,w,F),gt.resetDefaultState(),b=-1,S=null,_.pop(),_.length>0?(p=_[_.length-1],Ft===!0&&ct.setGlobalState(x.clippingPlanes,p.state.camera)):p=null,g.pop(),g.length>0?m=g[g.length-1]:m=null};function Ga(w,F,G,W){if(w.visible===!1)return;if(w.layers.test(F.layers)){if(w.isGroup)G=w.renderOrder;else if(w.isLOD)w.autoUpdate===!0&&w.update(F);else if(w.isLight)p.pushLight(w),w.castShadow&&p.pushShadow(w);else if(w.isSprite){if(!w.frustumCulled||Dt.intersectsSprite(w)){W&&Pt.setFromMatrixPosition(w.matrixWorld).applyMatrix4(j);let _t=z.update(w),Tt=w.material;Tt.visible&&m.push(w,_t,Tt,G,Pt.z,null)}}else if((w.isMesh||w.isLine||w.isPoints)&&(!w.frustumCulled||Dt.intersectsObject(w))){let _t=z.update(w),Tt=w.material;if(W&&(w.boundingSphere!==void 0?(w.boundingSphere===null&&w.computeBoundingSphere(),Pt.copy(w.boundingSphere.center)):(_t.boundingSphere===null&&_t.computeBoundingSphere(),Pt.copy(_t.boundingSphere.center)),Pt.applyMatrix4(w.matrixWorld).applyMatrix4(j)),Array.isArray(Tt)){let Mt=_t.groups;for(let Ot=0,zt=Mt.length;Ot<zt;Ot++){let Lt=Mt[Ot],Jt=Tt[Lt.materialIndex];Jt&&Jt.visible&&m.push(w,_t,Jt,G,Pt.z,Lt)}}else Tt.visible&&m.push(w,_t,Tt,G,Pt.z,null)}}let at=w.children;for(let _t=0,Tt=at.length;_t<Tt;_t++)Ga(at[_t],F,G,W)}function Ml(w,F,G,W){let B=w.opaque,at=w.transmissive,_t=w.transparent;p.setupLightsView(G),Ft===!0&&ct.setGlobalState(x.clippingPlanes,G),W&&Z.viewport(R.copy(W)),B.length>0&&qs(B,F,G),at.length>0&&qs(at,F,G),_t.length>0&&qs(_t,F,G),Z.buffers.depth.setTest(!0),Z.buffers.depth.setMask(!0),Z.buffers.color.setMask(!0),Z.setPolygonOffset(!1)}function Sl(w,F,G,W){if((G.isScene===!0?G.overrideMaterial:null)!==null)return;p.state.transmissionRenderTarget[W.id]===void 0&&(p.state.transmissionRenderTarget[W.id]=new on(1,1,{generateMipmaps:!0,type:K.has("EXT_color_buffer_half_float")||K.has("EXT_color_buffer_float")?Xi:nn,minFilter:Jn,samples:4,stencilBuffer:r,resolveDepthBuffer:!1,resolveStencilBuffer:!1,colorSpace:$t.workingColorSpace}));let at=p.state.transmissionRenderTarget[W.id],_t=W.viewport||R;at.setSize(_t.z*x.transmissionResolutionScale,_t.w*x.transmissionResolutionScale);let Tt=x.getRenderTarget(),Mt=x.getActiveCubeFace(),Ot=x.getActiveMipmapLevel();x.setRenderTarget(at),x.getClearColor(O),V=x.getClearAlpha(),V<1&&x.setClearColor(16777215,.5),x.clear(),Zt&&At.render(G);let zt=x.toneMapping;x.toneMapping=In;let Lt=W.viewport;if(W.viewport!==void 0&&(W.viewport=void 0),p.setupLightsView(W),Ft===!0&&ct.setGlobalState(x.clippingPlanes,W),qs(w,G,W),ut.updateMultisampleRenderTarget(at),ut.updateRenderTargetMipmap(at),K.has("WEBGL_multisampled_render_to_texture")===!1){let Jt=!1;for(let ee=0,fe=F.length;ee<fe;ee++){let re=F[ee],ne=re.object,Nt=re.geometry,le=re.material,Kt=re.group;if(le.side===cn&&ne.layers.test(W.layers)){let Ne=le.side;le.side=Ce,le.needsUpdate=!0,bl(ne,G,W,Nt,le,Kt),le.side=Ne,le.needsUpdate=!0,Jt=!0}}Jt===!0&&(ut.updateMultisampleRenderTarget(at),ut.updateRenderTargetMipmap(at))}x.setRenderTarget(Tt,Mt,Ot),x.setClearColor(O,V),Lt!==void 0&&(W.viewport=Lt),x.toneMapping=zt}function qs(w,F,G){let W=F.isScene===!0?F.overrideMaterial:null;for(let B=0,at=w.length;B<at;B++){let _t=w[B],Tt=_t.object,Mt=_t.geometry,Ot=_t.group,zt=_t.material;zt.allowOverride===!0&&W!==null&&(zt=W),Tt.layers.test(G.layers)&&bl(Tt,F,G,Mt,zt,Ot)}}function bl(w,F,G,W,B,at){w.onBeforeRender(x,F,G,W,B,at),w.modelViewMatrix.multiplyMatrices(G.matrixWorldInverse,w.matrixWorld),w.normalMatrix.getNormalMatrix(w.modelViewMatrix),B.onBeforeRender(x,F,G,W,w,at),B.transparent===!0&&B.side===cn&&B.forceSinglePass===!1?(B.side=Ce,B.needsUpdate=!0,x.renderBufferDirect(G,F,W,B,w,at),B.side=vn,B.needsUpdate=!0,x.renderBufferDirect(G,F,W,B,w,at),B.side=cn):x.renderBufferDirect(G,F,W,B,w,at),w.onAfterRender(x,F,G,W,B,at)}function Ys(w,F,G){F.isScene!==!0&&(F=Et);let W=it.get(w),B=p.state.lights,at=p.state.shadowsArray,_t=B.state.version,Tt=X.getParameters(w,B.state,at,F,G),Mt=X.getProgramCacheKey(Tt),Ot=W.programs;W.environment=w.isMeshStandardMaterial?F.environment:null,W.fog=F.fog,W.envMap=(w.isMeshStandardMaterial?kt:Vt).get(w.envMap||W.environment),W.envMapRotation=W.environment!==null&&w.envMap===null?F.environmentRotation:w.envMapRotation,Ot===void 0&&(w.addEventListener("dispose",Q),Ot=new Map,W.programs=Ot);let zt=Ot.get(Mt);if(zt!==void 0){if(W.currentProgram===zt&&W.lightsStateVersion===_t)return El(w,Tt),zt}else Tt.uniforms=X.getUniforms(w),w.onBeforeCompile(Tt,x),zt=X.acquireProgram(Tt,Mt),Ot.set(Mt,zt),W.uniforms=Tt.uniforms;let Lt=W.uniforms;return(!w.isShaderMaterial&&!w.isRawShaderMaterial||w.clipping===!0)&&(Lt.clippingPlanes=ct.uniform),El(w,Tt),W.needsLights=Ph(w),W.lightsStateVersion=_t,W.needsLights&&(Lt.ambientLightColor.value=B.state.ambient,Lt.lightProbe.value=B.state.probe,Lt.directionalLights.value=B.state.directional,Lt.directionalLightShadows.value=B.state.directionalShadow,Lt.spotLights.value=B.state.spot,Lt.spotLightShadows.value=B.state.spotShadow,Lt.rectAreaLights.value=B.state.rectArea,Lt.ltc_1.value=B.state.rectAreaLTC1,Lt.ltc_2.value=B.state.rectAreaLTC2,Lt.pointLights.value=B.state.point,Lt.pointLightShadows.value=B.state.pointShadow,Lt.hemisphereLights.value=B.state.hemi,Lt.directionalShadowMap.value=B.state.directionalShadowMap,Lt.directionalShadowMatrix.value=B.state.directionalShadowMatrix,Lt.spotShadowMap.value=B.state.spotShadowMap,Lt.spotLightMatrix.value=B.state.spotLightMatrix,Lt.spotLightMap.value=B.state.spotLightMap,Lt.pointShadowMap.value=B.state.pointShadowMap,Lt.pointShadowMatrix.value=B.state.pointShadowMatrix),W.currentProgram=zt,W.uniformsList=null,zt}function Tl(w){if(w.uniformsList===null){let F=w.currentProgram.getUniforms();w.uniformsList=Ki.seqWithValue(F.seq,w.uniforms)}return w.uniformsList}function El(w,F){let G=it.get(w);G.outputColorSpace=F.outputColorSpace,G.batching=F.batching,G.batchingColor=F.batchingColor,G.instancing=F.instancing,G.instancingColor=F.instancingColor,G.instancingMorph=F.instancingMorph,G.skinning=F.skinning,G.morphTargets=F.morphTargets,G.morphNormals=F.morphNormals,G.morphColors=F.morphColors,G.morphTargetsCount=F.morphTargetsCount,G.numClippingPlanes=F.numClippingPlanes,G.numIntersection=F.numClipIntersection,G.vertexAlphas=F.vertexAlphas,G.vertexTangents=F.vertexTangents,G.toneMapping=F.toneMapping}function Rh(w,F,G,W,B){F.isScene!==!0&&(F=Et),ut.resetTextureUnits();let at=F.fog,_t=W.isMeshStandardMaterial?F.environment:null,Tt=I===null?x.outputColorSpace:I.isXRRenderTarget===!0?I.texture.colorSpace:oi,Mt=(W.isMeshStandardMaterial?kt:Vt).get(W.envMap||_t),Ot=W.vertexColors===!0&&!!G.attributes.color&&G.attributes.color.itemSize===4,zt=!!G.attributes.tangent&&(!!W.normalMap||W.anisotropy>0),Lt=!!G.morphAttributes.position,Jt=!!G.morphAttributes.normal,ee=!!G.morphAttributes.color,fe=In;W.toneMapped&&(I===null||I.isXRRenderTarget===!0)&&(fe=x.toneMapping);let re=G.morphAttributes.position||G.morphAttributes.normal||G.morphAttributes.color,ne=re!==void 0?re.length:0,Nt=it.get(W),le=p.state.lights;if(Ft===!0&&(Y===!0||w!==S)){let we=w===S&&W.id===b;ct.setState(W,w,we)}let Kt=!1;W.version===Nt.__version?(Nt.needsLights&&Nt.lightsStateVersion!==le.state.version||Nt.outputColorSpace!==Tt||B.isBatchedMesh&&Nt.batching===!1||!B.isBatchedMesh&&Nt.batching===!0||B.isBatchedMesh&&Nt.batchingColor===!0&&B.colorTexture===null||B.isBatchedMesh&&Nt.batchingColor===!1&&B.colorTexture!==null||B.isInstancedMesh&&Nt.instancing===!1||!B.isInstancedMesh&&Nt.instancing===!0||B.isSkinnedMesh&&Nt.skinning===!1||!B.isSkinnedMesh&&Nt.skinning===!0||B.isInstancedMesh&&Nt.instancingColor===!0&&B.instanceColor===null||B.isInstancedMesh&&Nt.instancingColor===!1&&B.instanceColor!==null||B.isInstancedMesh&&Nt.instancingMorph===!0&&B.morphTexture===null||B.isInstancedMesh&&Nt.instancingMorph===!1&&B.morphTexture!==null||Nt.envMap!==Mt||W.fog===!0&&Nt.fog!==at||Nt.numClippingPlanes!==void 0&&(Nt.numClippingPlanes!==ct.numPlanes||Nt.numIntersection!==ct.numIntersection)||Nt.vertexAlphas!==Ot||Nt.vertexTangents!==zt||Nt.morphTargets!==Lt||Nt.morphNormals!==Jt||Nt.morphColors!==ee||Nt.toneMapping!==fe||Nt.morphTargetsCount!==ne)&&(Kt=!0):(Kt=!0,Nt.__version=W.version);let Ne=Nt.currentProgram;Kt===!0&&(Ne=Ys(W,F,B));let Mi=!1,Fe=!1,es=!1,ce=Ne.getUniforms(),He=Nt.uniforms;if(Z.useProgram(Ne.program)&&(Mi=!0,Fe=!0,es=!0),W.id!==b&&(b=W.id,Fe=!0),Mi||S!==w){Z.buffers.depth.getReversed()&&w.reversedDepth!==!0&&(w._reversedDepth=!0,w.updateProjectionMatrix()),ce.setValue(P,"projectionMatrix",w.projectionMatrix),ce.setValue(P,"viewMatrix",w.matrixWorldInverse);let Re=ce.map.cameraPosition;Re!==void 0&&Re.setValue(P,yt.setFromMatrixPosition(w.matrixWorld)),J.logarithmicDepthBuffer&&ce.setValue(P,"logDepthBufFC",2/(Math.log(w.far+1)/Math.LN2)),(W.isMeshPhongMaterial||W.isMeshToonMaterial||W.isMeshLambertMaterial||W.isMeshBasicMaterial||W.isMeshStandardMaterial||W.isShaderMaterial)&&ce.setValue(P,"isOrthographic",w.isOrthographicCamera===!0),S!==w&&(S=w,Fe=!0,es=!0)}if(B.isSkinnedMesh){ce.setOptional(P,B,"bindMatrix"),ce.setOptional(P,B,"bindMatrixInverse");let we=B.skeleton;we&&(we.boneTexture===null&&we.computeBoneTexture(),ce.setValue(P,"boneTexture",we.boneTexture,ut))}B.isBatchedMesh&&(ce.setOptional(P,B,"batchingTexture"),ce.setValue(P,"batchingTexture",B._matricesTexture,ut),ce.setOptional(P,B,"batchingIdTexture"),ce.setValue(P,"batchingIdTexture",B._indirectTexture,ut),ce.setOptional(P,B,"batchingColorTexture"),B._colorsTexture!==null&&ce.setValue(P,"batchingColorTexture",B._colorsTexture,ut));let Ge=G.morphAttributes;if((Ge.position!==void 0||Ge.normal!==void 0||Ge.color!==void 0)&&st.update(B,G,Ne),(Fe||Nt.receiveShadow!==B.receiveShadow)&&(Nt.receiveShadow=B.receiveShadow,ce.setValue(P,"receiveShadow",B.receiveShadow)),W.isMeshGouraudMaterial&&W.envMap!==null&&(He.envMap.value=Mt,He.flipEnvMap.value=Mt.isCubeTexture&&Mt.isRenderTargetTexture===!1?-1:1),W.isMeshStandardMaterial&&W.envMap===null&&F.environment!==null&&(He.envMapIntensity.value=F.environmentIntensity),Fe&&(ce.setValue(P,"toneMappingExposure",x.toneMappingExposure),Nt.needsLights&&Ih(He,es),at&&W.fog===!0&&et.refreshFogUniforms(He,at),et.refreshMaterialUniforms(He,W,H,$,p.state.transmissionRenderTarget[w.id]),Ki.upload(P,Tl(Nt),He,ut)),W.isShaderMaterial&&W.uniformsNeedUpdate===!0&&(Ki.upload(P,Tl(Nt),He,ut),W.uniformsNeedUpdate=!1),W.isSpriteMaterial&&ce.setValue(P,"center",B.center),ce.setValue(P,"modelViewMatrix",B.modelViewMatrix),ce.setValue(P,"normalMatrix",B.normalMatrix),ce.setValue(P,"modelMatrix",B.matrixWorld),W.isShaderMaterial||W.isRawShaderMaterial){let we=W.uniformsGroups;for(let Re=0,Wa=we.length;Re<Wa;Re++){let Qn=we[Re];Wt.update(Qn,Ne),Wt.bind(Qn,Ne)}}return Ne}function Ih(w,F){w.ambientLightColor.needsUpdate=F,w.lightProbe.needsUpdate=F,w.directionalLights.needsUpdate=F,w.directionalLightShadows.needsUpdate=F,w.pointLights.needsUpdate=F,w.pointLightShadows.needsUpdate=F,w.spotLights.needsUpdate=F,w.spotLightShadows.needsUpdate=F,w.rectAreaLights.needsUpdate=F,w.hemisphereLights.needsUpdate=F}function Ph(w){return w.isMeshLambertMaterial||w.isMeshToonMaterial||w.isMeshPhongMaterial||w.isMeshStandardMaterial||w.isShadowMaterial||w.isShaderMaterial&&w.lights===!0}this.getActiveCubeFace=function(){return T},this.getActiveMipmapLevel=function(){return A},this.getRenderTarget=function(){return I},this.setRenderTargetTextures=function(w,F,G){let W=it.get(w);W.__autoAllocateDepthBuffer=w.resolveDepthBuffer===!1,W.__autoAllocateDepthBuffer===!1&&(W.__useRenderToTexture=!1),it.get(w.texture).__webglTexture=F,it.get(w.depthTexture).__webglTexture=W.__autoAllocateDepthBuffer?void 0:G,W.__hasExternalTextures=!0},this.setRenderTargetFramebuffer=function(w,F){let G=it.get(w);G.__webglFramebuffer=F,G.__useDefaultFramebuffer=F===void 0};let Lh=P.createFramebuffer();this.setRenderTarget=function(w,F=0,G=0){I=w,T=F,A=G;let W=!0,B=null,at=!1,_t=!1;if(w){let Mt=it.get(w);if(Mt.__useDefaultFramebuffer!==void 0)Z.bindFramebuffer(P.FRAMEBUFFER,null),W=!1;else if(Mt.__webglFramebuffer===void 0)ut.setupRenderTarget(w);else if(Mt.__hasExternalTextures)ut.rebindTextures(w,it.get(w.texture).__webglTexture,it.get(w.depthTexture).__webglTexture);else if(w.depthBuffer){let Lt=w.depthTexture;if(Mt.__boundDepthTexture!==Lt){if(Lt!==null&&it.has(Lt)&&(w.width!==Lt.image.width||w.height!==Lt.image.height))throw new Error("WebGLRenderTarget: Attached DepthTexture is initialized to the incorrect size.");ut.setupDepthRenderbuffer(w)}}let Ot=w.texture;(Ot.isData3DTexture||Ot.isDataArrayTexture||Ot.isCompressedArrayTexture)&&(_t=!0);let zt=it.get(w).__webglFramebuffer;w.isWebGLCubeRenderTarget?(Array.isArray(zt[F])?B=zt[F][G]:B=zt[F],at=!0):w.samples>0&&ut.useMultisampledRTT(w)===!1?B=it.get(w).__webglMultisampledFramebuffer:Array.isArray(zt)?B=zt[G]:B=zt,R.copy(w.viewport),N.copy(w.scissor),D=w.scissorTest}else R.copy(vt).multiplyScalar(H).floor(),N.copy(tt).multiplyScalar(H).floor(),D=St;if(G!==0&&(B=Lh),Z.bindFramebuffer(P.FRAMEBUFFER,B)&&W&&Z.drawBuffers(w,B),Z.viewport(R),Z.scissor(N),Z.setScissorTest(D),at){let Mt=it.get(w.texture);P.framebufferTexture2D(P.FRAMEBUFFER,P.COLOR_ATTACHMENT0,P.TEXTURE_CUBE_MAP_POSITIVE_X+F,Mt.__webglTexture,G)}else if(_t){let Mt=F;for(let Ot=0;Ot<w.textures.length;Ot++){let zt=it.get(w.textures[Ot]);P.framebufferTextureLayer(P.FRAMEBUFFER,P.COLOR_ATTACHMENT0+Ot,zt.__webglTexture,G,Mt)}}else if(w!==null&&G!==0){let Mt=it.get(w.texture);P.framebufferTexture2D(P.FRAMEBUFFER,P.COLOR_ATTACHMENT0,P.TEXTURE_2D,Mt.__webglTexture,G)}b=-1},this.readRenderTargetPixels=function(w,F,G,W,B,at,_t,Tt=0){if(!(w&&w.isWebGLRenderTarget)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not THREE.WebGLRenderTarget.");return}let Mt=it.get(w).__webglFramebuffer;if(w.isWebGLCubeRenderTarget&&_t!==void 0&&(Mt=Mt[_t]),Mt){Z.bindFramebuffer(P.FRAMEBUFFER,Mt);try{let Ot=w.textures[Tt],zt=Ot.format,Lt=Ot.type;if(!J.textureFormatReadable(zt)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not in RGBA or implementation defined format.");return}if(!J.textureTypeReadable(Lt)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not in UnsignedByteType or implementation defined type.");return}F>=0&&F<=w.width-W&&G>=0&&G<=w.height-B&&(w.textures.length>1&&P.readBuffer(P.COLOR_ATTACHMENT0+Tt),P.readPixels(F,G,W,B,It.convert(zt),It.convert(Lt),at))}finally{let Ot=I!==null?it.get(I).__webglFramebuffer:null;Z.bindFramebuffer(P.FRAMEBUFFER,Ot)}}},this.readRenderTargetPixelsAsync=async function(w,F,G,W,B,at,_t,Tt=0){if(!(w&&w.isWebGLRenderTarget))throw new Error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not THREE.WebGLRenderTarget.");let Mt=it.get(w).__webglFramebuffer;if(w.isWebGLCubeRenderTarget&&_t!==void 0&&(Mt=Mt[_t]),Mt)if(F>=0&&F<=w.width-W&&G>=0&&G<=w.height-B){Z.bindFramebuffer(P.FRAMEBUFFER,Mt);let Ot=w.textures[Tt],zt=Ot.format,Lt=Ot.type;if(!J.textureFormatReadable(zt))throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: renderTarget is not in RGBA or implementation defined format.");if(!J.textureTypeReadable(Lt))throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: renderTarget is not in UnsignedByteType or implementation defined type.");let Jt=P.createBuffer();P.bindBuffer(P.PIXEL_PACK_BUFFER,Jt),P.bufferData(P.PIXEL_PACK_BUFFER,at.byteLength,P.STREAM_READ),w.textures.length>1&&P.readBuffer(P.COLOR_ATTACHMENT0+Tt),P.readPixels(F,G,W,B,It.convert(zt),It.convert(Lt),0);let ee=I!==null?it.get(I).__webglFramebuffer:null;Z.bindFramebuffer(P.FRAMEBUFFER,ee);let fe=P.fenceSync(P.SYNC_GPU_COMMANDS_COMPLETE,0);return P.flush(),await kc(P,fe,4),P.bindBuffer(P.PIXEL_PACK_BUFFER,Jt),P.getBufferSubData(P.PIXEL_PACK_BUFFER,0,at),P.deleteBuffer(Jt),P.deleteSync(fe),at}else throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: requested read bounds are out of range.")},this.copyFramebufferToTexture=function(w,F=null,G=0){let W=Math.pow(2,-G),B=Math.floor(w.image.width*W),at=Math.floor(w.image.height*W),_t=F!==null?F.x:0,Tt=F!==null?F.y:0;ut.setTexture2D(w,0),P.copyTexSubImage2D(P.TEXTURE_2D,G,0,0,_t,Tt,B,at),Z.unbindTexture()};let Dh=P.createFramebuffer(),Uh=P.createFramebuffer();this.copyTextureToTexture=function(w,F,G=null,W=null,B=0,at=null){at===null&&(B!==0?(Fi("WebGLRenderer: copyTextureToTexture function signature has changed to support src and dst mipmap levels."),at=B,B=0):at=0);let _t,Tt,Mt,Ot,zt,Lt,Jt,ee,fe,re=w.isCompressedTexture?w.mipmaps[at]:w.image;if(G!==null)_t=G.max.x-G.min.x,Tt=G.max.y-G.min.y,Mt=G.isBox3?G.max.z-G.min.z:1,Ot=G.min.x,zt=G.min.y,Lt=G.isBox3?G.min.z:0;else{let Ge=Math.pow(2,-B);_t=Math.floor(re.width*Ge),Tt=Math.floor(re.height*Ge),w.isDataArrayTexture?Mt=re.depth:w.isData3DTexture?Mt=Math.floor(re.depth*Ge):Mt=1,Ot=0,zt=0,Lt=0}W!==null?(Jt=W.x,ee=W.y,fe=W.z):(Jt=0,ee=0,fe=0);let ne=It.convert(F.format),Nt=It.convert(F.type),le;F.isData3DTexture?(ut.setTexture3D(F,0),le=P.TEXTURE_3D):F.isDataArrayTexture||F.isCompressedArrayTexture?(ut.setTexture2DArray(F,0),le=P.TEXTURE_2D_ARRAY):(ut.setTexture2D(F,0),le=P.TEXTURE_2D),P.pixelStorei(P.UNPACK_FLIP_Y_WEBGL,F.flipY),P.pixelStorei(P.UNPACK_PREMULTIPLY_ALPHA_WEBGL,F.premultiplyAlpha),P.pixelStorei(P.UNPACK_ALIGNMENT,F.unpackAlignment);let Kt=P.getParameter(P.UNPACK_ROW_LENGTH),Ne=P.getParameter(P.UNPACK_IMAGE_HEIGHT),Mi=P.getParameter(P.UNPACK_SKIP_PIXELS),Fe=P.getParameter(P.UNPACK_SKIP_ROWS),es=P.getParameter(P.UNPACK_SKIP_IMAGES);P.pixelStorei(P.UNPACK_ROW_LENGTH,re.width),P.pixelStorei(P.UNPACK_IMAGE_HEIGHT,re.height),P.pixelStorei(P.UNPACK_SKIP_PIXELS,Ot),P.pixelStorei(P.UNPACK_SKIP_ROWS,zt),P.pixelStorei(P.UNPACK_SKIP_IMAGES,Lt);let ce=w.isDataArrayTexture||w.isData3DTexture,He=F.isDataArrayTexture||F.isData3DTexture;if(w.isDepthTexture){let Ge=it.get(w),we=it.get(F),Re=it.get(Ge.__renderTarget),Wa=it.get(we.__renderTarget);Z.bindFramebuffer(P.READ_FRAMEBUFFER,Re.__webglFramebuffer),Z.bindFramebuffer(P.DRAW_FRAMEBUFFER,Wa.__webglFramebuffer);for(let Qn=0;Qn<Mt;Qn++)ce&&(P.framebufferTextureLayer(P.READ_FRAMEBUFFER,P.COLOR_ATTACHMENT0,it.get(w).__webglTexture,B,Lt+Qn),P.framebufferTextureLayer(P.DRAW_FRAMEBUFFER,P.COLOR_ATTACHMENT0,it.get(F).__webglTexture,at,fe+Qn)),P.blitFramebuffer(Ot,zt,_t,Tt,Jt,ee,_t,Tt,P.DEPTH_BUFFER_BIT,P.NEAREST);Z.bindFramebuffer(P.READ_FRAMEBUFFER,null),Z.bindFramebuffer(P.DRAW_FRAMEBUFFER,null)}else if(B!==0||w.isRenderTargetTexture||it.has(w)){let Ge=it.get(w),we=it.get(F);Z.bindFramebuffer(P.READ_FRAMEBUFFER,Dh),Z.bindFramebuffer(P.DRAW_FRAMEBUFFER,Uh);for(let Re=0;Re<Mt;Re++)ce?P.framebufferTextureLayer(P.READ_FRAMEBUFFER,P.COLOR_ATTACHMENT0,Ge.__webglTexture,B,Lt+Re):P.framebufferTexture2D(P.READ_FRAMEBUFFER,P.COLOR_ATTACHMENT0,P.TEXTURE_2D,Ge.__webglTexture,B),He?P.framebufferTextureLayer(P.DRAW_FRAMEBUFFER,P.COLOR_ATTACHMENT0,we.__webglTexture,at,fe+Re):P.framebufferTexture2D(P.DRAW_FRAMEBUFFER,P.COLOR_ATTACHMENT0,P.TEXTURE_2D,we.__webglTexture,at),B!==0?P.blitFramebuffer(Ot,zt,_t,Tt,Jt,ee,_t,Tt,P.COLOR_BUFFER_BIT,P.NEAREST):He?P.copyTexSubImage3D(le,at,Jt,ee,fe+Re,Ot,zt,_t,Tt):P.copyTexSubImage2D(le,at,Jt,ee,Ot,zt,_t,Tt);Z.bindFramebuffer(P.READ_FRAMEBUFFER,null),Z.bindFramebuffer(P.DRAW_FRAMEBUFFER,null)}else He?w.isDataTexture||w.isData3DTexture?P.texSubImage3D(le,at,Jt,ee,fe,_t,Tt,Mt,ne,Nt,re.data):F.isCompressedArrayTexture?P.compressedTexSubImage3D(le,at,Jt,ee,fe,_t,Tt,Mt,ne,re.data):P.texSubImage3D(le,at,Jt,ee,fe,_t,Tt,Mt,ne,Nt,re):w.isDataTexture?P.texSubImage2D(P.TEXTURE_2D,at,Jt,ee,_t,Tt,ne,Nt,re.data):w.isCompressedTexture?P.compressedTexSubImage2D(P.TEXTURE_2D,at,Jt,ee,re.width,re.height,ne,re.data):P.texSubImage2D(P.TEXTURE_2D,at,Jt,ee,_t,Tt,ne,Nt,re);P.pixelStorei(P.UNPACK_ROW_LENGTH,Kt),P.pixelStorei(P.UNPACK_IMAGE_HEIGHT,Ne),P.pixelStorei(P.UNPACK_SKIP_PIXELS,Mi),P.pixelStorei(P.UNPACK_SKIP_ROWS,Fe),P.pixelStorei(P.UNPACK_SKIP_IMAGES,es),at===0&&F.generateMipmaps&&P.generateMipmap(le),Z.unbindTexture()},this.initRenderTarget=function(w){it.get(w).__webglFramebuffer===void 0&&ut.setupRenderTarget(w)},this.initTexture=function(w){w.isCubeTexture?ut.setTextureCube(w,0):w.isData3DTexture?ut.setTexture3D(w,0):w.isDataArrayTexture||w.isCompressedArrayTexture?ut.setTexture2DArray(w,0):ut.setTexture2D(w,0),Z.unbindTexture()},this.resetState=function(){T=0,A=0,I=null,Z.reset(),gt.reset()},typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("observe",{detail:this}))}get coordinateSystem(){return Qe}get outputColorSpace(){return this._outputColorSpace}set outputColorSpace(t){this._outputColorSpace=t;let e=this.getContext();e.drawingBufferColorSpace=$t._getDrawingBufferColorSpace(t),e.unpackColorSpace=$t._getUnpackColorSpace()}};function vg(i,t){let{kind:e,topic:n}=i,s=(a,o,c)=>({display:a,action:o,result:c}),r=(a,o=0)=>({...i,states:a,start:o});if(e==="ribbon"){let a=Array.from(t.matchAll(/^([A-Z]+)_TEXT=(.+)$/gm),o=>s(o[2].trim(),"\u5207\u6362\u914D\u7F6E",o[1]+" \xB7 \u56FE\u6807\u7EF6\u5E26"));if(a.length>1)return r(a)}if(e==="step"){let a=t.match(/(?:configureWithValue:|configure\(value:)\s*(\d+),?\s+minimumValue:\s*@?(\d+),?\s+maximumValue:\s*@?(\d+)/);if(a){let[,o,c,l]=a.map(Number);if(c<=o&&o<=l&&l>c&&l-c<=100){let u=Array.from({length:l-c+1},(h,f)=>s(String(c+f),f===l-c?"\u56DE\u5230\u4E0B\u9650":"\u589E\u52A0\u4E00\u9879",(t.includes("print(stepper.value)")?"print(stepper.value) \u2192 ":"\u5F53\u524D\u503C ")+(c+f)+" \xB7 \u8303\u56F4 "+c+" \u2013 "+l));return r(u,o-c)}}}if(e==="progress"||e==="dial"){let a=t.match(/\.byProgress\(([\d.]+)\)/)?.[1],o=a?Math.round(Number(a)*100):Number(t.match(/updateProgressText\(@"[^"]*?(\d+)%/)?.[1]);if(o>=0&&o<=100){let c=[...new Set([0,25,50,75,100,o])].sort((l,u)=>l-u);return r(c.map(l=>s(l+"%",l===100?"\u91CD\u65B0\u5F00\u59CB":"\u63A8\u8FDB\u8FDB\u5EA6",n+" \xB7 "+l+"%")),c.indexOf(o))}}if(e==="linked"){let a=Array.from(t.matchAll(/MenuItem\(title:\s*"([^"]+)"/g),o=>o[1]);if(a.length>1&&a.length<=3){let o=Number(t.match(/selectMenu\(at:\s*(\d+)/)?.[1]||0);return r(a.map((c,l)=>s(c,"\u5207\u6362\u680F\u76EE",c+"\u5185\u5BB9 \xB7 \u7D22\u5F15 "+l)),Math.min(a.length-1,o))}}if(e==="timer"){let a=Number(t.match(/(?:byJobsCountdownDuration\(|\.down\(from:\s*|byStartTime\()(\d+)/)?.[1]);if(a>=2&&a<=86400){let c=n==="\u9A8C\u8BC1\u7801\u51B7\u5374"?"\u91CD\u53D1":"\u7ED3\u675F",l=[...new Set([a,Math.floor(a/2),Math.min(10,Math.ceil(a/4))])].sort((u,h)=>h-u);return r([s("\u5C31\u7EEA","\u5F00\u59CB\u5012\u8BA1\u65F6","\u5012\u8BA1\u65F6 "+a+" \u79D2"),...l.map((u,h)=>s(u+" s",l[h+1]?"\u5FEB\u8FDB "+(u-l[h+1])+" \u79D2":"\u5FEB\u8FDB\u5230\u671F","\u5269\u4F59 "+u+" \u79D2")),s(c,"\u590D\u4F4D",c==="\u91CD\u53D1"?"\u6309\u94AE\u91CD\u65B0\u53EF\u7528":"\u8BA1\u65F6\u5DF2\u7ED3\u675F")])}let o=t.match(/\bprint\("([^"\\]{1,30})"\)/)?.[1];if(o&&n==="\u5B9A\u65F6\u4EFB\u52A1"){let c=Number(t.match(/\.after\((?:JobsPeriod\(|\.second\s*\*\s*)(\d+)\)/)?.[1]);return r(c?[s(c+" s","\u5FEB\u8FDB\u5230\u671F","\u7B49\u5F85 "+c+" \u79D2"),s("\u5B8C\u6210","\u518D\u8BD5\u4E00\u6B21","print \u2192 "+o)]:i.states.map((l,u)=>u===1||u===2?{...l,result:"print \u2192 "+o}:l))}}if(e==="ticker"){let a=t.match(/(?:\.text\s*=\s*@?|\.byText\(@?)"([^"\\\n]{6,})"/)?.[1];if(a){let o=Array.from(a+" \xB7 "+a);return r([0,4,8].map((c,l)=>s(o.slice(c,c+7).join(""),l===2?"\u4ECE\u5934\u64AD\u653E":"\u7EE7\u7EED\u6EDA\u52A8",a)))}}if(n==="\u5B57\u6BCD\u7D22\u5F15"){let a=t.match(/\bnames\s*=\s*@?\[([^\]]+)\]/)?.[1];if(a){let o=Array.from(a.matchAll(/"([^"]+)"/g),c=>c[1]);if(o.length>1&&o.length<=3)return r(o.map(c=>s(c,"\u9009\u62E9\u4E0B\u4E00\u4F4D","\u5DF2\u9009\u8054\u7CFB\u4EBA \xB7 "+c)))}if(t.includes("jobsContactAvatarGlyph")){let o=Array.from(t.matchAll(/jobsContactAvatarGlyph\('([^']*)'\)\s*==\s*'([^']+)'/g),c=>s(c[2],"\u5207\u6362\u59D3\u540D",(c[1].trim()||"\u7A7A\u59D3\u540D")+" \u2192 "+c[2]));if(o.length>1)return r(o)}}if(n==="\u7C7B\u578B\u68C0\u67E5"&&t.includes("safeGet<int>")&&t.includes("'count': '8'"))return r([s('"8"',"\u68C0\u67E5\u7C7B\u578B","count \u7684\u503C\u662F\u5B57\u7B26\u4E32"),s("String","\u4F7F\u7528\u9ED8\u8BA4\u503C","\u671F\u671B int\uFF0C\u7C7B\u578B\u4E0D\u5339\u914D"),s("0","\u91CD\u65B0\u53D6\u503C","safeGet<int> \u2192 0")]);if(e==="ticker"){let a=Array.from(t.matchAll(/\.byTitle\(@?"([^"]+)"/g),o=>o[1]);if(a.length>=2)return r(a.slice(0,12).map((o,c)=>s(o,"\u4E0B\u4E00\u6761","\u7B2C "+(c+1)+" \u6761\u516C\u544A \xB7 "+o)))}if(n==="\u8BED\u8A00\u5207\u6362"&&t.includes('"\u9996\u9875"'))return r([s("\u9996\u9875","\u5207\u6362\u82F1\u8BED","\u7B80\u4F53\u4E2D\u6587 \xB7 \u793A\u4F8B\u8BD1\u6587"),s("Home","\u5207\u6362\u8D8A\u5357\u8BED","English \xB7 \u793A\u4F8B\u8BD1\u6587"),s("Trang ch\u1EE7","\u5207\u6362\u4E2D\u6587","Ti\u1EBFng Vi\u1EC7t \xB7 \u793A\u4F8B\u8BD1\u6587")],t.includes('switchTo("vi")')?2:0);if(e==="calendar"&&/firstWeekday\s*=\s*2/.test(t))return{...i,start:1};if(i.door){let a=/\.(?:register|signUp)\b/.test(t)?1:/\.(?:forgot|forget|reset)\w*/i.test(t)?2:0;return{...i,start:a+(i.states.length===6&&/sideRail|railConfig/.test(t)?3:0)}}return i}function Sh(i,t,e){let n=JSON.parse(i.dataset.demo),s=document.createElement("dialog");s.className="preview",s.setAttribute("aria-labelledby","preview-title"),s.innerHTML='<div class="preview-head"><div><small></small><strong id="preview-title"></strong></div><button type="button" aria-label="\u5173\u95ED\u4F53\u9A8C" autofocus>\xD7</button></div><div class="preview-content"></div><p class="preview-note">\u7F51\u9875\u6A21\u62DF \xB7 \u4E0D\u8FD0\u884C\u539F\u751F\u4EE3\u7801\u6216\u8BBF\u95EE\u8BBE\u5907</p>',document.body.append(s);let r=s.querySelector(".preview-content"),a=s.querySelector("strong"),o=s.querySelector("button"),c,l;o.onclick=()=>s.close(),s.addEventListener("close",()=>{s.open||(l?.(),l=null,c||r.replaceChildren())}),s.addEventListener("click",h=>{if(h.target!==s)return;let f=s.getBoundingClientRect();(h.clientX<f.left||h.clientX>f.right||h.clientY<f.top||h.clientY>f.bottom)&&s.close()});let u="";for(let h of document.querySelectorAll("main :is(h3,h4,h5,h6,.code)")){if(!h.classList.contains("code")){u=h.textContent.trim();continue}let f=h.querySelector("summary").textContent.trim();if(!h.matches("#install > .columns > div:last-child .code")&&!/^(?:swift|objc|objective-c|dart)$/i.test(f))continue;let y=h.querySelector("code").textContent,v=u||n.topic,m=document.createElement("button");m.type="button",m.className="try-example",m.textContent="\u4F53\u9A8C\u8C03\u7528",m.setAttribute("aria-haspopup","dialog"),m.setAttribute("aria-label","\u4F53\u9A8C\u8C03\u7528 \xB7 "+v);let p=document.createElement("div");p.className="example-tools",p.append(m,h.querySelector(".copy")),h.append(p),m.onclick=()=>{let g=e&&n.topic==="\u57CE\u5E02\u9009\u62E9"&&/\bBR(?:String|SystemDate|Date)Picker\s*\(/.test(y);if(s.querySelector("small").textContent=document.querySelector(".brand").textContent.trim(),a.textContent=v==="\u8C03\u7528\u793A\u4F8B"?n.topic:v,s.showModal(),s.scrollTop=0,g)l=e(r,y);else{c||(r.append(i),c=t(i)),c(vg(n,y));let _=i.querySelector("figcaption"),x=a.textContent===n.topic;n.door?_.firstChild.textContent=x?"\u8868\u5355\u6837\u5F0F ":n.topic+" ":_.style.display=x?"none":""}}}}var Gs=new U;function Ze(i,t,e,n,s,r){let a=2*Math.PI*s/4,o=Math.max(r-2*s,0),c=Math.PI/4;Gs.copy(t),Gs[n]=0,Gs.normalize();let l=.5*a/(a+o),u=1-Gs.angleTo(i)/c;return Math.sign(Gs[e])===1?u*l:o/(a+o)+l+l*(1-u)}var ts=class i extends Wn{constructor(t=1,e=1,n=1,s=2,r=.1){let a=s*2+1;if(r=Math.min(t/2,e/2,n/2,r),super(1,1,1,a,a,a),this.type="RoundedBoxGeometry",this.parameters={width:t,height:e,depth:n,segments:s,radius:r},a===1)return;let o=this.toNonIndexed();this.index=null,this.attributes.position=o.attributes.position,this.attributes.normal=o.attributes.normal,this.attributes.uv=o.attributes.uv;let c=new U,l=new U,u=new U(t,e,n).divideScalar(2).subScalar(r),h=this.attributes.position.array,f=this.attributes.normal.array,d=this.attributes.uv.array,y=h.length/6,v=new U,m=.5/a;for(let p=0,g=0;p<h.length;p+=3,g+=2)switch(c.fromArray(h,p),l.copy(c),l.x-=Math.sign(l.x)*m,l.y-=Math.sign(l.y)*m,l.z-=Math.sign(l.z)*m,l.normalize(),h[p+0]=u.x*Math.sign(c.x)+l.x*r,h[p+1]=u.y*Math.sign(c.y)+l.y*r,h[p+2]=u.z*Math.sign(c.z)+l.z*r,f[p+0]=l.x,f[p+1]=l.y,f[p+2]=l.z,Math.floor(p/y)){case 0:v.set(1,0,0),d[g+0]=Ze(v,l,"z","y",r,n),d[g+1]=1-Ze(v,l,"y","z",r,e);break;case 1:v.set(-1,0,0),d[g+0]=1-Ze(v,l,"z","y",r,n),d[g+1]=1-Ze(v,l,"y","z",r,e);break;case 2:v.set(0,1,0),d[g+0]=1-Ze(v,l,"x","z",r,t),d[g+1]=Ze(v,l,"z","x",r,n);break;case 3:v.set(0,-1,0),d[g+0]=1-Ze(v,l,"x","z",r,t),d[g+1]=1-Ze(v,l,"z","x",r,n);break;case 4:v.set(0,0,1),d[g+0]=1-Ze(v,l,"x","y",r,t),d[g+1]=1-Ze(v,l,"y","x",r,e);break;case 5:v.set(0,0,-1),d[g+0]=Ze(v,l,"x","y",r,t),d[g+1]=1-Ze(v,l,"y","x",r,e);break}}static fromJSON(t){return new i(t.width,t.height,t.depth,t.segments,t.radius)}};var De="#fff",Ln="#f1da76",xl="#151623",yl=["\u767B\u5F55","\u6CE8\u518C","\u5FD8\u8BB0\u5BC6\u7801"];function Th(i,t,e){let n=document.createElement("canvas");n.width=i*2,n.height=t*2;let s=n.getContext("2d");s.scale(2,2),s.textBaseline="middle",s.lineJoin=s.lineCap="round";function r(c,l,u,h,f,d,y){s.beginPath(),s.roundRect(c,l,u,h,f),d&&(s.fillStyle=d,s.fill()),y&&(s.strokeStyle=y,s.lineWidth=1.5,s.stroke())}function a(c,l,u,h,f=De,d=500,y="center",v=i-40){s.fillStyle=f,s.font=d+" "+h+'px -apple-system,BlinkMacSystemFont,"PingFang SC",sans-serif',s.textAlign=y,s.fillText(window.jobsTranslate?.(c)??c,l,u,v)}function o(c,l,u=!1,h=2){let f=new Path2D(c);u?(s.fillStyle=l,s.fill(f)):(s.strokeStyle=l,s.lineWidth=h,s.stroke(f))}return e({rect:r,label:a,path:o,ctx:s}),n}function Mg(i,t,e){return Th(344,650,({ctx:n,rect:s,label:r,path:a})=>{let o=n.createLinearGradient(0,0,70,650);(t?["#182d65","#4775ec","#74d9fa","#245ec6"]:["#111933","#26266a","#bd6a8f","#efbc85"]).forEach((l,u)=>o.addColorStop([0,.42,.74,1][u],l)),s(0,0,344,650,38,o),n.clip();for(let l=0;l<65;l++){let u=l*223.7%344,h=l*53.8%338;s(u,h,l%3+1,l%3+1,1.5,"#ffffff73")}a("M0 490L75 426L110 468L216 385L301 458L344 410V650H0Z","#283775",!0),a("M0 504L26 477L79 502L150 474L206 529L312 424L344 446V650H0Z","#1a265b",!0),a("M0 570Q86 497 185 549L344 492V650H0Z","#111c43",!0),a("M0 577Q127 521 344 556V650H0Z","#192b57",!0);for(let l=0;l<24;l++)s(l*87.3%332,562+l*23.1%83,l%7*4+4,1.7,.9,"#dce5ff36");e&&s(0,0,344,650,38,"#060b2f30"),r("9:41",48,24,16,De,700),s(123,10,98,28,18,"#070910"),s(196,17,12,12,6,"#202443"),s(199,19,5,5,3,"#394064");for(let l=0;l<4;l++)s(255+l*5,28-l*3,3.5,4+l*3,1,De);a("M279 22Q286 15 293 22M282 25Q286 21 290 25M286 28v.1",De,!1,2.5),s(299,19,21,11,3,null,De),s(301,21,16,7,1,De),s(322,22,2,5,1,De),s(120,631,104,5,3,De),i&&!t&&(s(139,58,66,66,17,"#0f142ac9","#d4c577"),a("M150 84L172 73L194 84L172 95Z",Ln,!0),a("M151 92L172 103L193 92 M151 100L172 111L193 100",Ln,!1,3)),t||(s(116,565,112,37,20,"#09112cb0","#f3f5ff91"),a("M132 584v-1a9 9 0 0 1 18 0v3q0 7-7 7 M132 581v6h3v-6z M150 581v6h-3v-6z",De),r("\u5728\u7EBF\u5BA2\u670D",188,584,16,De,500,"center",68))})}var bh={\u7528\u6237\u540D:"M-4-5a5 5 0 1 0 10 0a5 5 0 1 0-10 0 M-8 9Q-7-3 1 2Q9-3 10 9",\u5BC6\u7801:"M-8-2H8V10H-8ZM-5-2v-4a5 5 0 0 1 10 0v4M0 3v3",\u624B\u673A\u53F7:"M-6-10H6V10H-6ZM-1 7h2",\u9A8C\u8BC1\u7801:"M-10-8H10V6H0L-6 10V6H-10ZM-5-3H5M-5 1H2",\u56FE\u5F62\u9A8C\u8BC1\u7801:"M0-10L9-7V0Q9 6 0 11Q-9 6-9 0V-7ZM-4 0l3 3 5-6"};function Sg(i,t,e){if(!i)return["\u7528\u6237\u540D","\u5BC6\u7801"];if(t==="swiftui")return i===1?["\u7528\u6237\u540D","\u9A8C\u8BC1\u7801","\u5BC6\u7801","\u786E\u8BA4\u5BC6\u7801"]:["\u7528\u6237\u540D","\u9A8C\u8BC1\u7801","\u65B0\u5BC6\u7801"];if(i===2&&t==="objc")return["\u5BC6\u7801","\u786E\u8BA4\u5BC6\u7801"];let n=i===1?["\u7528\u6237\u540D","\u5BC6\u7801","\u786E\u8BA4\u5BC6\u7801"]:["\u7528\u6237\u540D","\u624B\u673A\u53F7","\u9A8C\u8BC1\u7801","\u65B0\u5BC6\u7801"];return e||(i===1&&n.push("\u624B\u673A\u53F7","\u9A8C\u8BC1\u7801"),n.push("\u56FE\u5F62\u9A8C\u8BC1\u7801")),n}function Eh(i,t,e,n,s){let r=t==="swiftui",a=Sg(i,t,e),o=a.length*51+(i?203:264),c=r&&!n,l=c?"#19284a":De,u=c?"#526481":"#d4daed",h=r?c?"#174bcc":"#86bcff":Ln,f=e&&i?56:18,d=e?248:286,y=f+d/2,v=[];return{image:Th(322,o,({ctx:p,rect:g,label:_,path:x})=>{if(g(0,0,322,o,21,c?"#f5f8ff":e?"#231c32":"#111525"),r)for(let[A,I]of yl.entries()){let b=16+A*90,S=A===2?110:84;i===A&&g(b,22,S,42,12,c?"#dbe6ff":"#253551"),_(I,b+S/2,43,19,A===i?h:u,650),v.push({x:b,y:12,w:S,h:60,target:A})}else if(_(yl[i],y,38,28,l,700),e){let A=i?0:284;g(A,0,38,o,13,i?Ln:"#54324c");let I=i?"\u8FD4\u56DE\u767B\u5F55":"\u53BB\u6CE8\u518C";document.documentElement.lang.startsWith("zh")?Array.from(I).forEach((b,S)=>_(b,A+19,o/2+27*(S-(I.length-1)/2),21,i?xl:Ln,650)):(p.save(),p.translate(A+19,o/2),p.rotate(-Math.PI/2),_(I,0,0,21,i?xl:Ln,650,"center",o-30),p.restore()),v.push({x:A,y:0,w:38,h:o,target:i?0:1})}for(let[A,I]of a.entries()){let b=98+A*51;g(f,b-21,d,42,r?12:21,c?De:"#ffffff0e",c?"#c8d4ed":"#a1a8bf"),p.save(),p.translate(f+23,b),x(bh[I]??bh.\u5BC6\u7801,u),p.restore();let S=I;i||(S=A?"\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022":"Jobs"),I==="\u624B\u673A\u53F7"&&(S="\u{1F1E8}\u{1F1F3} +86  \u624B\u673A\u53F7"),_(S,f+45,b+1,19,i?u:l,500,"left",d-(I.includes("\u9A8C\u8BC1\u7801")?155:85)),I.includes("\u5BC6\u7801")?(p.save(),p.translate(f+d-24,b),x("M-11 0Q0-14 11 0Q0 14-11 0ZM-3 0a3 3 0 1 1 6 0a3 3 0 1 1-6 0",u),p.restore()):I==="\u9A8C\u8BC1\u7801"?_("\u83B7\u53D6\u9A8C\u8BC1\u7801",f+d-58,b,17,h,600,"center",98):I==="\u56FE\u5F62\u9A8C\u8BC1\u7801"&&(g(f+d-95,b-15,85,30,5,"#eaf2ff"),_("J 6 A 2",f+d-53,b,17,"#294594",750))}let E=98+a.length*51;i?E+=6:(r?(_("\u8BB0\u4F4F\u5BC6\u7801",f,E,18,l,500,"left"),g(f+d-55,E-15,55,30,17,s?"#13885e":"#a3aab8"),g(f+d-(s?28:52),E-12,24,24,12,De)):(g(f+1,E-10,19,19,5,s?Ln:null,s?Ln:u),s&&x("M"+(f+5)+" "+E+"l4 5 7-10",xl),_("\u8BB0\u4F4F\u6211",f+76,E,18,l,500,"center",96),_("\u5FD8\u8BB0\u5BC6\u7801",f+d-60,E,18,h,600,"center",116),v.push({x:y,y:E-24,w:d/2,h:48,target:2})),v.push({x:f,y:E-24,w:r?d:d/2,h:48,target:"remember"}),E+=58),g(f,E-24,d,48,r?13:24,r?"#2455d6":e?"#dc2359":Ln);let T=i===2&&!r?t==="objc"?"\u786E\u8BA4":"\u91CD\u7F6E\u5BC6\u7801":yl[i];_(T,y,E,22,r||e?De:"#422300",700),v.push({x:f,y:E-24,w:d,h:48,target:"submit"}),_(r?"Jobs\u8363\u8A89\u51FA\u54C1":"\u8FD4\u56DE\u9996\u9875",y,E+53,17,r?u:l,600),r||v.push({x:f,y:E+28,w:d,h:48,target:0})}),hits:v,height:o}}function bg(i,t,e){let n=new li,s=new Ae,r=new An(-400,400,350,-350,1,2400);r.position.z=1400;let a=new Ns,o=new Cn(16776181,2.45);o.position.set(-3,4,5);let c=new Cn(13819903,1.8);c.position.set(4,-2,2),n.add(s,o,c,new di(16777215,12635102,1.5));let l=new Qi({canvas:t,alpha:!0,antialias:!0});l.setPixelRatio(Math.min(devicePixelRatio,2));let u=e==="swiftui";function h(E,T,A,I,b,S,R,N=.32){let D=new En,O=T/2-b,V=A/2-b;D.moveTo(-O,-A/2),D.lineTo(O,-A/2),D.absarc(O,-V,b,-Math.PI/2,0),D.lineTo(T/2,V),D.absarc(O,V,b,0,Math.PI/2),D.lineTo(-O,A/2),D.absarc(-O,V,b,Math.PI/2,Math.PI),D.lineTo(-T/2,-V),D.absarc(-O,-V,b,Math.PI,Math.PI*1.5);let k=new Xn(D,{depth:I,bevelThickness:2,bevelSize:2,bevelSegments:3}),$=new ge(k,new qn({color:S,metalness:N,roughness:.33}));$.position.z=R-I,E.add($)}function f(E,T,A){let I=new ci(T);I.colorSpace=ve,I.anisotropy=Math.min(4,l.capabilities.getMaxAnisotropy());let b=new bn({map:I,alphaTest:.5}),S=new ge(new wn(T.width/2,T.height/2),b);return S.position.z=A,E.add(S),S}h(s,370,676,33,51,"#838eac",8,.59),h(s,361,667,7,46,"#080c19",15);for(let[E,T,A]of[[-187,126,49],[-187,63,49],[-187,203,29],[187,64,86]]){let I=new ge(new ts(8,A,15,3,3),new qn({color:"#a2aac0",metalness:.53,roughness:.26}));I.position.set(E,T,-6),s.add(I)}let d=[],y,v=280,m=.56;function p(E,T){let A=getComputedStyle(document.documentElement).colorScheme==="dark",I=E>=3,b=E%3;for(let S of[...d,y])S&&(S.removeFromParent(),S.traverse(R=>{R.geometry?.dispose(),R.material?.map?.dispose(),R.material?.dispose()}));d.length=0,y=f(s,Mg(!b,u,A),18);for(let S of[0,1,2]){let R=new Ae,{image:N,hits:D,height:O}=Eh(S,e,I,A,T);h(R,321,O-1,9,21,u&&!A?"#c3d6f5":"#333654",-3,.16);let V=f(R,N,0);R.userData={face:V,hits:D,height:O},d.push(R),s.add(R)}}function g(){let{clientWidth:E,clientHeight:T}=t,A=Math.max(624,716*E/Math.max(1,T));m=Math.min(.59,(A/2-218)/332),v=Math.min(300,A/2-m*175-8);let I=A*T/Math.max(1,E)/2;Object.assign(r,{left:-A/2,right:A/2,top:I,bottom:-I}),r.updateProjectionMatrix(),l.setSize(E,T,!1)}function _(E,T){let A=t.getBoundingClientRect();a.setFromCamera({x:2*(E.clientX-A.left)/A.width-1,y:1-2*(E.clientY-A.top)/A.height},r);let[I]=a.intersectObjects(d.map(O=>O.userData.face),!1);if(!I)return;let b=d.indexOf(I.object.parent);if(T!==b)return b;let{hits:S,height:R}=d[T].userData,N=322*I.uv.x,D=R*(1-I.uv.y);return S.find(({x:O,y:V,w:k,h:$})=>N>=O&&N<=O+k&&D>=V&&D<=V+$)?.target}function x(E,T,A){let I=E%3,b=E>=3;s.rotation.set(-.015,-.085+A*.2,0);for(let[S,R]of d.entries()){let N=(S-I+4)%3-1,D=u||b?N:N+T,O=Math.min(1,Math.abs(D)),V=Math.sign(D),k=Math.abs(D)>1;R.visible=!k||Math.abs(D)<1.5;let $=1-O*(1-m),H=k?$*Math.max(0,3-2*Math.abs(D)):$;R.scale.setScalar(H),R.rotation.y=-V*.37*O,R.rotation.z=-V*.045*O;let lt=Math.sin(O*Math.PI)*104,ft=R.userData.height>450?26:-8;R.position.set(V*v*O,ft*(1-O)+O*V*18,35-O*93+lt),N||(b&&(R.position.x+=T*57),u&&(R.position.y+=Math.abs(T)*22))}l.render(n,r)}return{refresh:p,resize:g,pick:_,draw:x}}function wh(i,t){let e=i.querySelector("canvas"),n=i.querySelector(".fallback"),s=i.querySelector(".act"),r=i.querySelector("output"),a=i.querySelector(".readout small"),o=matchMedia("(prefers-reduced-motion: reduce)"),c=t.door==="swiftui",l=t.states.length,u=e.getContext("webgl2",{alpha:!0,antialias:!0})?bg(i,e,t.door):null,h=0,f,d=!1,y=0,v=!0,m=0,p=0,g=!!u,_;i.dataset.door=t.door;function x(){y=0,!(!v||!g)&&(o.matches&&(m=p=0),u.draw(h,m,p),f===void 0&&(Math.abs(m)>.001||Math.abs(p)>.001)&&(m*=.8,p*=.72,E()))}function E(){!y&&v&&g&&(y=requestAnimationFrame(x))}function T(){g&&(u.refresh(h,d),E())}function A(D,O=!0){let V=h;h=(D+l)%l;let k=t.states[h];if(i.dataset.state=h,g)n.removeAttribute("style"),n.textContent=k.display;else{let $=getComputedStyle(document.documentElement).colorScheme==="dark",{image:H}=Eh(h%3,t.door,h>=3,$,d);n.textContent="",n.style.cssText="padding:0;background:none;box-shadow:none;display:flex;justify-content:center;height:94%;width:94%;position:absolute",H.style.cssText="position:static;visibility:visible;width:100%;height:100%;object-fit:contain;touch-action:auto;cursor:default",H.setAttribute("aria-label",k.display),n.append(H)}r.textContent=k.result,s.textContent=k.action,e.setAttribute("aria-label",k.display+"\uFF0C\u5DE6\u53F3\u6ED1\u52A8\u6216\u65B9\u5411\u952E\u5207\u6362\uFF0C\u56DE\u8F66\u4E0B\u4E00\u6B65\uFF0CHome \u590D\u4F4D"),_&&(_.textContent=h<3?"\u5207\u6362\u5230\u4FA7\u8F68":"\u5207\u6362\u5230\u6A2A\u6ED1"),m=O&&!o.matches?(h-V+7)%3-1:0,T()}let I=()=>A(h+1);c||(_=document.createElement("button"),_.type="button",_.onclick=()=>A(h+3),i.querySelector(".caption").insertBefore(_,i.querySelector(".caption span"))),i.querySelector(".prev").onclick=()=>A(h-1),i.querySelector(".next").onclick=I,s.onclick=I,e.onkeydown=D=>{if(D.key==="Home")d=!1,A(0,!1);else if(["ArrowRight","ArrowDown","Enter"," "].includes(D.key))I();else if(["ArrowLeft","ArrowUp"].includes(D.key))A(h-1);else return;D.preventDefault()};function b(D){g=D,i.classList.toggle("active",g),a.textContent=g?"\u70B9\u6309\u5361\u7247\u6216\u5DE6\u53F3\u6ED1\u52A8":"\u4F7F\u7528\u6309\u94AE\u5207\u6362\u793A\u4F8B",g&&u.resize(),A(h,!1)}b(g);let S=()=>g?T():A(h,!1);addEventListener("jobs-site-language",S),new MutationObserver(S).observe(document.documentElement,{attributes:!0,attributeFilter:["data-mode"]}),matchMedia("(prefers-color-scheme: dark)").addEventListener("change",S);let R=({start:D=0})=>{d=!1,A(D,!1)};if(!u)return R;function N(D){let O=u.pick(D,h%3);O==="remember"?(d=!d,r.textContent=d?"\u5DF2\u52FE\u9009\uFF0C\u6F14\u793A\u4E0D\u4FDD\u5B58\u51ED\u636E":"\u5DF2\u53D6\u6D88\u8BB0\u4F4F",T()):O==="submit"?r.textContent=h%3?"\u8BF7\u5B8C\u6574\u586B\u5199\u8868\u5355":"\u6A21\u62DF\u56DE\u8C03 \xB7 \u672A\u53D1\u9001\u8BF7\u6C42":Number.isInteger(O)?A((h>=3?3:0)+O):I()}return e.onpointerdown=D=>{!D.isPrimary||D.button!==0||(f=D.clientX,e.setPointerCapture(D.pointerId))},e.onpointermove=D=>{!D.isPrimary||f===void 0||o.matches||(p=Math.max(-1,Math.min(1,(D.clientX-f)/130)),E())},e.onpointerup=D=>{if(!D.isPrimary||f===void 0)return;let O=D.clientX-f;f=void 0,Math.abs(O)<8?N(D):A(h-Math.sign(O)),E()},e.onlostpointercapture=()=>{f=void 0,E()},e.addEventListener("webglcontextlost",D=>{D.preventDefault(),b(!1)}),e.addEventListener("webglcontextrestored",()=>b(!0)),new ResizeObserver(()=>{u.resize(),E()}).observe(e),new IntersectionObserver(([D])=>{v=D.isIntersecting,E()}).observe(e),R}var Ut="#182951",oe="#d8e8ff",Ue="#f7fbff",Ee="#33d7bc",sn="#ffc252",Ws="#ef5549",vi=["#2857dc","#00877b","#7051be","#bf451f"],te=Math.PI;function Ha(i){i.traverse(t=>{t.geometry?.dispose(),t.material?.map?.dispose(),t.material?.dispose()}),i.clear()}function Xs(i,{kind:t,states:e,topic:n},s,r){let a=e[s].display,o=t==="progress"?parseFloat(a)/100:s/(e.length-1);function c(g,_,x,E,T,A=i){let I=new qn({color:_,metalness:.09,roughness:.39}),b=new ge(g,I);return b.position.set(x,E,T),A.add(b),b}function l(g,_,x,E,T,A,I,b=.12,S){return c(new ts(E,T,A,3,b),I,g,_,x,S)}function u(g,_,x,E,T,A=.2){let I=c(new Tn(E,E,A,72),T,g,_,x);return I.rotation.x=te/2,I}function h(g,_,x,E,T,A,I=.12){let b=l((g+x)/2,(_+E)/2,T,Math.hypot(x-g,E-_)+I,I,I,A);b.rotation.z=Math.atan2(E-_,x-g)}function f(g,_,x,E,T,A=0,I=2*te,b=.08){let S=c(new Ls(E,b,12,96,I),T,g,_,x);return S.rotation.z=A,S}function d(g,_,x,E,T=.58,A="#ffffff",I=5,b=i){let S=document.createElement("canvas"),R=S.getContext("2d"),N='600 112px -apple-system, "PingFang SC", system-ui, sans-serif',D=window.jobsTranslate?.(g)??g;R.font=N,S.width=Math.ceil(R.measureText(D).width)+24,S.height=160,R.font=N,R.textBaseline="middle",R.fillStyle=A,R.fillText(D,12,82);let O=new ci(S);O.colorSpace=ve,O.anisotropy=4;let V=Math.min(I/S.width,T/112),k=new ge(new wn(S.width*V,160*V),new bn({map:O,transparent:!0,depthWrite:!1}));return b.add(k),k.position.set(_,x,E),k}function y(g=a,_=-1.64,x=r,E=4.5){l(0,_,.72,E,.9,.29,x,.14),d(g,0,_,.88,.48,"white",E-.26)}function v(g=6.5,_=4.55,x=Ue){l(0,0,-.1,g,_,.5,x,.23)}function m(g,_,x,E=3){for(let T=0;T<E;T++)l(g-T%2*x*.1,_-T*.48,.27,x*(1-T%2*.2),.16,.13,T?oe:Ut)}function p(g,_,x,E,T,A=0){let I=new En;I.moveTo(E,0),I.lineTo(-E*.56,E*.86),I.lineTo(-E*.56,-E*.86),I.closePath(),c(new Xn(I,{depth:.09,bevelEnabled:!1}),T,g,_,x).rotation.z=A}if(t==="wheel"){let g=te/6,_=new Ae;i.add(_);let x=c(new Tn(2.32,2.32,5.92,96),Ut,0,0,0,_);x.rotation.z=te/2;let E=[];for(let T=0;T<12;T++){let A=new Ae;_.add(A),A.rotation.x=T*g;let I=l(0,0,2.34,5.8,1.24,.24,oe,.115,A),b=d(e[T%e.length].display,0,0,2.48,.66,"white",4.35,A);for(let S of[-1,1])l(S*2.54,0,2.47,.26,.058,.04,Ee,.02,A);E.push({plate:I,title:b})}for(let T of[-1,1]){let A=c(new Tn(2.45,2.45,.25,96),r,T*3.05,0,0,_);A.rotation.z=te/2;let I=c(new Tn(2.14,2.14,.15,96),Ut,T*3.23,0,0,_);I.rotation.z=te/2;for(let b=0;b<48;b++){let S=b*te/24;l(T*3.05,Math.sin(S)*2.45,Math.cos(S)*2.45,.19,.048,.036,oe,.018,_).rotation.x=-S}p(T*3.62,0,1.85,.25,r,T<0?0:te)}return T=>{_.rotation.x=-T*g,E.forEach(({plate:A,title:I},b)=>{let R=Math.abs(Math.cos((b-T)*g/2))>Math.cos(g/4),N=Math.max(0,Math.cos((b-T)*g));A.material.color.set(R?r:oe).lerp(new qt(Ue),R?0:N),I.material.opacity=Math.max(0,Math.min(1,(N-.52)*3)),I.material.color.set(R?"#ffffff":Ut).lerp(new qt(oe),R?0:1-N**1.6)})}}switch(t){case"audio":case"network":case"signal":{let g=t==="audio";v(7.3,4.1,Ut);let _=g?29:9;for(let x=0;x<_;x++){let E=g?.16+Math.abs(1.72*Math.sin(x*.61)*Math.cos(x*1.52+.29)):t==="network"?.42+1.7*Math.abs(Math.sin((s+2)*x*.67+.24)):.28+x*.24,T=x/(_-1)<=o;l((x-(_-1)/2)*6/_,g?.62:E/2-.43,.38,g?.123:.46,E,.33,T?Ee:"#6988ce")}d(a,0,-1.22,.27,.73);break}case"database":for(let g=0;g<3;g++){let _=g*1.21-1.32;c(new Tn(2.15,2.15,1.06,100),[Ut,r,oe][g],0,_,0),u(-.68,_,2.12,.09,s===g?sn:Ee),u(-.36,_,2.2,.09,Ee)}l(1.76,-.61,2.32,3.52,1.04,.23,Ue),d(a,1.76,-.61,2.46,.47,Ut,3.21);break;case"tags":{v();let g=n==="\u70ED\u8BCD\u5E03\u5C40"?["\u76F8\u673A","\u6444\u5F71","\u65C5\u884C","\u5496\u5561","\u97F3\u4E50\u8282","\u81EA\u7136","\u6ED1\u96EA"]:["\u6536\u6B3E","\u652F\u51FA","\u9000\u6B3E","\u63D0\u73B0","\u6D88\u8D39","\u8F6C\u8D26","\u5176\u4ED6"];d(a,0,1.45,.34,.55,Ut),g.slice(0,s?7:3).forEach((_,x)=>{let E=(x%3-1)*1.88,T=.52-Math.floor(x/3)*.91;l(E,T,.31,1.7,.72,.26,x===s?r:oe),d(_,E,T,.46,.38,x===s?"white":Ut)});break}case"floating":v(),m(-.62,1.55,3.49,5),u(s===2?2.48:0,s===2?-.94:0,.62,.62,s?r:Ut),d("?",s===2?2.48:0,s===2?-.94:0,.76,.7);break;case"gesture":{v(4.6,4.6,Ut);let g=[[-1.26,1.26],[0,0],[1.26,1.26]];for(let _=0;_<s;_++)h(...g[_],...g[_+1],.44,Ee);for(let _ of[-1.26,0,1.26])for(let x of[-1.26,0,1.26])u(_,x,.44,.24,g.slice(0,s+1).some(([E,T])=>E===_&&T===x)?Ee:Ue);break}case"scan":case"capture":case"document":case"folder":{if(t==="folder"&&(l(-1.57,1.64,-.46,2.5,1,.4,r),l(0,0,-.44,6,3.82,.48,r)),v(4.3,4.98),t==="document"&&l(-2,0,.2,.22,4.65,.12,r),m(.04,1.75,3.12,2),d(a,0,.12,.37,.72,r,3.6),m(.04,-1.1,3.12,2),t==="folder"&&(l(0,-1.18,.51,6,2,.35,sn).rotation.x=-.22),t==="scan"||t==="capture"){for(let g of[-2.7,2.7])for(let _ of[-1.21,1.21])h(g,_,g*.77,_,.46,r),h(g,_,g,_*.56,.46,r);h(-2.49,.9-1.73*o,2.49,.9-1.73*o,.52,Ee,.08)}break}case"step":case"ticker":case"captcha":case"transform":if(v(7,2.62,t==="captcha"?Ue:Ut),t==="step")for(let g of[-2.32,2.32])l(g,0,.4,1.56,1.6,.5,r,.24),d(g<0?"\u2212":"+",g,0,.68,1);t==="captcha"&&(h(-2.95,-.56,2.95,.44,.32,Ee,.05),h(-2.95,.72,2.95,-.68,.32,sn,.04)),d(a,0,0,.46,1.11,t==="captcha"?r:"white",5.97),t==="transform"&&e.forEach((g,_)=>{let x=(_-(e.length-1)/2)*2.2;l(x,-1.93,.1,2.01,.88,.34,_===s?r:oe),d(g.display,x,-1.93,.31,.37,_===s?"white":Ut,1.82)});break;case"shield":case"lock":if(t==="lock"){let g=n==="\u79C1\u5BC6\u76F8\u518C\u9A8C\u8BC1"?s===0:s===1,_=g?0:.62;f(_,g?.73:1.04,0,1.14,Ut,0,te,.21);for(let x of[-1,1])h(_+x*1.14,g?.73:1.04,_+x*1.14,!g&&x===1?.86:.13,0,Ut,.43);l(0,-.62,0,4.39,2.72,.93,r,.39),d(a,0,-.62,.49,.74)}else{let g=new En;g.moveTo(0,2.32),g.lineTo(2,1.52),g.bezierCurveTo(2,-.46,2,-1.3,0,-2.32),g.bezierCurveTo(-2,-1.3,-2,-.46,-2,1.52),g.closePath(),c(new Xn(g,{depth:.39,bevelSize:.12,bevelThickness:.12}),r,0,0,-.11),d(a,0,.1,.57,.69,"white",3.44)}break;case"progress":{v(7.68,2.91,Ut);let g=o*5.6-2.8;l(0,-.42,.32,5.8,.21,.19,"#62769b"),s&&l((g-2.8)/2,-.42,.45,g+2.8,.21,.19,Ee),u(g,-.42,.57,.29,Ue),l(g,.57,.41,1.61,.84,.36,r),d(a,g,.57,.62,.43);break}case"slider":{let g=-te/2+1.05,_=te*2-2.1,x=g+_*(1-parseInt(a)/100);f(0,-.31,.21,2.37,Ut,g,_,.21),s&&f(0,-.31,.22,2.37,Ee,x,_*parseInt(a)/100,.23),u(2.37*Math.cos(x),2.37*Math.sin(x)-.31,.38,.4,r,.46),u(0,-.31,.23,1.45,Ut),d(a,0,-.31,.38,.76);break}case"dial":case"timer":case"clock":{let g=t==="clock",_=a.endsWith("%")?parseFloat(a)/100:o;u(0,0,0,2.39,Ut,.52),f(0,0,.34,2.09,"#485c89",0,2*te,.116),!g&&_>0&&f(0,0,.35,2.09,Ee,te/2-_*2*te,_*2*te,.135);for(let x=0;x<60;x++){let E=x*te/30,T=x%5===0?1.57:1.73;h(T*Math.cos(E),T*Math.sin(E),1.8*Math.cos(E),1.8*Math.sin(E),.38,oe,.035)}if(g){let x=n==="\u6307\u9488\u65F6\u949F"?[10,8]:[9,0],E=Math.min(s,2)*te/30;n==="\u6307\u9488\u65F6\u949F"&&h(0,0,1.57*Math.sin(E),1.57*Math.cos(E),.54,sn,.044);for(let[T,A]of[[.8,(x[0]||0)*5+(x[1]||0)/12],[1.38,x[1]||0]])h(0,0,T*Math.sin(A*te/30),T*Math.cos(A*te/30),.48,Ee)}else u(2.09*Math.sin(_*2*te),2.09*Math.cos(_*2*te),.56,.18,sn);d(a,0,g?-.83:0,.69,g?.38:.79,"white",3);break}case"transfer":{let g=e.length,_=Math.min(2.49,6/(g-1)),x=E=>(E-(g-1)/2)*_;h(x(0),0,x(g-1),0,0,Ut,.18),s&&h(x(0),0,x(s),0,.08,Ee,.2),e.forEach((E,T)=>{u(x(T),0,.23,T===s?.68:.47,T===s?r:Ut,.54),d(String(T+1),x(T),0,.54,.48),l(x(T),-1.26,.24,_-.08,.76,.24,oe),d(E.display,x(T),-1.26,.45,.4,Ut,_-.16)}),l(x(s),1.35,0,1.37,.84,.48,Ee),h(x(s)-.53,1.62,x(s),1.26,.26,Ut,.055),h(x(s)+.53,1.62,x(s),1.26,.26,Ut,.055);break}case"refresh":case"fuse":v(5.8,4.62),t==="refresh"&&(m(0,-.92,4.24,2),d(a,0,-.12,.34,.41,Ut));for(let g of[-1,1]){let _=t==="refresh"?.97:0;c(new Ps(.52,48,24),g===1?r:Ee,g*(s===1?1.33:.31),_,.52)}t==="fuse"&&y();break;case"rain":for(let g=0;g<5;g++){let _=(g-2)*1.31,x=Math.sin(g*2+s)*1.23+.42;l(_,x,.03,1.18,1.71,.28,Ws).rotation.z=Math.cos(g)*.18,u(_,x,.29,.32,sn)}y();break;case"avatar":case"call":case"glyph":case"ribbon":case"tile":case"palette":if(t==="avatar"||t==="call")u(0,.44,0,2.13,vi[s%3],.42),d(t==="call"?"\u260E":a,0,.44,.26,1.72),t==="call"&&y(a,-1.81,s===1?"#008270":Ws);else{let g=t==="tile"&&!s?.01:.47;t==="tile"&&s===2&&l(.24,-.27,-.41,4.2,4.15,.31,Ut,g),l(0,0,0,4.22,4.22,.98,t==="palette"?s?Ut:Ue:n==="\u56FE\u5C42\u6E10\u663E"?[oe,"#748bc0",r][s]:r,g),t==="ribbon"?(d("\u2726",0,0,.54,2.41),l(.94,.95,.64,3.27,.76,.19,[Ut,Ws,"#007259"][s]).rotation.z=-te/4,d(a,.94,.95,.76,.4).rotation.z=-te/4):d(a,0,0,.54,t==="glyph"?2.3:.86,t==="palette"&&!s?Ut:"white",3.72)}break;case"ruler":{let g=6+o*1.02;l(0,0,0,g,2,.54,sn);for(let _=-14;_<=14;_++)l(_*(g-.5)/28,.73,.31,.042,_%5?.33:.55,.08,Ut);d(a,0,-.32,.33,.72,Ut);break}case"grid":case"calendar":case"sheet":{let g=t==="grid",_=t==="calendar",x=_?7:3,E=3;v(_?7:5.56,4.78);for(let T=0;T<E*x;T++){let A=(T%x-(x-1)/2)*(_?.9:1.62),I=(1-Math.floor(T/x))*1.07-.47;if(n==="\u6BCF\u5468\u9996\u65E5"&&s&&T<6)continue;let b=n==="\u6BCF\u5468\u9996\u65E5"&&s?T-5:T+1,S=_?n==="\u6BCF\u5468\u9996\u65E5"?b===1:n==="\u8D77\u6B62\u65E5\u671F"?s>0&&T<(s===1?1:7):parseInt(a)===T+1:g?a.startsWith("\u9009\u4E2D")&&T<s:[0,2,8][s]===T,R=S?.49:.28;if(!(g&&a==="\u5DF2\u79FB\u9664"&&T===8))if(l(A,I,R,_?.79:1.46,.93,.24,S?r:g&&a!=="\u52A0\u8F7D\u4E2D"?vi[(T+s)%4]:oe),g){if(S)d("\u2713",A,I,R+.14,.53);else if(a!=="\u52A0\u8F7D\u4E2D"){if(a==="\u89C6\u9891"||a==="\u6DF7\u9009"&&T%2){p(A,I,R+.17,.33,Ue);continue}u(A-.36,I+.16,R+.13,.108,sn,.04),p(A+.12,I-.09,R+.14,.32,Ue,te/2)}}else d(_?String(b):"ABC"[T%3]+(1+Math.floor(T/3)),A,I,R+.14,.37,S?"white":Ut)}d(a,0,1.62,.31,.56,Ut);break}case"orientation":h(-1.75,0,1.65,0,0,r,.45),p(-1.62,0,0,1.17,r,te),i.rotation.z=s*te/2;break;case"photo":case"rotate":case"video":{v(4.46,3.42,r),t!=="photo"||s===1?(u(-1.33,.74,.29,.42,sn),p(.67,-.29,.32,1.29,Ee,te/2),p(-.67,-.56,.53,.89,Ue,te/2)):d(s?"\xD7":"\u2026",0,0,.36,1.45),t==="video"&&(u(0,0,.66,.69,Ut),s===1&&n==="\u77ED\u89C6\u9891\u5F55\u5236"?u(0,0,.86,.32,Ws):p(.03,0,.92,.38,Ue)),t==="rotate"?i.rotation.z=-s*te/2:y(a,-1.88);break}case"linked":case"tabs":case"sources":{if(v(),t==="linked")e.forEach((g,_)=>{l(-1.99,1.24-_*1.24,.41,2.04,.97,.33,s===_?r:oe),d(g.display,-1.99,1.24-_*1.24,.61,.49,s===_?"white":Ut)}),e[s].result.split(" \xB7 ").forEach((g,_)=>{u(.03,.78-_*1.56,.39,.32,vi[(s+_)%3]),d(g,1.52,.78-_*1.56,.4,.56,Ut)});else if(t==="sources")for(let g=1;g<4;g++){let _=2.61-g*1.29;l(0,_,.33,5.6,1.04,.23,s===g?r:oe),d(e[g].display,0,_,.49,.53,s===g?"white":Ut)}else{let g=e.length,_=n==="\u6309\u94AE\u4E0E\u5206\u9875"?-1.51:1.51;e.forEach((x,E)=>{let T=(E-(g-1)/2)*5.98/g;d(x.display,T,_,.33,.48,E===s?r:Ut),s===E&&l(T,_-.42,.33,1.22,.091,.12,r)}),u(-1.96,_<0?.59:-.59,.31,.67,vi[s]),m(.99,_<0?1:-.11,3.13)}break}case"adaptive":case"login":{if(v(5.66,4.84),t==="adaptive"){d(a,0,1.52,.23,.56,Ut),d("\u901A\u77E5",-1.32,.38,.23,.48,Ut);let g=s===1?"#685297":s===2?"#15834f":Ut;l(1.35,.38,.39,1.45,.85,.71,g,.34),u(s===0?1.08:1.63,.38,.79,.31,Ue),l(0,-1.23,.47,4.2,1,.8,g,s===1?.4:.13),d(s?"\u7EE7\u7EED":".ui",0,-1.23,.92,.51)}else{for(let g=0;g<2;g++){let _=1.33-g*1.19;l(0,_,.32,4.85,.91,.19,oe),d(g?s?"\u9A8C\u8BC1\u7801":"\u2022\u2022\u2022\u2022\u2022\u2022":s?"\u624B\u673A\u53F7":"\u5E10\u53F7",-1.25,_,.45,.44,Ut,1.83)}y(a,-1.29)}break}case"gantt":v();for(let g=-2;g<=2;g++)h(g,-1.83,g,1.83,.17,oe,.06);for(let g=0;g<3;g++)l(g-1,1.2-g*1.2,.3,3.11,.83,.27,g===1?r:oe);s&&d(a,0,0,.46,.51),s===2&&l(-1.42,0,.51,.17,.76,.21,sn);break;case"portraits":for(let g=2;g>=0;g--){let _=g===0?0:g===1?2.08:-2.08;u(_,g?-.44:.26,g?-.26:.17,g?1.22:1.85,vi[(g+s)%3],.41),d(e[(g+s)%3].display,_,g?-.44:.26,g?-.031:.41,g?.69:1.49)}break;case"drawer":{v(5.55,4.44,Ut);for(let _=0;_<3;_++)d(["\u6D88\u606F","\u8054\u7CFB\u4EBA","\u8BBE\u7F6E"][_],-1.72,1.23-_*1.15,.2,.42);let g=s?1.24:0;l(g,0,.47,s?3.26:5.61,4.42,.48,Ue,.2),d("\u4E3B\u9875",g,1.35,.74,.54,Ut);for(let _=0;_<4;_++)l(g,.36-_*.55,.77,s?2.47:4.52,.21,.12,_?oe:r);break}case"array":for(let g=1;g<=3;g++){let _=2.38*(g-2);l(_,0,0,2.1,1.72,.61,g<=s?r:oe),d(g<=s?e[g].display:"+",_,0,.34,.48,g<=s?"white":Ut),d("["+(g-1)+"]",_,-1.44,.1,.38,r)}break;case"deck":case"windows":for(let g=2;g>=0;g--){let _=(1-g)*.52,x=(g-1)*.57,E=-g*.43;if(l(_,x,E,5.69,3.4,.41,t==="deck"?vi[(s+g)%3]:g?oe:r,.21),!g){u(_-2.03,x+.93,E+.26,.31,sn),d(a,_,x,E+.26,.71);for(let T=0;T<4;T++)l(_-1.79+T*1.18,x-1,E+.25,.74,.12,.08,oe)}}break;case"dialog":{v(6.2,4.36,Ut);let g=n==="\u534A\u5C4F\u8F6C\u573A",_=g?s*.36-1.8:0;if(l(0,_,.42,5.65,g?2.09:3.38,.46,Ue,.22),d(a,0,_+(g?0:.52),.68,.58,Ut),!g)for(let x of[-1,1])l(x*1.33,-.83,.79,2.41,.89,.26,x<0?oe:r),d(x<0?"\u53D6\u6D88":"\u786E\u5B9A",x*1.33,-.83,.95,.42,x<0?Ut:"white");break}case"keyboard":case"form":case"menu":case"bar":case"notice":case"list":case"feed":case"swipe":{v();let g=["bar","notice"].includes(t);if(["keyboard","form"].includes(t)){if(m(0,1.46,4.8,2),t==="keyboard"&&s)for(let x=0;x<18;x++)l((x%9-4)*.6,-.83-Math.floor(x/9)*.61,.34,.51,.49,.27,Ut);y(a,t==="keyboard"&&s?.21:-.97,a==="\u5DF2\u7981\u7528"?"#586b83":r)}else if(g)m(0,.15,4.91,4),y(a,t==="notice"&&s?-.36:1.33,r,5.92);else{if(t==="feed"&&!s&&a==="\u6682\u65E0\u5185\u5BB9"){l(0,.42,.44,1.9,1.32,.41,oe),h(-.84,.87,0,.33,.71,Ut,.065),h(.84,.87,0,.33,.71,Ut,.065),d(a,0,-1.08,.31,.55,Ut);break}for(let x=0;x<3;x++){let E=1.31-x*1.31,T=t==="swipe"&&s===1&&x===0?-1.18:0;if(!x&&T&&l(2.25,E,.32,1.12,1,.24,Ws),!x&&t!=="feed")l(T,E,.52,5.61,1.09,.38,r),d(a,T,E,.74,.47);else{let A=t==="feed"&&!s;u(-2.17,E,.37,.4,A?oe:vi[(x+s)%3]),A?l(.55,E,.37,3.92,.41,.18,oe):m(.44,E+.22,3.65,2)}}}break}default:throw Error("\u672A\u5B9E\u73B0\u7684\u6A21\u578B "+t)}}function Ah(i){let t=i.querySelector("canvas"),e=i.querySelector(".fallback"),n=i.querySelector("output"),s=i.querySelector(".act"),r=JSON.parse(i.dataset.demo);if(r.door)return wh(i,r);let a=r.kind==="wheel",o=r.states.length,c=matchMedia("(prefers-reduced-motion: reduce)"),l=new li,u=new Ae,h=new An(-4,4,3,-3,.1,50);h.position.z=16;let f=new Cn(16776181,2.35);f.position.set(-4,7,6);let d=new Cn(12704511,1.2);d.position.set(4,-3,3),l.add(u,f,d,new di(16777215,12111615,1.65));let y,v,m,p,g=!0,_=0,x=0,E=0,T=0;function A(){if(m=0,!g||!y)return;x=c.matches||p?E:x+(E-x)*.24;let tt=r.kind==="database"?.32:a?.015:.12,St=a?-.13:-.18;u.rotation.x=tt,u.rotation.y=St+T,v&&v(x),y.render(l,h),!p&&(Math.abs(x-E)>.001||Math.abs(T)>.001)&&(T*=.8,I())}function I(){!m&&g&&y&&(m=requestAnimationFrame(A))}function b(tt,St=!1){let Dt=_;E=tt,_=(Math.round(tt)%o+o)%o;let Ft=r.states[_];e.textContent=Ft.display,n.textContent=St?(r.topic==="\u57CE\u5E02\u9009\u62E9"?"byResult \u2192 ":"\u5DF2\u8FD4\u56DE \xB7 ")+Ft.display:Ft.result,s.textContent=Ft.action,i.dataset.state=_,y&&!a&&Dt!==_&&(Ha(u),Xs(u,r,_,i.dataset.color),T=c.matches||V?0:.16*Math.sign(_-Dt)),I()}let S=tt=>Math.max(0,Math.min(o-1,tt)),R=tt=>b(Math.round(E)+tt);function N(tt){return r.states.reduce((St,Dt,Ft)=>Math.abs(parseInt(Dt.display)-tt)<Math.abs(parseInt(r.states[St].display)-tt)?Ft:St,0)}let D={wheel:"\u4E0A\u4E0B\u62D6\u52A8\u6216\u6EDA\u52A8\u9009\u62E9",progress:"\u6CBF\u8FDB\u5EA6\u6761\u62D6\u52A8",slider:"\u6CBF\u5F27\u7EBF\u62D6\u52A8\u6ED1\u5757",step:"\u70B9\u6309\u6A21\u578B\u4E0A\u7684 \u2212 \u6216 +",linked:"\u70B9\u9009\u5DE6\u4FA7\u5206\u7C7B",tabs:"\u70B9\u9009\u680F\u76EE\u6216\u6ED1\u52A8",sources:"\u70B9\u9009\u76F8\u518C\u3001\u62CD\u6444\u6216\u53D6\u6D88",swipe:"\u5411\u5DE6\u6ED1\u52A8\u5217\u8868\u884C",refresh:"\u5411\u4E0B\u62D6\u52A8\u5237\u65B0"};function O(tt){let St=t.getBoundingClientRect(),Dt=((tt.clientX-St.left)/St.width*2-1)*h.right,Ft=(1-(tt.clientY-St.top)/St.height*2)*h.top;switch(r.kind){case"progress":return N((Dt+2.8)/5.6*100);case"slider":{let j=100*(.5+Math.atan2(Dt,Ft+.31)/(2*Math.PI-2.1));return N(j)}case"step":return S(_+Math.sign(Dt));case"tabs":return S(Math.floor((Dt/6+.5)*o));case"linked":return S(1-Math.round(Ft/1.24));case"sources":return 1+Math.max(0,Math.min(2,1-Math.round(Ft/1.29)))}}let V=["progress","slider"].includes(r.kind),k=()=>a?b(Math.round(E),!0):R(1);if(i.querySelector(".prev").onclick=()=>R(-1),i.querySelector(".next").onclick=()=>R(1),s.onclick=k,t.onkeydown=tt=>{let St={ArrowDown:()=>R(1),ArrowRight:()=>R(1),ArrowUp:()=>R(-1),ArrowLeft:()=>R(-1),Home:()=>b(0),Enter:k," ":k}[tt.key];St&&(tt.preventDefault(),St())},t.onpointerdown=tt=>{!tt.isPrimary||tt.button!==0||(p={x:tt.clientX,y:tt.clientY,start:Math.round(E)},t.setPointerCapture(tt.pointerId))},t.onpointermove=tt=>{if(!p||!tt.isPrimary)return;let St=p.x-tt.clientX,Dt=p.y-tt.clientY;if(V){let Ft=O(tt);Ft!==_&&b(Ft)}else a?b(p.start+Dt/(t.clientHeight*.2)):c.matches||(T=Math.max(-.4,Math.min(.4,-St/260)),I())},t.onpointerup=tt=>{if(!p||!tt.isPrimary)return;let{x:St,y:Dt,start:Ft}=p;p=null;let Y=Math.abs(St-tt.clientX)>Math.abs(Dt-tt.clientY)?St-tt.clientX:Dt-tt.clientY;if(V)return b(O(tt));if(Math.abs(Y)<6){let j=O(tt);if(Number.isInteger(j))return b(j);if(!a)return k();let yt=(tt.clientY-t.getBoundingClientRect().top)/t.clientHeight-.5;return Math.abs(yt)<.1?k():b(Ft+(yt<0?-1:1))}if(r.kind==="refresh"&&tt.clientY>Dt)return R(1);b(a?Math.round(E):Ft+(Y<0?-1:1))},t.onlostpointercapture=()=>{p&&(p=null,b(Math.round(E)))},a){let tt=0,St=0;t.addEventListener("wheel",Dt=>{Dt.ctrlKey||(Dt.preventDefault(),Dt.timeStamp-St>160&&(tt=0),St=Dt.timeStamp,tt+=Dt.deltaY*(Dt.deltaMode?32:1),Math.abs(tt)>=35&&(R(Math.sign(tt)),tt=0))},{passive:!1})}function $(){let tt=t.clientWidth/Math.max(1,t.clientHeight),St=Math.max(2.94,4.18/tt);Object.assign(h,{top:St,bottom:-St,left:-St*tt,right:St*tt}),h.updateProjectionMatrix(),y.setSize(t.clientWidth,t.clientHeight,!1),I()}function H(tt){i.classList.toggle("active",tt),i.querySelector(".readout small").textContent=tt?D[r.kind]||"\u70B9\u6309\u6A21\u578B\u6216\u62D6\u52A8\u5207\u6362":"\u4F7F\u7528\u6309\u94AE\u5207\u6362\u793A\u4F8B"}function lt(tt){let St=r.states!==tt.states;r=tt,o=r.states.length,x=tt.start||0,T=0,St&&y&&(Ha(u),v=Xs(u,r,x,i.dataset.color),_=x),b(x)}b(0);let ft=t.getContext("webgl2",{alpha:!0,antialias:!0});if(!ft)return H(!1),lt;y=new Qi({canvas:t,context:ft,alpha:!0,antialias:!0}),y.setPixelRatio(Math.min(devicePixelRatio,2)),v=Xs(u,r,0,i.dataset.color);let vt=document.documentElement.lang;return addEventListener("jobs-site-language",({detail:tt})=>{vt!==tt&&(vt=tt,Ha(u),v=Xs(u,r,_,i.dataset.color),I())}),t.addEventListener("webglcontextlost",()=>H(!1)),t.addEventListener("webglcontextrestored",()=>{H(!0),$()}),new ResizeObserver($).observe(t),new IntersectionObserver(([tt])=>{g=tt.isIntersecting,I()}).observe(t),H(!0),$(),lt}function Ch(i){let t=document.querySelector(".stage");if(!t)return;let e=t.cloneNode(!0);Ah(t),Sh(e,Ah,i)}Ch();})();

;
// 按简体原文索引。每行依次为繁体中文、藏文、英文、日文、法文、西班牙文、德文、俄文和韩文。
window.jobsSiteWords = {
  "目录": ["目錄","དཀར་ཆག","Catalog","カタログ","Catalogue","Catálogo","Katalog","Каталог","목록"],
  "的": ["的","ཀྱི་","of","の","de","de","von","из","의"],
  "查询": ["查詢","འཚོལ་ཞིབ།","Query","検索","Rechercher","Consultar","Abfragen","Запрос","조회"],
  "其他": ["其他","གཞན།","Other","その他","Autres","Otros","Sonstiges","Другое","기타"],
  "当前": ["當前","ད་ལྟའི་","Current","現在","Actuel","Actual","Aktuell","Текущий","현재"],
  "无": ["無","མེད།","None","なし","Aucun","Ninguno","Keine","Нет","없음"],
  "设置": ["設定","སྒྲིག་འགོད།","Settings","設定","Réglages","Ajustes","Einstellungen","Настройки","설정"],
  "自定义": ["自定義","རང་མོས་སྒྲིག་འགོད།","Customize","カスタム","Personnaliser","Personalizado","Anpassen","Настройка","사용자 지정"],
  "功能": ["功能","ནུས་པ།","Function","機能","Fonction","Función","Funktion","Функция","기능"],
  "操作": ["操作","བྱ་བ།","Actions","操作","Actions","Acciones","Aktionen","Действия","동작"],
  "日期": ["日期","ཚེས་གྲངས།","Date","日付","Date","Fecha","Datum","Дата","날짜"],
  "{0} 个自建组件 · {1} 个手工接入组件": ["{0} 個自建組件 · {1} 個手工接入組件","རང་བཟོས་ {0} · ལག་སྦྲེལ་ {1}","{0} in-house · {1} manual integrations","自社開発 {0} 件 · 手動導入 {1} 件","{0} internes · {1} intégrations manuelles","{0} propios · {1} manuales","{0} eigene · {1} manuelle Integrationen","Собственные · {0}, ручные · {1}","자체 {0}개 · 수동 연결 {1}개"],
  "网页模拟 · 不运行原生代码或访问设备": ["網頁模擬 · 不運行原生代碼或訪問設備","དྲ་ངོས་ལད་ཟློས། སྒྲིག་ཆས་ལ་མི་སྦྲེལ།","Web simulation · No native code or device access","ウェブデモ · ネイティブコードの実行や端末へのアクセスなし","Simulation web · Aucun code natif ni accès à l’appareil","Simulación web · Sin código nativo ni acceso al dispositivo","Webdemo · Kein nativer Code oder Gerätezugriff","Веб-демо без запуска нативного кода и доступа к устройству","웹 데모 · 네이티브 코드 실행 및 기기 접근 없음"],
  "在新窗口查看 {0} · {1}": ["在新窗口查看 {0} · {1}","སྒེའུ་ཁུང་གསར་པར་ {0} · {1} ལྟ།","Open {0} · {1} in a new window","{0} · {1} を新規ウィンドウで開く","Ouvrir {0} · {1} dans une nouvelle fenêtre","Abrir {0} · {1} en otra ventana","{0} · {1} in neuem Fenster öffnen","Открыть {0} · {1} в новом окне","새 창에서 {0} · {1} 열기"],
  "{0} 个手工接入组件": ["{0} 個手工接入組件","ལག་སྦྲེལ་ {0}","{0} manual integrations","手動導入 {0} 件","{0} intégrations manuelles","{0} integraciones manuales","{0} manuelle Integrationen","Ручная установка · {0}","수동 연결 {0}개"],
  "{0}　/　手工接入": ["{0}　/　手工接入","{0} / ལག་སྦྲེལ།","{0} / Manual setup","{0} / 手動導入","{0} / Intégration manuelle","{0} / Integración manual","{0} / Manuelle Einbindung","{0} / Ручная установка","{0} / 수동 연결"],
  "体验调用 · {0}": ["體驗調用 · {0}","ཚོད་ལྟ། · {0}","Try it · {0}","試す · {0}","Essayer · {0}","Probar · {0}","Testen · {0}","Запуск · {0}","실행 · {0}"],
  "组件 README": ["組件 README","ལྷུ་ལག་ README","Component README","コンポーネント README","README du composant","README del componente","Komponenten-README","README компонента","구성 요소 README"],
  "{0} 使用说明": ["{0} 使用說明","{0} སྤྱོད་སྟངས།","Using {0}","{0} の使い方","Utilisation de {0}","Uso de {0}","{0} verwenden","Как использовать {0}","{0} 사용법"],
  "使用按钮切换示例": ["使用按鈕切換示例","མཐེབ་ཀྱིས་དཔེ་བརྗེ།","Use the buttons to switch examples","ボタンで例を切り替え","Utilisez les boutons pour changer d’exemple","Usa los botones para cambiar de ejemplo","Beispiele mit Tasten wechseln","Меняйте примеры кнопками","버튼으로 예제 변경"],
  "日期与滚轮选择器": ["日期與滾輪選擇器","ཚེས་གྲངས་དང་འཁོར་ལོ་འདེམས།","Date and wheel pickers","日付・ホイール選択","Sélection de date et molette","Selectores de fecha y rueda","Datums- und Radauswahl","Выбор даты и барабан","날짜 및 휠 선택기"],
  "{0} 组件库": ["{0} 組件庫","{0} ལྷུ་ལག་མཛོད།","{0} components","{0} コンポーネント","Composants {0}","Componentes de {0}","{0} Komponenten","Компоненты {0}","{0} 구성 요소"],
  "宿主依赖声明": ["宿主依賴聲明","གཙོ་བོའི་བརྟེན་ས།","Host dependencies","ホストの依存関係","Dépendances de l’hôte","Dependencias del proyecto","Abhängigkeiten der App","Зависимости проекта","호스트 의존성"],
  "查看组件目录": ["查看組件目錄","ལྷུ་ལག་དཀར་ཆག་ལྟ།","View catalog","一覧を表示","Voir le catalogue","Ver catálogo","Zum Katalog","В каталог","목록 보기"],
  "{0} 版本": ["{0} 版本","{0} པར་གཞི།","{0} version","{0} バージョン","Version {0}","Versión de {0}","{0}-Version","Версия {0}","{0} 버전"],
  "异步界面渲染": ["異步界面渲染","དུས་མི་མཉམ་པའི་མཐོང་ངོས།","Asynchronous rendering","非同期描画","Rendu asynchrone","Renderizado asíncrono","Asynchrone Darstellung","Асинхронный рендеринг","비동기 렌더링"],
  "设备型号映射": ["裝置型號對應","སྒྲིག་ཆས་རིགས་རྟགས།","Device model lookup","機種の照合","Modèle de l’appareil","Modelo del dispositivo","Gerätemodell","Модель устройства","기기 모델 매핑"],
  "媒体与渲染": ["媒體與渲染","སྨྱན་གཟུགས་དང་མངོན་སྟོན།","Media & rendering","メディアと描画","Médias et rendu","Medios y renderizado","Medien & Rendering","Медиа и отрисовка","미디어 및 렌더링"],
  "{0} 分": ["{0} 分","སྐར་མ་ {0}","{0} pts","{0} 点","{0} pts","{0} pts","{0} Pkt.","{0} балл.","{0}점"],
  "清单与来源": ["清單與來源","ཐོ་དང་ཁུངས།","Manifest & source","定義と提供元","Manifeste et source","Manifiesto y fuente","Manifest und Quelle","Манифест и исходники","명세 및 출처"],
  "滚轮选择器": ["滾輪選擇器","འཁོར་ལོས་འདེམས།","Wheel picker","ホイール選択","Sélecteur à molette","Selector de rueda","Auswahlrad","Барабан выбора","휠 선택기"],
  "收录组件": ["收錄組件","ལྷུ་ལག་ཚང་མ།","Components","収録数","Composants","Componentes","Komponenten","Компоненты","전체 구성 요소"],
  "本地自建": ["本地自建","རང་བཟོས།","In-house","自社開発","Internes","Propios","Eigenentwicklung","Свои","자체 개발"],
  "手工接入": ["手工接入","ལག་སྦྲེལ།","Manual setup","手動導入","Ajout manuel","Integración manual","Manuell","Вручную","수동 연결"],
  "界面控件": ["界面控件","མཐུད་ངོས།","UI controls","UI 部品","Contrôles","Controles","UI-Elemente","Интерфейс","화면 컨트롤"],
  "系统能力": ["系統能力","མ་ལག་ནུས་པ།","System services","システム機能","Services système","Servicios del sistema","Systemdienste","Система","시스템 기능"],
  "功能分类": ["功能分類","བྱེད་ནུས་རིགས།","Categories","機能分類","Catégories","Categorías","Kategorien","Категории","기능 분류"],
  "组件概览": ["組件概覽","ལྷུ་ལག་སྤྱི་བཤད།","Overview","概要","Aperçu","Resumen","Übersicht","Обзор","개요"],
  "本地版本": ["本地版本","རང་སའི་པར་གཞི།","Local version","ローカル版","Version locale","Versión local","Lokale Version","Локальная версия","로컬 버전"],
  "锁定版本": ["鎖定版本","གཏན་འཁེལ་པར་གཞི།","Locked version","固定バージョン","Version verrouillée","Versión fijada","Fixierte Version","Версия в lock-файле","고정 버전"],
  "切换示例": ["切換示例","དཔེ་བརྗེ།","Switch example","例を切り替え","Changer d’exemple","Cambiar ejemplo","Beispiel wechseln","Сменить пример","예제 전환"],
  "上游项目": ["上游項目","ཁུངས་ལས་གཞི།","Upstream project","元のプロジェクト","Projet amont","Proyecto original","Ursprungsprojekt","Исходный проект","원본 프로젝트"],
  "宿主清单": ["宿主清單","གཙོ་བོའི་ཐོ།","Host manifest","ホスト定義","Manifeste de l’hôte","Manifiesto principal","App-Manifest","Манифест проекта","호스트 명세"],
  "交互模拟": ["交互模擬","མཉམ་སྤྱོད་ལད་ཟློས།","Interactive demo","操作デモ","Démo interactive","Demo interactiva","Interaktive Demo","Демонстрация","대화형 데모"],
  "使用说明": ["使用說明","སྤྱོད་སྟངས།","Usage","使い方","Utilisation","Uso","Verwendung","Использование","사용법"],
  "体验调用": ["體驗調用","ཚོད་ལྟ།","Try it","試す","Essayer","Probar","Testen","Запуск","실행"],
  "关闭体验": ["關閉體驗","ཚོད་ལྟ་ཁ་རྒྱག","Close demo","デモを閉じる","Fermer la démo","Cerrar demo","Demo schließen","Закрыть демо","데모 닫기"],
  "选择分支": ["選擇分支","ཡན་ལག་འདེམས།","Choose a branch","ブランチを選択","Choisir une branche","Elegir una rama","Branch wählen","Выбрать ветку","브랜치 선택"],
  "已选中": ["已選中","བདམས་ཟིན།","Selected","選択済み","Sélectionné","Seleccionado","Ausgewählt","Выбрано","선택됨"],
  "一致": ["一致","མཐུན།","Matches","一致","Identique","Coincide","Stimmt überein","Совпадает","일치"],
  "待核": ["待核","ཞིབ་བཤེར་བྱ་རྒྱུ།","Unverified","未確認","À vérifier","Sin verificar","Ungeprüft","Не проверено","미확인"],
  "本地数据库": ["本地數據庫","རང་སའི་གཞི་མཛོད།","Local database","ローカルデータベース","Base locale","Base de datos local","Lokale Datenbank","Локальная база данных","로컬 데이터베이스"],
  "图形验证码": ["圖形驗證碼","རིས་ཀྱི་ར་སྤྲོད་ཨང་།","Image CAPTCHA","画像認証","CAPTCHA visuel","CAPTCHA visual","Bild-CAPTCHA","Графическая капча","이미지 인증 코드"],
  "语言切换": ["切換語言","སྐད་ཡིག་བརྗེ།","Switch language","言語切替","Changer de langue","Cambiar idioma","Sprache wechseln","Сменить язык","언어 전환"],
  "你好": ["你好","བདེ་མོ།","hello","こんにちは","Bonjour","Hola","Hallo","Привет.","안녕하세요"],
  "简体中文": ["簡體中文","རྒྱ་ཡིག་གསར་པ།","Simplified Chinese","簡体字中国語","Chinois simplifié","Chino simplificado","Chinesisch (vereinfacht)","Китайский (упрощённый)","중국어 간체"],
  "验证": ["驗證","ར་སྤྲོད།","Verify","検証","Vérifier","Autenticación","Authentifizierung","Проверить","검증"],
  "显示提示": ["顯示提示","དྲན་སྐུལ་སྟོན།","Show message","メッセージを表示","Afficher le message","Mostrar aviso","Hinweis anzeigen","Показать сообщение","메시지 표시"],
  "正文": ["正文","གཞུང་ཡིག","Body text","本文","Corps du texte","Cuerpo del texto","Textinhalt","Основной текст","본문"],
  "移除": ["移除","བཏོན་","Remove","削除","Retirer","Quitar","Entfernen","Удалить","제거"],
  "连接中": ["連線中","སྦྲེལ་བཞིན་པ།","Connecting","接続中","Connexion…","Conectando…","Verbindung wird hergestellt","Подключение","연결 중"],
  "是": ["是","ཡིན།","Yes","はい","Oui","Sí","Ja","Да","예"],
  "立即执行": ["立即執行","ད་ལྟ་ལག་བསྟར།","Run now","今すぐ実行","Exécuter maintenant","Ejecutar ahora","Jetzt ausführen","Выполнить сейчас","즉시 실행"],
  "跳过": ["跳過","མཆོང་།","Skip","スキップ","Passer","Omitir","Überspringen","Пропустить","건너뛰기"],
  "首页": ["首頁","གཙོ་ངོས།","Home","ホーム","Accueil","Inicio","Startseite","Главная","홈"],
  "下拉": ["下拉","མར་འཐེན།","drop down","下へ引く","Tirer vers le bas","Tira hacia abajo","Nach unten ziehen","Потяните вниз","아래로 당기기"],
  "演示": ["範例","དཔེ་སྟོན།","Demos","デモ","Démos","Ejemplos","Demos","Примеры","데모"],
  "兼容": ["兼容","མཐུན་སྒྲིག","Compatible","互換","Compatible","Compatible","Kompatibel","Совместимый","호환"],
  "轮播图": ["輪播圖","ཀ་རུསིལ་","Carousel","カルーセル","Carrousel","Carrusel","Karussell","Карусель","캐러셀"],
  "消息": ["消息","བརྡ་འཕྲིན་","Messages","メッセージ","Messages","Mensajes","Nachrichten","Сообщения","메시지"],
  "起点": ["起點","འགོ་ཚུགས།","Start","開始","Début","Inicio","Start","Начало","시작"],
  "发送": ["發送","གཏོང་བ།","Send","送信","Envoyer","Enviar","Senden","Отправить","전송"],
  "开始倒计时": ["開始倒計時","ཕྱིར་རྩིས་དུས་ཚོད་འགོ་འཛུགས།","Start Countdown","カウントダウンを開始","Lancer le compte à rebours","Iniciar cuenta atrás","Countdown starten","Начать обратный отсчёт","카운트다운 시작"],
  "服务": ["服務","ཞབས་ཞུ།","Service","サービス","Service","Servicio","Dienst","Сервис","서비스"],
  "开始录音": ["開始錄音","སྒྲ་ལེན་འགོ་འཛུགས།","Start recording","録音開始","Démarrer l’enregistrement","Iniciar grabación","Aufnahme starten","Начать запись","녹음 시작"],
  "加载中": ["載入中","འཇུག་བཞིན་པ།","Loading","読み込み中","Chargement","Cargando","Wird geladen","Загрузка","불러오는 중"],
  "九宫格": ["九宮格","དྲ་མིག་དགུ་ཅན།","Media grid","メディアの9分割グリッド","Grille de médias","Cuadrícula multimedia","Medienraster","Сетка медиафайлов","미디어 그리드"],
  "功能实验室": ["功能實驗室","ནུས་པའི་ཚོད་ལྟ་ཁང་།","Feature Lab","機能ラボ","Laboratoire de fonctionnalités","Laboratorio de funciones","Funktionslabor","Лаборатория функций","기능 실험실"],
  "事件": ["事件","བྱུང་དོན།","Event","イベント","Événement","Evento","Ereignis","Событие","이벤트"],
  "视频": ["影片","བརྙན་ཐུང་།","Video","動画","Vidéo","Vídeo","Video","Видео","동영상"],
  "按钮": ["按鈕","མཐེབ་གཞོང་།","button","ボタン","bouton","botón","Schaltfläche","кнопка","버튼"],
  "提示": ["提示","བརྡ་སྟོན།","Tips","お知らせ","Information","Aviso","Hinweis","Подсказка","알림"],
  "滚动": ["捲動","འགྲིལ།","Scroll","スクロール","Défiler","Desplazar","Scrollen","Прокрутка","스크롤"],
  "外援 · GitHub": ["外援 · GitHub","ཕྱི་ནང་ · GitHub","External · GitHub","外部 · GitHub","Externe · GitHub","Externo · GitHub","Extern · GitHub","Сторонние · GitHub","외부 · GitHub"],
  "系统 API 封装": ["系統 API 封裝","མ་ལག་ API ཐུམ་སྒྲིལ།","System APIs","システム API","API système","API de sistema","System-APIs","Системные API","시스템 API"],
  "点按模型或拖动切换": ["點按模型或拖動切換","དཔེ་དབྱིབས་མནན་ནམ་འདྲུད།","Tap or drag the model","タップまたはドラッグ","Touchez ou faites glisser le modèle","Toca o arrastra el modelo","Modell antippen oder ziehen","Нажмите или перетащите модель","모델을 누르거나 드래그"],
  "Timer 衍生": ["Timer 衍生","དུས་འཇལ་ཡོ་བྱད།","Timer utilities","タイマー関連","Minuteurs","Temporizadores","Timer","Таймеры","타이머"],
  "查看验证记录 ↗": ["查看驗證記錄 ↗","ཞིབ་བཤེར་ཟིན་ཐོ་ལྟ། ↗","Test report ↗","検証記録 ↗","Rapport de test ↗","Ver pruebas ↗","Prüfbericht ↗","Отчёт ↗","검증 기록 ↗"],
  "构建环境图标绶带": ["構建環境圖標綬帶","བཟོ་སྐྲུན་ཁོར་ཡུག་མཚོན་རྟགས།","Build environment ribbon","ビルド環境リボン","Bandeau d’environnement","Cinta de entorno","Build-Umgebungsband","Лента среды сборки","빌드 환경 리본"],
  "自建 · 官网": ["自建 · 官網","རང་བཟོས་ · དྲ་ཚིགས།","In-house · Site","自社 · サイト","Interne · Site","Propio · Web","Eigen · Website","Свои · Сайт","자체 · 사이트"],
  "国家与电话区号": ["國家與電話區號","རྒྱལ་ཁབ་ཀྱི་ཁ་པར་ཨང་།","Calling codes","国と電話番号","Indicatifs téléphoniques","Prefijos telefónicos","Ländervorwahlen","Телефонные коды","국가 번호"],
  "评分从高到低": ["評分從高到低","སྐར་གྲངས་མཐོ་ནས་དམའ།","Highest score","評価の高い順","Note décroissante","Mayor puntuación","Höchste Bewertung","По убыванию оценки","높은 평점순"],
  "开始接入　↗": ["開始接入　↗","སྦྲེལ་འགོ་འཛུགས། ↗","Get started ↗","導入する ↗","Commencer ↗","Empezar ↗","Loslegen ↗","Начать ↗","시작하기 ↗"],
  "查看架构　↓": ["查看架構　↓","སྒྲོམ་གཞི་ལྟ། ↓","View architecture ↓","構成を見る ↓","Voir l’architecture ↓","Ver arquitectura ↓","Architektur ansehen ↓","Архитектура ↓","아키텍처 보기 ↓"],
  "异步图文渲染": ["異步圖文渲染","པར་ཡིག་དུས་མི་མཉམ་པར་མངོན།","Async text and image rendering","画像とテキストの非同期描画","Rendu asynchrone de texte et d’images","Renderizado asíncrono de texto e imágenes","Asynchrone Text- und Bilddarstellung","Асинхронная отрисовка текста и изображений","텍스트 및 이미지 비동기 렌더링"],
  "验证码倒计时": ["驗證碼倒計時","ར་སྤྲོད་ཨང་གི་ལྡོག་རྩིས།","Verification code countdown","認証コードのカウントダウン","Décompte du code de vérification","Cuenta atrás del código de verificación","Countdown für Bestätigungscode","Отсчёт для кода подтверждения","인증 코드 카운트다운"],
  "场景窗口定位": ["場景窗口定位","འཆར་ངོས་སྒེའུ་ཁུང་འཚོལ།","Scene window lookup","シーンのウィンドウ検索","Fenêtres de scène","Buscar ventana de escena","Szenenfenster suchen","Поиск окна сцены","장면 창 찾기"],
  "自定义导航栏": ["自定義導航欄","རང་སྒྲིག་ཁ་ཕྱོགས་སྡེ།","Custom navigation bar","カスタムナビゲーションバー","Barre de navigation personnalisée","Barra de navegación personalizada","Eigene Navigationsleiste","Панель навигации","사용자 지정 탐색 모음"],
  "可拖动进度条": ["可拖動進度條","འདྲུད་རུང་འཕེལ་ཚད།","Draggable progress","ドラッグ可能な進捗バー","Barre interactive","Progreso interactivo","Ziehbarer Fortschrittsbalken","Полоса прогресса","드래그 진행률"],
  "滚动视图刷新": ["滾動視圖刷新","འདྲིལ་ངོས་གསར་བརྗེ།","Scroll view refresh","スクロールビュー更新","Actualisation au défilement","Actualizar vista desplazable","Scrollansicht aktualisieren","Обновление при прокрутке","스크롤 뷰 새로 고침"],
  "多内核计时器": ["多內核計時器","དུས་འཇལ་ཆས།","Timer engines","タイマーの切替","Moteurs de minuterie","Motores de temporización","Timer-Varianten","Механизмы таймера","타이머 엔진"],
  "钱包卡片堆叠": ["錢包卡片堆疊","དངུལ་ཁུག་བྱང་བུ་བརྩེགས།","Wallet card stack","ウォレットのカードスタック","Pile de cartes","Pila de tarjetas","Kartenstapel","Стопка карт кошелька","지갑 카드 스택"],
  "列表与导航": ["列表與導航","ཐོ་གཞུང་དང་ཁ་ཕྱོགས།","Lists & navigation","リストとナビ","Listes et navigation","Listas y navegación","Listen & Navigation","Списки и навигация","목록 및 탐색"],
  "接入就绪度": ["接入就緒度","སྦྲེལ་བའི་གྲ་སྒྲིག","Integration readiness","導入準備度","État de préparation","Preparación","Integrationsreife","Готовность к интеграции","통합 준비도"],
  "清单依赖数": ["清單依賴數","བརྟེན་སའི་གྲངས།","Dependencies","依存数","Dépendances","Dependencias","Abhängigkeiten","Зависимости","의존성 수"],
  "安装到宿主": ["安裝到宿主","གཙོ་བོར་སྒྲིག་འཇུག","Install in the host app","ホストに導入","Installer dans l’application","Instalar en la aplicación","In der App installieren","Установка в приложение","호스트에 설치"],
  "入口与授权": ["入口與授權","འཛུལ་ས་དང་ཆོག་མཆན།","Entry & license","入口とライセンス","Entrée et licence","Entrada y licencia","Einstieg und Lizenz","Вход и лицензия","진입점 및 라이선스"],
  "自动化验证": ["自動化驗證","རང་འགུལ་ཞིབ་བཤེར།","Automated tests","自動テスト","Tests automatisés","Pruebas automáticas","Automatische Tests","Автотесты","자동 테스트"],
  "富文本组合": ["組合富文字","ཡིག་གེའི་རྣམ་པ།","Rich text styles","リッチテキスト","Texte enrichi","Texto enriquecido","Formatierter Text","Форматирование текста","서식 있는 텍스트"],
  "开发工具": ["開發工具","གསར་སྤེལ་ལག་ཆ།","Developer tools","開発ツール","Outils de développement","Herramientas de desarrollo","Entwicklertools","Инструменты","개발 도구"],
  "全部来源": ["全部來源","ཁུངས་ཚང་མ།","All sources","すべての提供元","Toutes les sources","Todas las fuentes","Alle Quellen","Все источники","모든 출처"],
  "筛选来源": ["篩選來源","ཁུངས་འདེམས།","Filter by source","提供元で絞り込み","Filtrer la source","Filtrar por fuente","Quelle filtern","По источнику","출처 필터"],
  "本节主题": ["本節主題","ལེ་ཚན་གྱི་དོན་ཚན།","In this section","このセクション","Dans cette section","En esta sección","In diesem Abschnitt","В этом разделе","이 섹션"],
  "运行条件": ["運行條件","འཁོར་རྐྱེན།","Requirements","動作条件","Prérequis","Requisitos","Voraussetzungen","Требования","실행 조건"],
  "发布信息": ["發佈信息","དཔེ་འགྲེམས་ཆ་འཕྲིན།","Release details","リリース情報","Publication","Publicación","Veröffentlichung","Выпуск","릴리스 정보"],
  "应用联验": ["應用聯驗","ཉེར་སྤྱོད་མཉམ་བཤེར།","App integration tests","アプリ結合テスト","Tests d’intégration","Pruebas de integración","Integrationstests","Интеграционные тесты","앱 통합 테스트"],
  "宿主接入": ["宿主接入","གཙོ་བོར་སྦྲེལ།","Host integration","ホスト連携","Intégration","Integración","Einbindung","Интеграция","호스트 연결"],
  "清单依赖": ["清單依賴","ཐོའི་བརྟེན་ས།","Dependencies","依存関係","Dépendances","Dependencias","Abhängigkeiten","Зависимости","의존성"],
  "适应窗口": ["適應窗口","སྒེའུ་ཁུང་དང་མཐུན།","Fit to window","全体を表示","Ajuster","Ajustar","Einpassen","Вписать в окно","창에 맞춤"],
  "文字头像": ["文字頭像","ཡིག་རྟགས་མགོ་པར།","Text avatars","文字アバター","Avatars textuels","Avatares de texto","Textavatare","Текстовые аватары","텍스트 프로필"],
  "轻量提示": ["輕量提示","འབྲས་བུའི་བརྡ་ཐུང་།","Toast messages","短い通知","Messages brefs","Avisos breves","Kurzhinweise","Краткие уведомления","짧은 알림"],
  "架构图": ["架構圖","སྒྲོམ་གཞིའི་རི་མོ།","Architecture","構成図","Architecture","Arquitectura","Architektur","Архитектура","아키텍처"],
  "章节": ["章節","ལེ་ཚན།","Sections","セクション","Sections","Secciones","Abschnitte","Разделы","섹션"],
  "服务证书": ["服務憑證","ཞབས་ཞུའི་དཔང་ཡིག","Server cert","サーバー証明書","Cert. serveur","Cert. servidor","Serverzertifikat","Сертификат","서버 인증서"],
  "证书固定": ["憑證固定","དཔང་ཡིག་ངེས་འཛིན","Cert pinning","証明書固定","Épinglage","Fijar certificado","Cert-Pinning","Привязка","인증서 고정"],
  "校验域名": ["驗證網域","དྲ་མིང་བཤེར","Verify domain","ドメイン確認","Vérifier domaine","Ver dominio","Domain prüfen","Проверка домена","도메인 확인"],
  "6 月 1 日": ["6 月 1 日","ཟླ་6 ཚེས་1","Jun 1","6月1日","1 juin","1 jun","1. Juni","1 июня","6월 1일"],
  "快递": ["快遞","མགྱོགས་སྐྱེལ","Courier","宅配","Livraison","Envío","Versand","Доставка","택배"],
  "自提": ["自取","རང་ལེན","Pickup","受取","Retrait","Recogida","Abholung","Самовывоз","직접 수령"],
  "设备标识": ["裝置識別碼","ཆས་རྟགས","Device ID","端末 ID","ID appareil","ID equipo","Geräte-ID","ID устройства","기기 ID"],
  "设备名称": ["裝置名稱","ཆས་མིང","Device name","端末名","Nom appareil","Dispositivo","Gerätename","Имя устройства","기기 이름"],
  "未知设备": ["未知裝置","ཆས་མི་ཤེས","Unknown device","不明な端末","Inconnu","Desconocido","Unbekannt","Неизвестно","알 수 없는 기기"],
  "详情": ["詳情","ཞིབ་ཕྲ","Details","詳細","Détails","Detalles","Details","Подробности","상세"],
  "临时目录": ["暫存目錄","གནས་སྐབས་ཁུག","Temp folder","一時フォルダ","Dossier temp.","Carpeta temp.","Temp-Ordner","Врем. папка","임시 폴더"],
  "预览路径": ["預覽路徑","སྔོན་ལྟའི་ལམ","Preview path","プレビュー先","Aperçu du chemin","Ruta previa","Vorschaupfad","Путь просмотра","미리보기 경로"],
  "目录就绪": ["目錄就緒","ཁུག་གྲ་སྒྲིག","Folder ready","準備完了","Dossier prêt","Carpeta lista","Ordner bereit","Папка готова","폴더 준비됨"],
  "空表": ["空表","རེའུ་མིག་སྟོང","Empty table","空の表","Table vide","Tabla vacía","Leere Tabelle","Пустая таблица","빈 테이블"],
  "待提交": ["待提交","སྤྲོད་རྒྱུ","Pending","確定待ち","En attente","Pendiente","Ausstehend","Ожидание","커밋 대기"],
  "已提交": ["已提交","སྤྲད་ཟིན","Committed","確定済み","Validé","Confirmado","Bestätigt","Сохранено","커밋됨"],
  "已回滚": ["已回滾","སླར་ལོག","Rolled back","取消済み","Annulé","Revertido","Zurückgesetzt","Откат","롤백됨"],
  "12 日": ["12 日","ཚེས་12","Day 12","12日","Le 12","Día 12","Tag 12","12-е","12일"],
  "日 一 二 三 四 五 六": ["日 一 二 三 四 五 六","ཉི ཟླ དམར ལྷག ཕུར སངས སྤེན","S M T W T F S","日 月 火 水 木 金 土","D L M M J V S","D L M X J V S","S M D M D F S","Вс Пн Вт Ср Чт Пт Сб","일 월 화 수 목 금 토"],
  "一 二 三 四 五 六 日": ["一 二 三 四 五 六 日","ཟླ དམར ལྷག ཕུར སངས སྤེན ཉི","M T W T F S S","月 火 水 木 金 土 日","L M M J V S D","L M X J V S D","M D M D F S S","Пн Вт Ср Чт Пт Сб Вс","월 화 수 목 금 토 일"],
  "详情 · 介绍": ["詳情 · 介紹","ཞིབ་ཕྲ · ངོ་སྤྲོད","Details · Intro","詳細 · 紹介","Détails · Intro","Detalles · Info","Details · Info","Детали · Обзор","상세 · 소개"],
  "初始化": ["初始化","འགོ་སྒྲིག","Init","初期化","Initialiser","Iniciar","Start","Запуск","초기화"],
  "挑战": ["挑戰","ར་སྤྲོད","Challenge","チャレンジ","Défi","Reto","Prüfung","Проверка","챌린지"],
  "回调": ["回呼","ཕྱིར་འབོད","Callback","コールバック","Rappel","Callback","Rückruf","Обратный вызов","콜백"],
  "今日已发货": ["今日已發貨","དེ་རིང་བསྐུར","Shipped today","本日発送","Expédié ce jour","Enviado hoy","Heute versandt","Отправлено","오늘 발송"],
  "空字符串": ["空字串","ཡིག་སྟོང","Empty string","空文字列","Chaîne vide","Cadena vacía","Leerer String","Пустая строка","빈 문자열"],
  "图片": ["圖片","པར","Photo","写真","Photo","Foto","Foto","Фото","사진"],
  "相册": ["相簿","པར་དེབ","Album","アルバム","Album","Álbum","Album","Альбом","앨범"],
  "输入页": ["輸入頁","འཇུག་ཤོག","Input page","入力画面","Saisie","Entrada","Eingabe","Ввод","입력 화면"],
  "间距 12": ["間距 12","བར་ཐག 12","Gap 12","間隔 12","Écart 12","Espacio 12","Abstand 12","Отступ 12","간격 12"],
  "已收起": ["已收合","བསྡུས་ཟིན","Collapsed","折り畳み","Replié","Plegado","Zugeklappt","Свёрнуто","접힘"],
  "请求": ["請求","རེ་ཞུ","Request","要求","Requête","Solicitud","Anfrage","Запрос","요청"],
  "上传中": ["上傳中","ཡར་གཏོང","Uploading","送信中","Envoi","Subiendo","Upload","Отправка","업로드 중"],
  "登录": ["登入","ཐོ་འཇུག","Sign in","ログイン","Connexion","Acceder","Anmelden","Войти","로그인"],
  "注册": ["註冊","ཐོ་འགོད","Register","登録","Inscription","Registro","Registrieren","Регистрация","등록"],
  "忘记密码": ["忘記密碼","གསང་ཨང་བརྗེད།","Forgot password?","パスワードを忘れた","Mot de passe oublié","Olvidé la contraseña","Passwort vergessen","Забыли пароль?","비밀번호 찾기"],
  "向左": ["向左","གཡོན","Left","左","Gauche","Izquierda","Links","Влево","왼쪽"],
  "向下": ["向下","འོག","Down","下","Bas","Abajo","Abwärts","Вниз","아래"],
  "向右": ["向右","གཡས","Right","右","Droite","Derecha","Rechts","Вправо","오른쪽"],
  "向上": ["向上","སྟེང","Up","上","Haut","Arriba","Aufwärts","Вверх","위"],
  "新相册": ["新相簿","པར་དེབ་གསར","New album","新規アルバム","Nouvel album","Nuevo álbum","Neues Album","Новый альбом","새 앨범"],
  "骨架占位": ["骨架佔位","སྒྲོམ་ཚབ","Skeleton","仮表示","Squelette","Esqueleto","Platzhalter","Каркас","스켈레톤"],
  "图文内容": ["圖文內容","པར་ཡིག","Image + text","画像と文字","Image + texte","Imagen y texto","Bild + Text","Фото и текст","사진과 글"],
  "确认删除？": ["確認刪除？","བསུབ་བམ།","Delete?","削除しますか？","Supprimer ?","¿Eliminar?","Löschen?","Удалить?","삭제할까요?"],
  "无法撤销": ["無法復原","ཕྱིར་ལོག་མེད","Irreversible","元に戻せません","Irréversible","Irreversible","Unwiderruflich","Необратимо","되돌릴 수 없음"],
  "取消 · 删除": ["取消 · 刪除","དོར · སུབ","Cancel · Delete","取消 · 削除","Annuler · Effacer","Cancelar · Borrar","Abbruch · Löschen","Отмена · Удалить","취소 · 삭제"],
  "提交": ["提交","སྤྲོད","Submit","送信","Envoyer","Enviar","Senden","Отправить","제출"],
  "已禁用": ["已停用","བཀག་ཟིན","Disabled","無効","Désactivé","Inactivo","Deaktiviert","Отключено","비활성"],
  "相册已锁": ["相簿已鎖","པར་དེབ་བཀག","Locked album","ロック中","Album verrouillé","Álbum bloqueado","Album gesperrt","Альбом закрыт","앨범 잠김"],
  "验证中": ["驗證中","བཤེར་བཞིན","Verifying","認証中","Vérification","Verificando","Prüfung","Проверка","인증 중"],
  "保持锁定": ["保持鎖定","བཀག་ནས་ཉར","Keep locked","ロックを維持","Rester verrouillé","Mantener bloqueo","Gesperrt lassen","Не открывать","잠금 유지"],
  "查看相册": ["檢視相簿","པར་དེབ་ལྟ","View album","アルバムを見る","Voir l’album","Ver álbum","Album ansehen","Открыть альбом","앨범 보기"],
  "等待采样": ["等待取樣","དཔེ་ལེན་སྒུག","Await sample","測定待ち","En attente","Esperando","Tastung abwarten","Жду замер","측정 대기"],
  "蜂窝网络": ["行動網路","འགུལ་དྲ","Cellular","モバイル","Réseau mobile","Red móvil","Mobilfunk","Сотовая сеть","셀룰러"],
  "收到 42": ["收到 42","42 ཐོབ","Got 42","42 を受信","42 reçu","Recibido 42","42 erhalten","Получено 42","42 수신"],
  "扫描": ["掃描","བཤར","Scan","スキャン","Scanner","Escanear","Scannen","Поиск","스캔"],
  "已连接": ["已連線","མཐུད་ཟིན","Connected","接続済み","Connecté","Conectado","Verbunden","Подключено","연결됨"],
  "已收到": ["已收到","ཐོབ་ཟིན","Received","受信済み","Reçu","Recibido","Erhalten","Получено","수신됨"],
  "渐显中": ["淡入中","རིམ་མངོན","Fading in","フェードイン","Apparition","Apareciendo","Einblenden","Проявление","표시 중"],
  "第 1 秒": ["第 1 秒","སྐར་ཆ་1","1 s","1 秒","1 s","1 s","1 s","1 с","1초"],
  "已停止": ["已停止","མཚམས་བཞག","Stopped","停止済み","Arrêté","Detenido","Gestoppt","Остановлено","중지됨"],
  "重发": ["重發","སླར་གཏོང","Resend","再送","Renvoyer","Reenviar","Erneut senden","Повторить","재전송"],
  "选择日期": ["選擇日期","ཚེས་འདེམ","Pick date","日付選択","Choisir date","Elegir fecha","Datum wählen","Выбрать дату","날짜 선택"],
  "共 7 天": ["共 7 天","ཁྱོན་ཉིན་7","7 days","計 7 日","7 jours","7 días","7 Tage","7 дней","총 7일"],
  "调试字典": ["偵錯字典","ཚོད་ལྟའི་ཚིག་མཛོད","Debug dict","デバッグ辞書","Dico de débogage","Dic. depuración","Debug-Daten","Словарь отладки","디버그 사전"],
  "第 2 页": ["第 2 頁","ཤོག་2","Page 2","2 ページ","Page 2","Página 2","Seite 2","Стр. 2","2페이지"],
  "已加载": ["已載入","བཅུག་ཟིན","Loaded","読込済み","Chargé","Cargado","Geladen","Загружено","로드됨"],
  "调试入口": ["偵錯入口","ཚོད་ལྟའི་སྒོ","Debug","デバッグ","Débogage","Depuración","Debug","Отладка","디버그"],
  "环境": ["環境","ཁོར་ཡུག","Environment","環境","Environnement","Entorno","Umgebung","Среда","환경"],
  "日志": ["日誌","ཐོ་དེབ","Log","ログ","Journal","Registro","Protokoll","Журнал","로그"],
  "版本号": ["版本號","པར་གཞི","Version","バージョン","Version","Versión","Version","Версия","버전"],
  "构建号": ["建置號","བཟོ་ཨང","Build","ビルド","Build","Compilación","Build","Сборка","빌드"],
  "两项": ["兩項","ཚན་2","2 items","2 件","2 éléments","2 elementos","2 Einträge","2 пункта","2개"],
  "三项": ["三項","ཚན་3","3 items","3 件","3 éléments","3 elementos","3 Einträge","3 пункта","3개"],
  "空列表": ["空列表","ཐོ་སྟོང","Empty list","空リスト","Liste vide","Lista vacía","Leere Liste","Пустой список","빈 목록"],
  "账单": ["帳單","རྩིས་ཐོ","Bill","請求書","Facture","Factura","Rechnung","Счёт","청구서"],
  "标签模型": ["標籤模型","རྟགས་དཔེ","Label model","ラベルモデル","Modèle de libellé","Modelo etiqueta","Label-Modell","Модель метки","라벨 모델"],
  "多行标签": ["多行標籤","ཕྲེང་མང་རྟགས","Multiline label","複数行ラベル","Libellé multiligne","Etiqueta multilínea","Mehrzeilig","Много строк","여러 줄 라벨"],
  "松开刷新": ["放開更新","གློད་ནས་གསར་བརྗེ","Release to refresh","離して更新","Relâcher","Soltar","Loslassen","Отпустите","놓아서 새로고침"],
  "刷新中": ["更新中","གསར་བརྗེ","Refreshing","更新中","Actualisation","Actualizando","Aktualisierung","Обновление","새로고침 중"],
  "场景 A": ["場景 A","ཡུལ་ A","Scene A","シーン A","Scène A","Escena A","Szene A","Сцена A","장면 A"],
  "单行": ["單行","ཕྲེང་གཅིག","Single line","1 行","Une ligne","Una línea","Einzeilig","Одна строка","한 줄"],
  "多行": ["多行","ཕྲེང་མང","Multiline","複数行","Multiligne","Varias líneas","Mehrzeilig","Несколько строк","여러 줄"],
  "热门搜索": ["熱門搜尋","ཚ་འཚོལ","Trending","人気検索","Tendances","Tendencias","Beliebt","Популярное","인기 검색"],
  "水果": ["水果","ཤིང་ཏོག","Fruit","果物","Fruits","Frutas","Obst","Фрукты","과일"],
  "饮品": ["飲品","བཏུང་བ","Drinks","飲み物","Boissons","Bebidas","Getränke","Напитки","음료"],
  "主食": ["主食","ཟས་གཙོ","Staples","主食","Féculents","Básicos","Grundnahrung","Основное","주식"],
  "占位": ["佔位","ཚབ","Placeholder","仮表示","Espace réservé","Marcador","Platzhalter","Заглушка","자리 표시"],
  "图像": ["影像","པར","Image","画像","Image","Imagen","Bild","Изображение","이미지"],
  "缺图": ["缺圖","པར་མེད","No image","画像なし","Sans image","Sin imagen","Kein Bild","Нет фото","이미지 없음"],
  "空闲": ["閒置","ཁོམ","Idle","待機中","Inactif","Inactivo","Leerlauf","Простой","유휴"],
  "A 写入": ["A 寫入","A འབྲི","A writes","A 書込","A écrit","A escribe","A schreibt","A пишет","A 쓰기"],
  "B 等待": ["B 等待","B སྒུག","B waits","B 待機","B attend","B espera","B wartet","B ждёт","B 대기"],
  "开始": ["開始","འགོ་རྩོམ","Start","開始","Démarrer","Iniciar","Start","Начать","시작"],
  "领取": ["領取","ལེན","Claim","受取","Recevoir","Recibir","Abholen","Получить","받기"],
  "默认": ["預設","སྔོན་སྒྲིག","Default","既定","Par défaut","Predeterminado","Standard","Стандарт","기본값"],
  "确认": ["確認","གཏན་འཁེལ","Confirm","確認","Confirmer","Confirmar","Bestätigen","Подтвердить","확인"],
  "欢迎来到组件演示": ["歡迎來到元件示範","དཔེ་སྟོན་ལ་ཕེབས་བསུ","Welcome to the demo","デモへようこそ","Bienvenue à la démo","Te damos la bienvenida","Willkommen zur Demo","Добро пожаловать","데모에 오신 것을 환영합니다"],
  "来到组件演示现场": ["來到元件示範現場","ལྷུ་ལག་དཔེ་སྟོན་དུ","At the component demo","コンポーネントデモへ","Démo des composants","Demo de componentes","Zur Komponentendemo","На показе компонентов","컴포넌트 데모 현장"],
  "演示现场 · 欢迎": ["示範現場 · 歡迎","དཔེ་སྟོན · ཕེབས་བསུ","Demo · Welcome","デモ会場 · ようこそ","Démo · Bienvenue","Demo · Bienvenida","Demo · Willkommen","Демо · Приветствуем","데모 · 환영합니다"],
  "选中 1 张": ["選取 1 張","པར་1 བདམས","1 selected","1 枚選択","1 sélectionnée","1 elegida","1 ausgewählt","Выбрано 1","1장 선택"],
  "已移除": ["已移除","བསུབ་ཟིན","Removed","削除済み","Retiré","Eliminado","Entfernt","Удалено","삭제됨"],
  "推荐": ["推薦","འོས་སྦྱོར","Picks","おすすめ","Sélection","Sugerencias","Empfohlen","Рекомендации","추천"],
  "收藏": ["收藏","ཉར་ཚགས","Favorites","お気に入り","Favoris","Favoritos","Favoriten","Избранное","즐겨찾기"],
  "0 条待发": ["0 則待發","0 སྐུར་རྒྱུ","0 pending","未送信 0 件","0 en attente","0 pendientes","0 ausstehend","В очереди 0","전송 대기 0건"],
  "1 条待发": ["1 則待發","1 སྐུར་རྒྱུ","1 pending","未送信 1 件","1 en attente","1 pendiente","1 ausstehend","В очереди 1","전송 대기 1건"],
  "重开 · 1 条": ["重開 · 1 則","སླར་ཕྱེ · 1","Reopen · 1","再開 · 1 件","Rouvert · 1","Reabrir · 1","Neu öffnen · 1","Открыто · 1","다시 열기 · 1건"],
  "已发 1 条": ["已發 1 則","1 བསྐུར","1 sent","送信済み 1 件","1 envoyé","1 enviado","1 gesendet","Отправлено 1","전송 완료 1건"],
  "仍为 1 条": ["仍為 1 則","ད་དུང་1","Still 1","1 件のまま","Toujours 1","Sigue en 1","Weiterhin 1","Всё ещё 1","여전히 1건"],
  "我的订单": ["我的訂單","ངའི་མངགས་ཐོ","My orders","注文履歴","Mes commandes","Mis pedidos","Bestellungen","Мои заказы","내 주문"],
  "粗体 18": ["粗體 18","ཡིག་སྦོམ་18","Bold 18","太字 18","Gras 18","Negrita 18","Fett 18","Жирный 18","굵게 18"],
  "订单标题": ["訂單標題","མངགས་ཐོའི་ཁ་བྱང","Order title","注文名","Titre commande","Título pedido","Bestelltitel","Имя заказа","주문 제목"],
  "收货地址": ["收貨地址","འབྱོར་གནས","Ship to","配送先","Livraison","Dirección","Lieferadresse","Адрес доставки","배송지"],
  "字号 16": ["字級 16","ཡིག་ཚད་16","Size 16","文字 16","Taille 16","Tamaño 16","Größe 16","Кегль 16","글자 16"],
  "首次采样": ["首次取樣","དཔེ་ལེན་1","Sample 1","初回測定","Mesure 1","Muestra 1","Messung 1","Замер 1","첫 측정"],
  "再次采样": ["再次取樣","སླར་ལེན","Resample","再測定","Remesurer","Repetir","Neu messen","Новый замер","재측정"],
  "待启动": ["待啟動","འགོ་སྒུག","Ready","開始待ち","Prêt","Listo","Bereit","Готово","시작 대기"],
  "采样中": ["取樣中","དཔེ་ལེན","Sampling","測定中","Mesure","Muestreo","Messung","Замер","측정 중"],
  "上传与下载": ["上傳與下載","ཡར་མར་གཏོང་ལེན","Upload + download","送受信","Envoi + réception","Subida y bajada","Up- und Download","Приём и отдача","업로드 및 다운로드"],
  "暂无记录": ["暫無紀錄","ཐོ་མེད","No records","記録なし","Aucun résultat","Sin registros","Keine Einträge","Нет записей","기록 없음"],
  "仅剩小林": ["僅剩小林","ཞའོ་ལིན་ཁོ་ན","Xiaolin only","小林のみ","Xiaolin seul","Solo Xiaolin","Nur Xiaolin","Только Сяолинь","샤오린만"],
  "正在呼入": ["正在來電","ཁ་པར་འབྱོར","Incoming call","着信中","Appel entrant","Llamada entrante","Eingehend","Входящий звонок","전화 수신 중"],
  "通话中": ["通話中","ཁ་བརྡ་བཞིན","In call","通話中","En ligne","En llamada","Im Gespräch","Разговор","통화 중"],
  "已结束": ["已結束","རྫོགས་ཟིན","Ended","終了","Terminé","Finalizada","Beendet","Завершено","종료됨"],
  "主题": ["主題","བརྗོད་གཞི","Topic","トピック","Sujet","Tema","Thema","Тема","주제"],
  "评论": ["評論","མཆན","Comment","コメント","Commentaire","Comentario","Kommentar","Комментарий","댓글"],
  "↳ 回复": ["↳ 回覆","↳ ལན","↳ Reply","↳ 返信","↳ Réponse","↳ Respuesta","↳ Antwort","↳ Ответ","↳ 답글"],
  "中国 +86": ["中國 +86","ཀྲུང་གོ་ +86","China +86","中国 +86","Chine +86","China +86","China +86","Китай +86","중국 +86"],
  "日本 +81": ["日本 +81","ཉི་ཧོང་ +81","Japan +81","日本 +81","Japon +81","Japón +81","Japan +81","Япония +81","일본 +81"],
  "法国 +33": ["法國 +33","ཧྥ་རན་སི་ +33","France +33","フランス +33","France +33","Francia +33","Frankreich +33","Франция +33","프랑스 +33"],
  "德国 +49": ["德國 +49","འཇར་མན་ +49","Germany +49","ドイツ +49","Allemagne +49","Alemania +49","Deutschland +49","Германия +49","독일 +49"],
  "检测中": ["檢測中","ཚོད་བཤེར","Checking","確認中","Vérification","Verificando","Prüfung","Проверка","검사 중"],
  "风险提示": ["風險提示","ཉེན་བརྡ","Risk alert","リスク警告","Alerte","Riesgo","Warnung","Риск","위험 경고"],
  "限制建议": ["限制建議","ཚད་བཀག་གྲོས","Proposed limits","制限の提案","Limites suggérées","Límites sugeridos","Empf. Grenzen","Ограничения","제한 권고"],
  "工作笔记": ["工作筆記","ལས་ཀའི་ཟིན་ཐོ","Work notes","仕事メモ","Notes de travail","Notas de trabajo","Arbeitsnotizen","Рабочие заметки","업무 메모"],
  "阅读清单": ["閱讀清單","ཀློག་ཐོ","Reading list","読書リスト","Liste de lecture","Lista de lectura","Leseliste","Для чтения","읽기 목록"],
  "表单": ["表單","རེའུ་མིག","Form","フォーム","Formulaire","Formulario","Formular","Форма","양식"],
  "遮挡 20": ["遮擋 20","20 བསྒྲིབ","Overlap 20","重なり 20","Masqué 20","Solape 20","Überlappt 20","Скрыто 20","겹침 20"],
  "上移 32": ["上移 32","ཡར་སྤོ་32","Up 32","上に 32","Monter 32","Subir 32","Hoch 32","Вверх 32","위로 32"],
  "置顶 · 删除": ["置頂 · 刪除","སྟེང་སྦྱར · སུབ","Pin · Delete","固定 · 削除","Épingler · Effacer","Fijar · Borrar","Anheften · Löschen","Закрепить · Удалить","고정 · 삭제"],
  "已置顶": ["已置頂","སྟེང་སྦྱར","Pinned","固定済み","Épinglé","Fijado","Angeheftet","Закреплено","고정됨"],
  "收件箱": ["收件匣","འབྱོར་སྒམ","Inbox","受信箱","Réception","Recibidos","Posteingang","Входящие","받은편지함"],
  "标题": ["標題","ཁ་བྱང","Title","タイトル","Titre","Título","Titel","Заголовок","제목"],
  "• 项目": ["• 項目","• ཚན","• Item","• 項目","• Élément","• Elemento","• Eintrag","• Пункт","• 항목"],
  "相册 · 拍摄": ["相簿 · 拍攝","པར་དེབ · པར་ལེན","Album · Camera","アルバム · 撮影","Album · Photo","Álbum · Cámara","Album · Kamera","Альбом · Камера","앨범 · 촬영"],
  "拍摄": ["拍攝","པར་ལེན","Capture","撮影","Capturer","Capturar","Aufnahme","Снять","촬영"],
  "取消": ["取消","དོར","Cancel","キャンセル","Annuler","Cancelar","Abbrechen","Отмена","취소"],
  "页面": ["頁面","ཤོག་ངོས","Page","ページ","Page","Página","Seite","Страница","페이지"],
  "原方法": ["原方法","སྔར་གྱི་ཐབས","Original","元のメソッド","Original","Original","Original","Оригинал","원본 메서드"],
  "补丁方法": ["修補方法","བཅོས་ཐབས","Patched","適用後","Modifié","Modificado","Gepatcht","Исправлено","패치 메서드"],
  "计时中": ["計時中","དུས་རྩི","Timing","計測中","Chrono","Cronómetro","Zeitmessung","Отсчёт","측정 중"],
  "暂停请求": ["暫停請求","སྐབས་འཇོག་ཞུ","Pause request","一時停止要求","Demande de pause","Pedir pausa","Pause anfordern","Запрос паузы","일시 중지 요청"],
  "已暂停": ["已暫停","སྐབས་བཞག","Paused","一時停止","En pause","En pausa","Pausiert","Пауза","일시 중지"],
  "实例": ["實例","དཔེ","Instance","インスタンス","Instance","Instancia","Instanz","Экземпляр","인스턴스"],
  "关联": ["關聯","འབྲེལ","Link","関連付け","Lier","Vincular","Verknüpfen","Связь","연결"],
  "搜索": ["搜尋","འཚོལ","Search","検索","Rechercher","Buscar","Suchen","Поиск","검색"],
  "节点 1·2": ["節點 1·2","ཚིགས་1·2","Nodes 1·2","ノード 1·2","Nœuds 1·2","Nodos 1·2","Knoten 1·2","Узлы 1·2","노드 1·2"],
  "首个编号": ["首個編號","ཨང་དང་པོ","First ID","初回 ID","Premier ID","Primer ID","Erste ID","Первый ID","첫 ID"],
  "序列递增": ["序號遞增","ཨང་འཕར","Increment","連番","Incrément","Secuencia","Fortlaufend","По порядку","순번 증가"],
  "测试宿主": ["測試宿主","ཚོད་ལྟའི་གནས","Test host","テストホスト","Hôte de test","Host de prueba","Testhost","Тестовый хост","테스트 호스트"],
  "场景已连接": ["場景已連線","ཡུལ་མཐུད་ཟིན","Scene connected","シーン接続済み","Scène connectée","Escena conectada","Szene verbunden","Сцена связана","장면 연결됨"],
  "空白窗口": ["空白視窗","སྒེའུ་ཁུང་སྟོང","Blank window","空のウィンドウ","Fenêtre vide","Ventana vacía","Leeres Fenster","Пустое окно","빈 창"],
  "停止": ["停止","མཚམས་འཇོག","Stop","停止","Arrêter","Detener","Stopp","Стоп","중지"],
  "0 个任务": ["0 個任務","ལས་ཀ་0","0 tasks","タスク 0 件","0 tâches","0 tareas","0 Aufgaben","0 задач","작업 0개"],
  "任务 A": ["任務 A","ལས་ཀ A","Task A","タスク A","Tâche A","Tarea A","Aufgabe A","Задача A","작업 A"],
  "仍为 1 个": ["仍為 1 個","ད་དུང་1","Still 1","1 件のまま","Toujours 1","Sigue en 1","Weiterhin 1","Всё ещё 1","여전히 1개"],
  "可用": ["可用","སྤྱོད་རུང","Available","利用可","Disponible","Disponible","Verfügbar","Доступно","사용 가능"],
  "已授权": ["已授權","དབང་སྤྲད","Authorized","許可済み","Autorisé","Autorizado","Autorisiert","Разрешено","승인됨"],
  "预览": ["預覽","སྔོན་ལྟ","Preview","プレビュー","Aperçu","Vista previa","Vorschau","Просмотр","미리보기"],
  "回放": ["回放","སླར་གཏོང","Replay","再生","Relecture","Repetición","Wiedergabe","Повтор","재생"],
  "详情入口": ["詳情入口","ཞིབ་ཕྲའི་སྒོ","Open details","詳細へ","Voir détails","Ver detalles","Zu Details","К деталям","상세 열기"],
  "上移中": ["上移中","ཡར་སྤོ","Moving up","上昇中","Montée","Subiendo","Aufwärts","Вверх","위로 이동 중"],
  "半屏详情": ["半屏詳情","ཕྱེད་ངོས་ཞིབ་ཕྲ","Half sheet","半画面詳細","Demi-écran","Media pantalla","Halbe Ansicht","Полуэкран","반 화면 상세"],
  "上界 3": ["上限 3","ཚད་3","Limit 3","上限 3","Borne 3","Límite 3","Grenze 3","Предел 3","상한 3"],
  "下标 2": ["索引 2","ཨང་2","Index 2","添字 2","Indice 2","Índice 2","Index 2","Индекс 2","인덱스 2"],
  "重点": ["重點","གནད་འགག","Key point","要点","Point clé","Clave","Kernpunkt","Главное","핵심"],
  "查看详情": ["檢視詳情","ཞིབ་ཕྲ་ལྟ","See details","詳細を見る","Voir détails","Ver detalles","Details ansehen","Подробнее","상세 보기"],
  "视图": ["檢視","མཐོང་ངོས","View","ビュー","Vue","Vista","Ansicht","Вид","뷰"],
  "截取范围": ["擷取範圍","བཅད་ཁུལ","Crop area","切取範囲","Zone de capture","Área de captura","Ausschnitt","Область","캡처 영역"],
  "截图": ["螢幕截圖","བརྙན་པར","Screenshot","画面保存","Capture","Captura","Screenshot","Снимок","스크린샷"],
  "链接文本": ["連結文字","སྦྲེལ་ཡིག","Link text","リンク文字","Texte du lien","Texto del enlace","Linktext","Текст ссылки","링크 텍스트"],
  "主机名": ["主機名稱","གཙོ་འཁོར་མིང","Hostname","ホスト名","Nom d’hôte","Nombre de host","Hostname","Имя хоста","호스트명"],
  "帮助": ["說明","རོགས་རམ","Help","ヘルプ","Aide","Ayuda","Hilfe","Помощь","도움말"],
  "可拖动": ["可拖曳","འདྲུད་རུང","Draggable","移動可能","Déplaçable","Arrastrable","Verschiebbar","Можно двигать","드래그 가능"],
  "右侧停靠": ["靠右停駐","གཡས་འཇོག","Dock right","右端に固定","À droite","A la derecha","Rechts andocken","Справа","오른쪽 고정"],
  "我的": ["我的","ངའི","Me","マイページ","Profil","Mi perfil","Profil","Профиль","내 정보"],
  "示例时刻": ["範例時間","དཔེ་དུས","Sample time","時刻例","Heure témoin","Hora de ejemplo","Beispielzeit","Пример времени","예시 시각"],
  "9 时整": ["9 時整","ཆུ་ཚོད་9","9 o’clock","9 時ちょうど","9 h pile","Las 9 en punto","9 Uhr","Ровно 9","정각 9시"],
  "蓝卡": ["藍卡","བྱང་བུ་སྔོན","Blue card","青カード","Carte bleue","Tarjeta azul","Blaue Karte","Синяя карта","파란 카드"],
  "绿卡": ["綠卡","བྱང་བུ་ལྗང","Green card","緑カード","Carte verte","Tarjeta verde","Grüne Karte","Зелёная карта","초록 카드"],
  "紫卡": ["紫卡","བྱང་བུ་སྨུག","Purple card","紫カード","Carte violette","Tarjeta morada","Lila Karte","Лиловая карта","보라 카드"],
  "全部": ["全部","ཚང་མ","All","すべて","Tout","Todo","Alle","Все","전체"],
  "已找到": ["已找到","རྙེད་ཟིན","Found","検出済み","Trouvé","Encontrado","Gefunden","Найдено","찾음"],
  "蓝色标题": ["藍色標題","ཁ་བྱང་སྔོན","Blue title","青の見出し","Titre bleu","Título azul","Blauer Titel","Синий заголовок","파란 제목"],
  "未找到": ["未找到","མ་རྙེད","Not found","未検出","Introuvable","No encontrado","Nicht gefunden","Не найдено","찾지 못함"],
  "仅蜂窝": ["僅行動網路","འགུལ་དྲ་ཁོ་ན","Cellular only","モバイルのみ","Mobile seul","Solo móvil","Nur Mobilfunk","Только сотовая","셀룰러만"],
  "不可达": ["無法連線","མཐུད་མི་ཐུབ","Unreachable","接続不可","Injoignable","Inaccesible","Nicht erreichbar","Недоступно","연결 불가"],
  "可达": ["可連線","མཐུད་ཐུབ","Reachable","接続可","Joignable","Accesible","Erreichbar","Доступно","연결 가능"],
  "回调队列": ["回呼佇列","ཕྱིར་འབོད་གྲལ","Callback queue","コールバック列","File de rappels","Cola de llamadas","Rückrufliste","Очередь вызовов","콜백 큐"],
  "选择操作": ["選擇操作","བྱ་བ་འདེམ","Choose action","操作を選択","Choisir l’action","Elegir acción","Aktion wählen","Выбрать действие","작업 선택"],
  "保存 · 取消": ["儲存 · 取消","ཉར · དོར","Save · Cancel","保存 · 取消","Sauver · Annuler","Guardar · Cancelar","Sichern · Abbruch","Сохранить · Отмена","저장 · 취소"],
  "保存回调": ["儲存回呼","ཉར་ཕྱིར་འབོད","Save callback","保存時の処理","Rappel de sauvegarde","Retorno al guardar","Speicherrückruf","При сохранении","저장 콜백"],
  "请输入反馈": ["請輸入意見","བསམ་འཆར་འཇུག","Enter feedback","ご意見を入力","Votre avis","Tu opinión","Feedback eingeben","Введите отзыв","의견 입력"],
  "字体偏小": ["字型偏小","ཡིག་ཆུང","Small font","文字が小さい","Police petite","Letra pequeña","Kleine Schrift","Мелкий шрифт","작은 글꼴"],
  "两行正文": ["兩行正文","ཡིག་ཕྲེང་གཉིས","Two lines","本文 2 行","Deux lignes","Dos líneas","Zwei Zeilen","Две строки","본문 두 줄"],
  "准备": ["準備","གྲ་སྒྲིག","Ready","準備","Prêt","Listo","Bereit","Готово","준비"],
  "操作提示": ["操作提示","བྱ་བའི་བརྡ","Action hint","操作案内","Conseil","Indicación","Hinweis","Подсказка","작업 안내"],
  "0.25 秒": ["0.25 秒","སྐར་ཆ་0.25","0.25 s","0.25 秒","0,25 s","0,25 s","0,25 s","0,25 с","0.25초"],
  "根对象": ["根物件","རྩ་བའི་དངོས","Root object","ルートオブジェクト","Objet racine","Objeto raíz","Stammobjekt","Корневой объект","루트 객체"],
  "订单上下文": ["訂單情境","མངགས་ཐོའི་གནས","Order context","注文の状況","Contexte d’achat","Contexto de pedido","Bestellkontext","Контекст заказа","주문 컨텍스트"],
  "未询问": ["尚未詢問","མ་དྲིས","Not asked","未確認","Non demandé","Sin solicitar","Nicht gefragt","Нет запроса","미요청"],
  "请求中": ["請求中","ཞུ་བཞིན","Requesting","要求中","Demande","Solicitando","Anfrage","Запрос","요청 중"],
  "已允许": ["已允許","ཆོག་མཆན་ཐོབ","Allowed","許可済み","Autorisé","Permitido","Erlaubt","Разрешено","허용됨"],
  "保存成功": ["儲存成功","ཉར་ཟིན","Saved","保存済み","Enregistré","Guardado","Gespeichert","Сохранено","저장됨"],
  "日间": ["日間","ཉིན་མོ","Day","昼","Jour","Día","Tag","День","낮"],
  "夜间": ["夜間","མཚན་མོ","Night","夜","Nuit","Noche","Nacht","Ночь","밤"],
  "文章列表": ["文章清單","རྩོམ་ཐོ","Articles","記事一覧","Articles","Artículos","Artikel","Статьи","글 목록"],
  "两个参数": ["兩個參數","ཞུགས་གྲངས་2","2 parameters","引数 2 個","2 paramètres","2 parámetros","2 Parameter","2 параметра","매개변수 2개"],
  "响应": ["回應","ལན","Response","応答","Réponse","Respuesta","Antwort","Ответ","응답"],
  "缓存命中": ["快取命中","གསོག་ཉར་རྙེད","Cache hit","キャッシュ命中","En cache","En caché","Cachetreffer","Из кэша","캐시 적중"],
  "计划": ["計畫","འཆར་གཞི","Plan","計画","Plan","Plan","Plan","План","계획"],
  "开发": ["開發","གསར་སྤེལ","Development","開発","Développement","Desarrollo","Entwicklung","Разработка","개발"],
  "开发中": ["開發中","གསར་སྤེལ་བཞིན","In development","開発中","En cours","En desarrollo","In Arbeit","В разработке","개발 중"],
  "菜单": ["選單","འདེམ་ཐོ","Menu","メニュー","Menu","Menú","Menü","Меню","메뉴"],
  "已选择": ["已選取","བདམས་ཟིན","Selected","選択済み","Sélectionné","Elegido","Ausgewählt","Выбрано","선택됨"],
  "6 月 2 日": ["6 月 2 日","ཟླ་6 ཚེས་2","Jun 2","6月2日","2 juin","2 jun","2. Juni","2 июня","6월 2일"],
  "6 月 3 日": ["6 月 3 日","ཟླ་6 ཚེས་3","Jun 3","6月3日","3 juin","3 jun","3. Juni","3 июня","6월 3일"],
  "6 月 7 日": ["6 月 7 日","ཟླ་6 ཚེས་7","Jun 7","6月7日","7 juin","7 jun","7. Juni","7 июня","6월 7일"],
  "13 日": ["13 日","ཚེས་13","Day 13","13日","Le 13","Día 13","Tag 13","13-е","13일"],
  "20 日": ["20 日","ཚེས་20","Day 20","20日","Le 20","Día 20","Tag 20","20-е","20일"],
  "第 2 秒": ["第 2 秒","སྐར་ཆ་2","2 s","2 秒","2 s","2 s","2 s","2 с","2초"],
  "场景 B": ["場景 B","ཡུལ་ B","Scene B","シーン B","Scène B","Escena B","Szene B","Сцена B","장면 B"],
  "B 写入": ["B 寫入","B འབྲི","B writes","B 書込","B écrit","B escribe","B schreibt","B пишет","B 쓰기"],
  "第 1 页": ["第 1 頁","ཤོག་1","Page 1","1 ページ","Page 1","Página 1","Seite 1","Стр. 1","1페이지"],
  "下标 0": ["索引 0","ཨང་0","Index 0","添字 0","Indice 0","Índice 0","Index 0","Индекс 0","인덱스 0"],
  "✓ 工作笔记": ["✓ 工作筆記","✓ ལས་ཀའི་ཟིན་ཐོ","✓ Work notes","✓ 仕事メモ","✓ Notes de travail","✓ Notas de trabajo","✓ Arbeitsnotizen","✓ Рабочие заметки","✓ 업무 메모"],
  "# 标题": ["# 標題","# ཁ་བྱང","# Title","# タイトル","# Titre","# Título","# Titel","# Заголовок","# 제목"],
  "准备目标服务的证书集合": ["準備目標服務的證書集合","ཞབས་ཞུའི་དཔང་ཡིག་གྲ་སྒྲིག","Prepare service certificates","サービス証明書を準備","Préparer les certificats du service","Preparar certificados del servicio","Dienstzertifikate vorbereiten","Подготовить сертификаты сервиса","서비스 인증서 준비"],
  "按证书集合创建安全策略": ["按證書集合建立安全策略","དཔང་ཡིག་གི་སྲིད་ཇུས་བཟོ།","Create policy from certificates","証明書からポリシー作成","Créer la règle à partir des certificats","Crear política con certificados","Richtlinie aus Zertifikaten erstellen","Политика по сертификатам","인증서로 정책 생성"],
  "会话使用证书固定与域名校验": ["工作階段使用證書固定與域名校驗","དཔང་ཡིག་ངེས་འཛིན་དང་ཁོངས་མིང་ཞིབ་བཤེར།","Certificate pinning and domain checks on","証明書固定とドメイン検証が有効","Certificat épinglé et domaine vérifié","Certificado fijado y dominio validado","Zertifikat fixiert, Domain geprüft","Сертификат закреплён, домен проверен","인증서 고정 및 도메인 검증 사용"],
  "当前未选中": ["當前未選中","བདམས་མེད།","Unchecked","未選択","Décoché","Sin marcar","Nicht markiert","Не отмечено","선택 안 됨"],
  "当前已选中": ["當前已選中","བདམས་ཟིན།","Checked","選択済み","Coché","Marcado","Markiert","Отмечено","선택됨"],
  "选中 6 月 1 日": ["選中 6 月 1 日","ཟླ་ 6 ཚེས་ 1 བདམས།","June 1 selected","6月1日を選択","Sélection du 1 juin","Elegido el 1 de junio","1. Juni gewählt","Выбрано 1 июня","6월 1일 선택"],
  "选中 6 月 2 日": ["選中 6 月 2 日","ཟླ་ 6 ཚེས་ 2 བདམས།","June 2 selected","6月2日を選択","Sélection du 2 juin","Elegido el 2 de junio","2. Juni gewählt","Выбрано 2 июня","6월 2일 선택"],
  "选中 6 月 3 日": ["選中 6 月 3 日","ཟླ་ 6 ཚེས་ 3 བདམས།","June 3 selected","6月3日を選択","Sélection du 3 juin","Elegido el 3 de junio","3. Juni gewählt","Выбрано 3 июня","6월 3일 선택"],
  "当前选项 · 快递": ["當前選項 · 快遞","མྱུར་སྐྱེལ་བདམས།","Express delivery selected","宅配を選択","Livraison express choisie","Envío urgente elegido","Expressversand gewählt","Выбрана доставка","택배 선택"],
  "当前选项 · 自提": ["當前選項 · 自提","རང་ལེན་བདམས།","Pickup selected","店頭受取を選択","Retrait choisi","Recogida elegida","Abholung gewählt","Выбран самовывоз","직접 수령 선택"],
  "输入示例硬件标识": ["輸入範例硬體識別碼","སྲ་ཆས་ཀྱི་དཔེའི་ ID འཇུག","Enter sample hardware ID","ハードウェア ID の例を入力","Saisir un ID matériel de test","Introducir ID de hardware de ejemplo","Beispiel-Hardware-ID eingeben","Введите пример ID устройства","예시 하드웨어 ID 입력"],
  "已匹配到设备名称": ["已匹配到設備名稱","སྒྲིག་ཆས་མིང་རྙེད།","Device name matched","機器名が一致","Nom d’appareil trouvé","Nombre encontrado","Gerätename gefunden","Имя устройства найдено","기기 이름 일치"],
  "保留未收录的标识": ["保留未收錄的識別碼","མ་ཐོ་འགོད་པའི་ ID ཉར།","Keep unlisted ID","未登録の ID を保持","Garder l’ID inconnu","Conservar ID desconocido","Unbekannte ID behalten","Сохранить неизвестный ID","미등록 ID 유지"],
  "导航栈深度 1": ["導覽堆疊深度 1","ཁ་ཕྱོགས་བརྩེགས་རིམ་གཏིང་ཚད་ 1","Navigation stack depth 1","ナビゲーションスタックの深さ1","Pile de navigation de profondeur 1","Profundidad de pila de navegación 1","Navigationsstapel der Tiefe 1","Глубина стека навигации 1","탐색 스택 깊이 1"],
  "导航栈深度 2": ["導覽堆疊深度 2","ཁ་ཕྱོགས་བརྩེགས་རིམ་གཏིང་ཚད་ 2","Navigation stack depth 2","ナビゲーションスタックの深さ2","Pile de navigation de profondeur 2","Profundidad de pila de navegación 2","Navigationsstapel der Tiefe 2","Глубина стека навигации 2","탐색 스택 깊이 2"],
  "使用应用沙盒的临时目录": ["使用應用沙盒的臨時目錄","གནས་སྐབས་སྣོད་སྤྱོད།","Use sandbox temp folder","サンドボックスの一時領域を使用","Dossier temporaire du bac à sable","Carpeta temporal aislada","Temporärer Sandbox-Ordner","Временная папка песочницы","샌드박스 임시 폴더 사용"],
  "目标子目录为 Previews": ["目標子目錄為 Previews","དམིགས་སྣོད་ Previews","Target folder Previews","保存先は Previews","Sous-dossier Previews","Subcarpeta Previews","Zielordner Previews","Подпапка Previews","대상 폴더 Previews"],
  "创建成功后才可写入预览文件": ["建立成功後才可寫入預覽檔案","སྣོད་བཟོས་རྗེས་སྔོན་ལྟ་ཉར།","Create folder before writing previews","作成成功後にプレビュー保存","Créer le dossier avant l’aperçu","Crear carpeta antes de guardar","Erst Ordner anlegen, dann speichern","Сначала создайте папку","폴더 생성 후 미리보기 저장"],
  "示例内存库中暂无记录": ["範例記憶體庫中暫無記錄","དཔེ་མཛོད་སྟོང་པ།","Sample memory database empty","サンプルのメモリ DB は空","Base de test en mémoire vide","Base en memoria vacía","Speicherdatenbank leer","База в памяти пуста","예시 메모리 DB 비어 있음"],
  "写入第一条记录，等待事务结果": ["寫入第一條記錄，等待交易結果","ཐོ་དང་པོ་བྲིས། འབྲས་བུར་སྒུག","First row written, transaction pending","1件目を書き込み、結果待ち","Première ligne écrite, transaction en cours","Primera fila escrita, pendiente","Erste Zeile geschrieben, Abschluss offen","Первая запись внесена, ждём итог","첫 레코드 작성, 트랜잭션 대기"],
  "事务成功，保留第一条记录": ["交易成功，保留第一條記錄","ལེགས་འགྲུབ། ཐོ་དང་པོ་ཉར།","Committed, first row kept","確定して1件目を保持","Transaction validée, première ligne conservée","Confirmado, primera fila guardada","Bestätigt, erste Zeile bleibt","Первая запись сохранена","커밋 완료, 첫 레코드 유지"],
  "第二次操作失败，仍有一条记录": ["第二次操作失敗，仍有一條記錄","ཐེངས་གཉིས་པ་ཕམ། ཐོ་གཅིག་ལྷག","Second operation failed, one row remains","2回目は失敗、1件残存","Deuxième échec, une ligne reste","Segundo intento fallido, queda una fila","Zweiter Vorgang fehlgeschlagen, eine Zeile bleibt","Вторая операция не удалась, осталась одна запись","두 번째 작업 실패, 한 건 유지"],
  "选中 12 日": ["選中 12 日","ཚེས་ 12 བདམས།","Day 12 selected","12日を選択","Jour 12 sélectionné","Día 12 elegido","Tag 12 gewählt","Выбрано 12 число","12일 선택"],
  "选中 13 日": ["選中 13 日","ཚེས་ 13 བདམས།","Day 13 selected","13日を選択","Jour 13 sélectionné","Día 13 elegido","Tag 13 gewählt","Выбрано 13 число","13일 선택"],
  "选中 20 日": ["選中 20 日","ཚེས་ 20 བདམས།","Day 20 selected","20日を選択","Jour 20 sélectionné","Día 20 elegido","Tag 20 gewählt","Выбрано 20 число","20일 선택"],
  "本月 1 日为周日": ["本月 1 日為週日","ཚེས་ 1 ཉི་མ།","Month starts on Sunday, day 1","1日は日曜日","Le 1er est un dimanche","El día 1 es domingo","Der 1. ist Sonntag","1-е — воскресенье","1일은 일요일"],
  "同一天改排到第七列": ["同一天改排到第七列","ཉིན་དེ་ཀ་བ་ 7 པར་སྤོས།","Same day moves to column 7","同じ日を7列目へ","Même jour en colonne 7","Mismo día en columna 7","Gleicher Tag in Spalte 7","Тот же день в столбце 7","같은 날을 7열로 이동"],
  "单行标题": ["單行標題","ཁ་བྱང་ཐིག་གཅིག","Single-line title","1行のタイトル","Titre sur une ligne","Título en una línea","Einzeiliger Titel","Заголовок в одну строку","한 줄 제목"],
  "显示返回按钮": ["顯示返回按鈕","ཕྱིར་ལོག་མཐེབ་སྟོན།","Show Back button","戻るボタンを表示","Afficher Retour","Mostrar Volver","Zurück-Taste anzeigen","Показать «Назад»","뒤로 버튼 표시"],
  "组合主副标题": ["組合主副標題","ཁ་བྱང་གཙོ་ཕལ་སྦྱོར།","Title and subtitle","タイトルと副題","Titre et sous-titre","Título y subtítulo","Titel und Untertitel","Заголовок и подзаголовок","제목과 부제목 결합"],
  "配置验证会话": ["配置驗證工作階段","ཞིབ་བཤེར་གླེང་མོལ་སྒྲིག","Set up verification session","認証セッション設定","Configurer la vérification","Configurar verificación","Prüfsitzung einrichten","Настроить сеанс проверки","인증 세션 설정"],
  "等待结果": ["等待結果","འབྲས་བུར་སྒུག","Awaiting result","結果待ち","Résultat en attente","Esperando resultado","Ergebnis ausstehend","Ждём результат","결과 대기"],
  "业务端仍需核验": ["業務端仍需核驗","ལས་སྒོའི་ཞིབ་བཤེར་དགོས།","Host verification still needed","サービス側の確認が必要","Validation de l’hôte requise","Falta validar en la aplicación","Hostprüfung noch nötig","Нужна проверка на стороне сервиса","서비스 측 확인 필요"],
  "示例段落中「已发货」带粗体标记": ["範例段落中「已出貨」帶粗體標記","«བསྐུར་ཟིན» ཡིག་སྦོམ།","“Shipped” is marked bold","「発送済み」は太字","« Expédié » en gras","«Enviado» en negrita","„Versandt“ fett markiert","«Отправлено» выделено жирным","‘발송됨’ 굵게 표시"],
  "移除标记，保留段落正文": ["移除標記，保留段落正文","རྟགས་བསུབ། ཡི་གེ་ཉར།","Remove markup, keep text","タグを除去して本文を保持","Retirer les balises, garder le texte","Quitar etiquetas y conservar texto","Markierung entfernt, Text bleibt","Теги удалены, текст сохранён","태그 제거, 본문 유지"],
  "调用方用空字符串兜底": ["調用方用空字串兜底","ཡིག་ཕྲེང་སྟོང་པ་སྤྱོད།","Caller falls back to empty string","呼び出し側で空文字を使用","Chaîne vide par défaut","Cadena vacía por defecto","Leerer String als Ersatz","Пустая строка по умолчанию","호출 측에서 빈 문자열 대체"],
  "只显示照片": ["只顯示照片","པར་ཁོ་ན།","Photos only","写真のみ","Photos seules","Solo fotos","Nur Fotos","Только фото","사진만"],
  "只显示视频": ["只顯示影片","བརྙན་ཁོ་ན།","Videos only","動画のみ","Vidéos seules","Solo vídeos","Nur Videos","Только видео","동영상만"],
  "同时展示照片和视频": ["同時展示照片和影片","པར་དང་བརྙན།","Photos and videos","写真と動画","Photos et vidéos","Fotos y vídeos","Fotos und Videos","Фото и видео","사진과 동영상"],
  "视图等待数据源": ["檢視等待資料源","གཞི་གྲངས་ཁུངས་སྒུག","View awaits data source","データソース待ち","En attente de la source","Esperando origen de datos","Warte auf Datenquelle","Ожидание источника данных","데이터 소스 대기"],
  "通过管理器展示媒体": ["通過管理器展示媒體","འཛིན་སྐྱོང་ཆས་ནས་སྨྱན་བྱད་སྟོན།","Show media via manager","管理機能からメディア表示","Médias via le gestionnaire","Mostrar medios desde el gestor","Medien über Manager anzeigen","Медиа через диспетчер","관리자로 미디어 표시"],
  "配置共享键盘管理器": ["配置共享鍵盤管理器","མཉམ་སྤྱོད་མཐེབ་གཞོང་སྒྲིག","Set up shared keyboard manager","共通キーボード管理を設定","Configurer le gestionnaire de clavier","Configurar gestor de teclado","Tastaturmanager einrichten","Настроить общий менеджер клавиатуры","공유 키보드 관리자 설정"],
  "键盘与输入框保留 12 pt 间距": ["鍵盤與輸入框保留 12 pt 間距","མཐེབ་གཞོང་བར་ཐག་ 12 pt","Keyboard gap 12 pt","キーボード間隔 12 pt","Écart clavier 12 pt","Margen de teclado 12 pt","Tastaturabstand 12 pt","Отступ от клавиатуры 12 pt","키보드 간격 12 pt"],
  "允许点击输入框外部收起键盘": ["允許點擊輸入框外部收起鍵盤","ཕྱི་ལ་ནོན་ནས་མཐེབ་གཞོང་སྦ།","Tap outside to hide keyboard","枠外タップでキーボードを閉じる","Toucher ailleurs pour masquer le clavier","Toca fuera para ocultar el teclado","Außen tippen, Tastatur ausblenden","Коснитесь вне поля, чтобы скрыть клавиатуру","바깥쪽 탭으로 키보드 닫기"],
  "准备上传的图片": ["準備上傳的圖片","པར་ཡར་འཇུག་གྲ་སྒྲིག","Prepare image for upload","送信画像を準備","Préparer l’image à envoyer","Preparar imagen para subir","Bild zum Upload vorbereiten","Подготовить изображение","업로드할 이미지 준비"],
  "创建上传请求对象": ["建立上傳請求對象","ཡར་འཇུག་རེ་ཞུ་བཟོ།","Create upload request","アップロード要求作成","Créer la requête d’envoi","Crear solicitud de subida","Uploadanfrage erstellen","Создать запрос загрузки","업로드 요청 생성"],
  "上传时显示请求提示": ["上傳時顯示請求提示","ཡར་འཇུག་བརྡ་སྟོན།","Show upload indicator","送信中の案内を表示","Afficher l’envoi en cours","Indicar subida en curso","Uploadhinweis anzeigen","Показать ход отправки","업로드 안내 표시"],
  "卡片横滑 · 帐号登录": ["卡片橫滑 · 帳號登入","བྱང་བུ་འདྲུད། ཐོ་འཇུག","Swipe card · Sign in","カードスワイプ · ログイン","Balayer la carte · Connexion","Deslizar tarjeta · Acceso","Karte wischen · Anmelden","Смахнуть карточку · Вход","카드 스와이프 · 로그인"],
  "手机绑定、短信和图形验证码": ["手機綁定、簡訊和圖形驗證碼","ཁ་པར་སྦྲེལ། SMS དང་པར་རྟགས།","Link phone · SMS and image codes","電話連携 · SMS と画像認証","Associer le mobile · SMS et image","Vincular móvil · SMS e imagen","Telefon verknüpfen · SMS und Bildcode","Привязка · СМС и код с картинки","휴대폰 연결 · 문자 및 이미지 인증"],
  "输入新密码并再次确认": ["輸入新密碼並再次確認","གསང་ཚིག་གསར་པ་ཐེངས་གཉིས་འཇུག","Enter new password twice","新パスワードを2回入力","Confirmer le nouveau mot de passe","Confirmar nueva contraseña","Neues Passwort bestätigen","Повторите новый пароль","새 비밀번호 두 번 입력"],
  "侧轨换位 · 帐号登录": ["側軌換位 · 帳號登入","ཟུར་ལྡེབ་བརྗེ། ཐོ་འཇུག","Swap sidebar · Sign in","サイドバー移動 · ログイン","Changer de côté · Connexion","Mover barra · Acceso","Seitenleiste wechseln · Anmelden","Смена панели · Вход","사이드바 이동 · 로그인"],
  "用户名、密码与确认密码": ["用戶名、密碼與確認密碼","སྤྱོད་མིང་དང་གསང་ཚིག་གཉིས།","Username, password and confirmation","ユーザー名・パスワード・確認","Identifiant, mot de passe et confirmation","Usuario, clave y confirmación","Nutzername, Passwort und Bestätigung","Имя, пароль и подтверждение","아이디, 비밀번호 및 확인"],
  "开发环境图标": ["開發環境圖示","གསར་སྤེལ་རྟགས།","Development icon","開発用アイコン","Icône de développement","Icono de desarrollo","Entwicklungssymbol","Значок разработки","개발 아이콘"],
  "测试环境图标": ["測試環境圖示","ཚོད་ལྟའི་རྟགས།","Test icon","テスト用アイコン","Icône de test","Icono de pruebas","Testsymbol","Значок тестирования","테스트 아이콘"],
  "正式构建使用 RELEASE 绶带": ["正式建置使用 RELEASE 綬帶","དངོས་སྤྱོད་ལ་ RELEASE རྟགས།","Production uses RELEASE ribbon","本番は RELEASE リボン","Ruban RELEASE en production","Cinta RELEASE en producción","Produktion mit RELEASE-Band","Выпуск с лентой RELEASE","배포 빌드에 RELEASE 리본"],
  "位移（−90，12），水平分量占优": ["位移（−90，12），水平分量佔優","(−90, 12) འཕྲེད་ཕྱོགས་གཙོ།","(−90, 12) mostly horizontal","(−90, 12) 横移動が優位","(−90, 12) surtout horizontal","(−90, 12) principalmente horizontal","(−90, 12) überwiegend horizontal","(−90, 12) по горизонтали","(−90, 12) 가로 우세"],
  "位移（8，60），垂直分量占优": ["位移（8，60），垂直分量佔優","(8, 60) གཞུང་ཕྱོགས་གཙོ།","(8, 60) mostly vertical","(8, 60) 縦移動が優位","(8, 60) surtout vertical","(8, 60) principalmente vertical","(8, 60) überwiegend vertikal","(8, 60) по вертикали","(8, 60) 세로 우세"],
  "位移（75，−8），水平分量占优": ["位移（75，−8），水平分量佔優","(75, −8) འཕྲེད་ཕྱོགས་གཙོ།","(75, −8) mostly horizontal","(75, −8) 横移動が優位","(75, −8) surtout horizontal","(75, −8) principalmente horizontal","(75, −8) überwiegend horizontal","(75, −8) по горизонтали","(75, −8) 가로 우세"],
  "位移（5，−60），垂直分量占优": ["位移（5，−60），垂直分量佔優","(5, −60) གཞུང་ཕྱོགས་གཙོ།","(5, −60) mostly vertical","(5, −60) 縦移動が優位","(5, −60) surtout vertical","(5, −60) principalmente vertical","(5, −60) überwiegend vertikal","(5, −60) по вертикали","(5, −60) 세로 우세"],
  "先显示缩略图占位": ["先顯示縮略圖預留位置","སྔོན་ལ་བསྡུས་པར་གནས་སྟོན།","Thumbnail placeholder first","まず仮サムネイルを表示","Miniature provisoire","Miniatura provisional","Zuerst Platzhalter","Сначала заглушка миниатюры","썸네일 자리 먼저 표시"],
  "缩略图分批就位": ["縮略圖分批就位","བསྡུས་པར་ཚན་ཁག་སྟོན།","Thumbnails load in batches","サムネイルを一括読込","Miniatures par lots","Miniaturas por lotes","Vorschaubilder in Gruppen","Миниатюры загружаются пакетами","썸네일 일괄 로드"],
  "复用单元格并更新图片": ["重用單元格並更新圖片","མིག་སྐྱར་སྤྱོད། པར་བརྗེ།","Reuse cell and update image","セルを再利用し画像更新","Réutiliser la cellule et actualiser l’image","Reutilizar celda y actualizar imagen","Zelle wiederverwenden, Bild ändern","Обновить фото в прежней ячейке","셀 재사용 및 이미지 갱신"],
  "等待图片和文本": ["等待圖片和文字","པར་དང་ཡི་གེ་སྒུག","Waiting for image and text","画像とテキストを待機","En attente de l’image et du texte","Esperando imagen y texto","Warte auf Bild und Text","Ожидание изображения и текста","이미지와 텍스트 대기"],
  "已替换占位内容": ["已替換預留內容","གནས་འཛིན་ནང་དོན་བརྗེས།","Placeholder replaced","プレースホルダーを置換","Contenu provisoire remplacé","Contenido provisional sustituido","Platzhalter ersetzt","Заполнитель заменён","자리표시자 교체됨"],
  "林晓 → 林": ["林曉 → 林","林晓 → 林","林晓 → 林","林晓 → 林","林晓 → 林","林晓 → 林","林晓 → 林","林晓 → 林","林晓 → 林"],
  "Jobs → J": ["Jobs → J","Jobs → J","Jobs → J","Jobs → J","Jobs → J","Jobs → J","Jobs → J","Jobs → J","Jobs → J"],
  "空昵称占位示意": ["空暱稱預留位置示意","མིང་སྟོང་པའི་ཚབ།","Empty nickname fallback","空の名前の代替表示","Pseudo vide par défaut","Alias vacío de reserva","Ersatz bei leerem Namen","Замена пустого имени","빈 닉네임 대체 표시"],
  "主标题来自视图模型": ["主標題來自檢視模型","ཁ་བྱང་དཔེ་གཞི་ནས་ལེན།","Title from view model","タイトルはビューモデル由来","Titre du modèle de vue","Título del modelo de vista","Titel aus dem ViewModel","Заголовок из модели вида","뷰 모델에서 제목 가져옴"],
  "副标题说明操作后果": ["副標題說明操作後果","ཁ་བྱང་ཕལ་པས་འབྲས་བུ་སྟོན།","Subtitle explains outcome","副題で操作結果を説明","Le sous-titre explique l’effet","El subtítulo explica el efecto","Untertitel erklärt Folgen","Подзаголовок поясняет результат","부제목에 결과 설명"],
  "宿主负责放置弹窗和遮罩": ["宿主負責放置彈窗和遮罩","ཉེར་སྤྱོད་ཀྱིས་འཕར་སྒེའུ་དང་ཁེབས་སྟོན།","Host places dialog and overlay","ホストがダイアログと背景を配置","L’hôte place le dialogue et le voile","La app coloca diálogo y fondo","Host platziert Dialog und Maske","Приложение размещает окно и фон","호스트가 팝업과 배경 배치"],
  "按钮可点击": ["按鈕可點擊","མཐེབ་གནོན་ཐུབ།","Button enabled","ボタン操作可能","Bouton actif","Botón activo","Taste aktiv","Кнопка активна","버튼 사용 가능"],
  "禁用状态": ["禁用狀態","བཀག་ཟིན།","Disabled","無効","Désactivé","Desactivado","Deaktiviert","Отключено","비활성화"],
  "高亮状态": ["高亮狀態","མངོན་གསལ།","Highlighted","強調表示","En surbrillance","Resaltado","Hervorgehoben","Подсвечено","강조됨"],
  "等待用户主动验证身份": ["等待用戶主動驗證身份","ཐོབ་ཐང་ཞིབ་བཤེར་སྒུག","Waiting for user authentication","本人認証の開始待ち","En attente d’authentification","Esperando autenticación","Warte auf Anmeldung","Ожидание подтверждения личности","사용자 인증 대기"],
  "示例系统验证界面": ["範例系統驗證界面","མ་ལག་ཞིབ་བཤེར་དཔེ།","Sample system authentication","システム認証の例","Exemple d’authentification système","Ejemplo de autenticación del sistema","Systemprüfung als Beispiel","Пример системной проверки","시스템 인증 예시"],
  "取消验证后仍不可查看": ["取消驗證後仍不可查看","ཕྱིར་འཐེན། བལྟ་མི་ཐུབ།","Cancelled, still locked","キャンセル後も閲覧不可","Annulé, accès bloqué","Cancelado, sigue bloqueado","Abgebrochen, weiter gesperrt","Отменено, доступ закрыт","취소 후에도 접근 불가"],
  "验证成功后由宿主打开相册": ["驗證成功後由宿主打開相冊","ཞིབ་བཤེར་རྗེས་པར་དེབ་ཁ་ཕྱེ།","Host opens album after verification","認証後にホストがアルバムを開く","L’hôte ouvre l’album après validation","La app abre el álbum tras validar","Host öffnet Album nach Prüfung","После проверки откроется альбом","인증 후 호스트가 앨범 열기"],
  "悬浮标签等待首轮数据": ["懸浮標籤等待首輪資料","ཐོག་མའི་གཞི་གྲངས་སྒུག","Badge waiting for first sample","初回計測待ち","Première mesure en attente","Esperando primera muestra","Warte auf erste Messung","Ожидание первого замера","첫 측정값 대기"],
  "示例上行 8 KB/s，下行 64 KB/s": ["範例上行 8 KB/s，下行 64 KB/s","↑ 8 KB/s · ↓ 64 KB/s","↑ 8 KB/s · ↓ 64 KB/s","↑ 8 KB/s · ↓ 64 KB/s","↑ 8 KB/s · ↓ 64 KB/s","↑ 8 KB/s · ↓ 64 KB/s","↑ 8 KB/s · ↓ 64 KB/s","↑ 8 KB/s · ↓ 64 KB/s","↑ 8 KB/s · ↓ 64 KB/s"],
  "示例上行 4 KB/s，下行 28 KB/s": ["範例上行 4 KB/s，下行 28 KB/s","↑ 4 KB/s · ↓ 28 KB/s","↑ 4 KB/s · ↓ 28 KB/s","↑ 4 KB/s · ↓ 28 KB/s","↑ 4 KB/s · ↓ 28 KB/s","↑ 4 KB/s · ↓ 28 KB/s","↑ 4 KB/s · ↓ 28 KB/s","↑ 4 KB/s · ↓ 28 KB/s","↑ 4 KB/s · ↓ 28 KB/s"],
  "准备接收回调": ["準備接收回呼","ཕྱིར་འབོད་གྲ་སྒྲིག","Ready for callback","コールバック待機","Prêt pour le rappel","Listo para devolución","Bereit für Callback","Готово к вызову","콜백 준비"],
  "传入示例值 42": ["傳入範例值 42","དཔེ་གྲངས་ 42 སྤྲོད།","Pass sample value 42","値 42 を渡す","Transmettre 42","Pasar valor 42","Wert 42 übergeben","Передать значение 42","예시 값 42 전달"],
  "接收方取得参数": ["接收方取得參數","ཞུ་གྲངས་འབྱོར།","Argument received","引数を受信","Paramètre reçu","Parámetro recibido","Parameter erhalten","Параметр получен","인수 수신"],
  "发现示例外设 A": ["發現範例周邊裝置 A","ཕྱི་ཆས་ A རྙེད།","Peripheral A found","周辺機器 A を検出","Périphérique A détecté","Periférico A detectado","Gerät A gefunden","Найдено устройство A","주변 기기 A 발견"],
  "等待蓝牙服务": ["等待藍牙服務","Bluetooth ཞབས་ཞུར་སྒུག","Waiting for Bluetooth service","Bluetooth サービス待ち","Attente du service Bluetooth","Esperando servicio Bluetooth","Warte auf Bluetooth-Dienst","Ожидание службы Bluetooth","Bluetooth 서비스 대기"],
  "特征可写入": ["特徵可寫入","ཁྱད་ཆོས་འབྲི་ཐུབ།","Writable characteristic","特性に書込可能","Caractéristique modifiable","Característica escribible","Merkmal beschreibbar","В характеристику можно писать","특성 쓰기 가능"],
  "设备返回示例应答": ["設備返回範例應答","སྒྲིག་ཆས་ཀྱི་ལན།","Sample device response","デバイス応答例","Réponse de l’appareil","Respuesta del dispositivo","Beispielantwort vom Gerät","Пример ответа устройства","기기 응답 예시"],
  "动画起点透明，模型层目标为 1": ["動畫起點透明，模型層目標為 1","ཐོག་མར་གསལ་ཐལ། དམིགས་ཚད་ 1","Transparent start, model target 1","透明から開始、モデル目標値 1","Départ transparent, cible 1","Inicio transparente, objetivo 1","Start transparent, Zielwert 1","Старт прозрачный, цель 1","투명 시작, 모델 목표 1"],
  "沿 opacity 关键路径变化": ["沿 opacity 關鍵路徑變化","opacity ལམ་ལྟར་བརྗེ།","Animate opacity key path","opacity キーパスを変化","Animer la propriété opacity","Animar ruta opacity","Schlüsselpfad opacity animieren","Изменение по пути opacity","opacity 키 경로 변경"],
  "经过 0.25 秒，图层完全可见": ["經過 0.25 秒，圖層完全可見","0.25 s རྗེས་ཆ་ཚང་མངོན།","Fully visible after 0.25 s","0.25 秒後に完全表示","Visible après 0.25 s","Visible tras 0.25 s","Nach 0.25 s ganz sichtbar","Полностью видно через 0.25 с","0.25초 후 완전히 표시"],
  "从指定的类开始查询": ["從指定的類開始查詢","བདམས་པའི་རིགས་ནས་འཚོལ།","Start at specified class","指定クラスから検索","Chercher dans la classe indiquée","Buscar desde la clase indicada","Bei gewählter Klasse starten","Поиск с указанного класса","지정 클래스에서 검색"],
  "UILabel 自身声明的文本属性": ["UILabel 自身聲明的文字屬性","UILabel · text","UILabel · text","UILabel · text","UILabel · text","UILabel · text","UILabel · text","UILabel · text","UILabel · text"],
  "UILabel 自身声明的字体属性": ["UILabel 自身聲明的字型屬性","UILabel · font","UILabel · font","UILabel · font","UILabel · font","UILabel · font","UILabel · font","UILabel · font","UILabel · font"],
  "基类声明需要另行枚举": ["基類聲明需要另行枚舉","རྩ་རིགས་ལོགས་སུ་འགྲེམ།","List base declarations separately","基底クラス宣言は別途列挙","Lister séparément la classe de base","Enumerar la clase base aparte","Basisklasse getrennt auflisten","Базовый класс перечислить отдельно","기본 클래스 선언 별도 열거"],
  "示例时间 10 时 08 分整": ["範例時間 10 時 08 分整","10:08:00","10:08:00","10:08:00","10:08:00","10:08:00","10:08:00","10:08:00","10:08:00"],
  "秒针指向第 1 秒": ["秒針指向第 1 秒","སྐར་ཆ་ 1","Hand at 1 s","秒針は 1 秒","Aiguille à 1 s","Aguja en 1 s","Zeiger bei 1 s","Стрелка на 1 с","초침 1초"],
  "秒针继续走过一格": ["秒針繼續走過一格","སྐར་ཆ་གཅིག་སྤོས།","Hand advances one tick","秒針が1目盛り進む","L’aiguille avance d’un cran","Avanza una marca","Zeiger rückt einen Strich vor","Стрелка на деление вперёд","초침 한 칸 전진"],
  "停止后不再更新指针": ["停止後不再更新指針","བཀག་རྗེས་མདའ་མི་འགུལ།","Hands stop updating","針の更新停止","Aiguilles arrêtées","Agujas detenidas","Zeiger stehen still","Стрелки остановлены","시계 바늘 정지"],
  "定位到 A 组": ["定位到 A 組","ཚོ་ཁག་ A","Group A","A グループ","Groupe A","Grupo A","Gruppe A","Группа A","A 그룹"],
  "定位到 L 组": ["定位到 L 組","ཚོ་ཁག་ L","Group L","L グループ","Groupe L","Grupo L","Gruppe L","Группа L","L 그룹"],
  "定位到 W 组": ["定位到 W 組","ཚོ་ཁག་ W","Group W","W グループ","Groupe W","Grupo W","Gruppe W","Группа W","W 그룹"],
  "允许发送验证码": ["允許發送驗證碼","ར་སྤྲོད་ཨང་རྟགས་གཏོང་ཆོག","Can send verification code","認証コードを送信可能","Envoi du code autorisé","Se puede enviar el código","Codeversand möglich","Можно отправить код","인증 코드 전송 가능"],
  "倒计时期间禁用按钮": ["倒計時期間禁用按鈕","གྲངས་ལྡོག་སྐབས་མཐེབ་གནོན་མི་ཐུབ།","Button disabled during countdown","カウント中はボタン無効","Bouton inactif pendant le décompte","Botón inactivo durante la cuenta atrás","Taste beim Countdown gesperrt","Кнопка отключена до конца отсчёта","카운트다운 중 버튼 비활성화"],
  "剩余 10 秒": ["剩餘 10 秒","སྐར་ཆ་ 10 ལྷག","10 s left","残り 10 秒","Encore 10 s","Quedan 10 s","Noch 10 s","Осталось 10 с","10초 남음"],
  "按钮重新可用": ["按鈕重新可用","མཐེབ་བསྐྱར་སྤྱོད་ཐུབ།","Button enabled again","ボタンが再度有効です","Bouton réactivé","Botón reactivado","Taste wieder aktiv","Кнопка снова активна","버튼 다시 활성화"],
  "示意输入为明文": ["示意輸入為明文","དཔེ་ཡིག་གསང་མེད།","Sample input in plain text","平文の入力例","Exemple en clair","Ejemplo en texto plano","Beispiel im Klartext","Пример открытого текста","예시 입력은 평문"],
  "密封状态示意": ["密封狀態示意","གསང་རྒྱ་བཏབ་པའི་དཔེ།","Sealed sample","封印状態の例","Exemple scellé","Ejemplo sellado","Versiegeltes Beispiel","Пример в закрытом виде","밀봉 상태 예시"],
  "还原原始内容": ["還原原始內容","ཐོག་མའི་ནང་དོན་སླར་གསོ།","Restore original content","元の内容を復元","Restaurer le contenu initial","Restaurar contenido original","Original wiederherstellen","Восстановить исходный текст","원본 내용 복원"],
  "并排展示两组日期选择器": ["並排展示兩組日期選擇器","ཚེས་འདེམས་གཉིས་མཉམ་སྟོན།","Two date pickers side by side","日付ピッカーを2つ並べる","Deux sélecteurs de date côte à côte","Dos selectores de fecha en paralelo","Zwei Datumswähler nebeneinander","Два календаря рядом","날짜 선택기 두 개 나란히 표시"],
  "起始日为 6 月 1 日": ["起始日為 6 月 1 日","འགོ་ཚེས་ཟླ་ 6 ཚེས་ 1","Start June 1","開始日 6月1日","Début le 1er juin","Inicio el 1 de junio","Beginn am 1. Juni","Начало 1 июня","시작일 6월 1일"],
  "结束日为 6 月 7 日": ["結束日為 6 月 7 日","མཇུག་ཚེས་ཟླ་ 6 ཚེས་ 7","End June 7","終了日 6月7日","Fin le 7 juin","Fin el 7 de junio","Ende am 7. Juni","Конец 7 июня","종료일 6월 7일"],
  "6 月 1 日至 7 日，包含首尾两天": ["6 月 1 日至 7 日，包含首尾兩天","ཟླ་ 6 ཚེས་ 1 ནས་ 7 བར་མགོ་མཇུག་ཚུད།","June 1–7 inclusive","6月1日〜7日（両日を含む）","Du 1er au 7 juin inclus","Del 1 al 7 de junio inclusive","1. bis 7. Juni einschließlich","1–7 июня включительно","6월 1~7일 양일 포함"],
  "示例字段为页码与加载状态": ["範例欄位為頁碼與載入狀態","ཤོག་ཨང་དང་འཇུག་སྟངས།","Page number and load status","ページ番号と読み込み状態","Numéro de page et état de chargement","Página y estado de carga","Seitenzahl und Ladestatus","Номер страницы и статус загрузки","페이지 번호와 로드 상태"],
  "page 字段保留数值 2": ["page 欄位保留數值 2","page གྲངས་ཀ་ 2 ཉར།","page keeps the number 2","page は数値 2 を保持","page garde le nombre 2","page conserva el número 2","page behält die Zahl 2","page хранит число 2","page는 숫자 2 유지"],
  "loaded 字段保留布尔值 true": ["loaded 欄位保留布林值 true","loaded ལ་ Boolean true ཉར།","loaded keeps the Boolean true","loaded は真偽値 true を保持","loaded garde le booléen true","loaded conserva el booleano true","loaded behält den Wert true (Bool)","loaded хранит логическое true","loaded는 불리언 true 유지"],
  "悬浮入口": ["懸浮入口","འཕྱོ་བའི་འཇུག་སྒོ།","Floating shortcut","フローティングボタン","Raccourci flottant","Acceso flotante","Schwebende Schaltfläche","Плавающая кнопка","플로팅 버튼"],
  "查看当前环境": ["查看當前環境","ད་ལྟའི་ཁོར་ཡུག་ལྟ།","View current environment","現在の環境を確認","Voir l’environnement actuel","Ver entorno actual","Aktuelle Umgebung anzeigen","Текущая среда","현재 환경 보기"],
  "查看日志列表": ["查看記錄清單","ཐོ་གཞུང་ལྟ།","View logs","ログ一覧を表示","Voir les journaux","Ver registros","Protokolle anzeigen","Список журналов","로그 목록 보기"],
  "示例应用版本 2.1": ["範例應用版本 2.1","དཔེ་མཚོན་མཉེན་ཆས་ 2.1","Sample app version 2.1","アプリの例はバージョン 2.1","Version d’exemple 2.1","Versión de ejemplo 2.1","Beispielversion 2.1","Пример версии 2.1","예시 앱 버전 2.1"],
  "示例内部构建号 42": ["範例內部建置號 42","ནང་ཁུལ་བཟོ་ཨང་ 42","Internal build 42","内部ビルド 42","Build interne 42","Compilación interna 42","Interner Build 42","Внутренняя сборка 42","내부 빌드 42"],
  "组合展示版本号与构建号": ["組合展示版本號與建置號","པར་གཞི་དང་བཟོ་ཨང་མཉམ་སྟོན།","Show version and build together","バージョンとビルドを併記","Afficher version et build","Mostrar versión y compilación","Version und Build zusammen","Версия и номер сборки","버전과 빌드 번호 함께 표시"],
  "列表展示「全部」「收藏」": ["清單展示「全部」「收藏」","ཚང་མ་དང་གཅེས་ཉར་སྟོན།","List shows All and Favorites","「すべて」と「お気に入り」を表示","Liste avec Tout et Favoris","Lista con Todo y Favoritos","Liste mit Alle und Favoriten","В списке «Все» и «Избранное»","전체와 즐겨찾기 표시"],
  "重新加载后增加「最近浏览」": ["重新載入後增加「最近瀏覽」","བསྐྱར་འཇུག་རྗེས་ཉེ་ཆར་བལྟས་པ་སྣོན།","Reload adds Recently viewed","再読み込みで「閲覧履歴」を追加","Recharger ajoute les vues récentes","Al recargar se añade el historial","Nach Neuladen mit Zuletzt angesehen","После обновления добавлены недавние","새로고침 후 최근 본 항목 추가"],
  "传入空数组，列表不再展示条目": ["傳入空陣列，清單不再展示條目","གྲལ་སྟོང་པས་ཐོ་གཞུང་སྟོང་།","Empty array clears list","空配列で一覧をクリア","Un tableau vide efface la liste","Un arreglo vacío borra la lista","Leeres Array leert die Liste","Пустой массив очищает список","빈 배열로 목록 비움"],
  "准备显示交易筛选区域": ["準備顯示交易篩選區域","ཉོ་ཚོང་འཚག་ཆས་གྲ་སྒྲིག","Prepare transaction filters","取引フィルターを準備","Préparer les filtres de transaction","Preparar filtros de transacciones","Transaktionsfilter vorbereiten","Подготовка фильтров операций","거래 필터 준비"],
  "组件内部组装交易类型": ["組件內部組裝交易類型","ལྷུ་ལག་ནས་ཉོ་ཚོང་རིགས་སྒྲིག","Component assembles transaction types","部品内で取引種別を構成","Le composant groupe les types d’opérations","El componente agrupa tipos de transacción","Komponente gruppiert Vorgangsarten","Компонент собирает типы операций","구성 요소에서 거래 유형 구성"],
  "不同交易类型分行展示": ["不同交易類型分行展示","ཉོ་ཚོང་རིགས་རེར་ཐིག་རེ།","One transaction type per row","取引の種類ごとに改行","Un type d’opération par ligne","Un tipo de transacción por fila","Eine Vorgangsart je Zeile","По типу операции на строку","거래 유형별로 한 줄씩 표시"],
  "初始状态": ["初始狀態","ཐོག་མའི་རྣམ་པ།","Initial state","初期状態","État initial","Estado inicial","Anfangszustand","Исходное состояние","초기 상태"],
  "超过刷新阈值": ["超過刷新閾值","གསར་སྒྱུར་མཚམས་བརྒལ།","Refresh threshold passed","更新のしきい値を超過","Seuil d’actualisation franchi","Umbral de actualización superado","Aktualisierungsschwelle überschritten","Порог обновления превышен","새로고침 기준 초과"],
  "圆点重新融合": ["圓點重新融合","ཚེག་རྣམས་སླར་འདྲེས།","Dots merge again","点が再び合流","Les points fusionnent à nouveau","Los puntos vuelven a unirse","Punkte verschmelzen wieder","Точки снова сливаются","점들이 다시 합쳐짐"],
  "拖动经过九宫格节点": ["拖動經過九宮格節點","དྲ་མིག་དགུའི་ཚེག་བརྒྱུད་འདྲུད།","Drag across the 3×3 grid","3×3 の点をなぞる","Glisser sur la grille 3×3","Arrastrar por la cuadrícula 3×3","Über das 3×3-Raster ziehen","Провести по сетке 3×3","3×3 격자 점을 따라 드래그"],
  "已连至中心节点": ["已連至中心節點","དཀྱིལ་ཚེག་ལ་མཐུད།","Center point connected","中央の点に接続","Point central relié","Punto central conectado","Mittelpunkt verbunden","Центр соединён","중앙 점 연결됨"],
  "记录轨迹顺序": ["記錄軌跡順序","ལམ་ཐིག་གོ་རིམ་འགོད།","Record path order","軌跡の順序を記録","Enregistrer l’ordre du tracé","Registrar el orden del trazo","Pfadreihenfolge speichern","Запись порядка точек","경로 순서 기록"],
  "A 的主窗口位于前台": ["A 的主視窗位於前台","A གཙོ་སྒེའུ་ཁུང་མདུན་དུ་ཡོད།","Main window of A in front","A のメインウィンドウが前面","Fenêtre principale de A au premier plan","Ventana principal de A al frente","Hauptfenster von A im Vordergrund","Главное окно A на переднем плане","A 기본 창이 맨 앞에 표시됨"],
  "B 的主窗口位于前台": ["B 的主視窗位於前台","B གཙོ་སྒེའུ་ཁུང་མདུན་དུ་ཡོད།","Main window of B in front","B のメインウィンドウが前面","Fenêtre principale de B au premier plan","Ventana principal de B al frente","Hauptfenster von B im Vordergrund","Главное окно B на переднем плане","B 기본 창이 맨 앞에 표시됨"],
  "少量热词放在同一行": ["少量熱詞放在同一行","ཚིག་ཚ་བོ་འགའ་ཐིག་གཅིག་ཏུ།","A few popular terms on one line","少数の人気語は1行に表示","Quelques termes populaires sur une ligne","Pocos términos populares en una fila","Wenige Suchbegriffe in einer Zeile","Пара популярных слов в строке","인기 검색어 몇 개를 한 줄에 표시"],
  "按标签宽度排列，空间不足时换行": ["按標籤寬度排列，空間不足時換行","རྟགས་ཀྱི་ཞེང་ལྟར་ཐིག་བརྗེ།","Wrap tags to fit their width","タグ幅に合わせて折り返す","Retour à la ligne selon la largeur des tags","Ajustar filas al ancho de las etiquetas","Umbruch nach Tag-Breite","Перенос по ширине меток","태그 너비에 맞춰 줄 바꿈"],
  "头部标题与热词区域一起展示": ["頭部標題與熱詞區域一起展示","འགོ་བརྗོད་དང་ཚིག་ཚ་བོ་མཉམ་སྟོན།","Show title and popular terms","見出しと人気語を表示","Afficher le titre et les termes populaires","Mostrar título y términos populares","Titel und beliebte Begriffe anzeigen","Заголовок и популярные запросы","제목과 인기 검색어 함께 표시"],
  "收藏图标": ["收藏圖示","གཅེས་ཉར་རིས་རྟགས།","Favorite icon","お気に入りアイコン","Icône Favoris","Icono de favoritos","Favoritensymbol","Значок избранного","즐겨찾기 아이콘"],
  "搜索图标": ["搜索圖示","འཚོལ་བཤེར་རིས་རྟགས།","Search icon","検索アイコン","Icône de recherche","Icono de búsqueda","Suchsymbol","Значок поиска","검색 아이콘"],
  "确认图标": ["確認圖示","གཏན་འཁེལ་རིས་རྟགས།","Confirm icon","確認アイコン","Icône de confirmation","Icono de confirmación","Bestätigungssymbol","Значок подтверждения","확인 아이콘"],
  "依次排列数字 1 和 2 的图片": ["依次排列數字 1 和 2 的圖片","ཨང་ 1 དང་ 2 རིམ་བཞིན་སྟོན།","Digit images 1 then 2","数字 1、2 の画像を順に表示","Images des chiffres 1 puis 2","Imágenes de 1 y luego 2","Ziffernbilder 1 und dann 2","Изображения цифр 1, затем 2","숫자 1과 2 이미지를 차례로 표시"],
  "小数点也由宿主提供图片": ["小數點也由宿主提供圖片","གཙོ་བདག་གིས་བཅུ་ཚེག་རིས་ཀྱང་སྤྲོད།","Host also supplies decimal point image","小数点の画像もホストが提供","L’hôte fournit aussi l’image du point décimal","La app aporta también la imagen decimal","Host liefert auch das Dezimalzeichen als Bild","Хост даёт и картинку разделителя","소수점 이미지도 호스트가 제공"],
  "五张图片按金额顺序展示": ["五張圖片按金額順序展示","དངུལ་འབོར་ལྟར་པར་ལྔ་སྒྲིག","Five images form the amount","5枚の画像で金額を表示","Cinq images forment le montant","Cinco imágenes forman el importe","Fünf Bilder ergeben den Betrag","Пять картинок составляют сумму","이미지 다섯 장으로 금액 표시"],
  "原始方向": ["原始方向","ཐོག་མའི་ཕྱོགས།","Original orientation","元の向き","Orientation initiale","Orientación original","Ausgangsrichtung","Исходное направление","원래 방향"],
  "顺时针四分之一圈": ["順時針四分之一圈","གཡས་སྐོར་ 90°","90° clockwise","時計回りに 90°","90° dans le sens horaire","90° en sentido horario","90° im Uhrzeigersinn","90° по часовой стрелке","시계 방향 90°"],
  "已旋转半圈": ["已旋轉半圈","སྐོར་བ་ཕྱེད།","Half turn","半回転","Demi-tour","Media vuelta","Halbe Drehung","Пол-оборота","반 바퀴 회전"],
  "顺时针四分之三圈": ["順時針四分之三圈","གཡས་སྐོར་ 270°","270° clockwise","時計回りに 270°","270° dans le sens horaire","270° en sentido horario","270° im Uhrzeigersinn","270° по часовой стрелке","시계 방향 270°"],
  "English": ["英語","དབྱིན་ཡིག","English","英語","Anglais","Inglés","Englisch","Английский","영어"],
  "日本語": ["日語","ཉི་ཧོང་སྐད།","Japanese","日本語","Japonais","Japonés","Japanisch","Японский","일본어"],
  "苹果 · 橙子": ["蘋果 · 橙子","ཀུ་ཤུ་དང་ཚ་ལུ་མ།","Apple / Orange","りんご／オレンジ","Pomme / Orange","Manzana / Naranja","Apfel / Orange","Яблоко / Апельсин","사과/오렌지"],
  "咖啡 · 牛奶": ["咖啡 · 牛奶","ཁོ་ཕི་དང་འོ་མ།","Coffee / Milk","コーヒー／牛乳","Café / Lait","Café / Leche","Kaffee / Milch","Кофе / Молоко","커피/우유"],
  "米饭 · 面条": ["米飯 · 面條","འབྲས་དང་ཐུག་པ།","Rice / Noodles","ご飯／麺","Riz / Nouilles","Arroz / Fideos","Reis / Nudeln","Рис / Лапша","밥/국수"],
  "图片就绪前显示占位": ["圖片就緒前顯示預留位置","པར་མ་རག་བར་གནས་འཛིན་སྟོན།","Placeholder until image is ready","画像の準備中は仮画像を表示","Espace réservé avant chargement","Marcador mientras se carga la imagen","Platzhalter, bis das Bild bereit ist","Заглушка до загрузки картинки","이미지 로드 전 임시 이미지 표시"],
  "展示加载结果": ["展示載入結果","འཇུག་འབྲས་སྟོན།","Show load result","読み込み結果を表示","Afficher le résultat du chargement","Mostrar resultado de carga","Ladeergebnis anzeigen","Показать результат загрузки","로드 결과 표시"],
  "资源缺失时回退": ["資源缺失時回退","ཐོན་ཁུངས་མེད་ན་ཚབ་སྤྱོད།","Fallback for missing resource","リソースがない場合は代替表示","Repli si la ressource manque","Alternativa si falta el recurso","Ersatz bei fehlender Ressource","Замена при отсутствии ресурса","리소스가 없으면 대체 표시"],
  "两个任务共用同一把锁": ["兩個任務共用同一把鎖","ལས་གཉིས་ལ་ཟྭ་གཅིག","Two tasks share one lock","2タスクでロックを共有","Deux tâches partagent un verrou","Dos tareas comparten un bloqueo","Zwei Tasks teilen eine Sperre","Две задачи делят одну блокировку","작업 두 개가 잠금 하나 공유"],
  "任务 A 正在修改数组": ["任務 A 正在修改陣列","ལས་ A གྲལ་བཅོས་བཞིན་ཡོད།","Task A is editing the array","タスク A が配列を編集中","La tâche A modifie le tableau","La tarea A modifica el arreglo","Task A bearbeitet das Array","Задача A меняет массив","작업 A가 배열 수정 중"],
  "同一时刻只有一个任务写入": ["同一時刻只有一個任務寫入","དུས་གཅིག་ལས་གཅིག་གིས་འབྲི།","Only one task writes at a time","同時に書き込めるのは1タスク","Une seule tâche écrit à la fois","Solo una tarea escribe a la vez","Nur ein Task schreibt zur selben Zeit","Одновременно пишет одна задача","한 번에 한 작업만 쓰기 가능"],
  "任务 B 获得锁后才能修改数组": ["任務 B 獲得鎖後才能修改陣列","ལས་ B ལ་ཟྭ་རག་རྗེས་གྲལ་བཅོས།","Task B edits the array only after locking","タスク B はロック取得後に配列を編集","B modifie le tableau après verrouillage","B modifica el arreglo tras obtener el bloqueo","B ändert das Array erst nach Sperre","B меняет массив после блокировки","작업 B는 잠금 획득 후 배열 수정"],
  "点击领取示例红包": ["點擊領取範例紅包","དཔེའི་ཤོག་དམར་ལེན་པར་ནོན།","Tap to collect a sample red packet","タップしてサンプルの紅包を受け取る","Touchez pour recevoir une enveloppe rouge","Toca para recoger un sobre rojo de muestra","Tippen, um einen roten Umschlag zu sammeln","Нажмите, чтобы взять красный конверт","탭하여 예시 홍바오 받기"],
  "红包正在落下": ["紅包正在落下","ཤོག་དམར་ལྷུང་བཞིན་ཡོད།","Red packets falling","紅包が降っています","Les enveloppes rouges tombent","Caen sobres rojos","Rote Umschläge fallen","Падают красные конверты","홍바오가 떨어지는 중"],
  "本轮领取 1 个": ["本輪領取 1 個","རེས་འདིར་ 1 བླངས།","Collected 1 this round","今回の獲得数 1","1 reçu ce tour","1 recogido esta ronda","1 in dieser Runde gesammelt","За раунд получен 1 конверт","이번 회차 1개 획득"],
  "新建系统控件": ["新建系統控制項","མ་ལག་གི་ཚོད་འཛིན་ཆ་ལག་གསར་བཟོ།","New system control","システムコントロールを作成","Nouveau contrôle système","Nuevo control del sistema","Neues Systemsteuerelement","Создан системный элемент управления","시스템 컨트롤 생성"],
  "已设置文字": ["已設定文字","ཡི་གེ་བཀོད་ཟིན།","Text set","テキストを設定済み","Texte défini","Texto definido","Text festgelegt","Текст задан","텍스트 설정됨"],
  "已应用主题色": ["已應用主題色","བརྗོད་གཞིའི་མདོག་སྤྱད་ཟིན།","Theme color applied","テーマカラーを適用","Couleur du thème appliquée","Color del tema aplicado","Designfarbe angewendet","Цвет темы применён","테마 색상 적용됨"],
  "长标题超出可见宽度": ["長標題超出可見寬度","ཁ་བྱང་ཞེང་ཚད་ལས་རིང་།","Title exceeds visible width","タイトルが表示幅を超過","Titre trop large","Título más ancho que el área visible","Titel breiter als der sichtbare Bereich","Заголовок шире видимой области","제목이 표시 너비 초과"],
  "显示中段文字": ["顯示中段文字","བར་གྱི་ཡི་གེ་སྟོན།","Middle text visible","中央部分を表示","Milieu du texte visible","Parte central visible","Mittlerer Text sichtbar","Видна середина текста","가운데 텍스트 표시"],
  "末尾衔接开头": ["末尾銜接開頭","མཇུག་དང་འགོ་མཐུད།","End loops to start","末尾から先頭につながる","Retour au début en boucle","El final enlaza con el inicio","Ende geht in Anfang über","Конец переходит в начало","끝에서 처음으로 연결"],
  "九宫格预览": ["九宮格預覽","དྲ་མིག་དགུའི་སྔོན་ལྟ།","3×3 grid preview","3×3 グリッドのプレビュー","Aperçu de la grille 3×3","Vista de cuadrícula 3×3","3×3-Rastervorschau","Просмотр сетки 3×3","3×3 격자 미리보기"],
  "选中第一张": ["選中第一張","པར་དང་པོ་བདམས།","First photo selected","1枚目を選択","Première photo sélectionnée","Primera foto seleccionada","Erstes Foto ausgewählt","Выбрано первое фото","첫 사진 선택됨"],
  "后续照片补位": ["後續照片補位","རྗེས་ཀྱི་པར་མདུན་དུ་སྤོ།","Later photos fill the gap","後続の写真を前に詰める","Les photos suivantes comblent le vide","Las fotos siguientes llenan el hueco","Weitere Fotos rücken nach","Остальные фото сдвигаются","다음 사진들이 빈칸을 채움"],
  "第一个标题对应推荐视图": ["第一個標題對應推薦檢視","ཁ་བྱང་དང་པོས་འོས་སྦྱོར་སྟོན།","First title shows recommendations","最初の見出しはおすすめを表示","Premier titre pour les suggestions","Primer título para recomendaciones","Erster Titel zeigt Empfehlungen","Первый заголовок для рекомендаций","첫 제목은 추천 화면에 연결"],
  "第二个标题对应收藏视图": ["第二個標題對應收藏檢視","ཁ་བྱང་གཉིས་པས་གཅེས་ཉར་སྟོན།","Second title shows favorites","2番目の見出しはお気に入りを表示","Deuxième titre pour les favoris","Segundo título para favoritos","Zweiter Titel zeigt Favoriten","Второй заголовок для избранного","두 번째 제목은 즐겨찾기에 연결"],
  "空的发件箱": ["空的發件箱","གཏོང་སྒམ་སྟོང་པ།","Empty outbox","送信トレイは空です","Boîte d’envoi vide","Bandeja de salida vacía","Postausgang leer","Исходящих нет","보낼 편지함 비어 있음"],
  "已写入本地队列": ["已寫入本地佇列","ས་གནས་བང་རིམ་དུ་བཀོད།","Saved to local queue","ローカルキューに保存済み","Ajouté à la file locale","Guardado en la cola local","Lokal eingereiht","В локальной очереди","로컬 대기열에 저장됨"],
  "重新打开仍有 1 条": ["重新打開仍有 1 條","བསྐྱར་ཕྱེ་རྗེས་ 1 ཡོད།","Still 1 item after reopening","開き直しても 1 件","Toujours 1 élément après réouverture","Queda 1 elemento al volver a abrir","Beim erneuten Öffnen noch 1 Eintrag","После открытия осталась 1 запись","다시 열어도 1건 유지"],
  "待发数归零": ["待發數歸零","གཏོང་བྱ་ 0","Nothing left to send","送信待ち 0 件","Aucun envoi en attente","Nada pendiente de envío","Keine ausstehenden Nachrichten","Ожидают отправки 0","전송 대기 0건"],
  "重复回执没有新增记录": ["重複回執沒有新增記錄","ལན་བསྐྱར་འབྱོར་ལ་ཐོ་གསར་མེད།","Duplicate receipt adds no record","重複した受信確認では記録を追加しない","Accusé en double, aucun ajout","Acuse repetido, sin nuevos registros","Doppelte Bestätigung ohne neuen Eintrag","Повтор ответа не добавляет запись","중복 수신 확인은 기록을 추가하지 않음"],
  "模型保存标题文字": ["模型保存標題文字","དཔེ་དབྱིབས་སུ་ཁ་བྱང་ཉར།","Model stores title text","モデルにタイトルを保存","Le modèle garde le titre","El modelo guarda el título","Modell speichert Titeltext","Модель хранит заголовок","모델에 제목 저장"],
  "模型保存 18 pt 粗体": ["模型保存 18 pt 粗體","དཔེ་དབྱིབས་སུ་ཡིག་སྦོམ་ 18 pt ཉར།","Model stores 18 pt bold","モデルに 18 pt の太字を保存","Modèle avec gras 18 pt","Modelo con negrita de 18 pt","Modell speichert 18 pt fett","Модель хранит жирный шрифт 18 pt","모델에 18 pt 굵은 글꼴 저장"],
  "标签同时应用文字与字体": ["標籤同時應用文字與字型","རྟགས་ལ་ཡི་གེ་དང་ཡིག་གཟུགས་སྤྱོད།","Label applies text and font","ラベルにテキストとフォントを適用","Texte et police appliqués au libellé","La etiqueta aplica texto y fuente","Label übernimmt Text und Schrift","К метке применены текст и шрифт","레이블에 텍스트와 글꼴 적용"],
  "新建文本模型": ["新建文字模型","ཡི་གེའི་དཔེ་དབྱིབས་གསར་པ།","New text model","テキストモデルを作成","Nouveau modèle de texte","Nuevo modelo de texto","Neues Textmodell","Новая модель текста","텍스트 모델 생성"],
  "byText 写入标题": ["byText 寫入標題","byText ཡིས་ཁ་བྱང་འབྲི།","byText sets title","byText でタイトルを設定","byText définit le titre","byText fija el título","byText setzt den Titel","byText задаёт заголовок","byText로 제목 설정"],
  "byFont 在同一模型上配置字号": ["byFont 在同一模型上配置字號","byFont ཡིས་དཔེ་དེའི་ཡིག་ཚད་སྒྲིག","byFont sets size on the same model","同じモデルの文字サイズを byFont で設定","byFont règle la taille du même modèle","byFont fija el tamaño en el mismo modelo","byFont setzt die Größe am selben Modell","byFont задаёт размер в той же модели","같은 모델에 byFont로 글자 크기 설정"],
  "累计接收 1024 字节，记为基准": ["累計接收 1024 位元組，記為基準","གཞི་འཛིན་ལེན་ཚད་ 1024 B","Baseline received 1024 B","受信基準値 1024 B","Base de réception 1024 o","Base de recepción 1024 B","Empfangsbasis 1024 B","Исходно получено 1024 Б","기준 수신량 1024 B"],
  "一秒后累计接收 3072 字节": ["一秒後累計接收 3072 位元組","སྐར་ཆ་ 1 རྗེས་བསྡོམས་ 3072 B བླངས།","3072 B received in total after 1 s","1秒後の累計受信量 3072 B","Total reçu après 1 s, 3072 o","Total recibido tras 1 s, 3072 B","Nach 1 s insgesamt 3072 B empfangen","Через 1 с принято всего 3072 Б","1초 후 누적 수신량 3072 B"],
  "一秒内新增 2048 字节": ["一秒內新增 2048 位元組","སྐར་ཆ་ 1 ལ་ 2048 B འཕར།","2048 B more in 1 s","1秒間の増分 2048 B","2048 o de plus en 1 s","2048 B más en 1 s","In 1 s weitere 2048 B","За 1 с добавлено 2048 Б","1초 동안 2048 B 증가"],
  "示例采样间隔为 1 秒": ["範例採樣間隔為 1 秒","དཔེ་ལེན་བར་མཚམས་སྐར་ཆ་ 1","Sample interval 1 s","測定間隔 1 秒","Intervalle de mesure 1 s","Intervalo de muestreo 1 s","Messintervall 1 s","Интервал замеров 1 с","샘플링 간격 1초"],
  "记录上传和下载计数基准": ["記錄上傳和下載計數基準","གཏོང་ལེན་གཞི་གྲངས་འགོད།","Record upload and download baselines","送受信の基準値を記録","Noter les compteurs d’envoi et de réception","Guardar valores base de subida y bajada","Sende- und Empfangsbasis erfassen","Записать исходные счётчики передачи и приёма","업로드와 다운로드 기준값 기록"],
  "本秒上传 512 字节，下载 2048 字节": ["本秒上傳 512 位元組，下載 2048 位元組","སྐར་ཆ་འདིར་ ↑ 512 B / ↓ 2048 B","This second ↑ 512 B / ↓ 2048 B","この1秒で ↑ 512 B / ↓ 2048 B","Cette seconde ↑ 512 o / ↓ 2048 o","Este segundo ↑ 512 B / ↓ 2048 B","Diese Sekunde ↑ 512 B / ↓ 2048 B","За секунду ↑ 512 Б / ↓ 2048 Б","이번 초 ↑ 512 B / ↓ 2048 B"],
  "不再接收采样回调": ["不再接收採樣回呼","དཔེ་ལེན་ཕྱིར་འབོད་མཚམས་བཞག","Sample callbacks stopped","測定コールバックの受信停止","Fin des rappels de mesure","Sin más avisos de muestreo","Keine weiteren Mess-Callbacks","Вызовы замеров прекращены","샘플링 콜백 수신 중지"],
  "演示库中没有人员记录": ["演示庫中沒有人員記錄","དཔེ་མཛོད་དུ་མིའི་ཐོ་མེད།","No people in demo database","デモDBに人物の記録なし","Aucune personne dans la base démo","Sin personas en la base de demo","Keine Personen in der Demodatenbank","В демобазе нет записей о людях","데모 DB에 인물 기록 없음"],
  "小林的记录编号为 1": ["小林的記錄編號為 1","ཞའོ་ལིན་ཐོ་ཨང་ 1","Xiaolin has ID 1","小林の ID は 1","Xiaolin a l’ID 1","Xiaolin tiene el ID 1","Xiaolin hat die ID 1","У Сяолиня ID 1","샤오린의 ID는 1"],
  "按编号倒序展示，编号 2 在前": ["按編號倒序展示，編號 2 在前","ཐོ་ཨང་མར་རིམ་ལ་ 2 སྔོན་དུ།","IDs descending, 2 first","ID 降順で 2 が先頭","ID décroissants, 2 en tête","ID descendentes, 2 primero","IDs absteigend, 2 zuerst","ID по убыванию, 2 первым","ID 내림차순으로 2가 맨 앞"],
  "按编号删除后仅余记录 1": ["按編號刪除後僅餘記錄 1","ཨང་ལྟར་བསུབས་རྗེས་ 1 ཁོ་ན་ལྷག","Delete by ID leaves only record 1","ID で削除後は 1 のみ","Suppression par ID, seul le 1 reste","Al borrar por ID solo queda el 1","Nach Löschen per ID bleibt nur 1","После удаления по ID осталась запись 1","ID로 삭제 후 1번만 남음"],
  "麦克风待机": ["麥克風待機","སྒྲ་ལེན་ཆས་སྒུག་བཞིན།","Microphone on standby","マイク待機中","Micro en veille","Micrófono en espera","Mikrofon bereit","Микрофон в ожидании","마이크 대기 중"],
  "采集中 · 示例波形": ["採集中 · 範例波形","སྒྲ་ལེན་བཞིན། རླབས་རིས་དཔེ།","Recording / Sample waveform","録音中／波形の例","Enregistrement / Exemple d’onde","Grabación / Onda de ejemplo","Aufnahme / Beispielwellenform","Запись / Пример волны","녹음 중/예시 파형"],
  "录音片段已生成": ["錄音片段已生成","སྒྲ་ཕབ་དུམ་བུ་གྲུབ།","Audio clip created","録音クリップを作成済み","Extrait audio créé","Clip de audio creado","Audioclip erstellt","Аудиофрагмент создан","오디오 클립 생성됨"],
  "当前头像": ["當前頭像","ད་ལྟའི་མགོ་པར།","Current avatar","現在のアバター","Avatar actuel","Avatar actual","Aktueller Avatar","Текущий аватар","현재 프로필 사진"],
  "上一次使用的头像": ["上一次使用的頭像","སྔོན་མའི་མགོ་པར།","Previous avatar","前回のアバター","Avatar précédent","Avatar anterior","Vorheriger Avatar","Предыдущий аватар","직전 프로필 사진"],
  "更早的头像": ["更早的頭像","སྔར་གྱི་མགོ་པར།","Older avatar","さらに前のアバター","Avatar plus ancien","Avatar más antiguo","Älterer Avatar","Более ранний аватар","더 이전 프로필 사진"],
  "当前选中 12 日": ["當前選中 12 日","ཚེས་ 12 བདམས།","Day 12 selected","12日を選択","Jour 12 sélectionné","Día 12 elegido","Tag 12 gewählt","Выбрано 12 число","12일 선택"],
  "当前选中 13 日": ["當前選中 13 日","ཚེས་ 13 བདམས།","Day 13 selected","13日を選択","Jour 13 sélectionné","Día 13 elegido","Tag 13 gewählt","Выбрано 13 число","13일 선택"],
  "选中下一周同一天": ["選中下一週同一天","བདུན་ཕྲག་རྗེས་མའི་གཟའ་དེ་བདམས།","Same day next week selected","翌週の同じ曜日を選択","Même jour de la semaine suivante choisi","Mismo día de la semana siguiente seleccionado","Gleicher Wochentag der Folgewoche gewählt","Выбран тот же день следующей недели","다음 주 같은 요일 선택"],
  "等待接听来电": ["等待接聽來電","ཁ་པར་འབྱོར་བ་ལེན་རྒྱུར་སྒུག","Incoming call awaiting answer","着信の応答待ち","Appel entrant en attente de réponse","Llamada entrante por contestar","Eingehender Anruf wartet auf Annahme","Входящий вызов ждёт ответа","수신 전화 응답 대기"],
  "通话音频会话激活": ["通話音訊工作階段啟用","ཁ་པར་སྒྲའི་གླེང་མོལ་ལས་སུ་ཞུགས།","Call audio session active","通話のオーディオセッションが有効","Session audio d’appel active","Sesión de audio de llamada activa","Anruf-Audiositzung aktiv","Аудиосеанс звонка активен","통화 오디오 세션 활성화"],
  "会话已释放": ["工作階段已釋放","གླེང་མོལ་གློད་ཟིན།","Session released","セッションを解放済み","Session libérée","Sesión liberada","Sitzung freigegeben","Сеанс освобождён","세션 해제됨"],
  "主帖已发布": ["主貼文已發布","མ་ཡིག་སྤེལ་ཟིན།","Post published","投稿を公開しました","Publication en ligne","Entrada publicada","Beitrag veröffentlicht","Пост опубликован","게시물 공개됨"],
  "新增一条评论": ["新增一條評論","མཆན་གཅིག་བསྣན།","One comment added","コメントを1件追加","Un commentaire ajouté","Se añadió un comentario","Ein Kommentar hinzugefügt","Добавлен комментарий","댓글 1개 추가됨"],
  "子回复关联上一条评论": ["子回覆關聯上一條評論","ལན་སྔ་མའི་མཆན་ལ་སྦྲེལ།","Reply linked to the previous comment","直前のコメントに返信を紐付け","Réponse liée au commentaire précédent","Respuesta vinculada al comentario anterior","Antwort mit vorigem Kommentar verknüpft","Ответ связан с предыдущим комментарием","이전 댓글에 답글 연결됨"],
  "设计宽 375，元素 100 pt": ["設計寬 375，元素 100 pt","ཇུས་འགོད་ཞེང་ 375 ཆ་ཤས་ 100 pt","Design width 375, element 100 pt","設計幅375、要素100 pt","Largeur de référence 375, élément 100 pt","Ancho de diseño 375, elemento 100 pt","Entwurfsbreite 375, Element 100 pt","Ширина макета 375, элемент 100 pt","설계 너비 375, 요소 100 pt"],
  "等比换算后 104 pt": ["等比換算後 104 pt","བསྡུར་ཚད་བཞིན་བསྒྱུར་རྗེས་ 104 pt","Scaled to 104 pt","等比変換後は104 pt","Après mise à l’échelle, 104 pt","Tras escalar, 104 pt","Auf 104 pt skaliert","После масштабирования 104 pt","비례 조정 후 104 pt"],
  "等比换算后 110.4 pt": ["等比換算後 110.4 pt","བསྡུར་ཚད་བཞིན་བསྒྱུར་རྗེས་ 110.4 pt","Scaled to 110.4 pt","等比変換後は110.4 pt","Après mise à l’échelle, 110.4 pt","Tras escalar, 110.4 pt","Auf 110.4 pt skaliert","После масштабирования 110.4 pt","비례 조정 후 110.4 pt"],
  "读取模拟环境信号": ["讀取模擬環境訊號","ལད་ཟློས་ཁོར་ཡུག་གི་བརྡ་ཀློག","Reading simulated environment signals","模擬環境のシグナルを取得","Lecture des signaux de l’environnement simulé","Lectura de señales del entorno simulado","Signale der simulierten Umgebung auslesen","Чтение сигналов тестовой среды","모의 환경 신호 읽기"],
  "发现示例风险项": ["發現範例風險項","དཔེའི་ཉེན་ཁ་རྙེད།","Sample risk detected","サンプルのリスクを検出","Risque simulé détecté","Riesgo simulado detectado","Beispielrisiko erkannt","Обнаружен тестовый риск","예시 위험 항목 감지됨"],
  "由宿主执行拦截策略": ["由宿主執行攔截策略","གཙོ་འཁོར་གྱིས་འགོག་ཐབས་ལག་ལེན་བྱེད།","Host applies the blocking policy","ホストが遮断ポリシーを適用","L’hôte applique la règle de blocage","El anfitrión aplica el bloqueo","Host wendet die Sperrregel an","Хост применяет правила блокировки","호스트가 차단 정책 적용"],
  "3 个条目": ["3 個條目","ཚན་པ་ 3","3 items","3件","3 éléments","3 elementos","3 Einträge","3 элемента","항목 3개"],
  "已选择 1 项": ["已選擇 1 項","ཚན་པ་ 1 བདམས།","1 item selected","1件を選択","1 élément sélectionné","1 elemento seleccionado","1 Eintrag ausgewählt","Выбран 1 элемент","항목 1개 선택됨"],
  "剩余 2 个条目": ["剩餘 2 個條目","ཚན་པ་ 2 ལྷག","2 items left","残り2件","2 éléments restants","Quedan 2 elementos","Noch 2 Einträge","Осталось 2 элемента","항목 2개 남음"],
  "选中首列": ["選取第一欄","གཞུང་ཐིག་དང་པོ་བདམས།","First column selected","先頭列を選択","Première colonne sélectionnée","Primera columna seleccionada","Erste Spalte ausgewählt","Выбран первый столбец","첫 번째 열 선택됨"],
  "定位第三列": ["移至第三欄","གཞུང་ཐིག་གསུམ་པར་སྤོས།","At column 3","3列目に移動","Colonne 3 atteinte","En la columna 3","In Spalte 3","В столбце 3","세 번째 열로 이동"],
  "定位第三行": ["移至第三列","ཕྲེང་གསུམ་པར་སྤོས།","At row 3","3行目に移動","Ligne 3 atteinte","En la fila 3","In Zeile 3","В строке 3","세 번째 행으로 이동"],
  "点击刷新验证码": ["點選重新整理驗證碼","ར་སྤྲོད་ཨང་བསྐྱར་ལེན་ལ་གནོན།","Tap to refresh the code","タップで認証コードを更新","Toucher pour actualiser le code","Toca para actualizar el código","Tippen zum Aktualisieren des Codes","Нажмите, чтобы обновить код","탭하여 인증 코드 새로고침"],
  "新验证码已生成": ["新驗證碼已產生","ར་སྤྲོད་ཨང་གསར་པ་བཟོས།","New code generated","新しい認証コードを生成","Nouveau code généré","Nuevo código generado","Neuer Code erzeugt","Создан новый код","새 인증 코드 생성됨"],
  "输入与样例一致": ["輸入與範例一致","ནང་འཇུག་དཔེ་དང་མཐུན།","Input matches the sample","入力がサンプルと一致","Saisie conforme à l’exemple","La entrada coincide con el ejemplo","Eingabe entspricht dem Beispiel","Ввод совпадает с образцом","입력이 예시와 일치함"],
  "表单处于初始位置": ["表單處於初始位置","རེའུ་མིག་ཐོག་མའི་གནས་སུ་ཡོད།","Form at initial position","フォームは初期位置","Formulaire en position initiale","Formulario en posición inicial","Formular in Ausgangsposition","Форма в исходном положении","양식이 초기 위치에 있음"],
  "示例键盘遮住输入框 20 pt": ["範例鍵盤遮住輸入框 20 pt","དཔེའི་མཐེབ་གཞོང་གིས་འཇུག་སྒྲོམ་ 20 pt བཀབ།","Demo keyboard covers 20 pt of the field","仮想キーボードが入力欄を20 pt覆う","Le clavier simulé masque 20 pt du champ","El teclado simulado cubre 20 pt del campo","Testtastatur verdeckt 20 pt des Feldes","Клавиатура перекрывает 20 pt поля","예시 키보드가 입력란 20 pt를 가림"],
  "避开遮挡后再留 12 pt 间距": ["避開遮擋後再留 12 pt 間距","བཀབ་ས་གཡོལ་རྗེས་ 12 pt སྟོང་ཆ་འཇོག","Field clears keyboard with a 12 pt gap","重なりを避け、さらに12 pt空ける","Champ dégagé avec une marge de 12 pt","Campo despejado con 12 pt de margen","Feld mit 12 pt Abstand freigelegt","Поле открыто с отступом 12 pt","가림 해소 후 간격 12 pt 확보"],
  "选中一条消息": ["選中一條訊息","འཕྲིན་གཅིག་བདམས།","One message selected","メッセージを1件選択","Un message sélectionné","Un mensaje seleccionado","Eine Nachricht ausgewählt","Выбрано одно сообщение","메시지 1개 선택됨"],
  "显示上下文操作": ["顯示上下文操作","སྐབས་བསྟུན་བྱ་སྤྱོད་སྟོན།","Context actions shown","コンテキスト操作を表示","Actions contextuelles affichées","Acciones contextuales visibles","Kontextaktionen angezeigt","Показаны контекстные действия","상황별 작업 표시"],
  "菜单回传置顶操作": ["選單回傳置頂操作","འདེམས་ཐོས་རྩེར་འཇོག་བྱ་སྤྱོད་ལོག་སྤྲོད།","Menu returns Pin action","メニューから固定操作を返す","Le menu renvoie l’action Épingler","El menú devuelve la acción Fijar","Menü gibt Anheften zurück","Меню возвращает действие «Закрепить»","메뉴에서 상단 고정 동작 반환"],
  "列表行处于关闭状态": ["清單列處於關閉狀態","ཐོ་གཞུང་ཕྲེང་ཁ་བརྒྱབ།","List row closed","リスト行は閉じた状態","Ligne de liste fermée","Fila de lista cerrada","Listenzeile geschlossen","Строка списка закрыта","목록 행 닫힘"],
  "露出操作按钮": ["露出操作按鈕","བྱ་སྤྱོད་མཐེབ་སྟོན།","Action buttons revealed","操作ボタンを表示","Boutons d’action visibles","Botones de acción visibles","Aktionsschaltflächen sichtbar","Кнопки действий видны","작업 버튼 표시"],
  "操作后收起按钮": ["操作後收起按鈕","བྱ་སྤྱོད་རྗེས་མཐེབ་སྦེད།","Buttons hidden after action","操作後にボタンを非表示","Boutons masqués après l’action","Botones ocultos tras la acción","Schaltflächen nach Aktion ausgeblendet","Кнопки скрыты после действия","작업 후 버튼 숨김"],
  "输入 Markdown 标记": ["輸入 Markdown 標記","Markdown རྟགས་འཇུག","Enter Markdown","Markdownを入力","Saisir du Markdown","Escribe Markdown","Markdown eingeben","Введите Markdown","Markdown 입력"],
  "一级标题预览": ["一級標題預覽","རིམ་པ་ 1 ཁ་བྱང་སྔོན་ལྟ།","Level 1 heading preview","見出し1のプレビュー","Aperçu du titre 1","Vista previa del título 1","Vorschau für Überschrift 1","Просмотр заголовка 1","제목 1 미리보기"],
  "列表项预览": ["清單項預覽","ཐོ་གཞུང་ཚན་པ་སྔོན་ལྟ།","List item preview","リスト項目のプレビュー","Aperçu de l’élément de liste","Vista previa del elemento de lista","Vorschau des Listeneintrags","Просмотр элемента списка","목록 항목 미리보기"],
  "打开来源面板": ["打開來源面板","ཁུངས་ཀྱི་པང་ལེབ་འབྱེད།","Source panel open","ソース選択パネルを開く","Panneau de source ouvert","Panel de origen abierto","Quellenauswahl geöffnet","Панель источников открыта","출처 선택 패널 열림"],
  "回传相册选项": ["回傳相冊選項","པར་དེབ་ཕྱིར་སྤྲོད།","Album option returned","アルバムを返す","Option Album renvoyée","Opción Álbum devuelta","Album zurückgegeben","Возвращён альбом","앨범 옵션 반환"],
  "回传相机选项": ["回傳相機選項","པར་ཆས་ཕྱིར་སྤྲོད།","Camera option returned","カメラを返す","Option Caméra renvoyée","Opción Cámara devuelta","Kamera zurückgegeben","Возвращена камера","카메라 옵션 반환"],
  "不返回媒体来源": ["不返回媒體來源","སྨྱན་གཟུགས་ཁུངས་མ་སྤྲད།","No media source returned","メディアの取得元なし","Aucune source renvoyée","Sin origen multimedia devuelto","Keine Medienquelle zurückgegeben","Источник медиа не возвращён","미디어 출처 반환 안 함"],
  "最小值 1": ["最小值 1","ཆུང་ཤོས་ 1","Minimum 1","最小値1","Minimum 1","Mínimo 1","Minimum 1","Минимум 1","최솟값 1"],
  "当前值 2": ["當前值 2","ད་ལྟའི་ཐང་ 2","Current value 2","現在値2","Valeur actuelle 2","Valor actual 2","Aktueller Wert 2","Текущее значение 2","현재 값 2"],
  "最大值 3": ["最大值 3","ཆེ་ཤོས་ 3","Maximum 3","最大値3","Maximum 3","Máximo 3","Maximum 3","Максимум 3","최댓값 3"],
  "收到网页地址": ["收到網頁位址","དྲ་གནས་འབྱོར།","Web address received","Webアドレスを受信","Adresse web reçue","Dirección web recibida","Webadresse empfangen","Веб-адрес получен","웹 주소 수신"],
  "选择网页路由": ["選擇網頁路由","དྲ་ངོས་ལམ་བདམས།","Web route selected","Webルートを選択","Route web sélectionnée","Ruta web elegida","Webroute ausgewählt","Выбран веб-маршрут","웹 경로 선택"],
  "已进入示例页面": ["已進入範例頁面","དཔེའི་ཤོག་ངོས་སུ་ཞུགས།","Demo page opened","デモページを表示","Page de démo ouverte","Página de ejemplo abierta","Demoseite geöffnet","Открыта демостраница","예시 페이지 열림"],
  "使用默认实现": ["使用預設實現","སྔོན་སྒྲིག་ལག་ལེན་སྤྱོད།","Using default implementation","標準実装を使用","Implémentation par défaut","Implementación predeterminada","Standardimplementierung aktiv","Стандартная реализация","기본 구현 사용"],
  "切换到示例替代实现": ["切換到範例替代實現","དཔེའི་ཚབ་ལག་ལེན་ལ་བརྗེ།","Using demo replacement","デモ用の代替実装に切り替え","Implémentation de démo activée","Implementación alternativa de ejemplo","Demoersatz aktiv","Включена тестовая реализация","예시 대체 구현 적용"],
  "已还原默认实现": ["已還原預設實現","སྔོན་སྒྲིག་ལག་ལེན་སླར་གསོ།","Default implementation restored","標準実装に復帰","Implémentation par défaut rétablie","Implementación original restaurada","Standardimplementierung wiederhergestellt","Стандартная реализация восстановлена","기본 구현 복원"],
  "宿主持有遵循计时协议的对象": ["宿主持有遵循計時協議的物件","གཙོ་འཁོར་ལ་དུས་རྩིས་གྲོས་མཐུན་གྱི་དངོས་པོ་ཡོད།","Host holds a timer protocol object","ホストがタイマー規約準拠のオブジェクトを保持","L’hôte détient un objet conforme au protocole du minuteur","El anfitrión conserva un objeto del protocolo de temporización","Host hält ein Objekt gemäß Timer-Protokoll","Хост хранит объект протокола таймера","호스트가 타이머 프로토콜 준수 객체 보유"],
  "宿主通过协议调用暂停方法": ["宿主通過協議呼叫暫停方法","གཙོ་འཁོར་གྱིས་གྲོས་མཐུན་བརྒྱུད་གནས་སྐབས་འཇོག","Host calls pause via the protocol","ホストが規約経由で一時停止を呼び出す","L’hôte appelle la pause via le protocole","El anfitrión solicita pausa por protocolo","Host ruft Pause über das Protokoll auf","Хост вызывает паузу через протокол","호스트가 프로토콜로 일시 정지 호출"],
  "具体计时器执行暂停操作": ["具體計時器執行暫停操作","དུས་རྩིས་ཆས་གནས་སྐབས་བཞག","Timer implementation pauses","実際のタイマーが一時停止","Le minuteur se met en pause","El temporizador se pausa","Timer pausiert","Таймер приостановлен","실제 타이머 일시 정지"],
  "拖动列表或点击刷新": ["拖動清單或點選重新整理","ཐོ་གཞུང་འདྲུད་དམ་གནོན་ནས་བསྐྱར་གསོ།","Pull the list or tap to refresh","リストを引くかタップして更新","Tirez la liste ou touchez pour actualiser","Arrastra la lista o toca para actualizar","Zum Aktualisieren Liste ziehen oder tippen","Потяните список или нажмите для обновления","목록을 당기거나 탭하여 새로고침"],
  "等待第一页数据": ["等待第一頁資料","ཤོག་ངོས་དང་པོའི་གཞི་གྲངས་སྒུག","Waiting for page 1 data","1ページ目のデータを待機","En attente des données de la page 1","Esperando datos de la página 1","Warte auf Daten von Seite 1","Ожидание данных страницы 1","첫 페이지 데이터 대기"],
  "刷新完成": ["重新整理完成","བསྐྱར་གསོ་ཚར།","Refresh complete","更新完了","Actualisation terminée","Actualización completa","Aktualisierung abgeschlossen","Обновление завершено","새로고침 완료"],
  "第二页已追加": ["第二頁已追加","ཤོག་ངོས་གཉིས་པ་བསྣན།","Page 2 appended","2ページ目を追加","Page 2 ajoutée","Página 2 añadida","Seite 2 angehängt","Добавлена страница 2","두 번째 페이지 추가됨"],
  "对象已经创建": ["物件已經建立","དངོས་པོ་བཟོས་ཟིན།","Object created","オブジェクト作成済み","Objet créé","Objeto creado","Objekt erstellt","Объект создан","객체 생성됨"],
  "弱引用可以访问对象": ["弱引用可以訪問物件","ལུང་འདྲེན་ཞན་པས་དངོས་པོ་ཐོབ།","Object accessible via weak reference","弱参照でオブジェクトにアクセス可能","Objet accessible par référence faible","Objeto accesible por referencia débil","Objekt über schwache Referenz erreichbar","Объект доступен по слабой ссылке","약한 참조로 객체 접근 가능"],
  "对象释放后弱引用为空": ["物件釋放後弱引用為空","གློད་རྗེས་ལུང་འདྲེན་ཞན་པ་སྟོང་།","Weak reference is nil after release","解放後の弱参照はnil","Référence faible à nil après libération","Referencia débil en nil tras liberar","Schwache Referenz nach Freigabe nil","После освобождения слабая ссылка равна nil","객체 해제 후 약한 참조는 nil"],
  "等待输入": ["等待輸入","ནང་འཇུག་སྒུག","Awaiting input","入力待ち","En attente de saisie","Esperando entrada","Warte auf Eingabe","Ожидание ввода","입력 대기"],
  "匹配到杭州": ["匹配到杭州","ཧང་ཀྲོའུ་རྙེད།","Hangzhou matched","杭州が一致","Hangzhou trouvée","Hangzhou encontrada","Hangzhou gefunden","Найден Ханчжоу","항저우 일치"],
  "回传所选城市": ["回傳所選城市","བདམས་པའི་གྲོང་ཁྱེར་ཕྱིར་སྤྲོད།","Selected city returned","選択した都市を返す","Ville choisie renvoyée","Ciudad elegida devuelta","Gewählte Stadt zurückgegeben","Возвращён выбранный город","선택한 도시 반환"],
  "机房 1，机器 2": ["機房 1，機器 2","འཕྲུལ་ཁང་ 1 འཕྲུལ་ཆས་ 2","Datacenter 1, machine 2","データセンター1、マシン2","Centre de données 1, machine 2","Centro de datos 1, máquina 2","Rechenzentrum 1, Rechner 2","Дата-центр 1, машина 2","데이터 센터 1, 장비 2"],
  "编号包含毫秒时间和节点信息": ["編號包含毫秒時間和節點資訊","ཨང་རྟགས་ནང་ཧའོ་སྐར་ཆ་དང་ཚིགས་ཆ་འཕྲིན་ཡོད།","ID includes timestamp in ms and node data","IDにミリ秒時刻とノード情報を含む","ID avec horodatage en ms et données du nœud","ID con hora en ms y datos del nodo","ID enthält Zeitstempel in ms und Knotendaten","ID содержит время в мс и данные узла","ID에 밀리초 시각과 노드 정보 포함"],
  "同节点在同一毫秒使用不同序列": ["同節點在同一毫秒使用不同序列","ཚིགས་དང་ཧའོ་སྐར་ཆ་གཅིག་ལ་ཨང་རིམ་མི་འདྲ།","Same node and ms, different sequence numbers","同じノード・同じミリ秒でも連番は別","Même nœud et même ms, numéros distincts","Mismo nodo y ms, secuencias distintas","Gleicher Knoten und gleiche ms, andere Sequenznummern","Для одного узла в одну мс номера разные","같은 노드와 밀리초에도 순번은 다름"],
  "时钟回拨超限时由调用方处理失败": ["時鐘回撥超限時由呼叫方處理失敗","དུས་ཕྱིར་སྤོ་ཚད་བརྒལ་ན་འབོད་མཁན་གྱིས་ནོར་འཁྲུལ་ཐག་གཅོད།","Caller handles clock rollback beyond the limit","時刻の巻き戻し上限超過は呼び出し元で処理","L’appelant traite le recul excessif de l’horloge","Quien llama gestiona el retroceso excesivo del reloj","Aufrufer behandelt zu große Zeitsprünge zurück","При превышении лимита отката часов ошибку обрабатывает вызывающий код","시계 역행 한도 초과 오류는 호출자가 처리"],
  "开屏倒计时": ["開屏倒計時","འགོ་འཛུགས་ལྡོག་རྩིས།","Splash countdown","起動画面のカウントダウン","Compte à rebours de lancement","Cuenta atrás de inicio","Startbildschirm-Countdown","Отсчёт на заставке","시작 화면 카운트다운"],
  "已关闭开屏内容": ["已關閉開屏內容","འགོ་འཛུགས་ནང་དོན་ཁ་བརྒྱབ།","Splash screen closed","起動画面を閉じました","Écran de démarrage fermé","Pantalla de inicio cerrada","Startbildschirm geschlossen","Заставка закрыта","시작 화면 닫힘"],
  "使用独立的场景代理": ["使用獨立的場景代理","རང་གི་རྣམ་པའི་ཚབ་སྤྱོད།","Dedicated scene delegate","独立したシーンデリゲート","Délégué de scène dédié","Delegado de escena propio","Eigener Szenendelegat","Отдельный делегат сцены","독립 장면 델리게이트"],
  "准备空白根控制器": ["準備空白根控制器","རྩ་བའི་ཚོད་འཛིན་སྟོང་པ་གྲ་སྒྲིག","Preparing blank root controller","空のルートコントローラーを準備","Préparation du contrôleur racine vide","Preparando controlador raíz vacío","Leeren Root-Controller vorbereiten","Подготовка пустого корневого контроллера","빈 루트 컨트롤러 준비"],
  "测试不依赖业务首页启动": ["測試不依賴業務首頁啟動","ཚོད་ལྟ་མགོ་ཤོག་མེད་པར་འགོ་འཛུགས།","Test starts without the app home page","アプリのホーム画面なしでテストを起動","Test lancé sans l’accueil de l’application","Prueba iniciada sin la página principal","Test startet ohne App-Startseite","Тест запущен без главной страницы","앱 홈 화면 없이 테스트 시작"],
  "计时器未启动": ["計時器未啟動","དུས་རྩིས་ཆས་མ་འགོ་ཚུགས།","Timer not started","タイマー未開始","Minuteur non démarré","Temporizador sin iniciar","Timer nicht gestartet","Таймер не запущен","타이머 시작 전"],
  "首次触发": ["首次觸發","ཐེངས་དང་པོ་འགུལ།","First trigger","初回発火","Premier déclenchement","Primera activación","Erste Auslösung","Первое срабатывание","첫 번째 실행"],
  "第二次触发": ["第二次觸發","ཐེངས་གཉིས་པ་འགུལ།","Second trigger","2回目の発火","Deuxième déclenchement","Segunda activación","Zweite Auslösung","Второе срабатывание","두 번째 실행"],
  "停止后取消回调": ["停止後取消回呼","མཚམས་བཞག་རྗེས་ཕྱིར་འབོད་མེད།","Callback canceled on stop","停止時にコールバックを解除","Rappel annulé à l’arrêt","Callback cancelado al parar","Callback beim Stoppen aufgehoben","Обратный вызов отменён при остановке","중지 후 콜백 취소"],
  "任务列表为空": ["任務清單為空","ལས་ཐོ་སྟོང་པ།","Task list empty","タスク一覧は空","Liste de tâches vide","Lista de tareas vacía","Aufgabenliste leer","Список задач пуст","작업 목록 비어 있음"],
  "已登记 1 个任务": ["已登記 1 個任務","ལས་འགན་ 1 ཐོ་བཀོད།","1 task registered","タスク1件を登録","1 tâche enregistrée","1 tarea registrada","1 Aufgabe registriert","Зарегистрирована 1 задача","작업 1개 등록"],
  "同名标识只保留一个任务": ["同名標識只保留一個任務","ཨང་རྟགས་གཅིག་ལ་ལས་འགན་གཅིག","One task per ID","同一IDのタスクは1件だけ保持","Une tâche par identifiant","Una tarea por ID","Eine Aufgabe pro ID","Одна задача на ID","ID당 작업 하나만 유지"],
  "准备查询设备支持项": ["準備查詢裝置支援項","འཕྲུལ་ཆས་ནུས་པ་ཞིབ་བཤེར་གྲ་སྒྲིག","Ready to query device capabilities","端末の対応機能を確認する準備完了","Prêt à vérifier les capacités de l’appareil","Listo para consultar funciones del dispositivo","Abfrage der Gerätefunktionen bereit","Готово к проверке возможностей устройства","기기 지원 기능 조회 준비"],
  "模拟平台支持此能力": ["模擬平台支援此能力","ལད་ཟློས་མ་ལག་གིས་ནུས་པ་འདི་རྒྱབ་སྐྱོར།","Simulated platform supports this feature","模擬環境はこの機能に対応","Fonction prise en charge en simulation","Función compatible en la simulación","Simulierte Plattform unterstützt die Funktion","Модель платформы поддерживает функцию","모의 플랫폼에서 기능 지원"],
  "宿主可调用该能力": ["宿主可呼叫該能力","གཙོ་འཁོར་གྱིས་ནུས་པ་འདི་སྤྱོད་ཐུབ།","Host can use this feature","ホストから機能を利用可能","Fonction accessible à l’hôte","El anfitrión puede usar la función","Host kann die Funktion nutzen","Функция доступна хосту","호스트에서 기능 호출 가능"],
  "未调用设备摄像头": ["未呼叫裝置攝影機","འཕྲུལ་ཆས་ཀྱི་པར་ཆས་མ་སྤྱད།","Device camera not used","端末カメラは未使用","Caméra de l’appareil non utilisée","Cámara del dispositivo sin usar","Gerätekamera ungenutzt","Камера устройства не использована","기기 카메라 미사용"],
  "录制进度 4 秒": ["錄製進度 4 秒","བརྙན་འཇུག་སྐར་ཆ་ 4","4 s recorded","4秒録画済み","4 s enregistrées","4 s grabados","4 s aufgenommen","Записано 4 с","4초 녹화됨"],
  "片段已就绪": ["片段已就緒","དུམ་བུ་གྲ་སྒྲིག་ཚར།","Clip ready","クリップ準備完了","Extrait prêt","Clip listo","Clip bereit","Фрагмент готов","클립 준비 완료"],
  "总时长 12 秒": ["總時長 12 秒","ཁྱོན་སྐར་ཆ་ 12","12 s total","全長12秒","Durée totale de 12 s","Duración total de 12 s","Insgesamt 12 s","Всего 12 с","총 12초"],
  "1.0× · 正常播放": ["1.0×/正常播放","1.0× རྒྱུན་ལྡན་གཏོང་།","1.0× normal speed","1.0× 通常再生","1.0× vitesse normale","1.0× velocidad normal","1.0× normales Tempo","1.0× обычная скорость","1.0× 일반 재생"],
  "1.5× · 加速播放": ["1.5×/加速播放","1.5× མགྱོགས་པོ་གཏོང་།","1.5× faster playback","1.5× 倍速再生","1.5× lecture accélérée","1.5× reproducción acelerada","1.5× beschleunigt","1.5× ускоренно","1.5× 빠른 재생"],
  "播放结束": ["播放結束","གཏོང་ཚར།","Playback ended","再生終了","Lecture terminée","Fin de reproducción","Wiedergabe beendet","Воспроизведение завершено","재생 종료"],
  "发起握手": ["發起握手","སྦྲེལ་མཐུད་གྲོས་མོལ་འགོ་ཚུགས།","Handshake initiated","ハンドシェイク開始","Négociation lancée","Negociación iniciada","Handshake gestartet","Начато согласование","핸드셰이크 시작"],
  "双向通道开启": ["雙向通道開啟","ཕྱོགས་གཉིས་ལམ་ཕྱེས།","Two-way channel open","双方向チャネル開通","Canal bidirectionnel ouvert","Canal bidireccional abierto","Bidirektionaler Kanal offen","Двусторонний канал открыт","양방향 채널 열림"],
  "已发出示例消息": ["已發出範例訊息","དཔེའི་འཕྲིན་བསྐུར།","Sample message sent","サンプルメッセージ送信済み","Message de test envoyé","Mensaje de ejemplo enviado","Testnachricht gesendet","Тестовое сообщение отправлено","예시 메시지 전송됨"],
  "收到对端应答": ["收到對端應答","ཕ་རོལ་གྱི་ལན་འབྱོར།","Peer response received","相手から応答を受信","Réponse du pair reçue","Respuesta del otro extremo recibida","Antwort der Gegenstelle erhalten","Получен ответ другой стороны","상대 응답 수신"],
  "指定面板占容器高度的一半": ["指定面板佔容器高度的一半","པང་ལེབ་མཐོ་ཚད་སྣོད་ཀྱི་ཕྱེད་ཀ","Panel set to half the container height","パネルの高さをコンテナの半分に設定","Panneau à mi-hauteur du conteneur","Panel a media altura del contenedor","Panel auf halbe Containerhöhe gesetzt","Панель занимает половину высоты контейнера","패널을 컨테이너 높이의 절반으로 설정"],
  "动画时长为 0.35 秒": ["動畫時長為 0.35 秒","འགུལ་རིས་སྐར་ཆ་ 0.35","Animation lasts 0.35 s","アニメーションは0.35秒","Animation de 0.35 s","Animación de 0.35 s","Animationsdauer 0.35 s","Анимация длится 0.35 с","애니메이션 0.35초"],
  "详情控制器占据下半屏": ["詳情控制器佔據下半螢幕","ཞིབ་ཕྲའི་ཚོད་འཛིན་འོག་ཕྱེད་དུ་ཡོད།","Detail controller fills lower half","詳細コントローラーが画面下半分を占有","Contrôleur de détail dans la moitié basse","Controlador de detalle en la mitad inferior","Detailansicht füllt die untere Hälfte","Контроллер деталей в нижней половине","화면 아래쪽 절반에 상세 컨트롤러 표시"],
  "从零开始": ["從零開始","0% གྲུབ།","0% complete","0%完了","0 % terminés","0 % completado","0 % abgeschlossen","Выполнено 0%","0% 완료"],
  "已完成四分之一": ["已完成四分之一","25% གྲུབ།","25% complete","25%完了","25 % terminés","25 % completado","25 % abgeschlossen","Выполнено 25%","25% 완료"],
  "已完成一半": ["已完成一半","50% གྲུབ།","50% complete","50%完了","50 % terminés","50 % completado","50 % abgeschlossen","Выполнено 50%","50% 완료"],
  "已完成四分之三": ["已完成四分之三","75% གྲུབ།","75% complete","75%完了","75 % terminés","75 % completado","75 % abgeschlossen","Выполнено 75%","75% 완료"],
  "进度已完成": ["進度已完成","100% གྲུབ།","100% complete","100%完了","100 % terminés","100 % completado","100 % abgeschlossen","Выполнено 100%","100% 완료"],
  "可选下标为 0、1、2": ["可選索引為 0、1、2","འདེམས་རུང་ཨང་ 0, 1, 2","Valid indices 0, 1, 2","選択可能な添字は0、1、2","Indices valides 0, 1, 2","Índices válidos 0, 1, 2","Gültige Indizes 0, 1, 2","Допустимые индексы 0, 1, 2","가능한 인덱스 0, 1, 2"],
  "命中第三项，不会返回 3": ["命中第三項，不會返回 3","གསུམ་པ་བདམས། 3 མི་སྤྲོད།","Third item selected, never returns 3","3番目を選択、3は返さない","Troisième élément choisi, jamais de 3","Tercer elemento elegido, nunca devuelve 3","Dritter Eintrag gewählt, nie 3","Выбран третий элемент, 3 не возвращается","세 번째 항목 선택, 3은 반환 안 함"],
  "命中第一项，允许返回 0": ["命中第一項，允許返回 0","དང་པོ་བདམས། 0 སྤྲོད་ཆོག","First item selected, 0 allowed","先頭を選択、0も有効","Premier élément choisi, 0 accepté","Primer elemento elegido, 0 válido","Erster Eintrag gewählt, 0 zulässig","Выбран первый элемент, 0 допустим","첫 항목 선택, 0 허용"],
  "基础文字": ["基礎文字","གཞི་རྩའི་ཡི་གེ","Plain text","標準テキスト","Texte brut","Texto básico","Einfacher Text","Обычный текст","기본 텍스트"],
  "醒目样式": ["醒目樣式","དོ་སྣང་ཡོང་བའི་བཟོ་ལྟ།","Highlighted style","強調スタイル","Style en évidence","Estilo destacado","Hervorgehobener Stil","Стиль выделения","강조 스타일"],
  "应用链接样式": ["應用連結樣式","སྦྲེལ་ཐག་བཟོ་ལྟ་སྤྱད།","Link style applied","リンクスタイルを適用","Style de lien appliqué","Estilo de enlace aplicado","Linkstil angewendet","Стиль ссылки применён","링크 스타일 적용"],
  "载入样例图片": ["載入範例圖片","དཔེའི་པར་འཇུག","Loading sample image","サンプル画像を読み込み","Chargement de l’image de test","Cargando imagen de ejemplo","Beispielbild laden","Загрузка образца","예시 이미지 로드"],
  "定位文本区域": ["定位文字區域","ཡི་གེའི་ཁུལ་རྙེད།","Text region located","文字領域を特定","Zone de texte repérée","Área de texto localizada","Textbereich erkannt","Область текста найдена","텍스트 영역 확인"],
  "输出文本 Jobs 2026": ["輸出文字 Jobs 2026","ཐོན་ཡིག Jobs 2026","Output text Jobs 2026","出力文字列 Jobs 2026","Texte obtenu Jobs 2026","Texto obtenido Jobs 2026","Textausgabe Jobs 2026","Результат Jobs 2026","출력 텍스트 Jobs 2026"],
  "等待截取当前视图": ["等待截取當前檢視","ད་ལྟའི་མཐོང་རིས་འཛིན་པར་སྒུག","Waiting to capture current view","現在のビューの撮影待ち","En attente de capture de la vue","Esperando capturar la vista actual","Warte auf Aufnahme der Ansicht","Ожидание снимка текущего вида","현재 뷰 캡처 대기"],
  "已标记截图范围": ["已標記截圖範圍","པར་འཛིན་ཁུལ་རྟགས་བཀོད།","Capture area marked","撮影範囲を指定","Zone de capture définie","Área de captura marcada","Aufnahmebereich markiert","Область снимка отмечена","캡처 영역 지정"],
  "生成示意缩略图": ["產生示意縮圖","དཔེའི་པར་ཆུང་བཟོས།","Sample thumbnail generated","サンプルのサムネイルを生成","Miniature de démonstration créée","Miniatura de ejemplo generada","Beispielvorschau erstellt","Миниатюра примера создана","예시 썸네일 생성"],
  "示例地址为苹果开发者网站": ["範例位址為蘋果開發者網站","དཔེའི་དྲ་གནས་ Apple Developer","Sample URL for Apple Developer","例はApple Developerのアドレス","Exemple d’URL Apple Developer","URL de ejemplo de Apple Developer","Beispieladresse für Apple Developer","Пример адреса Apple Developer","예시 주소는 Apple Developer"],
  "字符串可转换为 URL 对象": ["字串可轉換為 URL 物件","ཡིག་རྒྱུན་ URL དངོས་པོར་བསྒྱུར་ཐུབ།","String converts to a URL object","文字列をURLオブジェクトに変換可能","Chaîne convertible en objet URL","Cadena convertible a objeto URL","Zeichenfolge als URL-Objekt nutzbar","Строку можно преобразовать в объект URL","문자열을 URL 객체로 변환 가능"],
  "解析得到 developer.apple.com": ["解析得到 developer.apple.com","དབྱེ་ཞིབ་འབྲས་བུ་ developer.apple.com","Parsed host developer.apple.com","解析結果 developer.apple.com","Hôte extrait developer.apple.com","Host extraído developer.apple.com","Erkannter Host developer.apple.com","Получен узел developer.apple.com","분석 결과 developer.apple.com"],
  "按钮位于初始位置": ["按鈕位於初始位置","མཐེབ་ཐོག་མའི་གནས་སུ་ཡོད།","Button at initial position","ボタンは初期位置","Bouton en position initiale","Botón en posición inicial","Schaltfläche in Ausgangsposition","Кнопка в исходном положении","버튼이 초기 위치에 있음"],
  "允许在安全区内移动": ["允許在安全區內移動","བདེ་འཇགས་ཁུལ་ནང་སྤོ་ཆོག","Movement allowed in safe area","セーフエリア内を移動可能","Déplacement autorisé en zone sûre","Movimiento permitido en el área segura","Bewegung im sicheren Bereich erlaubt","Перемещение в безопасной области разрешено","안전 영역에서 이동 가능"],
  "松手后按钮靠近右侧边缘": ["鬆手後按鈕靠近右側邊緣","ལག་པ་གློད་རྗེས་མཐེབ་གཡས་མཐར་ཉེ།","Button snaps right on release","指を離すとボタンが右端に寄る","Au relâchement, le bouton se cale à droite","Al soltar, el botón se ajusta a la derecha","Beim Loslassen rastet die Taste rechts ein","При отпускании кнопка у правого края","놓으면 버튼이 오른쪽 가장자리에 붙음"],
  "索引 0 对应首页控制器": ["索引 0 對應首頁控制器","དཀར་ཆག་ 0 མགོ་ཤོག་ཚོད་འཛིན།","Index 0 maps to Home controller","インデックス0はホームのコントローラー","Indice 0 pour le contrôleur d’accueil","Índice 0 para el controlador de inicio","Index 0 für den Startseiten-Controller","Индекс 0 соответствует контроллеру главной","인덱스 0은 홈 컨트롤러"],
  "索引 1 对应消息控制器": ["索引 1 對應訊息控制器","དཀར་ཆག་ 1 འཕྲིན་ཚོད་འཛིན།","Index 1 maps to Messages controller","インデックス1はメッセージのコントローラー","Indice 1 pour le contrôleur des messages","Índice 1 para el controlador de mensajes","Index 1 für den Nachrichten-Controller","Индекс 1 соответствует контроллеру сообщений","인덱스 1은 메시지 컨트롤러"],
  "分页到索引 2，选中按钮同步更新": ["分頁到索引 2，選中按鈕同步更新","དཀར་ཆག་ 2 ལ་སྤོས་ནས་མཐེབ་མཉམ་དུ་བརྗེས།","Page index 2, button selection synced","インデックス2に移動し、選択ボタンも同期","Page d’indice 2, sélection du bouton synchronisée","Página de índice 2 y botón sincronizados","Seitenindex 2, Tastenauswahl synchronisiert","Индекс страницы 2, выбор кнопки обновлён","인덱스 2로 이동, 버튼 선택 동기화"],
  "示例本地时间为 6 月 1 日上午九点": ["範例本地時間為 6 月 1 日上午九點","ས་གནས་དུས་ཚོད་ ཟླ་ 6 ཚེས་ 1 སྔ་དྲོ་ 9:00","Sample local time, June 1 at 9:00 AM","現地時刻の例は6月1日午前9時","Exemple local, 1er juin à 9 h","Hora local de ejemplo, 1 de junio a las 9:00","Beispiel für Ortszeit, 1. Juni um 9 Uhr","Пример местного времени, 1 июня в 9:00","예시 현지 시각 6월 1일 오전 9시"],
  "按 MM-dd 显示月和日": ["按 MM-dd 顯示月和日","MM-dd ལྟར་ཟླ་ཚེས་སྟོན།","Month and day as MM-dd","MM-ddで月日を表示","Mois et jour au format MM-dd","Mes y día en MM-dd","Monat und Tag als MM-dd","Месяц и день в формате MM-dd","월과 일을 MM-dd로 표시"],
  "按 HH:mm 显示小时与分钟": ["按 HH:mm 顯示小時與分鐘","HH:mm ལྟར་ཆུ་ཚོད་དང་སྐར་མ་སྟོན།","Hours and minutes as HH:mm","HH:mmで時分を表示","Heures et minutes au format HH:mm","Hora y minutos en HH:mm","Stunde und Minute als HH:mm","Часы и минуты в формате HH:mm","시와 분을 HH:mm으로 표시"],
  "按 HH:mm:ss 得到 09:00:00": ["按 HH:mm:ss 得到 09:00:00","HH:mm:ss ལྟར་ 09:00:00","HH:mm:ss gives 09:00:00","HH:mm:ssで09:00:00","HH:mm:ss donne 09:00:00","HH:mm:ss da 09:00:00","HH:mm:ss ergibt 09:00:00","Формат HH:mm:ss даёт 09:00:00","HH:mm:ss 결과 09:00:00"],
  "文件等待上传": ["檔案等待上傳","ཡིག་ཆ་ཡར་སྐུར་སྒུག","File awaiting upload","ファイルはアップロード待ち","Fichier en attente d’envoi","Archivo pendiente de subida","Datei wartet auf Upload","Файл ожидает отправки","파일 업로드 대기"],
  "已传输一半": ["已傳輸一半","ཕྱེད་ཀ་སྐྱེལ་ཟིན།","Half transferred","転送50%完了","Moitié transférée","Mitad transferida","Hälfte übertragen","Передана половина","절반 전송됨"],
  "本次上传结束": ["本次上傳結束","ཡར་སྐུར་མཇུག་རྫོགས།","Upload finished","アップロード完了","Envoi terminé","Subida terminada","Upload abgeschlossen","Отправка завершена","업로드 완료"],
  "首张卡片位于前景": ["首張卡片位於前景","བྱང་བུ་ 1 མདུན་དུ་ཡོད།","Card 1 in front","カード1が最前面","Carte 1 au premier plan","Tarjeta 1 al frente","Karte 1 im Vordergrund","Карточка 1 на переднем плане","카드 1이 맨 앞에 표시됨"],
  "第二张卡片置顶": ["第二張卡片置頂","བྱང་བུ་ 2 མདུན་དུ་ཡོད།","Card 2 in front","カード2が最前面","Carte 2 au premier plan","Tarjeta 2 al frente","Karte 2 im Vordergrund","Карточка 2 на переднем плане","카드 2이 맨 앞에 표시됨"],
  "第三张卡片置顶": ["第三張卡片置頂","བྱང་བུ་ 3 མདུན་དུ་ཡོད།","Card 3 in front","カード3が最前面","Carte 3 au premier plan","Tarjeta 3 al frente","Karte 3 im Vordergrund","Карточка 3 на переднем плане","카드 3이 맨 앞에 표시됨"],
  "默认索引为 0": ["預設索引為 0","སྔོན་སྒྲིག་དཀར་ཆག་ 0","Default index 0","既定インデックス0","Indice par défaut 0","Índice predeterminado 0","Standardindex 0","Индекс по умолчанию 0","기본 인덱스 0"],
  "索引为 1，绑定的列表同步切换": ["索引為 1，綁定的清單同步切換","དཀར་ཆག་ 1 དང་སྦྲེལ་ཐོ་མཉམ་དུ་བརྗེས།","Index 1, linked list switched too","インデックス1、連動リストも切り替え","Indice 1, liste associée synchronisée","Índice 1, lista vinculada sincronizada","Index 1, zugehörige Liste gewechselt","Индекс 1, связанный список переключён","인덱스 1, 연결 목록도 동시 전환"],
  "菜单已经创建": ["選單已經建立","འདེམས་ཐོ་བཟོས་ཟིན།","Menu created","メニュー作成済み","Menu créé","Menú creado","Menü erstellt","Меню создано","메뉴 생성됨"],
  "检查返回值确实为按钮": ["檢查返回值確實為按鈕","ཕྱིར་ཐོབ་རིན་ཐང་མཐེབ་ཡིན་མིན་བརྟག","Verify the returned value is a button","戻り値がボタンか確認","Vérifier que le résultat est un bouton","Verificar que se devuelve un botón","Rückgabewert auf Schaltfläche prüfen","Проверить, что результат — кнопка","반환값이 버튼인지 확인"],
  "普通状态的标题颜色已更新": ["普通狀態的標題顏色已更新","རྒྱུན་ལྡན་ཁ་བྱང་མདོག་བསྒྱུར།","Normal-state title color updated","通常時のタイトル色を更新","Couleur du titre à l’état normal mise à jour","Color del título normal actualizado","Titelfarbe im Normalzustand aktualisiert","Цвет заголовка в обычном состоянии обновлён","기본 상태 제목 색상 변경됨"],
  "没有可用按钮时跳过样式配置": ["沒有可用按鈕時跳過樣式配置","མཐེབ་མེད་ན་བཟོ་ལྟ་མི་སྒྲིག","Styling skipped if no button exists","ボタンがない場合はスタイル設定を省略","Aucun style sans bouton","Se omite el estilo si no hay botón","Ohne Schaltfläche keine Stiländerung","При отсутствии кнопки стиль пропускается","버튼이 없으면 스타일 설정 생략"],
  "从字符串对象开始": ["從字串物件開始","ཡིག་རྒྱུན་དངོས་པོ་ནས་འགོ་འཛུགས།","Start with a string object","文字列オブジェクトから開始","Départ avec un objet chaîne","Inicio con objeto de cadena","Start mit Zeichenfolgenobjekt","Начало со строкового объекта","문자열 객체에서 시작"],
  "宏检查属性拼写": ["巨集檢查屬性拼寫","རགས་བཀའས་ཁྱད་ཆོས་ཡིག་སྦྱོར་བརྟག","Macro checks property spelling","マクロでプロパティ名の綴りを確認","La macro vérifie le nom de propriété","La macro comprueba el nombre de propiedad","Makro prüft Schreibweise des Eigenschaftsnamens","Макрос проверяет написание имени свойства","매크로가 속성명 철자 확인"],
  "按键路径读取转换结果": ["依鍵路徑讀取轉換結果","ལྡེ་མིག་ལམ་ལྟར་བསྒྱུར་འབྲས་ཀློག","Read converted value by key path","キーパスから変換結果を取得","Lecture du résultat par chemin de clé","Lectura de la conversión por ruta de clave","Umwandlungsergebnis per Schlüsselpfad lesen","Чтение результата по пути ключа","키 경로로 변환 결과 읽기"],
  "示例设备只有蜂窝网络": ["範例裝置只有行動網路","དཔེའི་འཕྲུལ་ཆས་ལ་འགུལ་བདེའི་དྲ་བ་ཁོ་ན་ཡོད།","Sample device has cellular only","サンプル端末はモバイル回線のみ","Appareil de test sur réseau mobile uniquement","Dispositivo de ejemplo solo con red móvil","Testgerät nur mit Mobilfunk","На тестовом устройстве только мобильная сеть","예시 기기는 셀룰러만 지원"],
  "当前策略不将蜂窝计为可达": ["當前策略不將行動計為可達","ད་ལྟའི་ཐབས་ཇུས་ལྟར་འགུལ་བདེའི་དྲ་བ་མི་སྤྱོད།","Policy excludes cellular from reachability","現在の方針ではモバイル回線は到達不可扱い","La règle exclut le réseau mobile du test d’accès","La política excluye la red móvil del acceso","Richtlinie zählt Mobilfunk nicht als erreichbar","Правило не учитывает мобильную сеть при проверке доступности","현재 정책은 셀룰러를 연결 가능 상태에서 제외"],
  "可达判断通过，请求仍需处理错误": ["可達判斷通過，請求仍需處理錯誤","སྦྲེལ་ཐུབ་ཀྱང་རེ་ཞུའི་ནོར་འཁྲུལ་ཐག་གཅོད་དགོས།","Reachable, request errors still need handling","到達可能、リクエストのエラー処理は必要","Accès possible, erreurs de requête à traiter","Accesible, aún hay que gestionar errores de solicitud","Erreichbar, Anfragefehler weiterhin behandeln","Сеть доступна, ошибки запроса всё ещё нужно обрабатывать","연결 가능, 요청 오류 처리 필요"],
  "输入服务器地址": ["輸入伺服器位址","ཞབས་ཞུ་ཆས་ཀྱི་གནས་ཡུལ་འཇུག","Enter server address","サーバーアドレスを入力","Saisir l’adresse du serveur","Introduce la dirección del servidor","Serveradresse eingeben","Введите адрес сервера","서버 주소 입력"],
  "创建连接对象": ["建立連接物件","སྦྲེལ་མཐུད་དངོས་པོ་བཟོ།","Create connection object","接続オブジェクトを作成","Créer un objet de connexion","Crear objeto de conexión","Verbindungsobjekt erstellen","Создать объект подключения","연결 객체 생성"],
  "代理回调分派到指定队列": ["代理回呼分派到指定佇列","ཚབ་ཀྱི་ཕྱིར་འབོད་གྲལ་རིམ་ངེས་པར་སྐུར།","Delegate callback sent to specified queue","デリゲートのコールバックを指定キューに送信","Rappel du délégué envoyé à la file prévue","Callback del delegado enviado a la cola indicada","Delegaten-Callback an festgelegte Warteschlange gesendet","Вызов делегата передан в заданную очередь","지정 큐로 델리게이트 콜백 전달"],
  "配置展示控制器和操作项": ["配置展示控制器和操作項目","སྟོན་མཁན་ཚོད་འཛིན་དང་བྱ་སྤྱོད་སྒྲིག","Configure presenting controller and actions","表示元コントローラーと操作を設定","Configurer le contrôleur de présentation et les actions","Configurar controlador de presentación y acciones","Präsentierenden Controller und Aktionen festlegen","Настроить контроллер показа и действия","표시할 컨트롤러와 작업 설정"],
  "底部菜单已显示，尚未执行操作": ["底部選單已顯示，尚未執行操作","འོག་གི་འདེམས་ཐོ་ཤར། བྱ་སྤྱོད་མ་བྱས།","Bottom menu visible, no action yet","下部メニュー表示中、操作は未実行","Menu inférieur visible, aucune action","Menú inferior visible, sin acción aún","Unteres Menü sichtbar, noch keine Aktion","Нижнее меню открыто, действие не выбрано","하단 메뉴 표시, 아직 실행 안 함"],
  "点按保存后才触发对应回调": ["點按保存後才觸發對應回呼","ཉར་ཚགས་མནན་རྗེས་གཞི་ནས་ཕྱིར་འབོད།","Callback runs only after tapping Save","保存をタップした後だけコールバック実行","Rappel déclenché uniquement après Enregistrer","Callback solo tras tocar Guardar","Callback erst nach Tippen auf Speichern","Обратный вызов только после нажатия «Сохранить»","저장을 탭한 뒤에만 콜백 실행"],
  "正文为空，只显示占位提示": ["正文為空，只顯示預留提示","ནང་དོན་སྟོང་། གནས་འཛིན་ཡིག་ཁོ་ན་སྟོན།","Empty text, only placeholder visible","本文は空でプレースホルダーのみ表示","Texte vide, seule l’indication apparaît","Sin texto, solo se ve el marcador","Leerer Text, nur Platzhalter sichtbar","Текст пуст, видна лишь подсказка","본문이 비어 안내 문구만 표시"],
  "输入后隐藏占位文字": ["輸入後隱藏預留文字","ནང་འཇུག་རྗེས་གནས་འཛིན་ཡིག་སྦེད།","Placeholder hidden after input","入力後にプレースホルダーを非表示","Indication masquée après la saisie","Marcador oculto al escribir","Platzhalter nach Eingabe ausgeblendet","После ввода подсказка скрыта","입력 후 안내 문구 숨김"],
  "第二行补充「希望放大」": ["第二行補充「希望放大」","ཕྲེང་གཉིས་པར་ «ཆེ་རུ་གཏོང་རོགས» བསྣན།","Added “Please enlarge” on line 2","2行目に「拡大してほしい」を追加","Ajout de « Agrandir SVP » à la ligne 2","Se añadió «Ampliar, por favor» en la línea 2","„Bitte vergrößern“ in Zeile 2 ergänzt","Во второй строке добавлено «Увеличьте, пожалуйста»","두 번째 줄에 ‘확대해 주세요’ 추가"],
  "等待加载内容": ["等待載入內容","ནང་དོན་འཇུག་པར་སྒུག","Waiting for content","コンテンツ読み込み待ち","En attente du contenu","Esperando contenido","Warte auf Inhalt","Ожидание содержимого","콘텐츠 로드 대기"],
  "占位替换为图文": ["預留替換為圖文","གནས་འཛིན་ཚབ་ཏུ་པར་དང་ཡི་གེ་བཞག","Image and text replaced placeholder","画像とテキストで置換","Indication remplacée par image et texte","Imagen y texto en lugar del marcador","Bild und Text ersetzen Platzhalter","Заполнитель заменён картинкой и текстом","자리표시자를 이미지와 텍스트로 교체"],
  "选择弹窗效果": ["選擇彈窗效果","འཆར་སྒྲོམ་ནུས་འབྲས་འདེམས།","Choose popup effect","ポップアップ効果を選択","Choisir l’effet d’ouverture","Elegir efecto emergente","Popup-Effekt wählen","Выберите эффект окна","팝업 효과 선택"],
  "点击操作后关闭": ["點選操作後關閉","བྱ་སྤྱོད་གནོན་རྗེས་ཁ་རྒྱག","Closes when an action is tapped","操作をタップすると閉じる","Fermeture après sélection","Se cierra al tocar una acción","Schließt nach Wahl einer Aktion","Закрывается при выборе действия","작업을 탭하면 닫힘"],
  "设置弹层宽度和高度": ["設定彈層寬度和高度","འཆར་སྒྲོམ་ཞེང་དང་མཐོ་ཚད་སྒྲིག","Set popup width and height","ポップアップの幅と高さを設定","Définir largeur et hauteur de la fenêtre","Ajustar ancho y alto de la ventana","Popup-Breite und -Höhe festlegen","Задать ширину и высоту окна","팝업 너비와 높이 설정"],
  "设置弹出动画时长": ["設定彈出動畫時長","འཆར་བའི་འགུལ་རིས་དུས་ཡུན་སྒྲིག","Set opening animation duration","表示アニメーションの時間を設定","Régler la durée de l’animation d’ouverture","Ajustar duración de la animación de apertura","Dauer der Einblendanimation festlegen","Задать длительность анимации открытия","팝업 애니메이션 시간 설정"],
  "配置已就绪，由宿主决定展示时机": ["配置已就緒，由宿主決定展示時機","སྒྲིག་སྦྱོར་ཚར། གཙོ་འཁོར་གྱིས་སྟོན་དུས་འདེམས།","Ready, host chooses when to show","設定完了、表示時期はホストが決定","Prêt, l’hôte choisit quand afficher","Listo, el anfitrión decide cuándo mostrar","Bereit, Host bestimmt Anzeigezeitpunkt","Настройка готова, момент показа выбирает хост","설정 완료, 표시 시점은 호스트가 결정"],
  "NSObject 提供基础对象行为": ["NSObject 提供基礎物件行為","NSObject ཡིས་དངོས་པོའི་གཞི་རྩའི་བྱ་སྤྱོད་སྤྲོད།","NSObject provides basic object behavior","NSObjectが基本動作を提供","NSObject fournit le comportement de base","NSObject aporta el comportamiento básico","NSObject liefert das Grundverhalten","NSObject задаёт базовое поведение объекта","NSObject가 기본 객체 동작 제공"],
  "继承 NSObject，未新增业务属性": ["繼承 NSObject，未新增業務屬性","NSObject རྒྱུད་འཛིན། ལས་སྒོའི་ཁྱད་ཆོས་གསར་པ་མེད།","Inherits NSObject, no new business properties","NSObjectを継承、業務プロパティの追加なし","Hérite de NSObject sans propriété métier ajoutée","Hereda de NSObject sin nuevas propiedades de negocio","Erbt von NSObject ohne neue Facheigenschaften","Наследует NSObject без новых прикладных свойств","NSObject 상속, 추가 업무 속성 없음"],
  "订单类继承 This，自行定义业务行为": ["訂單類繼承 This，自行定義業務行為","མངགས་ཐོ་རིགས་ཀྱིས་ This རྒྱུད་འཛིན་བྱས་ནས་རང་གི་བྱ་སྤྱོད་སྒྲིག","Order class inherits This and defines its behavior","注文クラスはThisを継承し独自の動作を定義","La classe de commande hérite de This et définit son comportement","La clase de pedido hereda de This y define su conducta","Bestellklasse erbt von This und definiert eigenes Verhalten","Класс заказа наследует This и задаёт своё поведение","주문 클래스가 This를 상속해 자체 동작 정의"],
  "首次获取状态": ["首次獲取狀態","ཐོག་མའི་རྣམ་པ་ཐོབ།","Initial status retrieved","初回の状態を取得","État initial obtenu","Estado inicial obtenido","Erster Status abgerufen","Получен начальный статус","최초 상태 조회"],
  "系统等待用户选择": ["系統等待用戶選擇","མ་ལག་གིས་སྤྱོད་མཁན་གྱི་འདེམས་ཀ་སྒུག","System awaits user choice","ユーザーの選択待ち","Le système attend le choix de l’utilisateur","El sistema espera la elección del usuario","System wartet auf Auswahl","Система ждёт выбора пользователя","시스템이 사용자 선택 대기"],
  "宿主收到授权结果": ["宿主收到授權結果","གཙོ་འཁོར་ལ་དབང་ཆའི་འབྲས་བུ་འབྱོར།","Host received permission result","ホストが許可結果を受信","L’hôte a reçu la décision d’autorisation","El anfitrión recibió el resultado del permiso","Host erhielt das Berechtigungsergebnis","Хост получил результат запроса разрешения","호스트가 권한 요청 결과 수신"],
  "提示尚未出现": ["提示尚未出現","གསལ་འདེབས་ད་དུང་མ་ཤར།","Hint not yet shown","ヒントはまだ未表示","Indication pas encore affichée","Aviso aún no mostrado","Hinweis noch nicht angezeigt","Подсказка ещё не показана","안내 표시 전"],
  "短暂显示反馈": ["短暫顯示反饋","ཕྱིར་ལན་ཡུད་ཙམ་སྟོན།","Brief feedback shown","短時間フィードバックを表示","Retour affiché brièvement","Aviso breve en pantalla","Kurze Rückmeldung angezeigt","Кратко показан отклик","피드백 잠시 표시"],
  "拖动滑块": ["拖動滑塊","བཤུད་མཐེབ་འདྲུད།","Drag the slider","スライダーをドラッグ","Faire glisser le curseur","Arrastra el control deslizante","Regler ziehen","Перетащите ползунок","슬라이더 드래그"],
  "移至一半": ["移至一半","ཕྱེད་ཀར་སྤོས།","Moved halfway","中間地点に移動","Déplacé à mi-chemin","Movido a la mitad","Zur Mitte bewegt","Передвинут до середины","중간까지 이동"],
  "滑块到达目标": ["滑塊到達目標","བཤུད་མཐེབ་དམིགས་སར་སླེབས།","Slider reached target","スライダーが目標に到達","Cible atteinte par le curseur","El control llegó al objetivo","Regler hat das Ziel erreicht","Ползунок достиг цели","슬라이더 목표 도달"],
  "浅色背景上的深色文字": ["淺色背景上的深色文字","རྒྱབ་མདངས་སྐྱ་པོར་ཡི་གེ་ནག་པོ།","Dark text on light background","明るい背景に暗い文字","Texte foncé sur fond clair","Texto oscuro sobre fondo claro","Dunkle Schrift auf hellem Hintergrund","Тёмный текст на светлом фоне","밝은 배경에 어두운 글자"],
  "深色背景上的浅色文字": ["深色背景上的淺色文字","རྒྱབ་མདངས་ནག་པོར་ཡི་གེ་སྐྱ་པོ།","Light text on dark background","暗い背景に明るい文字","Texte clair sur fond foncé","Texto claro sobre fondo oscuro","Helle Schrift auf dunklem Hintergrund","Светлый текст на тёмном фоне","어두운 배경에 밝은 글자"],
  "原有查询参数为 page=1": ["原有查詢參數為 page=1","ཐོག་མའི་འཚོལ་ཞིབ་ཞུགས་གྲངས་ page=1","Original query parameter page=1","元のクエリパラメーターはpage=1","Paramètre initial page=1","Parámetro inicial page=1","Ursprünglicher Abfrageparameter page=1","Исходный параметр запроса page=1","기존 쿼리 매개변수 page=1"],
  "为请求配置公共语言参数": ["為請求配置公共語言參數","རེ་ཞུར་སྤྱིའི་སྐད་ཡིག་ཞུགས་གྲངས་སྒྲིག","Set shared language parameter for request","リクエストに共通の言語パラメーターを設定","Paramètre de langue commun défini pour la requête","Parámetro de idioma común para la solicitud","Gemeinsamen Sprachparameter der Anfrage festlegen","Задан общий параметр языка запроса","요청에 공통 언어 매개변수 설정"],
  "保留 page=1 并追加 lang=zh": ["保留 page=1 並追加 lang=zh","page=1 ཉར་ནས་ lang=zh བསྣན།","Kept page=1 and added lang=zh","page=1を維持しlang=zhを追加","page=1 conservé et lang=zh ajouté","Se conserva page=1 y se añade lang=zh","page=1 beibehalten und lang=zh ergänzt","Сохранён page=1, добавлен lang=zh","page=1 유지, lang=zh 추가"],
  "每秒 60 帧": ["每秒 60 幀","སྐར་ཆ་རེར་པར་གཞི་ 60","60 frames per second","毎秒60フレーム","60 images par seconde","60 fotogramas por segundo","60 Bilder pro Sekunde","60 кадров в секунду","초당 60프레임"],
  "每秒 30 帧": ["每秒 30 幀","སྐར་ཆ་རེར་པར་གཞི་ 30","30 frames per second","毎秒30フレーム","30 images par seconde","30 fotogramas por segundo","30 Bilder pro Sekunde","30 кадров в секунду","초당 30프레임"],
  "准备网络请求": ["準備網路請求","དྲ་བའི་རེ་ཞུ་གྲ་སྒྲིག","Preparing network request","ネットワークリクエストを準備","Préparation de la requête réseau","Preparando solicitud de red","Netzwerkanfrage vorbereiten","Подготовка сетевого запроса","네트워크 요청 준비"],
  "缓存示例响应": ["快取範例回應","དཔེའི་ལན་གནས་སྐབས་ཉར།","Sample response cached","サンプル応答をキャッシュ","Réponse de test mise en cache","Respuesta de ejemplo en caché","Beispielantwort zwischengespeichert","Тестовый ответ в кэше","예시 응답 캐시됨"],
  "重复访问使用缓存": ["重複訪問使用快取","བསྐྱར་འཇུག་ལ་གནས་སྐབས་ཉར་བ་སྤྱོད།","Repeat visits use cache","再アクセス時はキャッシュを使用","Cache utilisé aux accès suivants","Las visitas repetidas usan la caché","Erneuter Zugriff nutzt Cache","Повторный доступ через кэш","재접속 시 캐시 사용"],
  "视频已就绪": ["影片已就緒","བརྙན་གྲ་སྒྲིག་ཚར།","Video ready","動画の準備完了","Vidéo prête","Vídeo listo","Video bereit","Видео готово","동영상 준비 완료"],
  "已播放 15 秒": ["已播放 15 秒","སྐར་ཆ་ 15 བཏང་ཟིན།","15 s played","15秒再生済み","15 s lues","15 s reproducidos","15 s abgespielt","Воспроизведено 15 с","15초 재생됨"],
  "保留当前位置": ["保留當前位置","ད་ལྟའི་གནས་ཉར།","Current position retained","現在位置を保持","Position actuelle conservée","Posición actual guardada","Aktuelle Position beibehalten","Текущая позиция сохранена","현재 위치 유지"],
  "创建任务单元格": ["建立任務儲存格","ལས་འགན་སྒྲོམ་བཟོ།","Create task cell","タスクセルを作成","Créer une cellule de tâche","Crear celda de tarea","Aufgabenzelle erstellen","Создать ячейку задачи","작업 셀 생성"],
  "单元格中显示任务标题": ["儲存格中顯示任務標題","སྒྲོམ་ནང་ལས་འགན་ཁ་བྱང་སྟོན།","Task title shown in cell","セルにタスク名を表示","Titre de tâche dans la cellule","Título de tarea en la celda","Aufgabentitel in der Zelle","Название задачи в ячейке","셀에 작업 제목 표시"],
  "色带区分任务进度": ["色帶區分任務進度","མདོག་ཐིག་གིས་ལས་འགན་འཕེལ་ཚད་སྟོན།","Color strip indicates task progress","色帯で進捗を表示","Bande de couleur indiquant l’avancement","La franja de color indica el progreso","Farbstreifen zeigt Aufgabenfortschritt","Цветная полоса показывает ход задачи","색상 띠로 작업 진행률 표시"],
  "点击锚点展开菜单": ["點選錨點展開選單","གཏན་ཚིགས་གནོན་ནས་འདེམས་ཐོ་འབྱེད།","Tap anchor to expand menu","アンカーをタップしてメニューを展開","Touchez l’ancre pour déplier le menu","Toca el ancla para desplegar el menú","Zum Aufklappen auf Anker tippen","Нажмите на якорь, чтобы раскрыть меню","기준점을 탭하여 메뉴 펼치기"],
  "显示可选操作": ["顯示可選操作","འདེམས་རུང་བྱ་སྤྱོད་སྟོན།","Available actions shown","選択可能な操作を表示","Actions disponibles affichées","Acciones disponibles visibles","Verfügbare Aktionen angezeigt","Показаны доступные действия","선택 가능한 작업 표시"],
  "选中后收起菜单": ["選中後收起選單","བདམས་རྗེས་འདེམས་ཐོ་བསྡུ།","Menu collapses after selection","選択後にメニューを閉じる","Menu replié après sélection","Menú cerrado al elegir","Menü klappt nach Auswahl zu","Меню сворачивается после выбора","선택 후 메뉴 접힘"],
  "证书固定策略": ["憑證固定策略","དཔང་ཡིག་ངེས་འཛིན།","Certificate pinning","証明書の固定","Épinglage de certificat","Anclaje de certificado","Zertifikat-Pinning","Закрепление сертификата","인증서 고정"],
  "切换勾选状态": ["切換勾選狀態","འདེམས་རྟགས་བརྗེ།","Toggle check","チェック切替","Cocher ou décocher","Alternar casilla","Häkchen umschalten","Сменить отметку","체크 전환"],
  "滚轮选择日期": ["滾輪選擇日期","ཚེས་གྲངས་དང་འཁོར་ལོ་འདེམས།","Date and wheel pickers","日付・ホイール選択","Sélection de date et molette","Selectores de fecha y rueda","Datums- und Radauswahl","Выбор даты и барабан","날짜 및 휠 선택기"],
  "配送方式": ["配送方式","སྐྱེལ་ཐབས།","Delivery method","配送方法","Mode de livraison","Método de entrega","Versandart","Способ доставки","배송 방식"],
  "页面导航": ["頁面導覽","ཤོག་ངོས་ཁྲིད་སྟོན།","Page navigation","ページ移動","Navigation","Navegación","Seitennavigation","Навигация","페이지 탐색"],
  "临时预览目录": ["暫存預覽目錄","གནས་སྐབས་སྔོན་ལྟའི་སྣོད།","Temporary previews","一時プレビュー","Aperçus temporaires","Vistas temporales","Temporäre Vorschau","Временный просмотр","임시 미리보기"],
  "事务与回滚": ["交易與回復","ལས་འགུལ་དང་ཕྱིར་ལོག","Transactions and rollback","取引とロールバック","Transactions et annulation","Transacción y reversión","Transaktion und Rollback","Транзакции и откат","트랜잭션 및 롤백"],
  "日期选择": ["日期選擇","ལོ་ཐོ་དང་ཚེས་གྲངས་འདེམས་པ།","Calendar and date picker","カレンダーと日付選択","Calendrier et sélection de date","Calendario y selector de fecha","Kalender und Datumsauswahl","Календарь и выбор даты","달력 및 날짜 선택"],
  "每周首日": ["每週首日","གཟའ་འཁོར་གྱི་ཉིན་དང་པོ།","First day of week","週の開始日","Premier jour de la semaine","Primer día de la semana","Wochenbeginn","Начало недели","한 주의 시작일"],
  "导航栏标题": ["導覽列標題","ཁ་བྱང་སྦྲེལ་མ།","Navigation bar titles","ナビゲーションバーの見出し","Titres de navigation","Títulos de navegación","Navigationstitel","Заголовки навигации","탐색 막대 제목"],
  "验证会话": ["驗證工作階段","གླེང་མོལ་ཞིབ་བཤེར།","Verify session","セッション検証","Vérifier la session","Validar sesión","Sitzung prüfen","Проверка сеанса","세션 검증"],
  "提取纯文本": ["擷取純文字","ཡིག་རྐྱང་ལེན་པ།","Extract plain text","テキスト抽出","Extraire le texte brut","Extraer texto plano","Klartext auslesen","Извлечь текст","일반 텍스트 추출"],
  "选择模式": ["選擇模式","པར་དེབ་འདེམས་སྟངས།","Gallery selection modes","アルバム選択モード","Modes de sélection des médias","Modos de selección de medios","Galerieauswahl","Режимы выбора из галереи","앨범 선택 모드"],
  "装配相册": ["組裝相簿","པར་དེབ་སྒྲིག་སྦྱོར།","Gallery view setup","写真ビューの設定","Configuration de la galerie","Configuración de la galería","Galerieansicht einrichten","Настройка галереи","앨범 뷰 연결"],
  "全局键盘避让": ["全域鍵盤避讓","མཐེབ་གཞོང་བར་ཐག","Keyboard avoidance","キーボード回避設定","Gestion du clavier","Ajustes del teclado","Tastaturabstand","Настройка клавиатуры","키보드 가림 방지"],
  "上传图片": ["上傳圖片","པར་ཡར་འཇུག","Upload image","画像をアップロード","Importer une image","Subir imagen","Bild hochladen","Загрузить фото","이미지 업로드"],
  "帐号入口": ["帳號入口","འཛུལ་བ་དང་ཐོ་འགོད་དཔེ་གཞི།","Sign-in and registration","ログインと登録のテンプレート","Connexion et inscription","Acceso y registro","Anmeldung und Registrierung","Вход и регистрация","로그인 및 가입 템플릿"],
  "构建配置": ["建置設定","བཟོ་སྐྲུན་སྒྲིག་འགོད།","Build settings","ビルド設定","Réglages de compilation","Configuración de compilación","Build-Einstellungen","Настройки сборки","빌드 설정"],
  "平移方向": ["平移方向","འདྲུད་ཕྱོགས།","Pan direction","パンの方向","Sens du déplacement","Dirección de arrastre","Schieberichtung","Направление сдвига","이동 방향"],
  "异步解码": ["非同步解碼","དུས་མི་མཉམ་པའི་ཨང་འགྲོལ།","Async decoding","非同期デコード","Décodage asynchrone","Decodificación asíncrona","Asynchrone Dekodierung","Асинхронное декодирование","비동기 디코딩"],
  "加载状态": ["載入狀態","འཇུག་བཞིན་གྱི་རྣམ་པ།","Loading state","読み込み状態","État du chargement","Estado de carga","Ladestatus","Состояние загрузки","로딩 상태"],
  "昵称首字符": ["暱稱首字元","མིང་ཡིག་འགོ་མའི་པར།","Initials avatar","頭文字アバター","Avatar à initiales","Avatar con iniciales","Initialen-Avatar","Аватар с инициалами","첫 글자 아바타"],
  "双按钮弹窗": ["雙按鈕彈窗","མཐེབ་གཉིས་ཀྱི་སྒེའུ་ཁུང་།","Two-button dialog","2 ボタンのダイアログ","Dialogue à deux boutons","Diálogo con dos botones","Dialog mit zwei Tasten","Диалог с двумя кнопками","두 버튼 대화상자"],
  "控件状态": ["控制項狀態","ཚོད་འཛིན་ཆས་ཀྱི་རྣམ་པ།","Control state","コントロール状態","État du contrôle","Estado del control","Steuerelementstatus","Состояние элемента","컨트롤 상태"],
  "私密相册验证": ["私密相簿驗證","གསང་བའི་པར་དེབ་ཞིབ་བཤེར།","Private album access","非公開アルバム認証","Accès à l’album privé","Acceso al álbum privado","Privates Album entsperren","Доступ к скрытому альбому","비공개 앨범 인증"],
  "悬浮网速标签": ["浮動網速標籤","དྲ་མགྱོགས་འཕྱོ་བྱང་།","Live network speed badge","通信速度のフローティング表示","Indicateur flottant de débit","Indicador flotante de velocidad","Schwebende Netzwerkanzeige","Плавающий индикатор скорости","실시간 네트워크 속도 배지"],
  "回调传值": ["回呼傳值","ཕྱིར་འབོད་རིན་ཐང་།","Callback values","コールバック値","Valeurs de rappel","Valores de retorno","Callback-Werte","Значения колбэка","콜백 값 전달"],
  "连接外设": ["連接周邊裝置","ཕྱི་ཆས་སྦྲེལ།","Connect peripheral","周辺機器を接続","Connecter un périphérique","Conectar periférico","Gerät verbinden","Подключить устройство","주변 기기 연결"],
  "图层渐显": ["圖層淡入","རིམ་པ་རིམ་གྱིས་འཆར།","Fade in layer","レイヤーのフェードイン","Apparition du calque","Aparición de capa","Ebene einblenden","Появление слоя","레이어 페이드인"],
  "运行时属性": ["執行階段屬性","འཁོར་སྐྱོད་ཁྱད་ཆོས།","Runtime properties","実行時プロパティ","Propriétés d’exécution","Propiedades en ejecución","Laufzeiteigenschaften","Свойства во время работы","런타임 속성"],
  "指针时钟": ["指針時鐘","མདའ་ཅན་ཆུ་ཚོད།","Analog clock","アナログ時計","Horloge analogique","Reloj analógico","Analoguhr","Стрелочные часы","아날로그 시계"],
  "字母索引": ["字母索引","འབྲེལ་གཏུག་མིང་ཐོ།","Alphabetical contact index","連絡先のアルファベット索引","Index alphabétique des contacts","Índice alfabético de contactos","Alphabetischer Kontaktindex","Алфавитный указатель контактов","연락처 알파벳 색인"],
  "验证码冷却": ["驗證碼冷卻","ར་སྤྲོད་ཨང་གི་ལྡོག་རྩིས།","Verification code countdown","認証コードのカウントダウン","Compte à rebours du code","Cuenta atrás del código","Countdown für Prüfcodes","Таймер кода подтверждения","인증 코드 카운트다운"],
  "本地数据保护": ["本機資料保護","རང་འཕྲུལ་གཞི་གྲངས་སྲུང་བ།","Local data protection","ローカルデータ保護","Protection des données locales","Protección de datos locales","Lokaler Datenschutz","Защита локальных данных","로컬 데이터 보호"],
  "起止日期": ["起訖日期","ཚེས་གྲངས་བར་མཚམས་འདེམས་པ།","Date range picker","日付範囲の選択","Plage de dates","Intervalo de fechas","Zeitraumauswahl","Выбор периода","날짜 범위 선택"],
  "调试日志": ["偵錯日誌","སྐྱོན་སེལ་ཉིན་ཐོ།","Debug logs","デバッグログ","Journaux de débogage","Registro de depuración","Debugprotokoll","Журнал отладки","디버그 로그"],
  "调试面板": ["偵錯面板","འཕྱོ་བའི་སྐྱོན་སེལ་པང་།","Floating debug panel","フローティングデバッグパネル","Panneau de débogage flottant","Panel flotante de depuración","Schwebendes Debugfenster","Плавающая панель отладки","플로팅 디버그 패널"],
  "关于页面": ["關於頁面","སྐོར།","About page","アプリについて","Page À propos","Acerca de","Infoseite","О приложении","정보 페이지"],
  "下拉列表数据": ["下拉清單資料","མར་འཐེན་གདམ་ཐོ།","Drop-down list","ドロップダウンリスト","Liste déroulante","Lista desplegable","Auswahlliste","Выпадающий список","드롭다운 목록"],
  "交易类型标签": ["交易類型標籤","ཉོ་ཚོང་རིགས་འདེམས།","Transaction type filter","取引種別フィルター","Filtre par type de transaction","Filtro por tipo de transacción","Transaktionsfilter","Фильтр по типу операции","거래 유형 필터"],
  "融合动画": ["融合動畫","མཉམ་སྲེ་འགུལ་རིས།","Merge animation","合体アニメーション","Animation de fusion","Animación de fusión","Verschmelzung","Анимация слияния","병합 애니메이션"],
  "绘制图案": ["繪製圖案","དཔེ་རིས་འབྲི།","Draw pattern","パターンを描く","Tracer un motif","Dibujar patrón","Muster zeichnen","Нарисовать узор","패턴 그리기"],
  "窗口选择": ["選擇視窗","སྒེའུ་ཁུང་འདེམས།","Choose window","ウィンドウ選択","Choisir la fenêtre","Elegir ventana","Fenster wählen","Выбрать окно","창 선택"],
  "热词布局": ["熱門詞彙排版","ཚ་ཤོས་ཐ་སྙད་སྒྲིག་པ།","Trending tag layout","人気タグの配置","Disposition des tendances","Diseño de tendencias","Trendbegriffe anordnen","Разметка популярных тегов","인기 태그 배치"],
  "字体映射": ["字型對應","ཡིག་གཟུགས་སྦྱོར་བ།","Font mapping","フォント対応","Association de polices","Asignación de fuentes","Schriftzuordnung","Сопоставление шрифтов","글꼴 매핑"],
  "图片金额": ["圖片金額","པར་རིས་དངུལ་འབོར།","Amount in image digits","画像数字の金額","Montant en chiffres illustrés","Importe con cifras gráficas","Betrag als Bildziffern","Сумма цифрами-картинками","이미지 숫자로 금액 표시"],
  "图像角度": ["影像角度","པར་རིས་ཟུར་ཚད།","Image angle","画像の角度","Angle de l’image","Ángulo de imagen","Bildwinkel","Угол изображения","이미지 각도"],
  "分栏联动": ["分欄連動","རིགས་དང་ནང་དོན་སྦྲེལ་ཐོ།","Linked category menu","カテゴリ連動メニュー","Menu de catégories lié","Menú de categorías vinculado","Verknüpftes Kategoriemenü","Связанное меню категорий","카테고리 연동 메뉴"],
  "图片读取": ["讀取圖片","ཐུམ་ནང་གི་པར་ཀློག་པ།","Bundle image loading","バンドル画像の読み込み","Chargement des images intégrées","Carga de imágenes incluidas","Bilder aus Bundles laden","Загрузка встроенных изображений","번들 이미지 로딩"],
  "共享状态互斥": ["共享狀態互斥","མཉམ་སྤྱོད་གནས་སྟངས་ཟྭ།","Shared state locks","共有状態のロック","Verrouillage de l’état partagé","Bloqueo de estado compartido","Sperren für gemeinsame Daten","Блокировки общего состояния","공유 상태 잠금"],
  "点击红包": ["點擊紅包","ཤོག་དམར་ལ་ནོན།","Tap red envelope","お年玉袋をタップ","Toucher l’enveloppe rouge","Toca el sobre rojo","Roten Umschlag antippen","Коснитесь красного конверта","빨간 봉투 누르기"],
  "链式配置": ["鏈式設定","རིམ་སྦྲེལ་སྒྲིག་འགོད།","Chained setup","チェーン設定","Configuration en chaîne","Configuración encadenada","Verkettete Konfiguration","Цепочка настроек","체인 설정"],
  "长文滚动": ["長文捲動","ཡིག་རིང་འགྲིལ་བ།","Scroll long text","長文スクロール","Faire défiler le texte","Desplazar texto largo","Langtext scrollen","Прокрутка текста","긴 글 스크롤"],
  "媒体编辑": ["媒體編輯","སྨྱན་བྱད་རྩོམ་སྒྲིག","Edit media","メディア編集","Modifier un média","Editar medios","Medien bearbeiten","Редактор медиа","미디어 편집"],
  "菜单与子视图": ["選單與子檢視","འདེམས་ཐོ་དང་ཡན་ལག་མཐོང་རིས།","Menus and subviews","メニューとサブビュー","Menus et sous-vues","Menús y subvistas","Menüs und Unteransichten","Меню и вложенные виды","메뉴와 하위 뷰"],
  "离线消息": ["離線訊息","དྲ་བྲལ་འཕྲིན་ཐུང་།","Offline messages","オフラインメッセージ","Messages hors ligne","Mensajes sin conexión","Offline-Nachrichten","Офлайн-сообщения","오프라인 메시지"],
  "文本模型": ["文字模型","ཡིག་གཟུགས་དཔེ་དབྱིབས།","Text model","テキストモデル","Modèle de texte","Modelo de texto","Textmodell","Модель текста","텍스트 모델"],
  "接收速率": ["接收速率","དྲ་ལེན་མགྱོགས་ཚད་ལྟ་ཞིབ།","Receive rate monitor","受信速度の監視","Suivi du débit entrant","Monitor de recepción","Empfangsrate überwachen","Мониторинг скорости приёма","네트워크 수신 속도 모니터"],
  "双向流量采样": ["雙向流量取樣","དྲ་རྒྱའི་རྒྱུག་ཚད་དཔེ་ལེན།","Network traffic sampler","通信量のサンプリング","Échantillonnage du trafic réseau","Muestreo del tráfico de red","Netzwerkverkehr erfassen","Сбор статистики трафика","네트워크 트래픽 샘플러"],
  "人员记录": ["人員紀錄","ObjectBox མི་སྣའི་ཐོ་ཟམ།","ObjectBox person record bridge","ObjectBox 人物データ連携","Passerelle de fiches ObjectBox","Puente de registros personales de ObjectBox","ObjectBox-Brücke für Personendaten","Связь с записями о людях в ObjectBox","ObjectBox 인물 기록 브리지"],
  "录音波形": ["錄音波形","སྒྲ་ཕབ་རླབས་དབྱིབས།","Recording waveform","録音波形","Forme d’onde enregistrée","Onda de grabación","Aufnahmewellenform","Волна записи","녹음 파형"],
  "选择历史头像": ["選擇歷史頭像","སྔར་གྱི་མགོ་པར་འདེམས།","Pick a past avatar","以前のアバターを選択","Choisir un ancien avatar","Elegir un avatar anterior","Früheres Profilbild wählen","Выбрать прошлый аватар","이전 프로필 사진 선택"],
  "日历选中": ["行事曆選取","ལོ་ཐོ་ནས་འདེམས།","Calendar selection","カレンダー選択","Sélection du calendrier","Selección de calendario","Kalenderauswahl","Выбор в календаре","달력 선택"],
  "系统来电": ["系統來電","མ་ལག་ཁ་པར་འབྱོར་བའི་སྦྲེལ་མཐུད།","Incoming call integration","システム着信連携","Intégration des appels entrants","Integración de llamadas entrantes","Eingehende Anrufe einbinden","Интеграция входящих вызовов","시스템 수신 전화 연동"],
  "嵌套回复": ["巢狀回覆","ལན་རིམ་བརྩེགས།","Nested replies","入れ子の返信","Réponses imbriquées","Respuestas anidadas","Verschachtelte Antworten","Вложенные ответы","대댓글"],
  "国际电话区号": ["國際電話區碼","རྒྱལ་ཁབ་ཀྱི་ཁ་པར་ཨང་།","Calling codes","国と電話番号","Indicatifs téléphoniques","Prefijos telefónicos","Ländervorwahlen","Телефонные коды","국가 번호"],
  "等比换算": ["等比換算","བསྡུར་ཚད་བསྒྱུར་བ།","Proportional scaling","比例変換","Échelle proportionnelle","Escala proporcional","Proportional skalieren","Пропорциональный масштаб","비율 변환"],
  "设备检测报告": ["裝置檢測報告","སྒྲིག་ཆས་ཀྱི་ཉེན་ཁ།","Device risk report","端末リスクレポート","Risques de l’appareil","Riesgos del dispositivo","Geräterisiken","Риски устройства","기기 위험 보고서"],
  "列表编辑": ["編輯清單","བཟོ་བཅོས་ཐུབ་པའི་ཐོ།","Editable lists","編集可能なリスト","Listes modifiables","Listas editables","Bearbeitbare Listen","Редактируемые списки","편집 가능한 목록"],
  "表格定位": ["表格定位","རེའུ་མིག་གནས་འཚོལ།","Locate a cell","セルの位置","Repérer une cellule","Localizar una celda","Zelle finden","Найти ячейку","셀 위치 찾기"],
  "图形验证": ["圖形驗證","རིས་ཀྱི་ར་སྤྲོད་ཨང་།","Image CAPTCHA","画像認証","CAPTCHA visuel","CAPTCHA visual","Bild-CAPTCHA","Графическая капча","이미지 인증 코드"],
  "表单避让": ["表單避讓","མཐེབ་གཞོང་གཡོལ་བ།","Keyboard avoidance","キーボード回避","Évitement du clavier","Ajuste al teclado","Tastaturabstand","Учёт клавиатуры","키보드 회피"],
  "列表长按菜单": ["列表長按菜單","རིང་གནོན་འདེམས་ཐོ།","Long-press menus","長押しメニュー","Menu par appui long","Menú de pulsación larga","Menü bei langem Drücken","Меню по удержанию","길게 누르기 메뉴"],
  "侧滑操作": ["側滑操作","གཞོགས་འདྲེད་མཐེབ།","Swipe actions","スワイプ操作","Actions par balayage","Acciones al deslizar","Wischaktionen","Действия по смахиванию","스와이프 동작"],
  "标记预览": ["標記預覽","Markdown སྔོན་ལྟ།","Markdown preview","Markdown プレビュー","Aperçu Markdown","Vista previa Markdown","Markdown-Vorschau","Просмотр Markdown","Markdown 미리보기"],
  "媒体来源": ["媒體來源","པར་མཛོད་དང་པར་ཆས།","Media source sheet","メディア選択シート","Choix de la source","Origen de medios","Medienauswahl","Выбор источника","미디어 선택 패널"],
  "有界计数": ["有界計數","གྲངས་ཀའི་གོམ་འགྲོས།","Bounded stepper","範囲付きステッパー","Compteur borné","Selector con límites","Schrittregler mit Grenzen","Счётчик с пределами","범위 지정 스테퍼"],
  "链接路由": ["連結路由","སྦྲེལ་ཐག་ལམ་སྟོན།","Link routing","リンク振り分け","Routage des liens","Enrutamiento de enlaces","Link-Routing","Маршрутизация ссылок","링크 라우팅"],
  "补丁开关": ["修補程式開關","བཟོ་བཅོས་སྒོ་འབྱེད།","Toggle patch","パッチの切替","Activer le correctif","Activar parche","Patch umschalten","Включить патч","패치 전환"],
  "计时协议": ["計時協定","དུས་ཚད་གྲོས་མཐུན།","Timer protocol","タイマーのプロトコル","Protocole du minuteur","Protocolo del temporizador","Timer-Protokoll","Протокол таймера","타이머 프로토콜"],
  "列表刷新": ["重新整理清單","ཐོ་གཞུང་གསར་སྒྱུར།","Refresh list","リスト更新","Actualiser la liste","Actualizar lista","Liste aktualisieren","Обновить список","목록 새로고침"],
  "对象生命周期": ["物件生命週期","དངོས་པོའི་ཚེ་འཁོར།","Object lifecycle","オブジェクトの生存期間","Cycle de vie de l’objet","Ciclo de vida del objeto","Objektlebenszyklus","Жизненный цикл объекта","객체 수명 주기"],
  "搜索结果": ["搜尋結果","འཚོལ་འབྲས།","Search results","検索結果","Résultats de recherche","Resultados de búsqueda","Suchergebnisse","Результаты поиска","검색 결과"],
  "分布式编号": ["分散式編號","Snowflake ཨང་།","Snowflake IDs","Snowflake ID","Identifiants Snowflake","ID Snowflake","Snowflake-IDs","Идентификаторы Snowflake","Snowflake ID"],
  "开屏跳转": ["啟動畫面跳轉","འགོ་འཛུགས་ཤོག་ངོས་བརྗེ།","Launch redirect","起動画面の遷移","Redirection au lancement","Redirección al iniciar","Startweiterleitung","Переход при запуске","시작 화면 전환"],
  "隔离测试窗口": ["隔離測試視窗","ལོགས་བཀར་ཚོད་ལྟའི་སྒེའུ་ཁུང་།","Isolated test window","独立テスト画面","Fenêtre de test isolée","Ventana de prueba aislada","Isoliertes Testfenster","Отдельное окно тестов","격리된 테스트 창"],
  "定时任务": ["定時工作","དུས་བཀག་ལས་ཀ","Scheduled tasks","予約タスク","Tâches planifiées","Tareas programadas","Geplante Aufgaben","Задачи по расписанию","예약 작업"],
  "计时器管理": ["計時器管理","དུས་ཚད་འཛིན་སྐྱོང་།","Manage timers","タイマー管理","Gérer les minuteurs","Gestionar temporizadores","Timer verwalten","Управление таймерами","타이머 관리"],
  "平台能力": ["平台功能","སྟེགས་བུའི་བྱེད་ནུས།","Platform capabilities","プラットフォーム機能","Fonctions de la plateforme","Funciones de plataforma","Plattformfunktionen","Возможности платформы","플랫폼 기능"],
  "短视频录制": ["短視頻錄制","བརྙན་ཐུང་ཕབ་ལེན།","Short video recording","短い動画の撮影","Vidéos courtes","Vídeos cortos","Kurzvideoaufnahme","Короткие видео","짧은 동영상 녹화"],
  "语音片段": ["語音片段","སྐད་ཆའི་དུམ་བུ།","Voice clip","音声クリップ","Extrait vocal","Clip de voz","Sprachclip","Фрагмент записи","음성 클립"],
  "双向通道": ["雙向通道","ཕྱོགས་གཉིས་རྒྱུ་ལམ།","Two-way channel","双方向チャネル","Canal bidirectionnel","Canal bidireccional","Zweiwegekanal","Двусторонний канал","양방향 채널"],
  "半屏转场": ["半螢幕轉場","བརྙན་ཡོལ་ཕྱེད་བརྗེ།","Half-screen transition","ハーフ画面遷移","Transition en demi-écran","Transición a media pantalla","Halbseitenübergang","Переход на полэкрана","반 화면 전환"],
  "进度调整": ["調整進度","འཕེལ་ཚད་སྒྲིག","Adjust progress","進捗の調整","Ajuster la progression","Ajustar progreso","Fortschritt ändern","Изменить прогресс","진행률 조정"],
  "随机数组下标": ["隨機陣列索引","སྐབས་བསྟུན་གྲངས་རྟགས།","Random array index","ランダムな配列添字","Indice aléatoire","Índice de matriz aleatorio","Zufälliger Arrayindex","Случайный индекс массива","임의 배열 인덱스"],
  "文字识别": ["文字辨識","དྲ་མེད་ཡིག་ངོས་འཛིན།","Offline OCR","オフライン OCR","OCR hors ligne","OCR sin conexión","Offline-Texterkennung","Локальное распознавание","오프라인 OCR"],
  "截取视图": ["擷取檢視畫面","བརྙན་ཡོལ་པར་ལེན།","Screen capture","画面キャプチャ","Capture d’écran","Capturas de pantalla","Bildschirmaufnahme","Снимки экрана","화면 캡처"],
  "链接解析": ["解析連結","སྦྲེལ་ཐག་དབྱེ་ཞིབ།","Parse link","リンク解析","Analyser le lien","Analizar enlace","Link analysieren","Разбор ссылки","링크 분석"],
  "悬浮帮助按钮": ["浮動說明按鈕","འཕྱོ་བའི་རོགས་མཐེབ།","Floating help button","ヘルプのフロートボタン","Bouton d’aide flottant","Botón flotante de ayuda","Schwebende Hilfetaste","Плавающая кнопка помощи","플로팅 도움말 버튼"],
  "按钮与分页": ["按鈕與分頁","མཐེབ་དང་ཤོག་དབྱེ།","Buttons and pages","ボタンとページ","Boutons et pages","Botones y páginas","Tasten und Seiten","Кнопки и страницы","버튼과 페이지"],
  "日期与时间": ["日期與時間","ཚེས་གྲངས་དང་དུས་ཚོད།","Date and time","日付と時刻","Date et heure","Fecha y hora","Datum und Uhrzeit","Дата и время","날짜와 시간"],
  "上传进度": ["上傳進度","ཡར་འཇོག་འཕེལ་ཚད།","Upload progress","アップロード進捗","Envoi en cours","Progreso de subida","Upload-Fortschritt","Ход отправки","업로드 진행률"],
  "钱包卡片": ["錢包卡片","བྱང་བུ་བརྩེགས་མ།","Wallet card stack","ウォレットのカード","Cartes empilées","Tarjetas apiladas","Kartenstapel","Стопка карт","지갑 카드 스택"],
  "栏目联动": ["欄目連動","ལེ་ཚན་སྦྲེལ་མཐུད།","Linked sections","セクション連動","Rubriques liées","Secciones vinculadas","Verknüpfte Bereiche","Связанные разделы","섹션 연동"],
  "菜单主按钮": ["選單主按鈕","དཀར་ཆག་མཐེབ་གཙོ་བོ།","Main menu button","メインメニューボタン","Bouton principal du menu","Botón principal del menú","Hauptmenütaste","Кнопка главного меню","기본 메뉴 버튼"],
  "键路径检查": ["檢查鍵路徑","ལྡེ་མིག་གི་ལམ་ཞིབ་བཤེར།","Check key path","キーパス検証","Vérifier le chemin de clé","Verificar ruta de clave","Schlüsselpfad prüfen","Проверка пути ключа","키 경로 확인"],
  "蜂窝可达策略": ["行動網路連線原則","འགུལ་དྲའི་མཐུད་སྦྲེལ།","Cellular reachability","モバイル回線","Réseau mobile","Conectividad móvil","Mobilfunkstatus","Сотовая связь","모바일 연결"],
  "连接初始化": ["初始化連線","སྦྲེལ་མཐུད་འགོ་འཛུགས།","Initialize connection","接続の初期化","Initialiser la connexion","Iniciar conexión","Verbindung aufbauen","Настройка подключения","연결 초기화"],
  "系统操作菜单": ["系統動作選單","མ་ལག་བརྡ་སྒྲོམ།","Alerts and action sheets","アラートと操作シート","Alertes et menus","Alertas y menús","Dialoge und Aktionsmenüs","Диалоги и действия","알림과 동작 시트"],
  "多行输入占位": ["多行輸入提示","ཡིག་ཕྲེང་མང་པོའི་གསལ་འདེབས།","Multiline placeholders","複数行の入力ヒント","Indications multilignes","Marcadores multilínea","Mehrzeilige Platzhalter","Многострочная подсказка","여러 줄 입력 힌트"],
  "异步图文加载": ["非同步載入圖文","རིས་ཡིག་དུས་མི་མཉམ་པར་འཇུག","Async text and images","画像と文の非同期読込み","Texte et images asynchrones","Texto e imágenes asíncronos","Bild und Text asynchron","Асинхронная загрузка текста и фото","이미지와 글 비동기 로드"],
  "弹窗显示": ["顯示彈出視窗","འཕར་སྒེའུ་སྟོན།","Show popup","ポップアップ表示","Afficher la fenêtre","Mostrar ventana","Popup anzeigen","Показать окно","팝업 표시"],
  "弹层参数": ["彈出層參數","འཕར་སྒེའུའི་སྒྲིག་འགོད།","Popup settings","ポップアップ設定","Réglages de la fenêtre","Ajustes de ventana","Popup-Einstellungen","Параметры окна","팝업 설정"],
  "基础对象继承": ["基底物件繼承","རྩ་བའི་དངོས་པོ་རྒྱུན་འཛིན།","Base object inheritance","基底オブジェクトの継承","Héritage de l’objet de base","Herencia del objeto base","Basisobjekt vererben","Наследование объекта","기본 객체 상속"],
  "权限请求": ["要求權限","དབང་ཆ་ཞུ་བ།","Request permission","権限の要求","Demander l’autorisation","Solicitar permiso","Berechtigung anfragen","Запрос разрешения","권한 요청"],
  "滑动验证": ["滑動驗證","འདྲེད་མཐེབ་ར་སྤྲོད།","Slider challenge","スライダー認証","Vérification par curseur","Verificación deslizante","Schieberegler-Prüfung","Проверка ползунком","슬라이더 인증"],
  "明暗配色": ["明暗配色","རང་འགུལ་ཁ་དོག།","Adaptive colours","動的な色","Couleurs adaptatives","Colores adaptativos","Adaptive Farben","Адаптивные цвета","동적 색상"],
  "查询参数": ["查詢參數","འཚོལ་ཞིབ་གྲངས་ཚད།","Query parameters","クエリパラメーター","Paramètres de requête","Parámetros de consulta","Abfrageparameter","Параметры запроса","쿼리 매개변수"],
  "界面帧率": ["介面幀率","ངོས་འཆར་གྱི་བརྙན་ཚད།","UI frame rate","画面のフレームレート","Fréquence d’affichage","Fotogramas por segundo","Bildrate der Oberfläche","Частота кадров","화면 프레임 속도"],
  "请求与缓存": ["請求與快取","དྲ་རྒྱའི་རེ་ཞུ་དང་གནས་སྐབས་ཉར་ཚགས།","Requests and caching","通信とキャッシュ","Requêtes et cache","Peticiones y caché","Anfragen und Cache","Запросы и кеш","요청과 캐시"],
  "视频控制层": ["影片控制層","བརྙན་གཏོང་ཚོད་འཛིན།","Video controls","動画の操作","Commandes vidéo","Controles de vídeo","Videosteuerung","Управление видео","동영상 제어"],
  "甘特图任务": ["甘特圖工作","གན་ཐི་རི་མོའི་ལས་ཀ","Gantt tasks","ガントチャートのタスク","Tâches de Gantt","Tareas de Gantt","Gantt-Aufgaben","Задачи диаграммы Ганта","간트 차트 작업"],
  "下拉菜单": ["下拉選單","གནས་འཛིན་འདེམས་ཐོ།","Anchored menu","アンカーメニュー","Menu ancré","Menú anclado","Verankertes Menü","Привязанное меню","앵커 메뉴"],
  "选择证书固定": ["選擇證書固定","དཔང་ཡིག་ངེས།","Pin certificate","証明書を固定","Épingler le certificat","Fijar certificado","Zertifikat fixieren","Закрепить сертификат","인증서 고정"],
  "开启域名校验": ["開啟域名校驗","ཁོངས་མིང་བརྟག","Verify domain","ドメイン検証","Vérifier le domaine","Verificar dominio","Domain prüfen","Проверять домен","도메인 검증"],
  "重置策略": ["重置策略","སྲིད་ཇུས་སླར་སྒྲིག","Reset policy","ポリシーをリセット","Réinitialiser la stratégie","Restablecer política","Richtlinie zurücksetzen","Сбросить политику","정책 초기화"],
  "勾选": ["勾選","འདེམས།","Check","チェックする","Cocher","Marcar","Ankreuzen","Отметить","체크"],
  "取消勾选": ["取消勾選","འདེམས་མེད།","Uncheck","チェック解除","Décocher","Desmarcar","Abwählen","Снять отметку","체크 해제"],
  "确认日期": ["確認日期","ཚེས་གཏན་འཁེལ།","Confirm date","日付を確定","Confirmer la date","Confirmar fecha","Datum bestätigen","Подтвердить дату","날짜 확인"],
  "选定": ["選定","འདེམས།","Select","選択","Sélectionner","Seleccionar","Auswählen","Выбрать","선택"],
  "识别型号": ["識別型號","རིགས་ངོས་འཛིན།","Detect model","機種を判定","Détecter le modèle","Detectar modelo","Modell erkennen","Определить модель","모델 확인"],
  "切换未知型号": ["切換未知型號","རིགས་མི་ཤེས།","Unknown model","不明な機種へ","Modèle inconnu","Modelo desconocido","Unbekanntes Modell","Неизвестная модель","알 수 없는 모델"],
  "重置": ["重置","སླར་སྒྲིག","Reset","リセット","Réinitialiser","Restablecer","Zurücksetzen","Сбросить","초기화"],
  "推入详情": ["推入詳情","ཞིབ་ཕྲ་ཁ་ཕྱེ།","Open details","詳細を開く","Voir les détails","Ver detalles","Details öffnen","Открыть детали","상세 보기"],
  "侧滑返回": ["側滑返回","བཤུད་ནས་ལོག","Swipe back","スワイプで戻る","Balayer pour revenir","Deslizar para volver","Zurückwischen","Смахнуть назад","밀어서 뒤로"],
  "拼接子路径": ["拼接子路徑","ཡན་ལག་ལམ་སྦྲེལ།","Append subpath","子パスを追加","Ajouter un sous-chemin","Añadir subruta","Unterpfad anhängen","Добавить подпуть","하위 경로 추가"],
  "创建目录": ["創建目錄","དཀར་ཆག་བཟོ།","Create folder","フォルダ作成","Créer un dossier","Crear carpeta","Ordner erstellen","Создать папку","폴더 만들기"],
  "重置示例": ["重置示例","དཔེ་སླར་སྒྲིག","Reset example","例をリセット","Réinitialiser l’exemple","Restablecer ejemplo","Beispiel zurücksetzen","Сбросить пример","예제 초기화"],
  "写入笔记": ["寫入筆記","ཟིན་བྲིས་འབྲི།","Save note","メモを保存","Enregistrer la note","Guardar nota","Notiz speichern","Сохранить заметку","메모 저장"],
  "返回成功": ["返回成功","ལེགས་གྲུབ་སྤྲོད།","Return success","成功を返す","Renvoyer un succès","Devolver éxito","Erfolg melden","Вернуть успех","성공 반환"],
  "模拟写入失败": ["模擬寫入失敗","འབྲི་ནོར་ལད་ཟློས།","Simulate write error","書込失敗を再現","Simuler une erreur d’écriture","Simular fallo de escritura","Schreibfehler simulieren","Имитировать сбой записи","쓰기 오류 모의"],
  "重建内存库": ["重建記憶體庫","གཞི་མཛོད་བསྐྱར་བཟོ།","Rebuild memory DB","メモリDB再作成","Recréer la base en mémoire","Recrear BD en memoria","In-Memory-DB neu anlegen","Пересоздать БД в памяти","메모리 DB 재생성"],
  "下一天": ["下一天","སང་ཉིན།","Next day","翌日","Jour suivant","Día siguiente","Nächster Tag","Следующий день","다음 날"],
  "下一周": ["下一周","གཟའ་འཁོར་རྗེས་མ།","Next week","翌週","Semaine suivante","Semana siguiente","Nächste Woche","Следующая неделя","다음 주"],
  "回到本周": ["回到本週","གཟའ་འཁོར་འདི།","This week","今週に戻る","Cette semaine","Esta semana","Diese Woche","Текущая неделя","이번 주"],
  "周一为首日": ["週一為首日","ཟླ་བ་ནས་འགོ་ཚུགས།","Start on Monday","月曜始まり","Lundi en premier","Empezar en lunes","Montag zuerst","Начать с понедельника","월요일부터"],
  "周日为首日": ["週日為首日","ཉི་མ་ནས་འགོ་ཚུགས།","Start on Sunday","日曜始まり","Dimanche en premier","Empezar en domingo","Sonntag zuerst","Начать с воскресенья","일요일부터"],
  "进入详情": ["進入詳情","ཞིབ་ཕྲ་ཁ་ཕྱེ།","Open details","詳細を開く","Voir les détails","Ver detalles","Details öffnen","Открыть детали","상세 보기"],
  "添加副标题": ["添加副標題","ཁ་བྱང་ཕལ་པ་སྣོན།","Add subtitle","副題を追加","Ajouter un sous-titre","Añadir subtítulo","Untertitel hinzufügen","Добавить подзаголовок","부제목 추가"],
  "回到首页": ["回到首頁","གཙོ་ངོས་ལོག","Back to home","ホームに戻る","Retour à l’accueil","Volver al inicio","Zur Startseite","На главную","홈으로"],
  "发起验证": ["發起驗證","ར་སྤྲོད་འགོ་འཛུགས།","Start verification","認証を開始","Lancer la vérification","Iniciar verificación","Prüfung starten","Начать проверку","인증 시작"],
  "模拟回调": ["模擬回調","ཕྱིར་འབོད་ལད་ཟློས།","Simulate callback","コールバック再現","Simuler le rappel","Simular callback","Rückruf simulieren","Имитировать вызов","콜백 모의"],
  "重新开始": ["重新開始","བསྐྱར་འགོ་འཛུགས།","Restart","もう一度","Recommencer","Empezar de nuevo","Neu starten","Начать заново","다시 시작"],
  "提取摘要": ["提取摘要","བསྡུས་དོན་འདོན།","Extract summary","概要を抽出","Extraire le résumé","Extraer resumen","Kurztext extrahieren","Извлечь сводку","요약 추출"],
  "模拟解析失败": ["模擬解析失敗","དབྱེ་ནོར་ལད་ཟློས།","Simulate parse error","解析失敗を再現","Simuler une erreur d’analyse","Simular error de análisis","Lesefehler simulieren","Имитировать сбой разбора","파싱 오류 모의"],
  "重载段落": ["重載段落","དུམ་བུ་བསྐྱར་འཇུག","Reload paragraph","段落を再読込","Recharger le paragraphe","Recargar párrafo","Absatz neu laden","Обновить абзац","문단 다시 로드"],
  "仅视频": ["僅影片","བརྙན་ཁོ་ན།","Videos only","動画のみ","Vidéos seulement","Solo vídeos","Nur Videos","Только видео","동영상만"],
  "混选": ["混選","འདྲེས་འདེམས།","Mixed selection","混合選択","Sélection mixte","Selección mixta","Gemischte Auswahl","Смешанный выбор","혼합 선택"],
  "仅图片": ["僅圖片","པར་ཁོ་ན།","Images only","画像のみ","Images seulement","Solo imágenes","Nur Bilder","Только фото","이미지만"],
  "关联管理器": ["關聯管理器","དོ་དམ་ཆས་སྦྲེལ།","Link manager","マネージャー連携","Lier le gestionnaire","Vincular gestor","Manager verbinden","Связать менеджер","관리자 연결"],
  "重新装配": ["重新裝配","བསྐྱར་བཟོ།","Recreate","再作成","Recréer","Recrear","Neu erstellen","Создать заново","다시 만들기"],
  "启用避让": ["啟用避讓","སྐྱོལ་བ་སྤྱོད།","Avoid keyboard","キーボード回避","Éviter le clavier","Evitar teclado","Tastatur ausweichen","Учитывать клавиатуру","키보드 피하기"],
  "点击空白处": ["點擊空白處","སྟོང་སར་རེག","Tap outside","余白をタップ","Toucher en dehors","Tocar fuera","Daneben tippen","Нажать вне поля","빈 곳 탭"],
  "退出输入页": ["退出輸入頁","འཇུག་ངོས་ནས་ཐོན།","Exit input screen","入力画面を閉じる","Quitter la saisie","Salir del formulario","Eingabe verlassen","Выйти из ввода","입력 화면 종료"],
  "创建请求": ["創建請求","རེ་ཞུ་བཟོ།","Create request","リクエスト作成","Créer une requête","Crear solicitud","Anfrage erstellen","Создать запрос","요청 생성"],
  "配置提示": ["配置提示","བརྡ་སྒྲིག","Set hint","ヒント設定","Régler l’indication","Configurar aviso","Hinweis festlegen","Задать подсказку","안내 설정"],
  "切换注册": ["切換註冊","ཐོ་འགོད།","Sign up","新規登録","S’inscrire","Registrarse","Registrieren","Регистрация","가입하기"],
  "找回密码": ["找回密碼","གསང་ཚིག་སླར་གསོ།","Recover password","パスワード再設定","Récupérer le mot de passe","Recuperar contraseña","Passwort zurücksetzen","Восстановить пароль","비밀번호 찾기"],
  "切换侧轨": ["切換側軌","ཟུར་ཐོ་བརྗེ།","Switch sidebar","サイドバー切替","Changer de volet","Cambiar barra lateral","Seitenleiste wechseln","Сменить панель","사이드바 전환"],
  "返回卡片": ["返回卡片","བྱང་བུར་ལོག","Back to card","カードに戻る","Retour à la carte","Volver a la tarjeta","Zur Karte","К карточке","카드로 돌아가기"],
  "切换到测试版": ["切換到測試版","ཚོད་ལྟའི་ཐོན་རིམ།","Test build","テスト版へ","Version de test","Versión de prueba","Testversion","Тестовая сборка","테스트 버전"],
  "模拟正式构建": ["模擬正式構建","དངོས་འགྲེམས་ལད་ཟློས།","Simulate release","正式版を再現","Simuler la production","Simular producción","Release simulieren","Имитировать релиз","출시 빌드 모의"],
  "恢复开发版": ["恢復開發版","གསར་སྤེལ་ཐོན་རིམ།","Restore dev build","開発版に戻る","Version de développement","Volver a desarrollo","Zur Entwicklerversion","К сборке разработки","개발 버전 복원"],
  "模拟向下拖动": ["模擬向下拖動","མར་འདྲུད།","Drag down","下へドラッグ","Glisser vers le bas","Arrastrar abajo","Nach unten ziehen","Потянуть вниз","아래로 드래그"],
  "模拟向右拖动": ["模擬向右拖動","གཡས་འདྲུད།","Drag right","右へドラッグ","Glisser à droite","Arrastrar a la derecha","Nach rechts ziehen","Потянуть вправо","오른쪽 드래그"],
  "模拟向上拖动": ["模擬向上拖動","ཡར་འདྲུད།","Drag up","上へドラッグ","Glisser vers le haut","Arrastrar arriba","Nach oben ziehen","Потянуть вверх","위로 드래그"],
  "模拟向左拖动": ["模擬向左拖動","གཡོན་འདྲུད།","Drag left","左へドラッグ","Glisser à gauche","Arrastrar a la izquierda","Nach links ziehen","Потянуть влево","왼쪽 드래그"],
  "完成解码": ["完成解碼","ཨང་འགྲོལ་རྫོགས།","Finish decoding","デコード完了","Terminer le décodage","Terminar decodificación","Dekodierung abschließen","Завершить декодирование","디코딩 완료"],
  "换一组": ["換一組","ཚོ་རྗེས་མ།","Next set","次の組","Groupe suivant","Grupo siguiente","Nächste Gruppe","Следующий набор","다음 묶음"],
  "清空缓存": ["清空快取","གསོག་འཇོག་སེལ།","Clear cache","キャッシュ消去","Vider le cache","Vaciar caché","Cache leeren","Очистить кеш","캐시 지우기"],
  "填充图文": ["填充圖文","པར་ཡིག་འཇུག","Add text and image","画像と文を追加","Ajouter texte et image","Añadir texto e imagen","Text und Bild einfügen","Добавить текст и фото","이미지와 글 추가"],
  "重新加载": ["重新載入","བསྐྱར་འཇུག","Reload","再読込","Recharger","Recargar","Neu laden","Обновить","다시 로드"],
  "英文昵称": ["英文暱稱","དབྱིན་མིང་།","English nickname","英語の愛称","Pseudo anglais","Alias inglés","Englischer Nickname","Английский ник","영문 별명"],
  "空昵称": ["空暱稱","མིང་སྟོང་།","Empty nickname","名前なし","Pseudo vide","Alias vacío","Leerer Nickname","Пустой ник","빈 별명"],
  "中文昵称": ["中文暱稱","རྒྱ་མིང་།","Chinese nickname","中国語の愛称","Pseudo chinois","Alias chino","Chinesischer Nickname","Китайский ник","중국어 별명"],
  "填入副标题": ["填入副標題","ཁ་བྱང་ཕལ་པ་སྣོན།","Add subtitle","副題を追加","Ajouter un sous-titre","Añadir subtítulo","Untertitel hinzufügen","Добавить подзаголовок","부제목 추가"],
  "挂载弹窗": ["掛載彈窗","འཕར་སྒྲོམ་སྟོན།","Show dialog","ダイアログ表示","Afficher le dialogue","Mostrar diálogo","Dialog öffnen","Открыть диалог","팝업 열기"],
  "重置内容": ["重置內容","ནང་དོན་སླར་གསོ།","Restore content","内容を復元","Restaurer le contenu","Restaurar contenido","Inhalt wiederherstellen","Восстановить содержимое","내용 복원"],
  "禁用按钮": ["禁用按鈕","མཐེབ་སྒོ་རྒྱག","Disable button","ボタン無効","Désactiver le bouton","Desactivar botón","Taste deaktivieren","Отключить кнопку","버튼 비활성화"],
  "启用高亮": ["啟用高亮","མངོན་གསལ་བྱེད།","Highlight","強調表示","Surligner","Resaltar","Hervorheben","Выделить","강조하기"],
  "恢复默认": ["恢復預設","སླར་སྒྲིག","Reset","リセット","Réinitialiser","Restablecer","Zurücksetzen","Сбросить","초기화"],
  "模拟取消": ["模擬取消","ཕྱིར་འཐེན་ལད་ཟློས།","Simulate cancellation","キャンセルを再現","Simuler l’annulation","Simular cancelación","Abbruch simulieren","Имитировать отмену","취소 모의"],
  "重试并通过": ["重試並通過","བསྐྱར་ཚོད་ལེགས་གྲུབ།","Retry and pass","再試行して成功","Réessayer avec succès","Reintentar con éxito","Erneut erfolgreich prüfen","Повторить успешно","재시도 성공"],
  "重新上锁": ["重新上鎖","ཟྭ་བསྐྱར་རྒྱག","Lock again","再ロック","Reverrouiller","Volver a bloquear","Erneut sperren","Снова заблокировать","다시 잠금"],
  "模拟无线网络": ["模擬無線網路","Wi-Fi ལད་ཟློས།","Simulate Wi-Fi","Wi-Fi を再現","Simuler le Wi-Fi","Simular wifi","WLAN simulieren","Имитировать Wi-Fi","Wi-Fi 모의"],
  "模拟蜂窝网络": ["模擬蜂窩網路","འགུལ་དྲ་ལད་ཟློས།","Simulate mobile data","モバイル通信を再現","Simuler le réseau mobile","Simular red móvil","Mobilfunk simulieren","Имитировать мобильную сеть","모바일 통신 모의"],
  "重建标签": ["重建標籤","རྟགས་བྱང་བསྐྱར་བཟོ།","Rebuild label","ラベル再作成","Recréer le libellé","Recrear etiqueta","Label neu erstellen","Пересоздать метку","레이블 재생성"],
  "传入参数": ["傳入參數","ཞུགས་གྲངས་སྤྲོད།","Pass arguments","引数を渡す","Passer les arguments","Pasar argumentos","Argumente übergeben","Передать аргументы","인수 전달"],
  "执行回调": ["執行回調","ཕྱིར་འབོད།","Run callback","コールバック実行","Exécuter le rappel","Ejecutar callback","Rückruf ausführen","Вызвать обработчик","콜백 실행"],
  "重新注册": ["重新註冊","བསྐྱར་ཐོ་འགོད།","Register again","再登録","Réinscrire","Volver a registrar","Erneut registrieren","Повторить регистрацию","다시 등록"],
  "选择设备": ["選擇裝置","སྒྲིག་ཆས་འདེམས།","Select device","端末を選択","Choisir l’appareil","Elegir dispositivo","Gerät wählen","Выбрать устройство","기기 선택"],
  "发现服务": ["發現服務","ཞབས་ཞུ་འཚོལ།","Find services","サービス検索","Chercher les services","Buscar servicios","Dienste suchen","Найти службы","서비스 찾기"],
  "发送指令": ["發送指令","བཀའ་སྐུར།","Send command","命令を送信","Envoyer la commande","Enviar comando","Befehl senden","Отправить команду","명령 전송"],
  "断开连接": ["斷開連接","སྦྲེལ་བ་གཅོད།","Disconnect","切断","Déconnecter","Desconectar","Trennen","Отключить","연결 해제"],
  "播放渐显": ["播放漸顯","རིམ་མངོན་གཏོང་།","Fade in","フェードイン","Fondu entrant","Fundido de entrada","Einblenden","Плавно показать","페이드인"],
  "结束动画": ["結束動畫","འགུལ་རིས་རྫོགས།","End animation","アニメ終了","Terminer l’animation","Finalizar animación","Animation beenden","Завершить анимацию","애니메이션 종료"],
  "重新演示": ["重新演示","བསྐྱར་འགོ་འཛུགས།","Restart","もう一度","Recommencer","Empezar de nuevo","Neu starten","Начать заново","다시 시작"],
  "枚举属性": ["枚舉屬性","ཁྱད་ཆོས་ཐོ་འགོད།","List properties","属性一覧","Lister les propriétés","Listar propiedades","Eigenschaften anzeigen","Список свойств","속성 나열"],
  "查看下一项": ["查看下一項","རྗེས་མ།","Next item","次の項目","Élément suivant","Siguiente elemento","Nächster Eintrag","Следующий пункт","다음 항목"],
  "查看父类": ["查看父類","ཕ་རིགས་ལྟ།","Superclass","親クラス","Superclasse","Superclase","Oberklasse","Родительский класс","상위 클래스"],
  "返回子类": ["返回子類","བུ་རིགས་ལོག","Subclass","子クラスへ","Sous-classe","Subclase","Unterklasse","Подкласс","하위 클래스"],
  "启动时钟": ["啟動時鐘","དུས་རྩིས་འགོ་འཛུགས།","Start timer","計時開始","Démarrer","Iniciar","Starten","Запустить","시작"],
  "前进一秒": ["前進一秒","སྐར་ཆ་ 1 སྣོན།","Advance 1 s","1秒進める","Avancer de 1 s","Avanzar 1 s","1 s vor","Вперёд на 1 с","1초 이동"],
  "停止时钟": ["停止時鐘","དུས་རྩིས་འཇོག","Stop timer","計時停止","Arrêter","Detener","Anhalten","Остановить","중지"],
  "重置时钟": ["重置時鐘","ཆུ་ཚོད་སླར་སྒྲིག","Reset clock","時計をリセット","Réinitialiser l’horloge","Reiniciar reloj","Uhr zurücksetzen","Сбросить часы","시계 초기화"],
  "跳到 L": ["跳到 L","L ལ་མཆོང་།","Go to L","Lへ","Aller à L","Ir a L","Zu L","К L","L로 이동"],
  "跳到 W": ["跳到 W","W ལ་མཆོང་།","Go to W","Wへ","Aller à W","Ir a W","Zu W","К W","W로 이동"],
  "回到 A": ["回到 A","A ལ་ལོག","Back to A","Aへ戻る","Retour à A","Volver a A","Zurück zu A","Назад к A","A로 복귀"],
  "快进 20 秒": ["快進 20 秒","སྐར་ཆ་ 20 སྣོན།","Advance 20 s","20秒進める","Avancer de 20 s","Avanzar 20 s","20 s vor","Вперёд на 20 с","20초 이동"],
  "快进到期": ["快進到期","དུས་ཚད་རྫོགས།","Skip to expiry","期限まで進める","Aller à l’expiration","Ir al vencimiento","Zum Ablauf","К истечению срока","만료 시점으로"],
  "恢复初始": ["恢復初始","སླར་སྒྲིག","Reset","リセット","Réinitialiser","Restablecer","Zurücksetzen","Сбросить","초기화"],
  "封装数据": ["封裝資料","གཞི་གྲངས་ཐུམ་སྒྲིལ།","Wrap data","データを格納","Encapsuler les données","Encapsular datos","Daten kapseln","Упаковать данные","데이터 래핑"],
  "还原内容": ["還原內容","ནང་དོན་སླར་གསོ།","Restore content","内容を復元","Restaurer le contenu","Restaurar contenido","Inhalt wiederherstellen","Восстановить содержимое","내용 복원"],
  "选择起始日": ["選擇起始日","འགོ་ཚེས་འདེམས།","Start date","開始日","Date de début","Fecha inicial","Startdatum","Дата начала","시작일"],
  "选择结束日": ["選擇結束日","མཇུག་ཚེས་འདེམས།","End date","終了日","Date de fin","Fecha final","Enddatum","Дата окончания","종료일"],
  "确认区间": ["確認區間","བར་མཚམས་ངེས།","Confirm range","期間を確定","Valider la période","Confirmar intervalo","Zeitraum bestätigen","Подтвердить период","범위 확인"],
  "重新选择": ["重新選擇","བསྐྱར་འདེམས།","Reselect","再選択","Resélectionner","Volver a elegir","Neu wählen","Выбрать заново","다시 선택"],
  "转换为 JSON": ["轉換為 JSON","JSON ལ་སྒྱུར།","Convert to JSON","JSONに変換","Convertir en JSON","Convertir a JSON","In JSON umwandeln","Преобразовать в JSON","JSON 변환"],
  "查看加载状态": ["查看載入狀態","འཇུག་ཚུལ་ལྟ།","Loading status","読込状態","État du chargement","Estado de carga","Ladestatus","Статус загрузки","로딩 상태"],
  "重置数据": ["重置資料","གཞི་གྲངས་སླར་སྒྲིག","Reset data","データ初期化","Réinitialiser les données","Restablecer datos","Daten zurücksetzen","Сбросить данные","데이터 초기화"],
  "展开面板": ["展開面板","ཁ་ཕྱེ།","Expand","展開","Développer","Expandir","Aufklappen","Развернуть","펼치기"],
  "切换栏目": ["切換欄目","སྡེ་ཚན་བརྗེ།","Switch section","項目切替","Changer de rubrique","Cambiar sección","Rubrik wechseln","Сменить раздел","섹션 전환"],
  "收起面板": ["收起面板","བསྡུ།","Collapse","折りたたむ","Réduire","Contraer","Einklappen","Свернуть","접기"],
  "查看构建号": ["查看構建號","བཟོ་ཨང་ལྟ།","Build number","ビルド番号","Numéro de build","Número de compilación","Buildnummer","Номер сборки","빌드 번호"],
  "合并显示": ["合併顯示","མཉམ་སྟོན།","Show together","まとめて表示","Afficher ensemble","Mostrar juntos","Gemeinsam anzeigen","Показать вместе","함께 표시"],
  "重新读取": ["重新讀取","བསྐྱར་ཀློག","Read again","再読込","Relire","Volver a leer","Erneut lesen","Прочитать снова","다시 읽기"],
  "添加选项": ["添加選項","གདམ་ག་སྣོན།","Add option","選択肢追加","Ajouter une option","Añadir opción","Option hinzufügen","Добавить вариант","옵션 추가"],
  "清空模型": ["清空模型","དཔེ་གཞི་སེལ།","Clear model","モデルを消去","Vider le modèle","Vaciar modelo","Modell leeren","Очистить модель","모델 비우기"],
  "恢复选项": ["恢復選項","གདམ་ག་སླར་གསོ།","Restore options","選択肢を復元","Restaurer les options","Restaurar opciones","Optionen wiederherstellen","Вернуть варианты","옵션 복원"],
  "打开筛选": ["打開篩選","འདེམས་ཆས་ཕྱེ།","Open filters","フィルター表示","Ouvrir les filtres","Abrir filtros","Filter öffnen","Открыть фильтры","필터 열기"],
  "排列标签": ["排列標籤","རྟགས་བྱང་སྒྲིག","Arrange tags","タグを整列","Disposer les étiquettes","Ordenar etiquetas","Tags anordnen","Расположить метки","태그 배치"],
  "返回账单": ["返回帳單","རྩིས་ཐོར་ལོག","Back to bills","明細に戻る","Retour aux factures","Volver a facturas","Zu Rechnungen","К счетам","청구서로"],
  "拉开圆点": ["拉開圓點","ཚེག་ཁ་འབྱེད།","Separate dots","点を離す","Écarter les points","Separar puntos","Punkte trennen","Раздвинуть точки","점 벌리기"],
  "开始刷新": ["開始刷新","གསར་འདོན།","Refresh","更新","Actualiser","Actualizar","Aktualisieren","Обновить","새로고침"],
  "完成刷新": ["完成刷新","གསར་འདོན་རྫོགས།","Finish refresh","更新完了","Fin d’actualisation","Finalizar actualización","Aktualisierung beenden","Завершить обновление","새로고침 완료"],
  "连接节点": ["連接節點","ཚེག་སྦྲེལ།","Connect dots","点をつなぐ","Relier les points","Unir puntos","Punkte verbinden","Соединить точки","점 연결"],
  "继续连线": ["繼續連線","མུ་མཐུད་སྦྲེལ།","Keep drawing","続きを描く","Continuer le tracé","Seguir trazando","Weiterzeichnen","Продолжить рисунок","계속 연결"],
  "清除图案": ["清除圖案","རི་མོ་སེལ།","Clear pattern","パターン消去","Effacer le motif","Borrar patrón","Muster löschen","Стереть рисунок","패턴 지우기"],
  "切换场景": ["切換場景","མཐོང་སྣང་བརྗེ།","Switch scene","シーン切替","Changer de scène","Cambiar escena","Szene wechseln","Сменить сцену","장면 전환"],
  "切回前台": ["切回前臺","མདུན་ལ་ལོག","Foreground","前面に戻す","Premier plan","Primer plano","In den Vordergrund","На передний план","포그라운드로"],
  "增加热词": ["增加熱詞","ཚ་ཚིག་སྣོན།","Add popular term","人気語を追加","Ajouter un mot populaire","Añadir término popular","Trendwort ergänzen","Добавить популярный запрос","인기 검색어 추가"],
  "添加头部": ["添加頭部","མགོ་སྣོན།","Add header","ヘッダー追加","Ajouter un en-tête","Añadir cabecera","Kopfzeile hinzufügen","Добавить шапку","헤더 추가"],
  "恢复单行": ["恢復單行","གྲལ་གཅིག","Single line","1行に戻す","Une ligne","Una línea","Einzeilig","Одна строка","한 줄로"],
  "查看搜索图标": ["查看搜索圖示","འཚོལ་རྟགས།","Search icon","検索アイコン","Icône de recherche","Icono de búsqueda","Suchsymbol","Значок поиска","검색 아이콘"],
  "查看确认图标": ["查看確認圖示","གཏན་འཁེལ་རྟགས།","Confirm icon","確認アイコン","Icône de validation","Icono de confirmación","Bestätigungssymbol","Значок подтверждения","확인 아이콘"],
  "查看收藏图标": ["查看收藏圖示","ཉར་རྟགས།","Favorite icon","お気に入りアイコン","Icône de favori","Icono de favorito","Favoritensymbol","Значок избранного","즐겨찾기 아이콘"],
  "插入小数点": ["插入小數點","བཅུ་གནས་ཚེག་སྣོན།","Add decimal point","小数点追加","Ajouter la décimale","Añadir separador decimal","Dezimalzeichen einfügen","Вставить разделитель","소수점 추가"],
  "补齐两位小数": ["補齊兩位小數","བཅུ་གནས་གཉིས།","Two decimals","小数2桁","Deux décimales","Dos decimales","Zwei Dezimalstellen","Два знака","소수 두 자리"],
  "重排数字": ["重排數字","གྲངས་བསྐྱར་སྒྲིག","Reorder digits","数字を並べ替え","Réordonner les chiffres","Reordenar cifras","Ziffern ordnen","Переставить цифры","숫자 재배열"],
  "顺时针旋转": ["順時針旋轉","གཡས་སྐོར།","Rotate clockwise","右回転","Tourner à droite","Girar a la derecha","Im Uhrzeigersinn","По часовой стрелке","시계 방향 회전"],
  "继续旋转": ["繼續旋轉","མུ་མཐུད་འཁོར།","Keep rotating","回転を続ける","Continuer à tourner","Seguir girando","Weiterdrehen","Вращать дальше","계속 회전"],
  "回到原位": ["回到原位","གནས་དེར་ལོག","Return to position","元の位置へ","Position initiale","Posición inicial","Zur Ausgangsposition","На исходное место","원위치"],
  "切换英语": ["切換英語","དབྱིན་སྐད།","English","英語","Anglais","Inglés","Englisch","Английский","영어"],
  "切换日语": ["切換日語","ཉི་ཧོང་སྐད།","Japanese","日本語","Japonais","Japonés","Japanisch","Японский","일본어"],
  "切换中文": ["切換中文","རྒྱ་སྐད།","Chinese","中国語","Chinois","Chino","Chinesisch","Китайский","중국어"],
  "选择饮品": ["選擇飲品","བཏུང་བ།","Drinks","飲み物","Boissons","Bebidas","Getränke","Напитки","음료"],
  "选择主食": ["選擇主食","ཟས་གཙོ།","Staples","主食","Aliments de base","Alimentos básicos","Grundnahrung","Основные блюда","주식"],
  "选择水果": ["選擇水果","ཤིང་ཏོག","Fruit","果物","Fruits","Fruta","Obst","Фрукты","과일"],
  "读取样例": ["讀取樣例","དཔེ་ཀློག","Read sample","例を読み込む","Lire l’exemple","Leer ejemplo","Beispiel lesen","Прочитать пример","예제 읽기"],
  "切换资源": ["切換資源","ཐོན་ཁུངས་བརྗེ།","Switch resource","リソース切替","Changer de ressource","Cambiar recurso","Ressource wechseln","Сменить ресурс","리소스 전환"],
  "重试加载": ["重試載入","བསྐྱར་འཇུག","Reload","再読込","Recharger","Recargar","Neu laden","Обновить","다시 로드"],
  "任务 A 加锁": ["任務 A 加鎖","A ཟྭ་རྒྱག","Lock A","Aをロック","Verrouiller A","Bloquear A","A sperren","Заблокировать A","A 잠금"],
  "任务 B 请求锁": ["任務 B 請求鎖","B ཟྭ་ཞུ།","B requests lock","Bがロック要求","B demande le verrou","B solicita bloqueo","B fordert Sperre an","B запрашивает блокировку","B 잠금 요청"],
  "释放 A 的锁": ["釋放 A 的鎖","A ཟྭ་ཕྱེ།","Unlock A","Aを解除","Déverrouiller A","Desbloquear A","A entsperren","Разблокировать A","A 잠금 해제"],
  "完成并解锁": ["完成並解鎖","རྫོགས་ནས་ཟྭ་ཕྱེ།","Finish and unlock","完了して解除","Finir et déverrouiller","Finalizar y desbloquear","Beenden und entsperren","Завершить и разблокировать","완료 및 잠금 해제"],
  "发放红包": ["發放紅包","ཤུབས་དམར་སྐུར།","Send envelope","紅包を送る","Envoyer l’enveloppe","Enviar sobre","Umschlag senden","Отправить конверт","봉투 보내기"],
  "领取红包": ["領取紅包","ཤུབས་དམར་ལེན།","Claim envelope","紅包を受け取る","Prendre l’enveloppe","Recoger sobre","Umschlag nehmen","Получить конверт","봉투 받기"],
  "再来一次": ["再來一次","བསྐྱར་འགོ་འཛུགས།","Restart","もう一度","Recommencer","Empezar de nuevo","Neu starten","Начать заново","다시 시작"],
  "设置文本": ["設定文字","ཡི་གེ་འཇུག","Set text","文字を入力","Saisir du texte","Escribir texto","Text eingeben","Ввести текст","텍스트 입력"],
  "设置颜色": ["設定顏色","ཁ་དོག་སྒྲིག","Set color","色を設定","Choisir la couleur","Elegir color","Farbe wählen","Выбрать цвет","색상 설정"],
  "重新配置": ["重新配置","བསྐྱར་སྒྲིག","Reconfigure","再設定","Reconfigurer","Reconfigurar","Neu konfigurieren","Перенастроить","재설정"],
  "向左滚动": ["向左滾動","གཡོན་བཤུད།","Swipe left","左へスワイプ","Glisser à gauche","Deslizar a la izquierda","Nach links wischen","Смахнуть влево","왼쪽으로 밀기"],
  "继续滚动": ["繼續滾動","མུ་མཐུད་བཤུད།","Keep scrolling","スクロール続行","Continuer à défiler","Seguir desplazando","Weiterscrollen","Продолжить прокрутку","계속 스크롤"],
  "从头播放": ["從頭播放","འགོ་ནས་གཏོང་།","Replay","最初から再生","Rejouer","Reproducir de nuevo","Erneut abspielen","Воспроизвести заново","처음부터 재생"],
  "选中照片": ["選中照片","པར་འདེམས།","Select photo","写真を選択","Choisir la photo","Elegir foto","Foto wählen","Выбрать фото","사진 선택"],
  "移除照片": ["移除照片","པར་སེལ།","Remove photo","写真を削除","Retirer la photo","Quitar foto","Foto entfernen","Удалить фото","사진 삭제"],
  "恢复照片": ["恢復照片","པར་སླར་གསོ།","Restore photo","写真を復元","Restaurer la photo","Restaurar foto","Foto wiederherstellen","Вернуть фото","사진 복원"],
  "查看收藏": ["查看收藏","ཉར་ཚགས།","Favorites","お気に入り","Favoris","Favoritos","Favoriten","Избранное","즐겨찾기"],
  "返回推荐": ["返回推薦","འོས་སྦྱོར་ལོག","Recommendations","おすすめへ","Suggestions","Recomendaciones","Empfehlungen","Рекомендации","추천으로"],
  "写入消息": ["寫入消息","འཕྲིན་འབྲི།","Write message","メッセージ作成","Écrire un message","Escribir mensaje","Nachricht schreiben","Написать сообщение","메시지 작성"],
  "重新打开": ["重新打開","བསྐྱར་ཕྱེ།","Reopen","再度開く","Rouvrir","Reabrir","Erneut öffnen","Снова открыть","다시 열기"],
  "确认投递": ["確認投遞","འབྱོར་ངེས།","Confirm delivery","配信を確認","Confirmer la livraison","Confirmar entrega","Zustellung bestätigen","Подтвердить доставку","전달 확인"],
  "重复确认": ["重複確認","བསྐྱར་གཏན་འཁེལ།","Confirm again","再確認","Confirmer à nouveau","Volver a confirmar","Erneut bestätigen","Подтвердить снова","재확인"],
  "清空样例": ["清空樣例","དཔེ་སེལ།","Clear sample","例を消去","Effacer l’exemple","Borrar ejemplo","Beispiel leeren","Очистить пример","예제 지우기"],
  "设置字体": ["設定字體","ཡིག་གཟུགས་སྒྲིག","Set font","フォント設定","Choisir la police","Elegir fuente","Schrift wählen","Выбрать шрифт","글꼴 설정"],
  "绑定标签": ["綁定標籤","རྟགས་བྱང་སྦྲེལ།","Bind label","ラベル連携","Lier le libellé","Vincular etiqueta","Label binden","Привязать метку","레이블 연결"],
  "重建模型": ["重建模型","དཔེ་གཞི་བསྐྱར་བཟོ།","Rebuild model","モデル再作成","Recréer le modèle","Recrear modelo","Modell neu erstellen","Пересоздать модель","모델 재생성"],
  "设置文字": ["設定文字","ཡི་གེ་འཇུག","Set text","文字を入力","Saisir du texte","Escribir texto","Text eingeben","Ввести текст","텍스트 입력"],
  "等待一秒": ["等待一秒","སྐར་ཆ་ 1 སྒུག","Wait 1 s","1秒待つ","Attendre 1 s","Esperar 1 s","1 s warten","Подождать 1 с","1초 대기"],
  "计算差值": ["計算差值","ཁྱད་པར་རྩིས།","Calculate difference","差分を計算","Calculer l’écart","Calcular diferencia","Differenz berechnen","Вычислить разницу","차이 계산"],
  "重新采样": ["重新採樣","བསྐྱར་དཔེ་ལེན།","Sample again","再サンプリング","Rééchantillonner","Repetir muestreo","Erneut erfassen","Повторить выборку","다시 추출"],
  "启动监测": ["啟動監測","ལྟ་ཞིབ་འགོ་འཛུགས།","Start monitoring","監視開始","Démarrer le suivi","Iniciar supervisión","Überwachung starten","Начать мониторинг","모니터링 시작"],
  "模拟下一秒": ["模擬下一秒","སྐར་ཆ་རྗེས་མ།","Next second","次の1秒","Seconde suivante","Segundo siguiente","Nächste Sekunde","Следующая секунда","다음 1초"],
  "停止监测": ["停止監測","ལྟ་ཞིབ་འཇོག","Stop monitoring","監視停止","Arrêter le suivi","Detener supervisión","Überwachung stoppen","Остановить мониторинг","모니터링 중지"],
  "重置监测": ["重置監測","ལྟ་ཞིབ་སླར་སྒྲིག","Reset monitor","監視をリセット","Réinitialiser le suivi","Reiniciar supervisión","Monitor zurücksetzen","Сбросить монитор","모니터링 초기화"],
  "新增小林": ["新增小林","ལིན་སྣོན།","Add Lin","林さんを追加","Ajouter Lin","Añadir a Lin","Lin hinzufügen","Добавить Линя","린 추가"],
  "新增小吴": ["新增小吳","ཝུའུ་སྣོན།","Add Wu","呉さんを追加","Ajouter Wu","Añadir a Wu","Wu hinzufügen","Добавить У","우 추가"],
  "删除小吴": ["刪除小吳","ཝུའུ་སེལ།","Delete Wu","呉さんを削除","Supprimer Wu","Eliminar a Wu","Wu löschen","Удалить У","우 삭제"],
  "删除小林": ["刪除小林","ལིན་སེལ།","Delete Lin","林さんを削除","Supprimer Lin","Eliminar a Lin","Lin löschen","Удалить Линя","린 삭제"],
  "结束录音": ["結束錄音","འཇུག་མཚམས་འཇོག","Stop recording","録音停止","Arrêter l’enregistrement","Detener grabación","Aufnahme stoppen","Остановить запись","녹음 중지"],
  "重新录制": ["重新錄製","བསྐྱར་སྒྲ་འཇུག","Record again","再録音","Réenregistrer","Volver a grabar","Neu aufnehmen","Записать заново","다시 녹음"],
  "查看上一张": ["查看上一張","པར་སྔ་མ།","Previous photo","前の写真","Photo précédente","Foto anterior","Vorheriges Foto","Предыдущее фото","이전 사진"],
  "回到最新": ["回到最新","གསར་ཤོས་ལོག","Latest","最新へ","Plus récent","Más reciente","Neuestes","К последнему","최신으로"],
  "选择次日": ["選擇次日","སང་ཉིན།","Next day","翌日","Jour suivant","Día siguiente","Nächster Tag","Следующий день","다음 날"],
  "切换到下周": ["切換到下週","གཟའ་འཁོར་རྗེས་མ།","Next week","翌週","Semaine suivante","Semana siguiente","Nächste Woche","Следующая неделя","다음 주"],
  "接听": ["接聽","ཁ་པར་ལེན།","Answer","応答","Répondre","Contestar","Annehmen","Ответить","받기"],
  "挂断": ["掛斷","ཁ་པར་འཇོག","Hang up","通話終了","Raccrocher","Colgar","Auflegen","Завершить вызов","끊기"],
  "再次呼入": ["再次呼入","བསྐྱར་འབོད།","New incoming call","再着信","Nouvel appel","Nueva llamada","Neuer Anruf","Новый вызов","다시 수신"],
  "添加评论": ["添加評論","མཆན་སྣོན།","Add comment","コメント追加","Commenter","Comentar","Kommentieren","Добавить комментарий","댓글 추가"],
  "回复评论": ["回覆評論","ལན་འདེབས།","Reply","返信","Répondre","Responder","Antworten","Ответить","답글"],
  "收起回复": ["收起回覆","བསྡུ།","Collapse","折りたたむ","Réduire","Contraer","Einklappen","Свернуть","접기"],
  "确认区号": ["確認區號","ཁུལ་ཨང་ངེས།","Confirm dial code","国番号を確定","Valider l’indicatif","Confirmar prefijo","Vorwahl bestätigen","Подтвердить код","국가 코드 확인"],
  "切换到 390": ["切換到 390","390 ལ་བརྗེ།","Switch to 390","390へ","Passer à 390","Cambiar a 390","Auf 390","Перейти к 390","390으로"],
  "切换到 414": ["切換到 414","414 ལ་བརྗེ།","Switch to 414","414へ","Passer à 414","Cambiar a 414","Auf 414","Перейти к 414","414로"],
  "回到 375": ["回到 375","375 ལ་ལོག","Back to 375","375へ戻る","Retour à 375","Volver a 375","Zurück zu 375","Назад к 375","375로 복귀"],
  "生成报告": ["產生報告","སྙན་ཐོ་བཟོ།","Generate report","レポート作成","Créer le rapport","Generar informe","Bericht erstellen","Создать отчёт","보고서 생성"],
  "查看建议": ["查看建議","བསམ་འཆར་ལྟ།","View suggestions","提案を見る","Voir les conseils","Ver sugerencias","Tipps ansehen","Посмотреть советы","제안 보기"],
  "重新检查": ["重新檢查","བསྐྱར་བརྟག","Recheck","再確認","Revérifier","Volver a comprobar","Erneut prüfen","Проверить снова","다시 확인"],
  "选择条目": ["選擇條目","འདེམས།","Select","選択","Sélectionner","Seleccionar","Auswählen","Выбрать","선택"],
  "删除所选": ["刪除所選","འདེམས་པ་སེལ།","Delete selection","選択を削除","Supprimer la sélection","Eliminar selección","Auswahl löschen","Удалить выбранное","선택 항목 삭제"],
  "恢复条目": ["恢復條目","རྣམ་གྲངས་སླར་གསོ།","Restore item","項目を復元","Restaurer l’élément","Restaurar elemento","Eintrag wiederherstellen","Вернуть элемент","항목 복원"],
  "向右滚动": ["向右滾動","གཡས་སུ་འདྲིལ།","Scroll right","右にスクロール","Défiler à droite","Desplazar a la derecha","Nach rechts scrollen","Прокрутить вправо","오른쪽으로 스크롤"],
  "向下滚动": ["向下滾動","འོག་ཏུ་འདྲིལ།","Scroll down","下にスクロール","Défiler vers le bas","Desplazar hacia abajo","Nach unten scrollen","Прокрутить вниз","아래로 스크롤"],
  "回到首格": ["回到首格","སྒྲོམ་དང་པོར་ལོག","First cell","最初のセルに戻る","Première cellule","Primera celda","Zur ersten Zelle","К первой ячейке","첫 셀로 이동"],
  "换一张": ["換一張","པར་བརྗེ།","Change image","画像を変更","Changer d’image","Cambiar imagen","Bild wechseln","Сменить изображение","이미지 바꾸기"],
  "模拟填写": ["模擬填寫","འགེང་བའི་དཔེ་སྟོན།","Simulate input","入力を再現","Simuler la saisie","Simular entrada","Eingabe simulieren","Имитировать ввод","입력 시뮬레이션"],
  "重新生成": ["重新產生","ཡང་བསྐྱར་བཟོ།","Regenerate","再生成","Régénérer","Volver a generar","Neu erzeugen","Создать заново","다시 생성"],
  "聚焦输入框": ["聚焦輸入框","འཇུག་སྒྲོམ་འདེམས།","Focus input","入力欄にフォーカス","Activer le champ","Enfocar campo","Eingabefeld fokussieren","Выбрать поле ввода","입력란에 포커스"],
  "计算上移量": ["計算上移量","གོང་སྤོའི་ཚད་རྩིས།","Calculate upward offset","上への移動量を計算","Calculer le décalage vertical","Calcular subida","Versatz nach oben berechnen","Рассчитать сдвиг вверх","위로 이동할 거리 계산"],
  "收起键盘": ["收起鍵盤","མཐེབ་གཞོང་སྦེད།","Hide keyboard","キーボードを閉じる","Masquer le clavier","Ocultar teclado","Tastatur ausblenden","Скрыть клавиатуру","키보드 숨기기"],
  "模拟长按": ["模擬長按","ཡུན་རིང་གནོན་པའི་དཔེ་སྟོན།","Simulate long press","長押しを再現","Simuler un appui long","Simular pulsación larga","Langes Drücken simulieren","Имитировать удержание","길게 누르기 시뮬레이션"],
  "选择置顶": ["選擇置頂","རྩེར་གཏན་འཇགས་བཟོ།","Pin to top","上部に固定","Épingler en haut","Fijar arriba","Oben anheften","Закрепить сверху","상단 고정"],
  "左滑": ["左滑","གཡོན་བཤུད།","Swipe left","左へスワイプ","Glisser à gauche","Deslizar a la izquierda","Nach links wischen","Смахнуть влево","왼쪽으로 밀기"],
  "取消置顶": ["取消置頂","གཏན་འཇགས་ཕྱིར་འཐེན།","Unpin","固定を解除","Détacher","Desfijar","Loslösen","Открепить","고정 해제"],
  "渲染文档": ["渲染文檔","ཡིག་ཆ་སྟོན།","Render document","文書を描画","Afficher le document","Renderizar documento","Dokument rendern","Отобразить документ","문서 렌더링"],
  "添加列表": ["添加列表","ཐོ་གཞུང་སྣོན།","Add list","リストを追加","Ajouter une liste","Añadir lista","Liste hinzufügen","Добавить список","목록 추가"],
  "查看源码": ["查看源碼","ཁུངས་ཀྱི་ཨང་རྟགས་ལྟ།","View source","ソースを表示","Voir le code source","Ver código fuente","Quelltext anzeigen","Исходный код","소스 보기"],
  "选择相册": ["選擇相冊","པར་དེབ་འདེམས།","Choose album","アルバムを選択","Choisir un album","Elegir álbum","Album wählen","Выбрать альбом","앨범 선택"],
  "改为拍摄": ["改為拍攝","པར་ཆས་ལ་བརྗེ།","Switch to camera","カメラに切り替え","Passer à la caméra","Cambiar a la cámara","Zur Kamera wechseln","Перейти к камере","카메라로 전환"],
  "取消操作": ["取消操作","བྱ་སྤྱོད་ཕྱིར་འཐེན།","Cancel action","操作をキャンセル","Annuler l’action","Cancelar acción","Aktion abbrechen","Отменить действие","작업 취소"],
  "增加一项": ["增加一項","ཚན་པ་གཅིག་སྣོན།","Add item","1件追加","Ajouter un élément","Añadir elemento","Eintrag hinzufügen","Добавить элемент","항목 추가"],
  "恢复最小值": ["恢復最小值","ཆེས་ཆུང་གྲངས་སླར་གསོ།","Reset to minimum","最小値に戻す","Rétablir le minimum","Restaurar mínimo","Auf Minimum setzen","Вернуть минимум","최솟값으로 복원"],
  "解析链接": ["解析鏈接","སྦྲེལ་ཐག་དབྱེ་ཞིབ།","Parse link","リンクを解析","Analyser le lien","Analizar enlace","Link analysieren","Разобрать ссылку","링크 분석"],
  "打开页面": ["打開頁面","ཤོག་ངོས་འབྱེད།","Open page","ページを開く","Ouvrir la page","Abrir página","Seite öffnen","Открыть страницу","페이지 열기"],
  "返回": ["返回","ཕྱིར་ལོག","Back","戻る","Retour","Volver","Zurück","Назад","뒤로"],
  "应用补丁": ["應用補丁","ཁ་གསབ་སྤྱོད།","Apply patch","パッチを適用","Appliquer le correctif","Aplicar parche","Patch anwenden","Применить патч","패치 적용"],
  "撤销补丁": ["撤銷補丁","ཁ་གསབ་ཕྱིར་འཐེན།","Revert patch","パッチを取り消す","Annuler le correctif","Revertir parche","Patch rückgängig machen","Отменить патч","패치 취소"],
  "请求暂停": ["請求暫停","གནས་སྐབས་འཇོག་རེ་ཞུ།","Request pause","一時停止を要求","Demander une pause","Solicitar pausa","Pause anfordern","Запросить паузу","일시 정지 요청"],
  "交给实现类": ["交給實現類","ལག་ལེན་རིགས་ལ་སྤྲོད།","Delegate to implementation","実装クラスに委譲","Déléguer à l’implémentation","Delegar en la implementación","An Implementierung übergeben","Передать реализации","구현 클래스에 위임"],
  "重开示例": ["重開示例","བསྐྱར་འགོ་འཛུགས།","Restart","もう一度","Recommencer","Empezar de nuevo","Neu starten","Начать заново","다시 시작"],
  "触发刷新": ["觸發刷新","གསར་འདོན།","Refresh","更新","Actualiser","Actualizar","Aktualisieren","Обновить","새로고침"],
  "返回数据": ["返回資料","གཞི་གྲངས་ཕྱིར་སྤྲོད།","Return data","データを返す","Renvoyer les données","Devolver datos","Daten zurückgeben","Вернуть данные","데이터 반환"],
  "追加一页": ["追加一頁","ཤོག་ངོས་གཅིག་སྣོན།","Append page","末尾にページを追加","Ajouter une page","Añadir página","Seite anhängen","Добавить страницу","페이지 추가"],
  "建立弱引用": ["建立弱引用","ལུང་འདྲེན་ཞན་པ་བཟོ།","Create weak reference","弱参照を作成","Créer une référence faible","Crear referencia débil","Schwache Referenz erstellen","Создать слабую ссылку","약한 참조 생성"],
  "释放实例": ["釋放實例","དཔེ་མཚོན་གློད།","Release instance","インスタンスを解放","Libérer l’instance","Liberar instancia","Instanz freigeben","Освободить экземпляр","인스턴스 해제"],
  "重新创建": ["重新創建","བསྐྱར་བཟོ།","Recreate","再作成","Recréer","Recrear","Neu erstellen","Создать заново","다시 만들기"],
  "搜索城市": ["搜索城市","གྲོང་ཁྱེར་འཚོལ།","Find city","都市を検索","Rechercher une ville","Buscar ciudad","Stadt suchen","Найти город","도시 검색"],
  "选择杭州": ["選擇杭州","ཧང་ཀྲོའུ་འདེམས།","Select Hangzhou","杭州を選択","Choisir Hangzhou","Elegir Hangzhou","Hangzhou wählen","Выбрать Ханчжоу","항저우 선택"],
  "清空搜索": ["清空搜索","འཚོལ་ཞིབ་གཙང་སེལ།","Clear search","検索をクリア","Effacer la recherche","Borrar búsqueda","Suche leeren","Очистить поиск","검색 지우기"],
  "生成编号": ["產生編號","ཨང་རྟགས་བཟོ།","Generate ID","IDを生成","Générer un identifiant","Generar ID","ID erzeugen","Создать ID","ID 생성"],
  "同毫秒再生成": ["同毫秒再產生","ཧའོ་སྐར་ཆ་གཅིག་ཏུ་བསྐྱར་བཟོ།","Generate again in same ms","同じミリ秒内に再生成","Régénérer dans la même ms","Regenerar en el mismo ms","In derselben ms erneut erzeugen","Повторить в ту же мс","같은 밀리초에 재생성"],
  "模拟回拨超限": ["模擬回撥超限","དུས་ཕྱིར་སྤོ་ཚད་བརྒལ་དཔེ་སྟོན།","Simulate excessive clock rollback","時刻の巻き戻し超過を再現","Simuler un recul d’horloge excessif","Simular retroceso excesivo del reloj","Zu großen Zeitsprung zurück simulieren","Имитировать чрезмерный сдвиг часов назад","시계 역행 한도 초과 시뮬레이션"],
  "再看一次": ["再看一次","བསྐྱར་འགོ་འཛུགས།","Restart","もう一度","Recommencer","Empezar de nuevo","Neu starten","Начать заново","다시 시작"],
  "连接场景": ["連接場景","རྣམ་པ་སྦྲེལ།","Connect scene","シーンを接続","Connecter la scène","Conectar escena","Szene verbinden","Подключить сцену","장면 연결"],
  "创建窗口": ["創建窗口","སྒེའུ་ཁུང་བཟོ།","Create window","ウインドウを作成","Créer une fenêtre","Crear ventana","Fenster erstellen","Создать окно","창 만들기"],
  "重建场景": ["重建場景","རྣམ་པ་བསྐྱར་བཟོ།","Rebuild scene","シーンを再構築","Recréer la scène","Reconstruir escena","Szene neu erstellen","Пересоздать сцену","장면 다시 만들기"],
  "启动计时": ["啟動計時","དུས་རྩིས་འགོ་འཛུགས།","Start timer","計時開始","Démarrer","Iniciar","Starten","Запустить","시작"],
  "停止计时": ["停止計時","དུས་རྩིས་འཇོག","Stop timer","計時停止","Arrêter","Detener","Anhalten","Остановить","중지"],
  "重置任务": ["重置任務","ལས་འགན་བསྐྱར་སྒྲིག","Reset task","タスクをリセット","Réinitialiser la tâche","Restablecer tarea","Aufgabe zurücksetzen","Сбросить задачу","작업 초기화"],
  "注册任务 A": ["註冊任務 A","ལས་འགན་ A ཐོ་འགོད།","Register task A","タスクAを登録","Enregistrer la tâche A","Registrar tarea A","Aufgabe A registrieren","Зарегистрировать задачу A","작업 A 등록"],
  "重复注册 A": ["重複註冊 A","A བསྐྱར་དུ་ཐོ་འགོད།","Register A again","Aを再登録","Réenregistrer A","Volver a registrar A","A erneut registrieren","Снова зарегистрировать A","A 다시 등록"],
  "取消任务": ["取消任務","ལས་འགན་ཕྱིར་འཐེན།","Cancel task","タスクをキャンセル","Annuler la tâche","Cancelar tarea","Aufgabe abbrechen","Отменить задачу","작업 취소"],
  "读取能力": ["讀取能力","ནུས་པ་ཀློག","Read capabilities","対応機能を取得","Lire les capacités","Leer capacidades","Funktionen auslesen","Получить возможности","지원 기능 읽기"],
  "检查授权": ["檢查授權","དབང་ཆ་ཞིབ་བཤེར།","Check permissions","権限を確認","Vérifier les autorisations","Comprobar permisos","Berechtigungen prüfen","Проверить разрешения","권한 확인"],
  "结束演示": ["結束演示","དཔེ་སྟོན་མཇུག་སྒྲིལ།","End demo","デモを終了","Terminer la démo","Finalizar demo","Demo beenden","Завершить демо","데모 종료"],
  "开始录制": ["開始錄製","སྒྲ་བརྙན་འཇུག","Record","録画開始","Enregistrer","Grabar","Aufnehmen","Начать запись","녹화 시작"],
  "结束录制": ["結束錄製","འཇུག་མཚམས་འཇོག","Stop recording","録画停止","Arrêter l’enregistrement","Detener grabación","Aufnahme stoppen","Остановить запись","녹화 중지"],
  "播放片段": ["播放片段","དུམ་བུ་གཏོང་།","Play clip","クリップを再生","Lire l’extrait","Reproducir clip","Clip abspielen","Воспроизвести фрагмент","클립 재생"],
  "切换倍速": ["切換倍速","གཏོང་མགྱོགས་བརྗེ།","Change speed","再生速度を変更","Changer la vitesse","Cambiar velocidad","Tempo ändern","Изменить скорость","배속 변경"],
  "跳至末尾": ["跳至末尾","མཐའ་མར་མཆོང་།","Jump to end","末尾に移動","Aller à la fin","Ir al final","Zum Ende springen","В конец","끝으로 이동"],
  "回到起点": ["回到起點","འགོ་སར་ལོག","Back to start","先頭に戻る","Revenir au début","Volver al inicio","Zurück zum Anfang","В начало","처음으로"],
  "建立连接": ["建立連接","སྦྲེལ་མཐུད་བྱེད།","Connect","接続","Se connecter","Conectar","Verbinden","Подключиться","연결"],
  "发送消息": ["發送消息","འཕྲིན་གཏོང་།","Send message","メッセージを送信","Envoyer un message","Enviar mensaje","Nachricht senden","Отправить сообщение","메시지 보내기"],
  "接收消息": ["接收消息","འཕྲིན་ལེན།","Receive message","メッセージを受信","Recevoir un message","Recibir mensaje","Nachricht empfangen","Получить сообщение","메시지 받기"],
  "关闭连接": ["關閉連接","སྦྲེལ་བ་གཅོད།","Disconnect","切断","Déconnecter","Desconectar","Trennen","Отключить","연결 해제"],
  "从底部弹出": ["從底部彈出","འོག་ནས་འཆར།","Show from bottom","下から表示","Afficher depuis le bas","Mostrar desde abajo","Von unten einblenden","Показать снизу","아래에서 표시"],
  "完成转场": ["完成轉場","བརྗེ་བ་མཇུག་སྒྲིལ།","Finish transition","画面遷移を完了","Terminer la transition","Completar transición","Übergang abschließen","Завершить переход","전환 완료"],
  "推进进度": ["推進進度","འཕེལ་ཚད་སྤེལ།","Advance progress","進捗を進める","Faire avancer la progression","Avanzar progreso","Fortschritt erhöhen","Увеличить прогресс","진행률 올리기"],
  "重置进度": ["重置進度","འཕེལ་ཚད་བསྐྱར་སྒྲིག","Reset progress","進捗をリセット","Réinitialiser la progression","Reiniciar progreso","Fortschritt zurücksetzen","Сбросить прогресс","진행률 초기화"],
  "模拟抽样": ["模擬抽樣","མ་དཔེ་ལེན་པའི་དཔེ་སྟོན།","Simulate sampling","サンプリングを再現","Simuler l’échantillonnage","Simular muestreo","Stichprobe simulieren","Имитировать выборку","샘플링 시뮬레이션"],
  "再抽一次": ["再抽一次","བསྐྱར་དཔེ་ལེན།","Sample again","再サンプリング","Rééchantillonner","Repetir muestreo","Erneut erfassen","Повторить выборку","다시 추출"],
  "重新设置范围": ["重新設定範圍","ཁྱབ་ཁོངས་བསྐྱར་སྒྲིག","Reset range","範囲を再設定","Redéfinir la plage","Redefinir rango","Bereich neu festlegen","Задать диапазон заново","범위 재설정"],
  "加粗关键词": ["加粗關鍵詞","གནད་ཚིག་སྦོམ་པོ་བཟོ།","Bold keywords","キーワードを太字に","Mettre les mots-clés en gras","Palabras clave en negrita","Schlüsselwörter fett setzen","Выделить ключевые слова жирным","키워드 굵게"],
  "附加链接": ["附加鏈接","སྦྲེལ་ཐག་སྣོན།","Attach link","リンクを追加","Joindre un lien","Adjuntar enlace","Link hinzufügen","Прикрепить ссылку","링크 첨부"],
  "清空样式": ["清空樣式","རྣམ་པ་སེལ།","Clear styles","書式をクリア","Effacer les styles","Borrar estilos","Stile entfernen","Очистить стили","스타일 지우기"],
  "扫描文字": ["掃描文字","ཡི་གེ་བཤར་འབེབས།","Scan text","文字をスキャン","Scanner le texte","Escanear texto","Text scannen","Сканировать текст","텍스트 스캔"],
  "提取文字": ["提取文字","ཡི་གེ་ལེན།","Extract text","テキストを抽出","Extraire le texte","Extraer texto","Text extrahieren","Извлечь текст","텍스트 추출"],
  "重新扫描": ["重新掃描","བསྐྱར་བཤར།","Scan again","再スキャン","Scanner à nouveau","Volver a escanear","Erneut scannen","Сканировать снова","다시 스캔"],
  "选择区域": ["選擇區域","ཁུལ་འདེམས།","Select area","範囲を選択","Sélectionner la zone","Elegir zona","Bereich auswählen","Выбрать область","영역 선택"],
  "生成预览": ["產生預覽","སྔོན་ལྟ་བཟོ།","Generate preview","プレビューを生成","Créer un aperçu","Generar vista previa","Vorschau erstellen","Создать предпросмотр","미리보기 생성"],
  "读取主机名": ["讀取主機名","གཙོ་འཁོར་མིང་ཀློག","Read hostname","ホスト名を取得","Lire le nom d’hôte","Leer nombre de host","Hostnamen lesen","Получить имя хоста","호스트명 읽기"],
  "重置输入": ["重置輸入","ནང་འཇུག་བསྐྱར་སྒྲིག","Reset input","入力をリセット","Réinitialiser la saisie","Restablecer entrada","Eingabe zurücksetzen","Сбросить ввод","입력 초기화"],
  "开启拖动": ["開啟拖動","འདྲུད་ཆོག་པ་བཟོ།","Enable dragging","ドラッグを許可","Autoriser le glissement","Permitir arrastrar","Ziehen erlauben","Разрешить перетаскивание","드래그 허용"],
  "拖向右边": ["拖向右邊","གཡས་འདྲུད།","Drag right","右へドラッグ","Glisser à droite","Arrastrar a la derecha","Nach rechts ziehen","Потянуть вправо","오른쪽 드래그"],
  "返回原位": ["返回原位","གནས་དེར་ལོག","Return to position","元の位置へ","Position initiale","Posición inicial","Zur Ausgangsposition","На исходное место","원위치"],
  "点按消息": ["點按消息","འཕྲིན་ལ་གནོན།","Tap Messages","メッセージをタップ","Toucher Messages","Tocar Mensajes","Auf Nachrichten tippen","Нажать «Сообщения»","메시지 탭"],
  "滑至我的": ["滑至我的","རང་གི་ཤོག་ངོས་སུ་བཤུད།","Swipe to Profile","マイページへスワイプ","Balayer vers Profil","Deslizar al perfil","Zum Profil wischen","Смахнуть к профилю","내 정보로 스와이프"],
  "切回首页": ["切回首頁","གཙོ་ངོས་ལོག","Back to home","ホームに戻る","Retour à l’accueil","Volver al inicio","Zur Startseite","На главную","홈으로"],
  "格式化日期": ["格式化日期","ཚེས་གྲངས་རྣམ་བཞག་སྒྲིག","Format date","日付を書式設定","Formater la date","Formatear fecha","Datum formatieren","Форматировать дату","날짜 형식 지정"],
  "格式化时分": ["格式化時分","ཆུ་ཚོད་དང་སྐར་མ་སྒྲིག","Format hours and minutes","時分の書式を設定","Formater les heures et minutes","Formatear horas y minutos","Stunden und Minuten formatieren","Форматировать часы и минуты","시·분 형식 지정"],
  "显示秒数": ["顯示秒數","སྐར་ཆ་སྟོན།","Show seconds","秒を表示","Afficher les secondes","Mostrar segundos","Sekunden anzeigen","Показать секунды","초 표시"],
  "上传一半": ["上傳一半","ཕྱེད་ཀ་ཡར་སྐུར།","Upload 50%","50%までアップロード","Envoyer 50 %","Subir el 50 %","50 % hochladen","Загрузить 50 %","50% 업로드"],
  "完成上传": ["完成上傳","ཡར་སྐུར་མཇུག་སྒྲིལ།","Finish upload","アップロードを完了","Terminer l’envoi","Completar subida","Upload abschließen","Завершить загрузку","업로드 완료"],
  "再次上传": ["再次上傳","ཡང་བསྐྱར་ཡར་སྐུར།","Upload again","再アップロード","Renvoyer","Volver a subir","Erneut hochladen","Загрузить снова","다시 업로드"],
  "切换卡片": ["切換卡片","བྱང་བུ་བརྗེ།","Switch card","カードを切り替え","Changer de carte","Cambiar tarjeta","Karte wechseln","Сменить карточку","카드 전환"],
  "回到首张": ["回到首張","བྱང་བུ་དང་པོར་ལོག","Back to first card","最初のカードに戻る","Revenir à la première carte","Volver a la primera tarjeta","Zur ersten Karte","К первой карточке","첫 카드로 이동"],
  "选中收藏": ["選中收藏","ཉར་ཚགས།","Favorites","お気に入り","Favoris","Favoritos","Favoriten","Избранное","즐겨찾기"],
  "滑回全部": ["滑回全部","ཚང་མར་ཕྱིར་བཤུད།","Swipe back to All","「すべて」にスワイプで戻る","Revenir à Tout par balayage","Deslizar de vuelta a Todo","Zurück zu Alle wischen","Смахнуть назад к «Все»","전체로 다시 스와이프"],
  "查找主按钮": ["查找主按鈕","མཐེབ་གཙོ་བོ་འཚོལ།","Find primary button","メインボタンを検索","Trouver le bouton principal","Buscar botón principal","Hauptschaltfläche finden","Найти основную кнопку","기본 버튼 찾기"],
  "设置标题颜色": ["設定標題顏色","ཁ་བྱང་གི་ཁ་དོག་སྒྲིག","Set title color","タイトルの色を設定","Définir la couleur du titre","Definir color del título","Titelfarbe festlegen","Задать цвет заголовка","제목 색상 설정"],
  "模拟字段变动": ["模擬字段變動","ཡིག་ཁོངས་འགྱུར་བའི་དཔེ་སྟོན།","Simulate field change","フィールドの変更を再現","Simuler un changement de champ","Simular cambio de campo","Feldänderung simulieren","Имитировать изменение поля","필드 변경 시뮬레이션"],
  "重建菜单": ["重建選單","འདེམས་ཐོ་བསྐྱར་བཟོ།","Rebuild menu","メニューを再構築","Recréer le menu","Reconstruir menú","Menü neu erstellen","Пересоздать меню","메뉴 다시 만들기"],
  "生成键路径": ["產生鍵路徑","ལྡེ་མིག་གི་འགྲོ་ལམ་བཟོ།","Generate key path","キーパスを生成","Générer le chemin de clé","Generar ruta de clave","Schlüsselpfad erzeugen","Создать путь к ключу","키 경로 생성"],
  "读取小写值": ["讀取小寫值","ཡིག་ཆུང་གི་རིན་ཐང་ཀློག","Read lowercase value","小文字の値を取得","Lire la valeur en minuscules","Leer valor en minúsculas","Wert in Kleinbuchstaben lesen","Прочитать в нижнем регистре","소문자 값 읽기"],
  "返回原文": ["返回原文","མ་ཡིག་ཕྱིར་སྤྲོད།","Return original text","原文を返す","Renvoyer le texte original","Devolver texto original","Originaltext zurückgeben","Вернуть исходный текст","원문 반환"],
  "排除蜂窝": ["排除蜂窩","འགུལ་བདེའི་དྲ་བ་བཀག","Exclude cellular","モバイル通信を除外","Exclure le réseau mobile","Excluir red móvil","Mobilfunk ausschließen","Исключить мобильную сеть","셀룰러 제외"],
  "允许蜂窝": ["允許蜂窩","འགུལ་བདེའི་དྲ་བ་ཆོག","Allow cellular","モバイル通信を許可","Autoriser le réseau mobile","Permitir red móvil","Mobilfunk erlauben","Разрешить мобильную сеть","셀룰러 허용"],
  "恢复示例": ["恢復示例","དཔེ་སླར་སྒྲིག","Reset example","例をリセット","Réinitialiser l’exemple","Restablecer ejemplo","Beispiel zurücksetzen","Сбросить пример","예제 초기화"],
  "生成请求": ["產生請求","རེ་ཞུ་བཟོ།","Create request","リクエスト作成","Créer une requête","Crear solicitud","Anfrage erstellen","Создать запрос","요청 생성"],
  "指定队列": ["指定隊列","གྲལ་རིམ་འདེམས།","Specify queue","キューを指定","Spécifier la file","Especificar cola","Warteschlange festlegen","Задать очередь","큐 지정"],
  "展示菜单": ["展示選單","འདེམས་ཐོ་སྟོན།","Show menu","メニューを表示","Afficher le menu","Mostrar menú","Menü anzeigen","Показать меню","메뉴 표시"],
  "选择保存": ["選擇保存","ཉར་ཚགས་འདེམས།","Choose Save","「保存」を選択","Choisir Enregistrer","Elegir Guardar","Speichern wählen","Выбрать «Сохранить»","저장 선택"],
  "输入文字": ["輸入文字","ཡི་གེ་འཇུག","Set text","文字を入力","Saisir du texte","Escribir texto","Text eingeben","Ввести текст","텍스트 입력"],
  "换行补充": ["換行補充","ཕྲེང་གསར་སྣོན།","Add a new line","改行して追記","Ajouter une ligne","Añadir una línea","Neue Zeile hinzufügen","Добавить строку","새 줄 추가"],
  "清空输入": ["清空輸入","ནང་འཇུག་སེལ།","Clear input","入力をクリア","Effacer la saisie","Borrar entrada","Eingabe löschen","Очистить ввод","입력 지우기"],
  "填入图文": ["填入圖文","པར་ཡིག་འཇུག","Add text and image","画像と文を追加","Ajouter texte et image","Añadir texto e imagen","Text und Bild einfügen","Добавить текст и фото","이미지와 글 추가"],
  "显示弹窗": ["顯示彈窗","འཕར་སྒྲོམ་སྟོན།","Show dialog","ダイアログ表示","Afficher le dialogue","Mostrar diálogo","Dialog öffnen","Открыть диалог","팝업 열기"],
  "关闭弹窗": ["關閉彈窗","འཆར་སྒྲོམ་ཁ་རྒྱག","Close popup","ポップアップを閉じる","Fermer la fenêtre","Cerrar ventana emergente","Popup schließen","Закрыть всплывающее окно","팝업 닫기"],
  "配置动画": ["配置動畫","འགུལ་རིས་སྒྲིག","Configure animation","アニメーションを設定","Configurer l’animation","Configurar animación","Animation konfigurieren","Настроить анимацию","애니메이션 설정"],
  "允许拖动": ["允許拖動","འདྲུད་ཆོག་པ་བཟོ།","Enable dragging","ドラッグを許可","Autoriser le glissement","Permitir arrastrar","Ziehen erlauben","Разрешить перетаскивание","드래그 허용"],
  "重置参数": ["重置參數","ཞུགས་གྲངས་བསྐྱར་སྒྲིག","Reset parameters","パラメーターをリセット","Réinitialiser les paramètres","Restablecer parámetros","Parameter zurücksetzen","Сбросить параметры","매개변수 초기화"],
  "查看基类": ["查看基類","རྨང་གཞིའི་རིགས་ལྟ།","View base class","基底クラスを表示","Voir la classe de base","Ver clase base","Basisklasse anzeigen","Показать базовый класс","기본 클래스 보기"],
  "派生订单类": ["派生訂單類","མངགས་ཐོའི་རིགས་བཟོ།","Derive order class","注文クラスを派生","Dériver la classe de commande","Derivar clase de pedido","Bestellklasse ableiten","Создать производный класс заказа","주문 클래스 파생"],
  "查看继承起点": ["查看繼承起點","རྒྱུད་འཛིན་གྱི་རྩ་བར་ལྟ།","View inheritance root","継承元を表示","Voir la racine de l’héritage","Ver raíz de herencia","Vererbungswurzel anzeigen","Показать корень наследования","상속 시작점 보기"],
  "发起请求": ["發起請求","རེ་ཞུ་གཏོང་།","Send request","リクエストを送信","Envoyer la requête","Enviar solicitud","Anfrage senden","Отправить запрос","요청 보내기"],
  "模拟允许": ["模擬允許","ཆོག་མཆན་སྤྲོད་པའི་དཔེ་སྟོན།","Simulate approval","許可を再現","Simuler l’autorisation","Simular autorización","Zustimmung simulieren","Имитировать разрешение","허용 시뮬레이션"],
  "隐藏提示": ["隱藏提示","གསལ་འདེབས་སྦེད།","Hide hint","ヒントを隠す","Masquer l’indication","Ocultar aviso","Hinweis ausblenden","Скрыть подсказку","안내 숨기기"],
  "开始滑动": ["開始滑動","བཤུད་འགོ་འཛུགས།","Start scrolling","スクロールを開始","Démarrer le défilement","Iniciar desplazamiento","Scrollen starten","Начать прокрутку","스크롤 시작"],
  "继续滑动": ["繼續滑動","མུ་མཐུད་བཤུད།","Keep scrolling","スクロール続行","Continuer à défiler","Seguir desplazando","Weiterscrollen","Продолжить прокрутку","계속 스크롤"],
  "切换深色": ["切換深色","མུན་རྣམ་ལ་བརྗེ།","Switch to dark mode","ダークモードに切り替え","Passer au mode sombre","Cambiar a modo oscuro","Zum Dunkelmodus wechseln","Включить тёмную тему","다크 모드로 전환"],
  "切换浅色": ["切換淺色","གསལ་རྣམ་ལ་བརྗེ།","Switch to light mode","ライトモードに切り替え","Passer au mode clair","Cambiar a modo claro","Zum Hellmodus wechseln","Включить светлую тему","라이트 모드로 전환"],
  "添加语言参数": ["添加語言參數","སྐད་ཡིག་གི་ཞུགས་གྲངས་སྣོན།","Add language parameter","言語パラメーターを追加","Ajouter le paramètre de langue","Añadir parámetro de idioma","Sprachparameter hinzufügen","Добавить параметр языка","언어 매개변수 추가"],
  "合并参数": ["合併參數","ཞུགས་གྲངས་ཟླ་སྒྲིལ།","Merge parameters","パラメーターを統合","Fusionner les paramètres","Combinar parámetros","Parameter zusammenführen","Объединить параметры","매개변수 병합"],
  "恢复原始链接": ["恢復原始鏈接","སྔར་གྱི་སྦྲེལ་ཐག་སླར་གསོ།","Restore original link","元のリンクに戻す","Rétablir le lien original","Restaurar enlace original","Originalen Link wiederherstellen","Вернуть исходную ссылку","원래 링크 복원"],
  "模拟掉帧": ["模擬掉幀","པར་གཞི་ཆད་པའི་དཔེ་སྟོན།","Simulate dropped frames","フレーム落ちを再現","Simuler des pertes d’images","Simular pérdida de fotogramas","Bildaussetzer simulieren","Имитировать пропуск кадров","프레임 손실 시뮬레이션"],
  "恢复": ["恢復","སླར་སྒྲིག","Reset","リセット","Réinitialiser","Restablecer","Zurücksetzen","Сбросить","초기화"],
  "取得响应": ["取得響應","ལན་ཐོབ།","Get response","応答を取得","Recevoir la réponse","Obtener respuesta","Antwort abrufen","Получить ответ","응답 받기"],
  "再次读取": ["再次讀取","བསྐྱར་ཀློག","Read again","再読込","Relire","Volver a leer","Erneut lesen","Прочитать снова","다시 읽기"],
  "播放": ["播放","གཏོང་།","Play","再生","Lire","Reproducir","Abspielen","Воспроизвести","재생"],
  "暂停": ["暫停","གནས་སྐབས་འཇོག","Pause","一時停止","Pause","Pausar","Pausieren","Пауза","일시 정지"],
  "添加标题": ["添加標題","ཁ་བྱང་སྣོན།","Add title","タイトルを追加","Ajouter un titre","Añadir título","Titel hinzufügen","Добавить заголовок","제목 추가"],
  "添加色带": ["添加色帶","ཁ་དོག་གི་ཐིག་སྣོན།","Add color strip","カラーバーを追加","Ajouter une bande de couleur","Añadir franja de color","Farbstreifen hinzufügen","Добавить цветную полосу","색상 띠 추가"],
  "重置单元格": ["重置單元格","སྒྲོམ་བསྐྱར་སྒྲིག","Reset cell","セルをリセット","Réinitialiser la cellule","Restablecer celda","Zelle zurücksetzen","Сбросить ячейку","셀 초기화"],
  "展开": ["展開","ཁ་ཕྱེ།","Expand","展開","Développer","Expandir","Aufklappen","Развернуть","펼치기"],
  "选择收藏": ["選擇收藏","ཉར་ཚགས།","Favorites","お気に入り","Favoris","Favoritos","Favoriten","Избранное","즐겨찾기"],
  "重新展开": ["重新展開","ཁ་ཕྱེ།","Expand","展開","Développer","Expandir","Aufklappen","Развернуть","펼치기"],
  "证书策略工厂": ["證書策略工廠","དཔང་ཡིག་སྲིད་ཇུས།","Certificate policy factory","証明書ポリシー生成","Stratégie de certificats","Políticas de certificados","Zertifikatsrichtlinien","Политики сертификатов","인증서 정책 생성"],
  "在创建 AFNetworking 会话时，按目标服务选择证书或公钥固定策略。": ["在創建 AFNetworking 會話時，按目標服務選擇證書或公鑰固定策略。","ཞབས་ཞུ་རེར་དཔང་ཡིག་གམ་སྤྱི་ལྡེ་གཏན་འབེབས་བྱེད།","Choose certificate or public key pinning per AFNetworking service.","AFNetworking の接続先ごとに証明書か公開鍵を固定します。","Épinglez un certificat ou une clé publique par service AFNetworking.","Fija un certificado o una clave pública por servicio de AFNetworking.","Je AFNetworking-Dienst ein Zertifikat oder einen öffentlichen Schlüssel festlegen.","Закрепите сертификат или открытый ключ для каждого сервиса AFNetworking.","AFNetworking 서비스별로 인증서 또는 공개 키를 고정합니다."],
  "动画复选框": ["動畫核取方塊","འགུལ་རིས་འདེམས་སྒྲོམ།","Animated checkboxes","アニメーション付きチェックボックス","Cases à cocher animées","Casillas animadas","Animierte Kontrollkästchen","Анимированные флажки","애니메이션 체크박스"],
  "可独立勾选，也可把多个复选框编成一组。": ["可獨立勾選，也可把多個核取方塊編成一組。","འདེམས་སྒྲོམ་རེ་རེ་འམ་ཚོགས་སུ་བཀོལ་ཆོག","Use checkboxes individually or in groups.","単独でもグループでも選択できます。","Utilisez les cases seules ou en groupe.","Usa las casillas por separado o en grupos.","Kontrollkästchen einzeln oder gruppiert verwenden.","Используйте флажки по одному или группами.","체크박스를 개별 또는 그룹으로 사용합니다."],
  "让用户通过滚轮选择日期、时间或自定义文本。": ["讓用戶通過滾輪選擇日期、時間或自定義文本。","འཁོར་ལོས་ཚེས་གྲངས་དང་དུས་ཚོད་དམ་ཡི་གེ་འདེམས།","Pick a date, time or custom text with a scroll wheel.","ホイールで日付、時刻、任意の文字を選びます。","Choisissez une date, une heure ou un texte à la molette.","Elige fecha, hora o texto con la rueda.","Datum, Uhrzeit oder Text per Rad wählen.","Выбирайте дату, время или текст прокруткой.","휠로 날짜, 시간 또는 텍스트를 선택합니다."],
  "选择器样式与数据源": ["選擇器樣式與資料源","འདེམས་ཆས་ཀྱི་རྣམ་པ་དང་གཞི་གྲངས།","Picker style and data","ピッカーの外観とデータ","Style et données du sélecteur","Estilo y datos del selector","Auswahlstil und Datenquelle","Оформление и данные списка","선택기 스타일 및 데이터"],
  "为单列文本选择器设置标题、选项和确认按钮文案。": ["為單列文字選擇器設定標題、選項和確認按鈕文案。","ཀ་ཐིག་གཅིག་གི་འདེམས་ཆས་ལ་ཁ་བྱང་དང་གདམ་ག་སྒྲིག","Set the title, options and confirmation text for a single-column picker.","1列の選択肢とタイトル、確定ボタンの文言を設定します。","Définissez le titre, les choix et le texte de confirmation sur une colonne.","Configura el título, las opciones y la confirmación en una columna.","Titel, Optionen und Bestätigungstext der einspaltigen Auswahl festlegen.","Задайте заголовок, варианты и текст подтверждения для одного столбца.","단일 열 선택기의 제목, 항목과 확인 문구를 설정합니다."],
  "设备型号与能力": ["裝置型號與能力","སྒྲིག་ཆས་ཀྱི་རིགས་དང་ནུས་པ།","Device model and capabilities","機種と対応機能","Modèle et capacités de l’appareil","Modelo y funciones del dispositivo","Gerätemodell und Funktionen","Модель и возможности устройства","기기 모델과 기능"],
  "提供 Objective-C 接口，查询机型、磁盘、电池和触控笔支持情况。": ["提供 Objective-C 介面，查詢機型、磁碟、電池和觸控筆支援情況。","Objective-C ཡིས་འཕྲུལ་རིགས་དང་གློག་རྫས་སོགས་འཚོལ།","Query the model, storage, battery and stylus support from Objective-C.","Objective-C から機種、容量、電池、ペン対応を調べます。","Consultez le modèle, le stockage, la batterie et la prise en charge du stylet en Objective-C.","Consulta el modelo, el almacenamiento, la batería y la compatibilidad con lápiz desde Objective-C.","Modell, Speicher, Akku und Stiftunterstützung mit Objective-C abfragen.","Получайте сведения о модели, памяти, батарее и поддержке стилуса из Objective-C.","Objective-C에서 모델, 저장 공간, 배터리와 펜 지원 여부를 확인합니다."],
  "全屏侧滑返回": ["全螢幕側滑返回","བརྙན་ཡོལ་བཤུད་ནས་ཕྱིར་ལོག","Full-screen swipe back","全画面スワイプで戻る","Retour par balayage plein écran","Volver deslizando la pantalla","Zurück per Wischgeste","Возврат смахиванием","전체 화면 스와이프 뒤로 가기"],
  "让导航栈中的页面单独控制返回手势及允许起滑的区域。": ["讓導航棧中的頁面單獨控制返回手勢及允許起滑的區域。","ཤོག་ངོས་རེར་ཕྱིར་ལོག་གི་ལག་བརྡ་དང་འགོ་ས་སྒྲིག","Control the back gesture and its starting area per screen.","画面ごとに戻る操作とスワイプ開始領域を設定します。","Réglez le geste de retour et sa zone de départ par écran.","Configura el gesto de volver y su zona inicial en cada pantalla.","Zurückwischen und Startbereich pro Ansicht festlegen.","Настройте жест возврата и его начальную область для каждого экрана.","화면별로 뒤로 가기 제스처와 시작 영역을 지정합니다."],
  "沙盒文件与目录管理": ["沙盒檔案與目錄管理","བྱེ་སྒྲོམ་གྱི་ཡིག་ཆ་དང་དཀར་ཆག","Sandbox files and folders","サンドボックスのファイル管理","Fichiers du bac à sable","Archivos del entorno aislado","Sandbox-Dateiverwaltung","Файлы и папки песочницы","샌드박스 파일 관리"],
  "为缓存文件准备目录，读取文件属性并管理沙盒内的文件。": ["為快取檔案準備目錄，讀取檔案屬性並管理沙盒內的檔案。","གནས་སྐབས་གསོག་ས་བཟོ་ཞིང་ཡིག་ཆའི་ཁྱད་ཆོས་ཀློག","Prepare cache folders and read sandbox file attributes.","キャッシュ用フォルダを作成し、ファイル属性を読み取ります。","Créez les dossiers de cache et lisez les attributs des fichiers.","Crea carpetas de caché y lee atributos de archivo.","Cache-Ordner anlegen und Dateiattribute auslesen.","Создавайте папки кеша и читайте атрибуты файлов.","캐시 폴더를 만들고 파일 속성을 읽습니다."],
  "数据库事务扩展": ["資料庫事務擴展","གཞི་མཛོད་ཀྱི་ལས་སྣོན།","Database transactions","データベーストランザクション","Transactions de base de données","Transacciones de base de datos","Datenbanktransaktionen","Транзакции базы данных","데이터베이스 트랜잭션"],
  "用一个返回布尔值的事务块组织 FMDB 写入，在出错时回滚。": ["用一個返回布爾值的事務塊組織 FMDB 寫入，在出錯時回復。","FMDB འབྲི་སྐབས་ནོར་ན་སྔར་ལོག་བྱེད།","Group FMDB writes and roll them back on error.","FMDB の書き込みをまとめ、エラー時に取り消します。","Regroupez les écritures FMDB et annulez-les en cas d’erreur.","Agrupa escrituras de FMDB y reviértelas si hay errores.","FMDB-Schreibvorgänge bündeln und bei Fehlern zurückrollen.","Группируйте операции записи FMDB и отменяйте их при ошибке.","FMDB 쓰기를 묶어 오류가 나면 롤백합니다."],
  "日历与日期选择": ["日曆與日期選擇","ལོ་ཐོ་དང་ཚེས་གྲངས་འདེམས་པ།","Calendar and date picker","カレンダーと日付選択","Calendrier et sélection de date","Calendario y selector de fecha","Kalender und Datumsauswahl","Календарь и выбор даты","달력 및 날짜 선택"],
  "按月或按周展示日历，可在日期下标记事件。": ["按月或按周展示日曆，可在日期下標記事件。","ཟླ་རེའམ་གཟའ་འཁོར་རེའི་ལོ་ཐོར་དོན་རྐྱེན་མཚོན།","Mark events in a monthly or weekly calendar.","月間または週間カレンダーに予定を表示します。","Marquez les événements par mois ou par semaine.","Marca eventos en la vista mensual o semanal.","Termine in der Monats- oder Wochenansicht markieren.","Отмечайте события в календаре на неделю или месяц.","월간 또는 주간 달력에 일정을 표시합니다."],
  "日历视图工厂": ["日曆檢視工廠","ལོ་ཐོའི་མཐོང་རིས་བཟོ་ཆས།","Calendar view factory","カレンダービュー生成","Création de calendriers","Creación de calendarios","Kalenderansichten erstellen","Создание календаря","달력 뷰 생성"],
  "在创建 FSCalendar 时统一配置每周的首日和月历布局。": ["在創建 FSCalendar 時統一配置每周的首日和月曆版面配置。","FSCalendar གྱི་གཟའ་འགོ་དང་ཟླ་ཐོའི་བཀོད་པ་སྒྲིག","Set the first weekday and month layout when creating FSCalendar.","FSCalendar の作成時に週の開始日と月表示を設定します。","Définissez le début de semaine et la vue mensuelle de FSCalendar.","Configura el inicio de semana y la vista mensual en FSCalendar.","Wochenbeginn und Monatslayout für FSCalendar festlegen.","Задайте начало недели и вид месяца в FSCalendar.","FSCalendar의 주 시작일과 월간 레이아웃을 설정합니다."],
  "导航栏组合标题": ["導航欄組合標題","ཁ་བྱང་སྦྲེལ་མ།","Navigation bar titles","ナビゲーションバーの見出し","Titres de navigation","Títulos de navegación","Navigationstitel","Заголовки навигации","탐색 막대 제목"],
  "用视图模型把主标题和副标题装配到 GKNavigationBar 的标题区域。": ["用檢視模型把主標題和副標題裝配到 GKNavigationBar 的標題區域。","GKNavigationBar ལ་ཁ་བྱང་གཙོ་ཕལ་སྒྲིག","Combine a title and subtitle in GKNavigationBar.","GKNavigationBar に主題と副題を配置します。","Associez titre et sous-titre dans GKNavigationBar.","Combina título y subtítulo en GKNavigationBar.","Titel und Untertitel in GKNavigationBar kombinieren.","Добавьте заголовок и подзаголовок в GKNavigationBar.","GKNavigationBar에 제목과 부제목을 배치합니다."],
  "极验行为验证": ["極驗行為驗證","བྱ་སྤྱོད་ར་སྤྲོད།","GeeTest verification","GeeTest 行動認証","Vérification GeeTest","Verificación de GeeTest","GeeTest-Prüfung","Проверка GeeTest","GeeTest 인증"],
  "通过本地 SDK 启动验证会话，接收挑战结果和错误回调。": ["通過本地 SDK 啟動驗證會話，接收挑戰結果和錯誤回調。","SDK ཡིས་ར་སྤྲོད་བྱས་ནས་འབྲས་བུ་ལེན།","Start verification with the SDK and handle results or errors.","SDK で認証を開始し、結果やエラーを受け取ります。","Lancez le contrôle via le SDK et traitez les résultats ou erreurs.","Inicia la verificación con el SDK y procesa resultados o errores.","Prüfung per SDK starten und Ergebnis oder Fehler verarbeiten.","Запускайте проверку через SDK и обрабатывайте результат или ошибку.","SDK로 인증하고 결과나 오류를 처리합니다."],
  "HTML 内容提取": ["HTML 內容提取","HTML ནང་དོན་འདོན་པ།","HTML extraction","HTML の内容抽出","Extraction HTML","Extracción de HTML","HTML-Auswertung","Извлечение из HTML","HTML 내용 추출"],
  "将 HTML 摘要转为适合展示的纯文本，也可按原始 HTML 创建文档对象。": ["將 HTML 摘要轉為適合展示的純文字，也可按原始 HTML 創建文檔物件。","HTML ནས་ཡིག་རྐྱང་ངམ་ཡིག་ཆ་བཟོ།","Convert HTML to plain text or a document object.","HTML からプレーンテキストや文書オブジェクトを生成します。","Transformez le HTML en texte brut ou en objet document.","Convierte HTML en texto plano o en un objeto de documento.","HTML in Klartext oder ein Dokumentobjekt umwandeln.","Преобразуйте HTML в текст или объект документа.","HTML을 일반 텍스트나 문서 객체로 변환합니다."],
  "相册选择模式": ["相冊選擇模式","པར་དེབ་འདེམས་སྟངས།","Gallery selection modes","アルバム選択モード","Modes de sélection des médias","Modos de selección de medios","Galerieauswahl","Режимы выбора из галереи","앨범 선택 모드"],
  "按图片、视频或混选场景建立独立的 HXPhotoManager 实例。": ["按圖片、影片或混選場景建立獨立的 HXPhotoManager 執行個體。","པར་དང་བརྙན་ཡང་ན་གཉིས་ཀ་འདེམས།","Configure HXPhotoManager for photos, videos or both.","HXPhotoManager で写真、動画、または両方を選択できます。","Configurez HXPhotoManager pour les photos, les vidéos ou les deux.","Configura HXPhotoManager para fotos, vídeos o ambos.","HXPhotoManager für Fotos, Videos oder beides einrichten.","Настройте HXPhotoManager для фото, видео или обоих типов.","HXPhotoManager에서 사진, 동영상 또는 둘 다 선택합니다."],
  "相册视图装配": ["相冊檢視裝配","པར་དེབ་སྒྲིག་སྦྱོར།","Gallery view setup","写真ビューの設定","Configuration de la galerie","Configuración de la galería","Galerieansicht einrichten","Настройка галереи","앨범 뷰 연결"],
  "将现有的 HXPhotoManager 接到页面上的照片选择视图。": ["將現有的 HXPhotoManager 接到頁面上的照片選擇檢視。","HXPhotoManager པར་འདེམས་ཆས་ལ་སྦྲེལ།","Connect an existing HXPhotoManager to the photo picker.","既存の HXPhotoManager を写真選択ビューに接続します。","Reliez HXPhotoManager au sélecteur de photos.","Conecta HXPhotoManager al selector de fotos.","HXPhotoManager mit der Fotoauswahl verbinden.","Подключите HXPhotoManager к выбору фото.","기존 HXPhotoManager를 사진 선택기에 연결합니다."],
  "键盘避让配置": ["鍵盤避讓配置","མཐེབ་གཞོང་བར་ཐག","Keyboard avoidance","キーボード回避設定","Gestion du clavier","Ajustes del teclado","Tastaturabstand","Настройка клавиатуры","키보드 가림 방지"],
  "集中设置输入框与键盘间距、外部点击收起和辅助工具栏行为。": ["集中設定輸入框與鍵盤間距、外部點擊收起和輔助工具欄行為。","མཐེབ་གཞོང་བར་ཐག་དང་སྦེད་སྟངས་སྒྲིག","Set keyboard spacing, tap-to-dismiss and toolbar behavior.","キーボードの余白、タップで閉じる動作、ツールバーを設定します。","Réglez la marge, la fermeture au toucher et la barre d’outils.","Ajusta el margen, el cierre al tocar fuera y la barra de herramientas.","Abstand, Ausblenden per Tippen und Werkzeugleiste einstellen.","Настройте отступ, скрытие касанием и панель инструментов.","키보드 간격, 바깥쪽 탭으로 닫기와 도구 막대를 설정합니다."],
  "业务请求封装": ["業務請求封裝","རེ་ཞུའི་ཐུམ་སྒྲིལ།","API request wrappers","API リクエストのラッパー","Requêtes API","Solicitudes de API","API-Anfragen","Запросы API","API 요청 래퍼"],
  "以 YTKNetwork 请求对象承载注册、图片上传等接口的参数和结果读取。": ["以 YTKNetwork 請求物件承載註冊、圖片上傳等介面的參數和結果讀取。","YTKNetwork ཡིས་ཐོ་འགོད་དང་པར་སྐུར་སྒྲུབ།","Handle registration and image uploads with YTKNetwork.","YTKNetwork で登録と画像送信を処理します。","Gérez les inscriptions et l’envoi d’images via YTKNetwork.","Gestiona registros y subidas de imágenes con YTKNetwork.","Registrierung und Bild-Uploads mit YTKNetwork verarbeiten.","Выполняйте регистрацию и загрузку изображений через YTKNetwork.","YTKNetwork로 가입과 이미지 업로드를 처리합니다."],
  "登录与注册模板": ["登入與註冊模板","འཛུལ་བ་དང་ཐོ་འགོད་དཔེ་གཞི།","Sign-in and registration","ログインと登録のテンプレート","Connexion et inscription","Acceso y registro","Anmeldung und Registrierung","Вход и регистрация","로그인 및 가입 템플릿"],
  "以同一套配置切换登录、注册和密码找回界面，按需加入手机号或图形验证码。": ["以同一套配置切換登入、註冊和密碼找回界面，按需加入手機號或圖形驗證碼。","འཛུལ་བ་དང་ཐོ་འགོད་དང་གསང་ཚིག་སླར་གསོ་བརྗེ།","Switch between sign-in, registration and password recovery.","ログイン、登録、パスワード再設定を切り替えます。","Passez de la connexion à l’inscription ou à la récupération du mot de passe.","Alterna entre acceso, registro y recuperación de contraseña.","Zwischen Anmeldung, Registrierung und Passwortwiederherstellung wechseln.","Переключайтесь между входом, регистрацией и восстановлением пароля.","로그인, 가입, 비밀번호 복구 화면을 전환합니다."],
  "按 Xcode 构建配置生成带环境标记的派生图标，方便在桌面区分安装包。": ["按 Xcode 構建配置生成帶環境標記的派生圖標，方便在桌面區分安裝包。","Xcode བཟོ་སྐྲུན་ཁོར་ཡུག་ལྟར་རྟགས་བཟོ།","Label app icons by Xcode build configuration.","Xcode のビルド設定ごとにアプリアイコンを区別します。","Marquez les icônes selon la configuration de compilation Xcode.","Marca los iconos según la configuración de compilación de Xcode.","App-Symbole nach Xcode-Buildkonfiguration kennzeichnen.","Помечайте значки приложений по конфигурации сборки Xcode.","Xcode 빌드 설정에 따라 앱 아이콘을 구분합니다."],
  "屏幕方向与手势判断": ["螢幕方向與手勢判斷","བརྙན་ཡོལ་དང་ལག་བརྡའི་ཕྱོགས།","Orientation and gestures","画面とジェスチャーの向き","Orientation et gestes","Orientación y gestos","Ausrichtung und Gesten","Ориентация и жесты","화면 및 제스처 방향"],
  "根据手势位移判断主方向，并集中保存设备方向与界面方向。": ["根據手勢位移判斷主方向，並集中保存裝置方向與界面方向。","ལག་བརྡའི་ཕྱོགས་ངོས་འཛིན་དང་ཡོལ་ཕྱོགས་ཉར།","Detect gesture direction and track device and screen orientation.","ジェスチャーの方向を判定し、端末と画面の向きを記録します。","Détectez le sens du geste et suivez l’orientation de l’appareil et de l’écran.","Detecta el sentido del gesto y la orientación del dispositivo y la pantalla.","Gestenrichtung erkennen und Geräte- und Bildschirmausrichtung erfassen.","Определяйте направление жеста и ориентацию устройства и экрана.","제스처 방향을 감지하고 기기 및 화면 방향을 기록합니다."],
  "异步缩略图网格": ["非同步縮略圖網格","པར་ཆུང་དྲ་མིག","Async thumbnail grid","非同期サムネイルグリッド","Grille de vignettes asynchrone","Cuadrícula asíncrona de miniaturas","Asynchrones Vorschauraster","Асинхронная сетка миниатюр","비동기 썸네일 그리드"],
  "在可编辑媒体网格中异步解码静态缩略图，保留预览和拖动交互。": ["在可編輯媒體網格中非同步解碼靜態縮略圖，保留預覽和拖動交互。","པར་ཆུང་རྒྱབ་ཏུ་ཀློག་བཞིན་སྔོན་ལྟ་དང་འདྲུད་ཆོག","Preview and drag items while thumbnails decode in the background.","サムネイルのデコード中もプレビューやドラッグができます。","Prévisualisez et déplacez les éléments pendant le décodage des vignettes.","Previsualiza y arrastra elementos mientras se decodifican las miniaturas.","Während der Dekodierung Elemente ansehen und verschieben.","Просматривайте и перемещайте элементы во время декодирования миниатюр.","썸네일을 디코딩하는 동안 미리 보고 드래그할 수 있습니다."],
  "在 UIKit 视图中显示文字和图片，将耗时的绘制工作交给异步渲染组件。": ["在 UIKit 檢視中顯示文字和圖片，將耗時的繪制工作交給非同步渲染組件。","UIKit ནང་པར་ཡིག་རྒྱབ་ཏུ་འབྲི།","Draw text and images asynchronously in UIKit.","UIKit でテキストと画像を非同期描画します。","Affichez texte et images de façon asynchrone dans UIKit.","Dibuja texto e imágenes de forma asíncrona en UIKit.","Text und Bilder in UIKit asynchron zeichnen.","Асинхронно отображайте текст и изображения в UIKit.","UIKit에서 텍스트와 이미지를 비동기로 그립니다."],
  "昵称首字符头像": ["暱稱首字元頭像","མིང་ཡིག་འགོ་མའི་པར།","Initials avatar","頭文字アバター","Avatar à initiales","Avatar con iniciales","Initialen-Avatar","Аватар с инициалами","첫 글자 아바타"],
  "从昵称提取完整字符和稳定配色，为未上传照片的用户生成文字头像。": ["從暱稱提取完整字元和穩定配色，為未上傳照片的使用者生成文字頭像。","འདྲ་པར་མེད་ན་མིང་འགོ་དང་ཁ་དོག་གཏན་འཇགས་བཀོལ།","Use the nickname’s initial and a consistent color when no photo is available.","写真がない場合はニックネームの頭文字と固定色を使います。","Sans photo, utilisez l’initiale du pseudo et une couleur stable.","Si no hay foto, usa la inicial del alias y un color fijo.","Ohne Foto den Anfangsbuchstaben des Spitznamens und eine feste Farbe verwenden.","Если нет фото, используйте первую букву ника и постоянный цвет.","사진이 없으면 닉네임 첫 글자와 일정한 색상을 사용합니다."],
  "双按钮弹窗基类": ["雙按鈕彈窗基類","མཐེབ་གཉིས་འཕར་སྒྲོམ།","Two-button dialog base","2ボタンダイアログ基底クラス","Base de dialogue à deux boutons","Diálogo base de dos botones","Basisdialog mit zwei Tasten","Базовый диалог с двумя кнопками","두 버튼 대화상자 기본 클래스"],
  "从 UIViewModel 读取主副标题和背景样式，构建带两个操作按钮的弹窗内容。": ["從 UIViewModel 讀取主副標題和背景樣式，構建帶兩個操作按鈕的彈窗內容。","UIViewModel ནས་ཁ་བྱང་དང་རྒྱབ་ལྗོངས་ལེན།","Build a two-action dialog using titles and background from UIViewModel.","UIViewModel の見出しと背景で2つの操作を持つダイアログを作成します。","Créez un dialogue à deux actions avec les titres et le fond de UIViewModel.","Crea un diálogo con dos acciones, títulos y fondo de UIViewModel.","Dialog mit zwei Aktionen, Titeln und Hintergrund aus UIViewModel erstellen.","Создайте диалог с двумя действиями, заголовками и фоном из UIViewModel.","UIViewModel의 제목과 배경으로 두 버튼 대화상자를 만듭니다."],
  "基础视图与按钮": ["基礎檢視與按鈕","གཞི་རྩའི་མཐོང་རིས་དང་མཐེབ།","Base views and buttons","基本ビューとボタン","Vues et boutons de base","Vistas y botones básicos","Basisansichten und Schaltflächen","Базовые представления и кнопки","기본 뷰와 버튼"],
  "为业务页面提供可复用的按钮、单元格和视图基类。JobsMonitorVC 在 iPad 上默认支持四个方向，JobsNavSettingVC 随当前窗口的顶部安全区调整导航栏。": ["為業務頁面提供可重用的按鈕、儲存格和檢視基類。JobsMonitorVC 在 iPad 上預設支援四個方向，JobsNavSettingVC 隨當前窗口的頂部安全區調整導航欄。","ཤོག་ངོས་མང་པོར་མཐེབ་དང་རེའུ་མིག་བསྐྱར་བཀོལ།","Reuse buttons, cells and base views across screens.","画面間でボタン、セル、基本ビューを再利用します。","Réutilisez boutons, cellules et vues de base entre écrans.","Reutiliza botones, celdas y vistas base en varias pantallas.","Schaltflächen, Zellen und Basisansichten auf mehreren Seiten wiederverwenden.","Используйте одни и те же кнопки, ячейки и базовые представления на разных экранах.","여러 화면에서 버튼, 셀, 기본 뷰를 재사용합니다."],
  "本机身份验证": ["本機身份驗證","སྒྲིག་ཆས་ཐོག་ངོ་སྤྲོད།","Local authentication","端末認証","Authentification locale","Autenticación local","Lokale Authentifizierung","Локальная аутентификация","기기 내 인증"],
  "调用系统身份验证界面，并将生物识别、用户取消和设备不可用等情况归纳为结果枚举。": ["調用系統身份驗證界面，並將生物識別、使用者取消和裝置不可用等情況歸納為結果枚舉。","མ་ལག་གིས་ངོ་སྤྲོད་བྱས་ཏེ་འབྲས་བུ་དབྱེ།","Distinguish biometric results, cancellation and unavailable devices.","生体認証の結果、キャンセル、端末の利用不可を区別します。","Distinguez résultat biométrique, annulation et appareil indisponible.","Distingue el resultado biométrico, la cancelación y la falta de disponibilidad.","Biometrieergebnis, Abbruch und Geräteausfall unterscheiden.","Различайте результат биометрии, отмену и недоступность устройства.","생체 인증 결과, 취소와 기기 사용 불가를 구분합니다."],
  "实时网速悬浮标签": ["實時網速懸浮標籤","དྲ་མགྱོགས་འཕྱོ་བྱང་།","Live network speed badge","通信速度のフローティング表示","Indicateur flottant de débit","Indicador flotante de velocidad","Schwebende Netzwerkanzeige","Плавающий индикатор скорости","실시간 네트워크 속도 배지"],
  "按秒采样当前网络来源与上传、下载速度，在可悬浮标签中刷新数值。": ["按秒採樣當前網路來源與上傳、下載速度，在可懸浮標籤中刷新數值。","སྐར་ཆ་རེར་ཡར་སྐུར་དང་མར་ལེན་མགྱོགས་ཚད་སྟོན།","Refresh upload and download speeds every second.","アップロードとダウンロードの速度を毎秒更新します。","Actualisez les débits montant et descendant chaque seconde.","Actualiza las velocidades de subida y bajada cada segundo.","Upload- und Downloadrate jede Sekunde aktualisieren.","Обновляйте скорость передачи и приёма каждую секунду.","업로드와 다운로드 속도를 매초 갱신합니다."],
  "强类型回调定义": ["強類型回調定義","རིགས་ངེས་པའི་ཕྱིར་འབོད།","Typed callbacks","型付きコールバック","Rappels typés","Callbacks tipados","Typisierte Rückrufe","Типизированные обратные вызовы","타입 지정 콜백"],
  "把常用参数和返回值组合成可复用的 Block 类型，让不同模块共享回调签名。": ["把常用參數和返回值組合成可重用的 Block 類型，讓不同模組共享回調簽章。","སྡེ་ཚན་མང་པོར་ Block རིགས་མཉམ་སྤྱོད།","Share reusable Block signatures across modules.","複数のモジュールで Block の型定義を共有します。","Partagez les signatures de Block entre modules.","Comparte firmas de Block entre módulos.","Block-Signaturen modulübergreifend nutzen.","Используйте общие сигнатуры Block в разных модулях.","모듈 간에 Block 시그니처를 공유합니다."],
  "蓝牙命令与连接管理": ["藍牙命令與連接管理","སོ་སྔོན་བཀའ་དང་སྦྲེལ་མཐུད།","Bluetooth commands and connections","Bluetooth コマンドと接続","Commandes et connexions Bluetooth","Comandos y conexiones Bluetooth","Bluetooth-Befehle und Verbindungen","Команды и подключения Bluetooth","블루투스 명령 및 연결"],
  "按设备协议描述蓝牙命令的数据、超时与重试策略，可配合模拟传输验证交互。": ["按裝置協議描述藍牙命令的資料、超時與重試策略，可配合模擬傳輸驗證交互。","Bluetooth བཀའ་དང་དུས་ཚད་དང་བསྐྱར་ཚོད་སྒྲིག","Define Bluetooth commands, timeouts and retries for each device protocol.","機器のプロトコルごとにコマンド、タイムアウト、再試行を設定します。","Réglez les commandes, délais et tentatives par protocole Bluetooth.","Define comandos, tiempos de espera y reintentos por protocolo Bluetooth.","Befehle, Zeitlimits und Wiederholungen je Bluetooth-Protokoll festlegen.","Задайте команды, тайм-ауты и повторы для каждого протокола Bluetooth.","기기 프로토콜별로 블루투스 명령, 제한 시간과 재시도를 설정합니다."],
  "系统框架分类集合": ["系統框架分類集合","མ་ལག་སྒྲོམ་གཞིའི་རིགས་དབྱེ།","System framework categories","システムフレームワークのカテゴリ","Catégories des frameworks système","Categorías de frameworks del sistema","Kategorien für Systemframeworks","Категории системных фреймворков","시스템 프레임워크 카테고리"],
  "通过聚合头复用 UIKit、动画和媒体扩展，例如按关键路径配置透明度动画。": ["通過聚合頭重用 UIKit、動畫和媒體擴展，例如按關鍵路徑配置透明度動畫。","མགོ་ཡིག་གཅིག་ནས་ UIKit དང་འགུལ་རིས་རྒྱ་བསྐྱེད་སྤྱོད།","Import UIKit, animation and media extensions through one header.","1つのヘッダーから UIKit、アニメーション、メディアの拡張を読み込みます。","Importez les extensions UIKit, animation et média via un seul en-tête.","Importa extensiones de UIKit, animación y medios con una sola cabecera.","UIKit-, Animations- und Medienerweiterungen über einen Header einbinden.","Подключайте расширения UIKit, анимации и медиа через один заголовок.","하나의 헤더로 UIKit, 애니메이션, 미디어 확장을 가져옵니다."],
  "对象回调链式配置": ["物件回調鏈式配置","ཕྱིར་འབོད་ཕྲེང་སྒྲིག","Callback chaining","コールバックの連結","Chaînage de rappels","Encadenamiento de callbacks","Verkettete Rückrufe","Цепочки обработчиков","콜백 체이닝"],
  "用链式方法把字符串、手势等不同签名的回调绑定到对象，再由事件源触发。": ["用鏈式方法把字串、手勢等不同簽章的回調綁定到物件，再由事件源觸發。","ཕྱིར་འབོད་སྣ་ཚོགས་ཡུལ་གཅིག་ལ་སྦྲེལ།","Chain text and gesture callbacks on an object.","文字列やジェスチャーのコールバックを連結して登録します。","Associez à un objet des rappels de texte et de gestes.","Encadena callbacks de texto y gestos en un objeto.","Text- und Gestenrückrufe am Objekt verketten.","Связывайте обработчики текста и жестов с объектом.","객체에 문자열과 제스처 콜백을 연결합니다."],
  "运行时类信息查询": ["運行時類資訊查詢","ལས་འགུལ་སྐབས་རིགས་འཚོལ།","Runtime class inspection","実行時のクラス情報","Inspection des classes à l’exécution","Inspección de clases en ejecución","Klassen zur Laufzeit prüfen","Анализ классов во время выполнения","런타임 클래스 조회"],
  "枚举 Objective-C 类自身的属性、方法、成员变量或协议，用于检查模型声明。": ["枚舉 Objective-C 類自身的屬性、方法、成員變量或協議，用於檢查模型聲明。","Objective-C རིགས་ཀྱི་ཁྱད་ཆོས་དང་བྱེད་ཐབས་འཚོལ།","List Objective-C properties, methods, fields and protocols.","Objective-C のプロパティ、メソッド、変数、プロトコルを列挙します。","Listez les propriétés, méthodes, champs et protocoles Objective-C.","Enumera propiedades, métodos, campos y protocolos de Objective-C.","Objective-C-Eigenschaften, Methoden, Felder und Protokolle auflisten.","Выводите свойства, методы, поля и протоколы Objective-C.","Objective-C 속성, 메서드, 필드와 프로토콜을 나열합니다."],
  "模拟时钟视图": ["模擬時鐘檢視","མདའ་ཅན་ཆུ་ཚོད།","Analog clock","アナログ時計","Horloge analogique","Reloj analógico","Analoguhr","Стрелочные часы","아날로그 시계"],
  "把表盘、刻度和时分秒针组合成可启动和停止的时钟控件。": ["把表盤、刻度和時分秒針組合成可啟動和停止的時鐘控件。","མདའ་གསུམ་ཆུ་ཚོད་འགོ་འཛུགས་དང་མཚམས་འཇོག","Start and stop a clock with three hands.","3本の針を持つ時計を開始、停止します。","Démarrez et arrêtez une horloge à trois aiguilles.","Inicia y detén un reloj de tres manecillas.","Eine Uhr mit drei Zeigern starten und stoppen.","Запускайте и останавливайте часы с тремя стрелками.","세 바늘 시계를 시작하고 멈춥니다."],
  "联系人字母索引": ["聯繫人字母索引","འབྲེལ་གཏུག་མིང་ཐོ།","Alphabetical contact index","連絡先のアルファベット索引","Index alphabétique des contacts","Índice alfabético de contactos","Alphabetischer Kontaktindex","Алфавитный указатель контактов","연락처 알파벳 색인"],
  "把姓名列表按字母分组，并提供可滑动、可通过辅助功能调节的侧边索引。": ["把姓名列表按字母分組，並提供可滑動、可通過輔助功能調節的側邊索引。","མིང་རྣམས་ཡིག་འབྲུ་ལྟར་བགོས་ནས་ཟུར་ཐོས་འཚོལ།","Group names by letter and browse with an accessible side index.","名前を頭文字で分け、アクセシブルなサイド索引で探せます。","Groupez les noms par lettre avec un index latéral accessible.","Agrupa nombres por letra y usa un índice lateral accesible.","Namen nach Buchstaben gruppieren und per barrierefreiem Seitenindex durchsuchen.","Группируйте имена по буквам и используйте доступный боковой указатель.","이름을 글자별로 묶고 접근성을 지원하는 측면 색인으로 찾습니다."],
  "验证码倒计时按钮": ["驗證碼倒計時按鈕","ར་སྤྲོད་ཨང་གི་ལྡོག་རྩིས།","Verification code countdown","認証コードのカウントダウン","Compte à rebours du code","Cuenta atrás del código","Countdown für Prüfcodes","Таймер кода подтверждения","인증 코드 카운트다운"],
  "管理短信验证码按钮的常态标题、等待时长和倒计时恢复。": ["管理短信驗證碼按鈕的常態標題、等待時長和倒計時恢復。","འཕྲིན་ཐུང་བསྐྱར་སྐུར་སྒུག་ཡུན་སྒྲིག","Manage the wait before resending an SMS code.","SMS コード再送までの待ち時間を管理します。","Gérez le délai avant de renvoyer le code par SMS.","Controla la espera para reenviar el código por SMS.","Wartezeit bis zum erneuten SMS-Versand steuern.","Управляйте задержкой повторной отправки кода по СМС.","SMS 인증 코드 재전송 대기 시간을 관리합니다."],
  "数据摘要与加密工具": ["資料摘要與加密工具","གཞི་གྲངས་བསྡུས་དོན་དང་གསང་སྒྲོམ།","Digest and encryption utilities","ダイジェストと暗号化","Empreintes et chiffrement","Resúmenes y cifrado","Prüfsummen und Verschlüsselung","Дайджесты и шифрование","데이터 요약 및 암호화"],
  "为 NSData 增加摘要计算等常用操作，便于在应用内比对内容是否变化。": ["為 NSData 增加摘要計算等常用操作，便於在應用內比對內容是否變化。","NSData བསྡུས་དོན་གྱིས་ནང་དོན་འགྱུར་མིན་བརྟག","Compare NSData digests to detect content changes.","NSData のダイジェストで内容の変更を確認します。","Comparez les empreintes NSData pour repérer les changements.","Compara resúmenes de NSData para detectar cambios.","Änderungen anhand von NSData-Prüfsummen erkennen.","Сравнивайте дайджесты NSData для выявления изменений.","NSData 요약값을 비교해 내용 변경을 감지합니다."],
  "日期区间选择面板": ["日期區間選擇面板","ཚེས་གྲངས་བར་མཚམས་འདེམས་པ།","Date range picker","日付範囲の選択","Plage de dates","Intervalo de fechas","Zeitraumauswahl","Выбор периода","날짜 범위 선택"],
  "并排放置起止日期选择器，配合提示文字和确认、取消按钮完成区间选择。": ["並排放置起止日期選擇器，配合提示文字和確認、取消按鈕完成區間選擇。","འགོ་མཇུག་ཚེས་གྲངས་འདེམས་ནས་གཏན་འཁེལ་བྱེད།","Select start and end dates, then confirm or cancel.","開始日と終了日を選び、確定またはキャンセルします。","Choisissez les dates de début et de fin, puis validez ou annulez.","Elige las fechas de inicio y fin y confirma o cancela.","Start- und Enddatum wählen, dann bestätigen oder abbrechen.","Выберите начальную и конечную даты, затем подтвердите или отмените.","시작일과 종료일을 선택하고 확인하거나 취소합니다."],
  "调试日志格式化": ["偵錯日誌格式化","སྐྱོན་སེལ་ཐོའི་རྣམ་གཞག","Debug log formatting","デバッグログの整形","Formatage des journaux de débogage","Formato de registros de depuración","Debug-Protokolle formatieren","Форматирование журналов отладки","디버그 로그 서식"],
  "将调试时的字典和数组转为可读 JSON，方便检查接口数据的层级结构。": ["將偵錯時的字典和陣列轉為可讀 JSON，方便檢查介面資料的層級結構。","ཚིག་མཛོད་དང་གྲལ་གྲངས་ JSON ལ་སྒྱུར།","Format dictionaries and arrays as readable JSON.","辞書と配列を読みやすい JSON に整形します。","Présentez dictionnaires et tableaux en JSON lisible.","Convierte diccionarios y matrices en JSON legible.","Wörterbücher und Arrays als lesbares JSON ausgeben.","Выводите словари и массивы в удобочитаемом JSON.","딕셔너리와 배열을 읽기 쉬운 JSON으로 표시합니다."],
  "浮动调试面板": ["浮動偵錯面板","འཕྱོ་བའི་སྐྱོན་སེལ་པང་།","Floating debug panel","フローティングデバッグパネル","Panneau de débogage flottant","Panel flotante de depuración","Schwebendes Debugfenster","Плавающая панель отладки","플로팅 디버그 패널"],
  "把环境选择和常用调试动作集中在应用内悬浮入口，切换时通知宿主更新配置。": ["把環境選擇和常用偵錯動作集中在應用內懸浮入口，切換時通知宿主更新配置。","འཕྱོ་པང་ནས་ཁོར་ཡུག་བརྗེ་ཞིང་སྐྱོན་སེལ།","Switch environments and run common debug actions in the app.","アプリ内で環境を切り替え、よく使うデバッグ操作を実行します。","Changez d’environnement et lancez le débogage dans l’application.","Cambia de entorno y depura desde la aplicación.","Umgebung wechseln und Debugaktionen in der App ausführen.","Переключайте окружение и запускайте отладку в приложении.","앱에서 환경을 바꾸고 자주 쓰는 디버그 작업을 실행합니다."],
  "应用与设备信息": ["應用與裝置資訊","ཉེར་སྤྱོད་དང་སྒྲིག་ཆས་གནས་ཚུལ།","App and device info","アプリと端末の情報","Informations sur l’appli et l’appareil","Información de la aplicación y el dispositivo","App- und Geräteinformationen","Сведения о приложении и устройстве","앱 및 기기 정보"],
  "从当前应用和设备读取版本、构建号、系统版本及地区信息，用于关于页面。": ["從當前應用和裝置讀取版本、構建號、系統版本及地區資訊，用於關於頁面。","ཐོན་རིམ་དང་བཟོ་ཨང་དང་ས་ཁུལ་ཀློག","Read app and OS versions, build number and region.","アプリと OS のバージョン、ビルド番号、地域を取得します。","Lisez les versions de l’appli et du système, le numéro de build et la région.","Consulta versiones de la aplicación y del sistema, compilación y región.","App- und Systemversion, Buildnummer und Region abrufen.","Получайте версии приложения и ОС, номер сборки и регион.","앱 및 OS 버전, 빌드 번호와 지역을 확인합니다."],
  "下拉选项列表": ["下拉選項列表","མར་འཐེན་གདམ་ཐོ།","Drop-down list","ドロップダウンリスト","Liste déroulante","Lista desplegable","Auswahlliste","Выпадающий список","드롭다운 목록"],
  "把选项视图模型交给表格展示，按需要替换单元格或重新加载列表。": ["把選項檢視模型交給表格展示，按需要替換儲存格或重新載入列表。","གདམ་ག་རེའུ་མིག་ཏུ་སྟོན་ཞིང་བསྐྱར་འཇུག་བྱེད།","Show options in a table and reload or replace cells.","選択肢を表に表示し、セルを交換または再読み込みします。","Affichez les choix en tableau et rechargez ou remplacez les cellules.","Muestra opciones en una tabla y recarga o sustituye celdas.","Optionen tabellarisch anzeigen und Zellen neu laden oder ersetzen.","Показывайте варианты в таблице, обновляйте или заменяйте ячейки.","표에 옵션을 표시하고 셀을 다시 불러오거나 교체합니다."],
  "交易类型标签筛选": ["交易類型標籤篩選","ཉོ་ཚོང་རིགས་འདེམས།","Transaction type filter","取引種別フィルター","Filtre par type de transaction","Filtro por tipo de transacción","Transaktionsfilter","Фильтр по типу операции","거래 유형 필터"],
  "将交易类型组织为多行标签，为账单页面提供紧凑的筛选入口。": ["將交易類型組織為多行標籤，為帳單頁面提供緊湊的篩選入口。","རྟགས་བྱང་གིས་རྩིས་ཐོ་ཉོ་ཚོང་རིགས་ལྟར་འདེམས།","Use rows of tags to filter statements by transaction type.","複数行のタグで明細を取引種別ごとに絞り込みます。","Filtrez les relevés par type avec des rangées d’étiquettes.","Filtra extractos por tipo mediante filas de etiquetas.","Abrechnungen über mehrzeilige Tags nach Transaktionsart filtern.","Фильтруйте выписки по типу операции с помощью меток.","여러 줄의 태그로 거래 내역을 유형별로 필터링합니다."],
  "刷新指示与融合动画": ["刷新指示與融合動畫","གསར་འདོན་འགུལ་རིས།","Animated refresh indicators","更新アニメーション","Indicateurs d’actualisation animés","Indicadores animados de actualización","Animierte Aktualisierungsanzeige","Анимации обновления","새로고침 애니메이션"],
  "为刷新状态提供双点跳动、图片、GIF 等指示动画，也可在视图上发射气泡。": ["為刷新狀態提供雙點跳動、圖片、GIF 等指示動畫，也可在檢視上發射氣泡。","གསར་འདོན་སྐབས་ཚེག་འགུལ་དང་པར་རམ་ GIF སྟོན།","Show bouncing dots, images or GIFs during refresh.","更新中に弾む点、画像、GIF を表示します。","Affichez des points animés, images ou GIF pendant l’actualisation.","Muestra puntos animados, imágenes o GIF al actualizar.","Beim Aktualisieren hüpfende Punkte, Bilder oder GIFs zeigen.","При обновлении показывайте прыгающие точки, изображения или GIF.","새로고침 중 움직이는 점, 이미지 또는 GIF를 표시합니다."],
  "九宫格手势锁": ["九宮格手勢鎖","དྲ་མིག་དགུའི་ལག་ཟྭ།","Nine-dot pattern lock","9点パターンロック","Verrouillage par motif","Bloqueo por patrón","Neun-Punkte-Mustersperre","Графический ключ","9점 패턴 잠금"],
  "采集手指划过的节点序列，并支持创建、确认和验证手势图案的界面。": ["採集手指劃過的節點序列，並支援創建、確認和驗證手勢圖案的界面。","ཚེག་དགུ་སྦྲེལ་ནས་རི་མོ་བཟོ་ཞིང་བརྟག","Draw, confirm and verify a pattern on a 3×3 grid.","3×3 の点でパターンを作成、確認、検証します。","Tracez, confirmez et vérifiez un motif sur une grille 3×3.","Dibuja, confirma y verifica un patrón en una cuadrícula 3×3.","Muster im 3×3-Raster zeichnen, bestätigen und prüfen.","Создайте, подтвердите и проверьте ключ на сетке 3×3.","3×3 격자에 패턴을 그리고 확인한 후 검증합니다."],
  "多场景窗口定位": ["多場景窗口定位","མཐོང་སྣང་མང་པོའི་སྒེའུ་ཁུང་འཚོལ།","Multi-scene window lookup","複数シーンのウィンドウ検索","Recherche de fenêtre par scène","Búsqueda de ventanas por escena","Fenstersuche über Szenen","Поиск окна сцены","다중 장면 윈도우 찾기"],
  "根据当前视图、控制器或场景查找对应窗口，避免浮层挂到其他页面。": ["根據當前檢視、控制器或場景查找對應窗口，避免浮層掛到其他頁面。","མཐོང་རིས་སམ་མཐོང་སྣང་གི་སྒེའུ་ཁུང་འཚོལ།","Find the window for a view, controller or scene.","ビュー、コントローラー、シーンに対応するウィンドウを探します。","Retrouvez la fenêtre d’une vue, d’un contrôleur ou d’une scène.","Busca la ventana de una vista, un controlador o una escena.","Fenster zu Ansicht, Controller oder Szene finden.","Находите окно для представления, контроллера или сцены.","뷰, 컨트롤러 또는 장면에 해당하는 윈도우를 찾습니다."],
  "单行与多行标签": ["單行與多行標籤","གྲལ་གཅིག་དང་མང་བའི་རྟགས་བྱང་།","Single and multiline tags","単一行・複数行タグ","Étiquettes sur une ou plusieurs lignes","Etiquetas de una o varias líneas","Ein- und mehrzeilige Tags","Метки в одну или несколько строк","한 줄 및 여러 줄 태그"],
  "把热门搜索词或分类标签按内容排列，支持多行展示和头尾区域。": ["把熱門搜索詞或分類標籤按內容排列，支援多行展示和頭尾區域。","ཚ་བའི་འཚོལ་ཚིག་དང་རིགས་རྟགས་གྲལ་སྒྲིག","Arrange trending searches or categories by label width.","人気検索語や分類タグを文字幅に応じて配置します。","Disposez les recherches populaires ou catégories selon leur largeur.","Distribuye búsquedas populares o categorías según su anchura.","Beliebte Suchbegriffe oder Kategorien nach Breite anordnen.","Расположите популярные запросы и категории по ширине меток.","인기 검색어나 분류 태그를 너비에 맞춰 배치합니다."],
  "图标字体与远程资源": ["圖標字體與遠程資源","རྟགས་རིས་ཡིག་གཟུགས་དང་རྒྱང་པར།","Icon fonts and remote images","アイコンフォントとリモート画像","Polices d’icônes et images distantes","Fuentes de iconos e imágenes remotas","Symbolschriften und Onlinebilder","Иконочные шрифты и сетевые изображения","아이콘 폰트와 원격 이미지"],
  "用枚举选择图标字形并设置字号与颜色，也支持远程图像加载与取消。": ["用枚舉選擇圖標字形並設定字號與顏色，也支援遠程圖像載入與取消。","རྟགས་རིས་ཀྱི་ཆེ་ཆུང་དང་ཁ་དོག་སྒྲིག་ཅིང་རྒྱང་པར་ལེན།","Set icon size and color, and load or cancel remote images.","アイコンのサイズと色を指定し、画像の読み込みや中止を行います。","Réglez taille et couleur des icônes, lancez ou annulez le chargement d’images.","Ajusta tamaño y color de iconos e inicia o cancela la carga de imágenes.","Symbolgröße und Farbe festlegen, Bilder laden oder den Abruf abbrechen.","Настройте размер и цвет значков, запускайте или отменяйте загрузку изображений.","아이콘 크기와 색상을 정하고 원격 이미지 로딩을 시작하거나 취소합니다."],
  "图片数字排版": ["圖片數字排版","པར་རིས་གྲངས་ཀ་སྒྲིག་པ།","Image-based digits","数字画像のレイアウト","Chiffres en images","Dígitos con imágenes","Ziffern aus Bildern","Цифры из изображений","이미지 숫자 배치"],
  "将数字、小数点等图片按数值顺序排成一行，适合自定义金额或计分显示。": ["將數字、小數點等圖片按數值順序排成一行，適合自定義金額或計分顯示。","གྲངས་རིས་སྒྲིག་ནས་དངུལ་འབོར་རམ་སྐར་གྲངས་སྟོན།","Display amounts or scores with custom digit images.","数字の画像を並べて金額や得点を表示します。","Affichez montants ou scores avec des images de chiffres.","Muestra importes o puntuaciones con imágenes de dígitos.","Beträge oder Punkte mit eigenen Ziffernbildern anzeigen.","Показывайте суммы или очки с помощью изображений цифр.","숫자 이미지로 금액이나 점수를 표시합니다."],
  "视图旋转与时钟图标": ["檢視旋轉與時鐘圖標","མཐོང་རིས་འཁོར་བ་དང་ཆུ་ཚོད་རྟགས།","View rotation and clock icon","ビュー回転と時計アイコン","Rotation de vue et icône d’horloge","Giro de vista e icono de reloj","Ansichtsdrehung und Uhrsymbol","Поворот вида и значок часов","뷰 회전과 시계 아이콘"],
  "让已有视图按指定方向和间隔旋转，也可单独使用无刻度时钟图标。": ["讓已有檢視按指定方向和間隔旋轉，也可單獨使用無刻度時鐘圖標。","འཁོར་ཕྱོགས་དང་དུས་བར་སྒྲིག་གམ་ཆུ་ཚོད་རྟགས་བཀོལ།","Set rotation direction and timing or use a standalone clock icon.","回転方向と間隔を設定するか、時計アイコンを単独で使います。","Réglez le sens et l’intervalle de rotation ou utilisez l’icône d’horloge seule.","Configura sentido e intervalo de giro o usa solo el icono de reloj.","Drehrichtung und Intervall wählen oder das Uhrsymbol separat verwenden.","Задайте направление и интервал поворота или используйте значок часов отдельно.","회전 방향과 간격을 설정하거나 시계 아이콘만 사용합니다."],
  "应用内多语言管理": ["應用內多語言管理","ཉེར་སྤྱོད་ཀྱི་སྐད་མང་དོ་དམ།","In-app localization","アプリ内の多言語管理","Localisation de l’application","Localización de la aplicación","App-Lokalisierung","Локализация приложения","앱 내 다국어 관리"],
  "根据当前语言定位资源包，将界面文本键解析为本地化字符串。": ["根據當前語言定位資源包，將界面文字鍵解析為本地化字串。","ད་ལྟའི་སྐད་ཡིག་ཐུམ་ནས་སྒྱུར་ཡིག་འཚོལ།","Resolve text keys in the selected language bundle.","選択中の言語バンドルで文字列キーを解決します。","Recherchez les textes par clé dans le paquet de langue choisi.","Busca textos por clave en el paquete de idioma elegido.","Textschlüssel im gewählten Sprachpaket auflösen.","Получайте строки по ключам из выбранного языкового пакета.","선택한 언어 번들에서 키에 해당하는 문구를 찾습니다."],
  "分类与内容联动菜单": ["分類與內容聯動選單","རིགས་དང་ནང་དོན་སྦྲེལ་ཐོ།","Linked category menu","カテゴリ連動メニュー","Menu de catégories lié","Menú de categorías vinculado","Verknüpftes Kategoriemenü","Связанное меню категорий","카테고리 연동 메뉴"],
  "用一组菜单标题驱动对应内容视图切换，支持单独处理缺少内容的菜单项。": ["用一組選單標題驅動對應內容檢視切換，支援單獨處理缺少內容的選單項。","རིགས་འདེམས་པ་ལྟར་ནང་དོན་བརྗེ།","Switch content by category and handle empty items.","カテゴリで内容を切り替え、空の項目にも対応します。","Changez de contenu par catégorie et gérez les entrées vides.","Cambia el contenido por categoría y gestiona opciones vacías.","Inhalt nach Kategorie wechseln und leere Einträge behandeln.","Переключайте содержимое по категориям и обрабатывайте пустые пункты.","카테고리별로 내용을 전환하고 빈 항목을 처리합니다."],
  "资源包图片读取": ["資源包圖片讀取","ཐུམ་ནང་གི་པར་ཀློག་པ།","Bundle image loading","バンドル画像の読み込み","Chargement des images intégrées","Carga de imágenes incluidas","Bilder aus Bundles laden","Загрузка встроенных изображений","번들 이미지 로딩"],
  "按资源包、子目录和文件名定位随应用发布的图片，返回 UIImage 或原始数据。": ["按資源包、子目錄和檔案名定位隨應用發布的圖片，返回 UIImage 或原始資料。","ཐུམ་ནས་པར་རིས་ UIImage འམ་གཞི་གྲངས་སུ་ལེན།","Load bundled images as UIImage or raw data.","バンドル内の画像を UIImage または生データで取得します。","Chargez les images en UIImage ou en données brutes.","Carga imágenes como UIImage o datos sin procesar.","Bilder als UIImage oder Rohdaten laden.","Загружайте изображения как UIImage или исходные данные.","번들 이미지를 UIImage 또는 원시 데이터로 읽습니다."],
  "共享状态互斥锁": ["共享狀態互斥鎖","མཉམ་སྤྱོད་གནས་སྟངས་ཟྭ།","Shared state locks","共有状態のロック","Verrouillage de l’état partagé","Bloqueo de estado compartido","Sperren für gemeinsame Daten","Блокировки общего состояния","공유 상태 잠금"],
  "以统一的临界区调用保护共享数据，支持普通锁、递归锁和一次性执行。": ["以統一的臨界區調用保護共享資料，支援普通鎖、遞歸鎖和一次性執行。","ཟྭ་བཀོལ་ནས་མཉམ་སྤྱོད་གཞི་གྲངས་སྲུང་།","Protect shared data with standard or recursive locks.","通常または再帰ロックで共有データを保護します。","Protégez les données par verrou simple ou récursif.","Protege datos con bloqueos normales o recursivos.","Gemeinsame Daten mit einfachen oder rekursiven Sperren schützen.","Защищайте данные обычными или рекурсивными блокировками.","일반 또는 재귀 잠금으로 공유 데이터를 보호합니다."],
  "红包雨交互动画": ["紅包雨交互動畫","ཤུབས་དམར་ཆར་པའི་འགུལ་རིས།","Falling red envelopes","紅包が降るアニメーション","Pluie d’enveloppes rouges","Lluvia de sobres rojos","Regen roter Umschläge","Дождь из красных конвертов","빨간 봉투 비 애니메이션"],
  "按设定间隔生成可点击的红包，并控制掉落时长、同时在场数量和暂停状态。": ["按設定間隔生成可點擊的紅包，並控制掉落時長、同時在場數量和暫停狀態。","རེག་ཆོག་པའི་ཤུབས་དམར་གྱི་གྲངས་དང་ལྷུང་ཡུན་སྒྲིག","Control the number and speed of tappable falling envelopes.","タップできる紅包の数と落下速度を調整します。","Réglez le nombre et la vitesse des enveloppes interactives.","Regula la cantidad y velocidad de los sobres interactivos.","Anzahl und Falltempo antippbarer Umschläge steuern.","Управляйте числом и скоростью падения интерактивных конвертов.","누를 수 있는 봉투의 개수와 낙하 속도를 조절합니다."],
  "系统对象配置工厂": ["系統物件配置工廠","མ་ལག་བྱ་ཡུལ་བཟོ་ཆས།","System object factory","システムオブジェクト生成","Fabrique d’objets système","Creación de objetos del sistema","Fabrik für Systemobjekte","Фабрика системных объектов","시스템 객체 팩토리"],
  "通过类型明确的配置块初始化日期格式器、标签等对象，把创建和配置写在一起。": ["通過類型明確的配置塊初始化日期格式器、標籤等物件，把創建和配置寫在一起。","རིགས་ངེས་པའི་སྒྲིག་ཆས་ཀྱིས་རྟགས་བྱང་དང་ཚེས་གྲངས་སྒྲིག","Create labels and date formatters using typed configuration blocks.","型付きブロックでラベルや日付フォーマッタを初期化します。","Créez libellés et formateurs de dates avec des blocs typés.","Crea etiquetas y formateadores de fecha con bloques tipados.","Labels und Datumsformatierer über typisierte Blöcke erstellen.","Создавайте метки и форматтеры дат с помощью типизированных блоков.","타입 지정 블록으로 레이블과 날짜 포매터를 만듭니다."],
  "跑马灯与轮播视图": ["跑馬燈與輪播檢視","རྒྱུག་ཡིག་དང་རིམ་འཁོར་མཐོང་རིས།","Marquee and carousel","マーキーとカルーセル","Défilement et carrousel","Marquesina y carrusel","Laufschrift und Karussell","Бегущая строка и карусель","흐르는 자막과 캐러셀"],
  "把一组按钮作为可交互的滚动条目，支持连续移动或按固定间隔切换。": ["把一組按鈕作為可交互的滾動條目，支援連續移動或按固定間隔切換。","མཐེབ་རྣམས་བསྟུད་མར་རམ་དུས་ངེས་ལྟར་བཤུད།","Scroll buttons continuously or at set intervals.","ボタンを連続または一定間隔でスクロールします。","Faites défiler les boutons en continu ou à intervalles fixes.","Desplaza botones de forma continua o a intervalos fijos.","Schaltflächen ständig oder in festen Abständen verschieben.","Прокручивайте кнопки непрерывно или с интервалом.","버튼을 연속 또는 일정 간격으로 스크롤합니다."],
  "可编辑媒体网格": ["可編輯媒體網格","བཟོ་བཅོས་རུང་བའི་སྨྱན་རིས་དྲ་མིག","Editable media grid","編集可能なメディアグリッド","Grille de médias modifiable","Cuadrícula multimedia editable","Bearbeitbares Medienraster","Редактируемая сетка медиа","편집 가능한 미디어 그리드"],
  "将静态图、动图和视频放进同一网格，支持增删、调整顺序和全屏预览。": ["將靜態圖、動圖和影片放進同一網格，支援增刪、調整順序和全螢幕預覽。","པར་དང་བརྙན་སྣོན་འཕྲི་དང་གོ་རིམ་བརྗེ་ཞིང་སྔོན་ལྟ་བྱེད།","Add, remove, reorder and preview images and videos.","画像や動画の追加、削除、並べ替え、プレビューができます。","Ajoutez, supprimez, réorganisez et prévisualisez images et vidéos.","Añade, elimina, ordena y previsualiza imágenes y vídeos.","Bilder und Videos hinzufügen, entfernen, sortieren und ansehen.","Добавляйте, удаляйте, сортируйте и просматривайте фото и видео.","사진과 동영상을 추가, 삭제, 정렬하고 미리 봅니다."],
  "菜单与子视图组合": ["選單與子檢視組合","འདེམས་ཐོ་དང་ཡན་ལག་མཐོང་རིས།","Menus and subviews","メニューとサブビュー","Menus et sous-vues","Menús y subvistas","Menüs und Unteransichten","Меню и вложенные виды","메뉴와 하위 뷰"],
  "把标题、图标和内容视图按顺序组装为可切换的菜单。": ["把標題、圖標和內容檢視按順序組裝為可切換的選單。","ཁ་བྱང་དང་རྟགས་རིས་དང་ནང་དོན་གྱིས་འདེམས་ཐོ་བཟོ།","Compose a menu from titles, icons and content views.","タイトル、アイコン、コンテンツからメニューを作ります。","Créez un menu avec titres, icônes et vues de contenu.","Crea un menú con títulos, iconos y vistas de contenido.","Menü aus Titeln, Symbolen und Inhaltsansichten erstellen.","Соберите меню из заголовков, значков и представлений.","제목, 아이콘과 콘텐츠 뷰로 메뉴를 구성합니다."],
  "离线消息数据库演示": ["離線消息資料庫演示","དྲ་མེད་འཕྲིན་གྱི་གཞི་མཛོད་དཔེ།","Offline message database demo","オフラインメッセージ DB デモ","Démo de messagerie hors ligne","Demo de mensajes sin conexión","Demo für Offline-Nachrichten","Демо офлайн-сообщений","오프라인 메시지 DB 데모"],
  "通过请求字典调用本地数据库核心，检查测试账号的离线消息状态和重启恢复结果。": ["通過請求字典調用本地資料庫核心，檢查測試帳號的離線消息狀態和重啟恢復結果。","དྲ་མེད་འཕྲིན་གྱི་གནས་སྟངས་དང་བསྐྱར་འགོ་སླར་གསོ་བརྟག","Check offline message state and recovery after a restart.","オフラインメッセージの状態と再起動後の復元を確認します。","Vérifiez l’état des messages hors ligne et leur restauration après redémarrage.","Comprueba el estado de los mensajes sin conexión y su recuperación tras reiniciar.","Offline-Nachrichten und ihre Wiederherstellung nach Neustart prüfen.","Проверяйте состояние офлайн-сообщений и восстановление после перезапуска.","오프라인 메시지 상태와 재시작 후 복구를 확인합니다."],
  "通用业务与界面模型": ["通用業務與界面模型","མཉམ་སྤྱོད་ལས་དང་འཆར་ངོས་དཔེ་དབྱིབས།","Shared app and UI models","共通の業務・UI モデル","Modèles métier et d’interface","Modelos de negocio e interfaz","Gemeinsame Fach- und UI-Modelle","Общие модели данных и интерфейса","공용 비즈니스 및 UI 모델"],
  "把文案、字体等展示参数集中保存在模型中，供不同视图复用。": ["把文案、字體等展示參數集中保存在模型中，供不同檢視重用。","མཐོང་རིས་མང་པོར་ཡི་གེ་དང་ཡིག་གཟུགས་མཉམ་སྤྱོད།","Reuse text and font settings across views.","複数のビューで文言とフォント設定を共有します。","Réutilisez textes et polices dans plusieurs vues.","Reutiliza textos y fuentes entre vistas.","Texte und Schriften in mehreren Ansichten wiederverwenden.","Используйте общие настройки текста и шрифтов в разных видах.","뷰 간에 문구와 글꼴 설정을 공유합니다."],
  "模型链式配置": ["模型鏈式配置","དཔེ་དབྱིབས་ཕྲེང་སྒྲིག","Chained model configuration","モデルの連鎖設定","Configuration de modèles en chaîne","Configuración encadenada de modelos","Verkettete Modellkonfiguration","Цепочки настройки моделей","모델 체인 설정"],
  "为 JobsModel 中的文本、视图和按钮模型补充链式方法，一次设置多项属性。": ["為 JobsModel 中的文字、檢視和按鈕模型補充鏈式方法，一次設定多項屬性。","JobsModel ཡི་ཁྱད་ཆོས་མང་པོ་མཉམ་སྒྲིག","Chain methods to set several JobsModel properties at once.","メソッドを連結して JobsModel の複数の属性を設定します。","Enchaînez les méthodes pour régler plusieurs propriétés JobsModel.","Encadena métodos para definir varias propiedades de JobsModel.","Mehrere JobsModel-Eigenschaften per Methodenverkettung festlegen.","Настраивайте несколько свойств JobsModel цепочкой методов.","메서드를 연결해 JobsModel 속성을 한 번에 설정합니다."],
  "网络接收速率监测": ["網路接收速率監測","དྲ་ལེན་མགྱོགས་ཚད་ལྟ་ཞིབ།","Receive rate monitor","受信速度の監視","Suivi du débit entrant","Monitor de recepción","Empfangsrate überwachen","Мониторинг скорости приёма","네트워크 수신 속도 모니터"],
  "读取网络接口的累计接收字节数，由连续采样的差值计算接收速率。": ["讀取網路介面的累計接收位元組數，由連續採樣的差值計算接收速率。","བསྟུད་མར་ལེན་པའི་ཡིག་ཚིགས་ལས་མགྱོགས་ཚད་རྩིས།","Calculate receive speed from successive byte counts.","受信バイト数の差分から速度を計算します。","Calculez le débit à partir des relevés successifs d’octets reçus.","Calcula la velocidad comparando los bytes recibidos entre muestras.","Empfangsrate aus aufeinanderfolgenden Bytezählern berechnen.","Вычисляйте скорость по разнице числа принятых байтов.","연속 측정한 수신 바이트 차이로 속도를 계산합니다."],
  "由配置模型生成标题、返回和关闭按钮，供自定义页面头部使用。": ["由配置模型生成標題、返回和關閉按鈕，供自定義頁面頭部使用。","ཁ་བྱང་དང་ཕྱིར་ལོག་དང་ཁ་རྒྱག་མཐེབ་བཟོ།","Generate a title, back button and close button from a model.","モデルから見出し、戻るボタン、閉じるボタンを作成します。","Générez le titre et les boutons de retour et de fermeture à partir du modèle.","Genera el título y los botones de volver y cerrar desde un modelo.","Titel, Zurück- und Schließen-Schaltflächen aus einem Modell erzeugen.","Создавайте заголовок и кнопки возврата и закрытия по модели.","모델에서 제목, 뒤로 가기와 닫기 버튼을 생성합니다."],
  "导航栈交互转场": ["導航棧交互轉場","ཕན་ཚུན་སྒུལ་བའི་ཤོག་བརྗེ།","Interactive navigation transitions","インタラクティブな画面遷移","Transitions de navigation interactives","Transiciones de navegación interactivas","Interaktive Seitenwechsel","Интерактивные переходы","대화형 화면 전환"],
  "为导航控制器中的页面指定转场方向，把拖动手势映射到交互式切换进度。": ["為導航控制器中的頁面指定轉場方向，把拖動手勢映射到交互式切換進度。","འདྲུད་སྟངས་ཀྱིས་ཤོག་བརྗེའི་ཕྱོགས་དང་འཕེལ་རིམ་སྒྲིག","Choose the transition direction and control progress by dragging.","遷移方向を選び、ドラッグで進行を制御します。","Choisissez la direction et contrôlez la progression par glissement.","Elige la dirección y controla el avance al arrastrar.","Richtung wählen und Übergang durch Ziehen steuern.","Выберите направление и управляйте переходом перетаскиванием.","전환 방향을 정하고 드래그로 진행률을 조절합니다."],
  "网络流量采样器": ["網路流量採樣器","དྲ་རྒྱའི་རྒྱུག་ཚད་དཔེ་ལེན།","Network traffic sampler","通信量のサンプリング","Échantillonnage du trafic réseau","Muestreo del tráfico de red","Netzwerkverkehr erfassen","Сбор статистики трафика","네트워크 트래픽 샘플러"],
  "按给定间隔分别统计上传和下载速度，把网络来源与数值交给界面或诊断模块。": ["按給定間隔分別統計上傳和下載速度，把網路來源與數值交給界面或診斷模組。","དུས་ངེས་ལྟར་ཡར་སྐུར་དང་མར་ལེན་མགྱོགས་ཚད་འཇལ།","Sample upload and download speeds at a set interval.","指定間隔で送受信速度を測定します。","Mesurez les débits montant et descendant à intervalles définis.","Mide las velocidades de subida y bajada a intervalos definidos.","Sende- und Empfangsrate in festen Abständen messen.","Измеряйте скорость передачи и приёма с заданным интервалом.","설정한 간격으로 업로드와 다운로드 속도를 측정합니다."],
  "ObjectBox 人员记录桥接": ["ObjectBox 人員記錄橋接","ObjectBox མི་སྣའི་ཐོ་ཟམ།","ObjectBox person record bridge","ObjectBox 人物データ連携","Passerelle de fiches ObjectBox","Puente de registros personales de ObjectBox","ObjectBox-Brücke für Personendaten","Связь с записями о людях в ObjectBox","ObjectBox 인물 기록 브리지"],
  "让 Objective-C 页面通过 Swift 存储层读写本地人员记录，按记录编号管理增删改查。": ["讓 Objective-C 頁面通過 Swift 存儲層讀寫本地人員記錄，按記錄編號管理增刪改查。","Objective-C ནས་ Swift བརྒྱུད་དེ་མི་སྣའི་ཐོ་ཀློག་འབྲི་བྱེད།","Manage local person records from Objective-C through Swift storage.","Swift の保存層を介して Objective-C から人物データを管理します。","Gérez les fiches locales en Objective-C via le stockage Swift.","Gestiona registros locales de personas desde Objective-C mediante Swift.","Personendaten aus Objective-C über die Swift-Speicherschicht verwalten.","Управляйте локальными записями о людях из Objective-C через хранилище Swift.","Swift 저장소를 통해 Objective-C에서 로컬 인물 기록을 관리합니다."],
  "录音与本地音频管理": ["錄音與本地音訊管理","སྒྲ་འཇུག་དང་རང་སའི་སྒྲ་དོ་དམ།","Recording and local audio","録音とローカル音声管理","Enregistrement et audio local","Grabación y audio local","Aufnahme und lokale Audiodateien","Запись и локальное аудио","녹음 및 로컬 오디오 관리"],
  "管理录音、按住录制交互和本地播放，支持按文件记录读取历史录音。": ["管理錄音、按住錄制交互和本地播放，支援按檔案記錄讀取歷史錄音。","མནན་ནས་སྒྲ་འཇུག་ཅིང་སྔར་གྱི་སྒྲ་གཏོང་།","Press and hold to record, then play saved recordings.","長押しで録音し、保存した音声を再生します。","Maintenez le bouton pour enregistrer et écoutez les enregistrements sauvegardés.","Mantén pulsado para grabar y reproduce las grabaciones guardadas.","Zum Aufnehmen gedrückt halten und gespeicherte Aufnahmen abspielen.","Удерживайте кнопку для записи и воспроизводите сохранённые записи.","길게 눌러 녹음하고 저장된 녹음을 재생합니다."],
  "历史头像展开与预览": ["歷史頭像展開與預覽","མགོ་པར་རྙིང་པ་སྔོན་ལྟ།","Avatar history preview","過去のプロフィール画像のプレビュー","Aperçu des anciens avatars","Vista previa de avatares anteriores","Frühere Profilbilder ansehen","Просмотр истории аватаров","이전 프로필 사진 미리보기"],
  "将当前头像和历史图片、视频挂到表格顶部，支持下拉展开与分页浏览。": ["將當前頭像和歷史圖片、影片掛到表格頂部，支援下拉展開與分頁瀏覽。","མར་འཐེན་ནས་མགོ་པར་དང་བརྙན་རྙིང་པ་ཤོག་རེར་ལྟ།","Pull down to browse previous profile photos and videos by page.","下に引いて過去の写真や動画をページごとに閲覧します。","Tirez vers le bas pour parcourir les anciennes photos et vidéos de profil.","Desliza hacia abajo para ver fotos y vídeos de perfil anteriores.","Nach unten ziehen und frühere Profilbilder und Videos durchblättern.","Потяните вниз для просмотра прошлых фото и видео профиля.","아래로 당겨 이전 프로필 사진과 동영상을 페이지별로 봅니다."],
  "可切换周月的日历": ["可切換周月的日曆","གཟའ་འཁོར་དང་ཟླ་ཐོ།","Weekly and monthly calendar","週・月切り替えカレンダー","Calendrier hebdomadaire et mensuel","Calendario semanal y mensual","Wochen- und Monatskalender","Календарь по неделям и месяцам","주간 및 월간 달력"],
  "在排班或预约页面切换周视图与月视图，支持多选日期和定制日期单元格。": ["在排班或預約頁面切換周檢視與月檢視，支援多選日期和定制日期儲存格。","གཟའ་འཁོར་དང་ཟླ་ཐོ་བརྗེ་ཞིང་ཚེས་མང་པོ་འདེམས།","Switch between weeks and months and select multiple dates.","週表示と月表示を切り替えて日付を複数選択します。","Passez de la semaine au mois et sélectionnez plusieurs dates.","Alterna entre semana y mes y selecciona varias fechas.","Zwischen Woche und Monat wechseln und mehrere Tage wählen.","Переключайтесь между неделей и месяцем и выбирайте несколько дат.","주간과 월간 보기를 전환하고 여러 날짜를 선택합니다."],
  "系统来电接入": ["系統來電接入","མ་ལག་ཁ་པར་འབྱོར་བའི་སྦྲེལ་མཐུད།","Incoming call integration","システム着信連携","Intégration des appels entrants","Integración de llamadas entrantes","Eingehende Anrufe einbinden","Интеграция входящих вызовов","시스템 수신 전화 연동"],
  "把 VoIP 邀请上报给 CallKit，由宿主处理接听、挂断和媒体会话。": ["把 VoIP 邀請上報給 CallKit，由宿主處理接聽、掛斷和媒體會話。","VoIP ཁ་པར་ CallKit ལ་བརྡ་སྤྲོད་ཅིང་ལེན་འཇོག་སྒྲིག","Report VoIP calls to CallKit and handle answering and hang-up.","VoIP 着信を CallKit に通知し、応答と終了を処理します。","Signalez les appels VoIP à CallKit et gérez la prise et la fin d’appel.","Notifica llamadas VoIP a CallKit y gestiona la respuesta y el fin de llamada.","VoIP-Anrufe an CallKit melden und Annahme und Auflegen verarbeiten.","Сообщайте о звонках VoIP в CallKit и обрабатывайте ответ и завершение.","CallKit에 VoIP 수신을 알리고 응답과 종료를 처리합니다."],
  "多级评论列表": ["多級評論列表","མཆན་རིམ་པ།","Threaded comments","階層型コメント","Commentaires imbriqués","Comentarios anidados","Kommentarverlauf","Ветки комментариев","댓글과 답글"],
  "将评论和子回复排成分层列表，可按不同内容页面切换评论布局。": ["將評論和子回復排成分層列表，可按不同內容頁面切換評論佈局。","མཆན་དང་ལན་རིམ་པ་ལྟར་སྟོན།","Nest replies under comments with layouts for each page.","ページに応じてコメントと返信を階層表示します。","Organisez les réponses par fil selon la page.","Agrupa las respuestas por hilo según la página.","Zeigt Antworten je nach Seite unter dem Kommentar an.","Показывайте вложенные ответы с разной раскладкой для каждой страницы.","페이지별로 댓글과 답글을 계층 구조로 표시합니다."],
  "在注册或绑定手机号时选择国家，把国家名、旗帜和区号格式化为表单文案。": ["在注冊或綁定手機號時選擇國家，把國家名、旗幟和區號格式化為表單文案。","རྒྱལ་ཁབ་འདེམས་ནས་རྒྱལ་དར་དང་ཨང་སྟོན།","Select a country to show its flag and dialling code in a form.","国を選ぶと国旗と国番号をフォームに表示します。","Choisissez un pays pour afficher son drapeau et son indicatif.","Elige un país para ver su bandera y prefijo en el formulario.","Zeigt Flagge und Vorwahl des gewählten Landes im Formular an.","Выберите страну для отображения флага и кода в форме.","선택한 국가의 국기와 전화 코드를 양식에 표시합니다."],
  "公共宏与尺寸换算": ["公共宏與尺寸換算","སྤྱི་སྤྱོད་མེཀ་རོ།","Macros and sizing","共通マクロと寸法変換","Macros et dimensions","Macros y medidas","Makros und Maße","Макросы и размеры","공용 매크로와 크기"],
  "为多个业务模块提供统一的枚举、属性宏和按设计稿宽度换算尺寸的入口。": ["為多個業務模塊提供統一的枚舉、屬性宏和按設計稿寬度換算尺寸的入口。","ཇུས་འགོད་ཀྱི་ཞེང་ལྟར་ཆེ་ཆུང་བསྒྱུར།","Share enums and property macros, and scale dimensions to the design width.","列挙型とマクロを共有し、デザイン幅から寸法を換算します。","Partagez macros et énumérations et adaptez les tailles à la largeur de référence.","Comparte macros y enumeraciones y ajusta tamaños al ancho de diseño.","Nutzt gemeinsame Makros und skaliert Maße nach der Entwurfsbreite.","Общие макросы и перечисления помогают масштабировать элементы по ширине макета.","열거형과 매크로를 공유하고 디자인 너비에 맞춰 크기를 변환합니다."],
  "设备风险报告": ["設備風險報告","སྒྲིག་ཆས་ཀྱི་ཉེན་ཁ།","Device risk report","端末リスクレポート","Risques de l’appareil","Riesgos del dispositivo","Geräterisiken","Риски устройства","기기 위험 보고서"],
  "按检测类别汇总设备环境信号，供宿主在启动或进入敏感业务前作出限制决策。": ["按檢測類別匯總設備環境信號，供宿主在啓動或進入敏感業務前作出限制決策。","སྒྲིག་ཆས་ཀྱི་བརྡ་རྟགས་རིགས་དབྱེ་བྱེད།","Group environment signals for the app to assess before sensitive actions.","重要な操作の前にアプリが判断できるよう端末情報を分類します。","Regroupez les signaux par catégorie avant les opérations sensibles.","Agrupa señales del entorno antes de operaciones sensibles.","Gruppiert Umgebungsdaten zur Prüfung vor sensiblen Aktionen.","Группирует данные среды для оценки перед важными операциями.","민감한 작업 전에 앱이 판단할 수 있도록 환경 신호를 분류합니다."],
  "UIKit 链式配置": ["UIKit 鏈式配置","UIKit སྦྲེལ་སྒྲིག།","UIKit chaining","UIKit のチェーン設定","Chaînage UIKit","Configuración de UIKit","UIKit-Methodenketten","Цепочки UIKit","UIKit 체인 설정"],
  "用返回控件自身的分类方法串联文本、字体与对齐方式，集中配置视图。": ["用返回控件自身的分類方法串聯文本、字體與對齊方式，集中配置視圖。","ཡི་གེ་དང་ཡིག་གཟུགས་སྦྲེལ་ནས་སྒྲིག།","Chain text, font and alignment settings on one control.","テキスト、フォント、配置を連続して設定します。","Enchaînez texte, police et alignement sur le même élément.","Encadena texto, fuente y alineación en un solo control.","Verkettet Text, Schriftart und Ausrichtung am selben Element.","Настраивайте текст, шрифт и выравнивание одной цепочкой вызовов.","텍스트와 글꼴, 정렬을 한 컨트롤에서 연이어 설정합니다."],
  "可编辑列表": ["可編輯列表","བཟོ་བཅོས་ཐུབ་པའི་ཐོ།","Editable lists","編集可能なリスト","Listes modifiables","Listas editables","Bearbeitbare Listen","Редактируемые списки","편집 가능한 목록"],
  "通过同一个列表模型管理表格与网格的选择、长按和删除行为。": ["通過同一個列表模型管理表格與網格的選擇、長按和刪除行為。","ཐོ་དང་དྲ་མིག་ནས་འདེམས་ཤིང་སུབ།","Use one model for selection, long press and deletion in lists and grids.","リストとグリッドの選択、長押し、削除を同じモデルで管理します。","Un modèle gère la sélection, l’appui long et la suppression dans les listes et grilles.","Un modelo gestiona selección, pulsación larga y borrado en listas y rejillas.","Ein Modell verwaltet Auswahl, langes Drücken und Löschen in Listen und Rastern.","Одна модель для выбора, удержания и удаления в списках и сетках.","하나의 모델로 목록과 그리드의 선택, 길게 누르기와 삭제를 관리합니다."],
  "冻结行列表格": ["凍結行列表格","གྲལ་གཏན་འཇགས་རེའུ་མིག།","Frozen rows and columns","行と列の固定","Lignes et colonnes figées","Filas y columnas fijas","Fixierte Tabellenbereiche","Закреплённые области","행과 열 고정"],
  "适合在手机上横向浏览宽表，滚动时保留左侧标识列或顶部数据行。": ["適合在手機上橫向瀏覽寬表，滾動時保留左側標識列或頂部數據行。","འགུལ་དུས་གཡོན་གྱི་ཀ་ཐིག་གམ་སྟེང་གི་གྲལ་སྟོན།","Keep the top row or left column visible as you scroll wide tables.","幅の広い表をスクロールしても上端の行や左端の列を表示します。","Gardez la première ligne ou colonne visible pendant le défilement.","Mantén la fila superior o la columna izquierda al desplazarte.","Beim Scrollen bleibt die obere Zeile oder linke Spalte sichtbar.","При прокрутке остаётся видна верхняя строка или левая колонка.","넓은 표를 스크롤해도 첫 행이나 왼쪽 열이 보입니다."],
  "按指定字符组生成验证码，支持数字、字母和中文等多种字符组合。": ["按指定字符組生成驗證碼，支持數字、字母和中文等多種字符組合。","ཨང་དང་ཡི་གེ་ལས་ར་སྤྲོད་ཨང་བཟོ།","Generate a code using digits, letters or Chinese characters.","数字、英字、漢字を組み合わせて認証画像を作成します。","Générez un code avec des chiffres, des lettres ou des caractères chinois.","Crea un código con números, letras o caracteres chinos.","Erzeugt Codes aus Ziffern, Buchstaben oder chinesischen Zeichen.","Создавайте код из цифр, букв или иероглифов.","숫자, 문자 또는 한자를 조합해 인증 코드를 만듭니다."],
  "键盘避让": ["鍵盤避讓","མཐེབ་གཞོང་གཡོལ་བ།","Keyboard avoidance","キーボード回避","Évitement du clavier","Ajuste al teclado","Tastaturabstand","Учёт клавиатуры","키보드 회피"],
  "根据键盘和当前输入框的重叠区域调整表单位置，保留输入框下方的可见间距。": ["根據鍵盤和當前輸入框的重疊區域調整表單位置，保留輸入框下方的可見間距。","འཇུག་སྒྲོམ་མཐེབ་གཞོང་གི་སྟེང་དུ་སྤོ།","Move the form so the focused field stays above the keyboard.","入力欄がキーボードに隠れないようフォームを移動します。","Décalez le formulaire pour garder le champ actif au-dessus du clavier.","Desplaza el formulario para mantener visible el campo activo.","Verschiebt das Formular, damit das aktive Feld sichtbar bleibt.","Сдвигает форму, чтобы активное поле оставалось над клавиатурой.","입력란이 키보드 위에 보이도록 양식을 이동합니다."],
  "在 UIKit 列表中组合置顶与删除动作，通过稳定标识把操作交还宿主。": ["在 UIKit 列表中組合置頂與刪除動作，通過穩定標識把操作交還宿主。","ཐོའི་ནང་དུ་སྟེང་ལ་འཇོག་ཅིང་སུབ།","Pin or delete UIKit rows and return the item ID to the app.","行の固定や削除を項目 ID とともにアプリへ通知します。","Épinglez ou supprimez une ligne et renvoyez son identifiant à l’application.","Fija o borra filas y devuelve el identificador a la app.","Meldet der App Zeilen-ID und Aktion zum Anheften oder Löschen.","Передаёт приложению ID строки для закрепления или удаления.","고정하거나 삭제할 행의 ID를 앱에 전달합니다."],
  "列表行侧滑按钮": ["列表行側滑按鈕","གཞོགས་འདྲེད་མཐེབ།","Swipe actions","スワイプ操作","Actions par balayage","Acciones al deslizar","Wischaktionen","Действия по смахиванию","스와이프 동작"],
  "把按钮组放在可滑开的内容层后面，为不同列表行配置独立的快捷操作。": ["把按鈕組放在可滑開的內容層後面，為不同列表行配置獨立的快捷操作。","གྲལ་རེར་མྱུར་མཐེབ་སྒྲིག།","Reveal shortcuts for each row by swiping its content aside.","行をスワイプすると行ごとのショートカットを表示します。","Balayez une ligne pour révéler ses raccourcis.","Desliza la fila para mostrar sus accesos rápidos.","Durch Wischen erscheinen die Kurzbefehle der jeweiligen Zeile.","Смахните строку, чтобы открыть её быстрые действия.","행을 옆으로 밀면 해당 행의 바로 가기가 나타납니다."],
  "本地 Markdown 阅读器": ["本地 Markdown 閱讀器","Markdown ཀློག་ཆས།","Local Markdown reader","ローカル Markdown 閲覧","Lecteur Markdown local","Lector Markdown local","Lokaler Markdown-Reader","Чтение Markdown","로컬 Markdown 뷰어"],
  "在应用内渲染 Markdown 文本或打包文档，支持锚点定位和页内查找。": ["在應用內渲染 Markdown 文本或打包文檔，支持錨點定位和頁內查找。","ཉེ་འཁོར་ཡིག་ཆ་ཀློག་ཅིང་འཚོལ།","Read bundled documents, jump to anchors and search within a page.","同梱文書を表示し、アンカー移動とページ内検索ができます。","Lisez les documents inclus et utilisez les ancres et la recherche dans la page.","Lee documentos incluidos, salta a anclas y busca en la página.","Zeigt eingebettete Dokumente mit Sprungmarken und Seitensuche.","Открывайте встроенные документы, переходите по якорям и ищите текст.","포함된 문서를 읽고 앵커 이동과 페이지 검색을 사용합니다."],
  "相册与拍摄选择面板": ["相冊與拍攝選擇面板","པར་མཛོད་དང་པར་ཆས།","Media source sheet","メディア選択シート","Choix de la source","Origen de medios","Medienauswahl","Выбор источника","미디어 선택 패널"],
  "从当前页面底部弹出媒体来源选项，将拍摄、相册或取消结果返回给调用方。": ["從當前頁面底部彈出媒體來源選項，將拍攝、相冊或取消結果返回給調用方。","པར་ཆས་སམ་པར་མཛོད་འདེམས།","Return the camera, photo library or cancel choice from a bottom sheet.","下部シートからカメラ、写真、キャンセルの選択を返します。","Le volet inférieur renvoie le choix entre appareil photo, photothèque et annulation.","El panel inferior devuelve cámara, galería o cancelación.","Gibt die Auswahl aus Kamera, Mediathek oder Abbruch zurück.","Нижняя панель возвращает выбор камеры, галереи или отмены.","하단 시트에서 카메라, 사진 보관함, 취소 중 선택한 결과를 반환합니다."],
  "有界整数步进器": ["有界整數步進器","གྲངས་ཀའི་གོམ་འགྲོས།","Bounded stepper","範囲付きステッパー","Compteur borné","Selector con límites","Schrittregler mit Grenzen","Счётчик с пределами","범위 지정 스테퍼"],
  "在购物车或设置表单中按固定步长增减数量，并限制可选范围。": ["在購物車或設置表單中按固定步長增減數量，並限制可選範圍。","ཚད་ནང་གྲངས་ཀ་སྤོར་འཕྲི་བྱེད།","Change quantities in fixed steps within a set range.","指定範囲で数量を一定の刻み幅で増減します。","Modifiez la quantité par pas fixes dans les limites définies.","Cambia cantidades en pasos fijos dentro del rango.","Ändert Mengen in festen Schritten innerhalb eines Bereichs.","Меняйте количество с фиксированным шагом в заданном диапазоне.","지정한 범위에서 일정한 간격으로 수량을 조절합니다."],
  "链接打开与页面跳转": ["鏈接打開與頁面跳轉","སྦྲེལ་ཐག་ཁ་འབྱེད།","Opening links","リンクを開く","Ouverture de liens","Abrir enlaces","Links öffnen","Открытие ссылок","링크 열기"],
  "通过统一配置选择应用内网页或系统打开方式，并指定来源控制器和标题。": ["通過統一配置選擇應用內網頁或系統打開方式，並指定來源控制器和標題。","མཉེན་ཆས་སམ་མ་ལག་ནང་ཁ་འབྱེད།","Choose an in-app page or the system browser, with a source controller and title.","遷移元とタイトルを指定し、アプリ内かシステムで開きます。","Ouvrez la page dans l’application ou le navigateur système avec un titre défini.","Elige la vista interna o el navegador del sistema y configura el título.","Öffnet Links mit festgelegtem Titel in der App oder im Systembrowser.","Задайте заголовок и выберите приложение или системный браузер.","제목과 출발 화면을 지정하고 앱 내부 또는 시스템에서 엽니다."],
  "本地方法补丁管理": ["本地方法補丁管理","ཉེ་འཁོར་ལྷན་པ།","Local method patches","ローカルパッチ","Correctifs locaux","Parches locales","Lokale Methodenpatches","Локальные патчи","로컬 메서드 패치"],
  "按标识管理替换实例方法返回值的本地补丁，便于验证临时行为并回滚。": ["按標識管理替換實例方法返回值的本地補丁，便於驗證臨時行為並回滾。","བྱེད་ཐབས་ཀྱི་འབྲས་བུ་བརྗེ་ཞིང་སླར་གསོ།","Track temporary return-value overrides by ID and roll them back.","戻り値の一時変更を ID で管理し、元に戻します。","Suivez et annulez par identifiant les valeurs de retour remplacées.","Gestiona por ID y revierte cambios temporales en valores de retorno.","Verwaltet temporäre Rückgabewerte per ID und nimmt Änderungen zurück.","Управляйте временной заменой результатов методов по ID и отменяйте её.","ID별로 임시 반환값 변경을 관리하고 되돌립니다."],
  "跨组件协议定义": ["跨組件協議定義","ལྷུ་ལག་གི་གྲོས་མཐུན།","Shared protocols","共通プロトコル","Protocoles partagés","Protocolos compartidos","Gemeinsame Protokolle","Общие протоколы","공통 프로토콜"],
  "用共享协议约定视图、计时和业务模块之间的接口，调用方可按协议控制不同实现。": ["用共享協議約定視圖、計時和業務模塊之間的接口，調用方可按協議控制不同實現。","མཐོང་ངོས་དང་དུས་འཇལ་ཆས་ཀྱི་མཐུད་ཁ་མཉམ་སྤྱོད།","Define common interfaces for views, timers and business modules.","ビュー、タイマー、業務モジュールの共通インターフェースを定義します。","Définissez les interfaces des vues, minuteries et modules métier.","Define interfaces comunes para vistas, temporizadores y módulos de negocio.","Definiert Schnittstellen für Ansichten, Timer und Fachmodule.","Определяйте единые интерфейсы для представлений, таймеров и модулей.","뷰와 타이머, 업무 모듈의 공통 인터페이스를 정의합니다."],
  "滚动视图刷新与加载": ["滾動視圖刷新與加載","གསར་སྒྱུར་དང་ཕབ་ལེན།","Refresh and load","更新と追加読込","Actualisation et chargement","Actualizar y cargar","Aktualisieren und Laden","Обновление и загрузка","새로 고침과 로드"],
  "给 UIScrollView 添加下拉刷新和边缘加载动作，按请求结果结束刷新或提示没有更多。": ["給 UIScrollView 添加下拉刷新和邊緣加載動作，按請求結果結束刷新或提示沒有更多。","UIScrollView འཐེན་ནས་གསར་སྒྱུར་བྱེད།","Pull to refresh a UIScrollView or load more at the edge.","UIScrollView を引いて更新し、端で追加読み込みします。","Tirez pour actualiser UIScrollView ou chargez la suite en bordure.","Tira de UIScrollView para actualizar o carga más al llegar al borde.","Aktualisiert UIScrollView durch Ziehen und lädt am Rand nach.","Потяните UIScrollView для обновления или загрузите ещё у края.","UIScrollView를 당겨 새로 고치고 끝에서 더 불러옵니다."],
  "运行时弱关联": ["運行時弱關聯","ཞན་འབྲེལ།","Weak associations","弱い関連付け","Associations faibles","Asociaciones débiles","Schwache Verknüpfungen","Слабые связи","약한 연결"],
  "在分类需要保存代理等非拥有关系时，为现有对象添加可自动清空的弱关联。": ["在分類需要保存代理等非擁有關係時，為現有對象添加可自動清空的弱關聯。","བྱ་ཡུལ་མེད་དུས་འབྲེལ་བ་གཙང་སེལ།","Attach non-owning references that clear automatically.","解放時に自動で消える弱参照を追加します。","Ajoutez des références faibles qui s’effacent automatiquement.","Añade referencias débiles que se borran solas.","Ergänzt automatisch gelöschte schwache Referenzen.","Добавляйте автоматически очищаемые слабые ссылки.","자동으로 해제되는 약한 참조를 추가합니다."],
  "搜索与结果选择": ["搜索與結果選擇","འཚོལ་འདེམས།","Search and select","検索と選択","Recherche et sélection","Buscar y elegir","Suche und Auswahl","Поиск и выбор","검색과 선택"],
  "组合搜索输入和候选结果，将用户选中的内容交给详情页或筛选逻辑。": ["組合搜索輸入和候選結果，將用戶選中的內容交給詳情頁或篩選邏輯。","འབྲས་བུ་བདམས་ནས་ཞིབ་ཆ་སྟོན།","Pass a selected match to a detail view or filter.","選んだ候補を詳細画面やフィルターに渡します。","Transmettez le résultat choisi à une vue détaillée ou à un filtre.","Envía el resultado elegido al detalle o al filtro.","Übergibt den Treffer an die Detailansicht oder einen Filter.","Передаёт результат в фильтр или на страницу сведений.","선택한 결과를 상세 화면이나 필터에 전달합니다."],
  "加载骨架与微光": ["加載骨架與微光","ཕབ་ལེན་སྔོན་སྟོན།","Shimmer placeholders","読込中の光沢表示","Reflets de chargement","Brillo de carga","Ladeplatzhalter","Мерцающие заглушки","로딩 효과"],
  "在图片或列表数据准备期间为视图显示圆角渐变占位，结束时恢复内容。": ["在圖片或列表數據準備期間為視圖顯示圓角漸變佔位，結束時恢復內容。","ནང་དོན་མ་སླེབས་བར་འོད་འགུལ་སྟོན།","Show rounded gradients until images or rows load.","画像や行が届くまで角丸のグラデーションを表示します。","Affichez un dégradé arrondi en attendant les images ou les lignes.","Muestra degradados redondeados mientras se cargan imágenes o filas.","Zeigt abgerundete Verläufe, bis Bilder oder Zeilen geladen sind.","Показывайте градиент, пока загружаются изображения или строки.","이미지나 목록이 준비될 때까지 둥근 그라데이션을 표시합니다."],
  "雪花序列号": ["雪花序列號","Snowflake ཨང་།","Snowflake IDs","Snowflake ID","Identifiants Snowflake","ID Snowflake","Snowflake-IDs","Идентификаторы Snowflake","Snowflake ID"],
  "组合毫秒时间、机房、机器和序列字段，为业务记录生成可回溯的数字标识。": ["組合毫秒時間、機房、機器和序列字段，為業務記錄生成可回溯的數字標識。","དུས་དང་འཕྲུལ་ཆས་ཀྱི་ཨང་སྦྲེལ།","Combine time, data centre, machine and sequence into a numeric ID.","時刻、拠点、マシン、連番から数値 ID を生成します。","Combinez heure, centre de données, machine et séquence.","Combina tiempo, centro de datos, máquina y secuencia.","Kombiniert Zeit, Rechenzentrum, Maschine und Sequenz.","Объединяет время, дата-центр, машину и номер в один ID.","시간, 데이터 센터, 기기, 순번으로 숫자 ID를 생성합니다."],
  "启动内容展示": ["啓動內容展示","འགོ་འཛུགས་ངོས།","Launch media","起動画面","Écran de lancement","Pantalla inicial","Startbildschirm","Заставка","시작 화면"],
  "在宿主控制器之上展示开屏图片或视频，支持倒计时、跳过按钮与点击动作。": ["在宿主控制器之上展示開屏圖片或視頻，支持倒計時、跳過按鈕與點擊動作。","པར་དང་བརྙན་རིས་སྟོན་ཅིང་མཆོང་ཐུབ།","Show an image or video with a countdown and skip button.","画像や動画にカウントダウンとスキップボタンを添えます。","Affichez une image ou vidéo avec compte à rebours et bouton pour passer.","Muestra una imagen o vídeo con cuenta atrás y opción de saltar.","Zeigt Bild oder Video mit Countdown und Überspringen-Taste.","Показывайте картинку или видео с отсчётом и кнопкой пропуска.","이미지나 동영상에 카운트다운과 건너뛰기 버튼을 표시합니다."],
  "独立测试宿主场景": ["獨立測試宿主場景","རང་ཚུགས་ཚོད་ལྟ།","Isolated test host","独立テストホスト","Hôte de test isolé","Host de pruebas aislado","Isolierter Testhost","Изолированный тест","독립 테스트 호스트"],
  "让隔离的 UIKit 测试宿主连接空白窗口，避免测试依赖主应用的业务启动流程。": ["讓隔離的 UIKit 測試宿主連接空白窗口，避免測試依賴主應用的業務啓動流程。","UIKit ཚོད་ལྟར་སྒེའུ་ཁུང་སྟོང་པ་སྤྱོད།","Start UIKit tests with a blank window, independent of app launch.","アプリの起動処理を通さず空のウィンドウで UIKit をテストします。","Testez UIKit dans une fenêtre vide sans lancer l’application principale.","Prueba UIKit en una ventana vacía sin iniciar la app principal.","Startet UIKit-Tests in einem leeren Fenster ohne App-Start.","Запускайте тесты UIKit в пустом окне без основного приложения.","기본 앱을 시작하지 않고 빈 창에서 UIKit을 테스트합니다."],
  "用统一的计时接口实现倒计时、周期刷新或逐帧更新，支持切换定时内核。": ["用統一的計時接口實現倒計時、週期刷新或逐幀更新，支持切換定時內核。","དུས་འཇལ་ཐབས་བརྗེ་ནས་ཕྱིར་རྩིས།","Switch the timing source for countdowns or periodic and per-frame updates.","カウントダウンや定期更新、フレーム更新の方式を選べます。","Choisissez la source de temps pour le décompte ou les mises à jour par image.","Cambia el motor para cuentas atrás o actualizaciones periódicas y por fotograma.","Wechselt die Zeitquelle für Countdown, Intervalle und Einzelbilder.","Выбирайте источник времени для отсчёта и обновления по кадрам или интервалам.","카운트다운, 주기별 또는 프레임별 업데이트의 타이머를 바꿉니다."],
  "计时任务分组管理": ["計時任務分組管理","དུས་འཇལ་ཚོགས།","Timer groups","タイマーグループ","Groupes de minuteries","Grupos de temporizadores","Timer-Gruppen","Группы таймеров","타이머 그룹"],
  "按标识和作用域托管多个计时任务，让页面能独立暂停、恢复和清理自己的任务。": ["按標識和作用域托管多個計時任務，讓頁面能獨立暫停、恢復和清理自己的任務。","ཤོག་ངོས་རེའི་ལས་ཀ་བཀག་ནས་སླར་གསོ།","Pause, resume and clear each page’s timers independently.","ページごとにタイマーを一時停止、再開、解除します。","Suspendez, reprenez ou effacez les minuteries de chaque page.","Pausa, reanuda o elimina los temporizadores de cada página.","Pausiert, startet und löscht Timer je Seite.","Останавливайте, возобновляйте и удаляйте таймеры каждой страницы.","페이지별로 타이머를 일시 정지, 재개, 삭제합니다."],
  "通用界面与应用工具": ["通用界面與應用工具","མཉེན་ཆས་ལག་ཆ།","App and UI utilities","アプリと UI のツール","Outils d’interface","Utilidades de interfaz","App- und UI-Werkzeuge","Инструменты интерфейса","앱 및 UI 도구"],
  "集中提供应用级工具和可复用视图，例如用配置对象组装自定义底部标签栏。": ["集中提供應用級工具和可復用視圖，例如用配置對象組裝自定義底部標籤欄。","བསྐྱར་སྤྱོད་མཐོང་ངོས་དང་གཤམ་གྱི་གདོང་འཛར་སྒྲིག།","Configure reusable views such as custom tab bars.","独自のタブバーなど再利用可能なビューを設定します。","Configurez des vues réutilisables comme les barres d’onglets.","Configura vistas reutilizables como barras de pestañas.","Konfiguriert wiederverwendbare Ansichten wie eigene Tableisten.","Настраивайте общие элементы, например панели вкладок.","사용자 지정 탭 바 등 재사용할 뷰를 구성합니다."],
  "标签溢出滚动": ["標籤溢出滾動","ཡི་གེ་འགུལ་སྟོན།","Scrolling labels","ラベルのスクロール","Libellés défilants","Etiquetas deslizantes","Lauftext","Бегущая строка","흐르는 레이블"],
  "按 UILabel 可用空间判断文本是否溢出，在有限宽度内展示完整长文案。": ["按 UILabel 可用空間判斷文本是否溢出，在有限寬度內展示完整長文案。","UILabel ལས་རིང་བའི་ཡི་གེ་སྟོན།","Scroll text only when it exceeds the UILabel width.","UILabel の幅を超えたテキストだけをスクロールします。","Faites défiler le texte qui dépasse la largeur de UILabel.","Desplaza solo el texto que no cabe en UILabel.","Scrollt Text, der die Breite von UILabel überschreitet.","Прокручивает текст, который не помещается в UILabel.","UILabel 너비를 넘는 텍스트만 스크롤합니다."],
  "将视频采集、滤镜处理、文件写入和预览收进录制页面，适合短视频发布流程。": ["將視頻採集、濾鏡處理、文件寫入和預覽收進錄制頁面，適合短視頻發佈流程。","བརྙན་ཕབ་ནས་ཉར་ཞིང་སྔོན་ལྟ།","Capture, filter, save and preview clips in one view.","撮影、フィルター、保存、プレビューを一画面で行います。","Filmez, filtrez, enregistrez et prévisualisez sur un seul écran.","Graba, filtra, guarda y previsualiza en una pantalla.","Filmt, filtert, speichert und zeigt Clips in einer Ansicht.","Снимайте, применяйте фильтры и смотрите запись на одном экране.","한 화면에서 촬영, 필터 적용, 저장과 미리 보기를 합니다."],
  "语音波形与倍速播放": ["語音波形與倍速播放","སྒྲ་རླབས་དང་མགྱོགས་ཚད།","Voice playback","音声再生","Lecture vocale","Reproducción de voz","Sprachwiedergabe","Голосовые записи","음성 재생"],
  "为会话页面提供本地语音播放、波形定位与倍速控制，并支持麦克风录音。": ["為會話頁面提供本地語音播放、波形定位與倍速控制，並支持麥克風錄音。","སྒྲ་ཕབ་ནས་རླབས་རིས་སྟེང་གནས་འཚོལ།","Record audio, seek on the waveform and change playback speed.","録音、波形のシーク、再生速度の変更に対応します。","Enregistrez, parcourez la forme d’onde et ajustez la vitesse.","Graba, avanza por la onda y ajusta la velocidad.","Nimmt Ton auf, springt in der Wellenform und ändert das Tempo.","Записывайте звук, перематывайте по волне и меняйте скорость.","녹음하고 파형에서 위치를 찾거나 배속을 변경합니다."],
  "WebSocket 连接管理": ["WebSocket 連接管理","WebSocket མཐུད་སྦྲེལ།","WebSocket connections","WebSocket 接続","Connexions WebSocket","Conexiones WebSocket","WebSocket-Verbindungen","Соединения WebSocket","WebSocket 연결"],
  "统一管理长连接、文本与二进制消息、心跳及断线后的重连策略。": ["統一管理長連接、文本與二進制消息、心跳及斷線後的重連策略。","འཕྲིན་དང་བསྐྱར་མཐུད་དོ་དམ།","Manage messages, heartbeats and reconnects.","メッセージ、ハートビート、再接続を管理します。","Gérez les messages, signaux de présence et reconnexions.","Gestiona mensajes, latidos y reconexiones.","Verwaltet Nachrichten, Heartbeats und Neuverbindungen.","Управляйте сообщениями, проверкой связи и переподключением.","메시지, 하트비트와 재연결을 관리합니다."],
  "模态控制器转场": ["模態控制器轉場","ངོས་བརྗེའི་འགུལ་རིས།","Modal transitions","モーダル遷移","Transitions modales","Transiciones modales","Modale Übergänge","Модальные переходы","모달 전환"],
  "以指定方向和占屏比例弹出控制器，统一控制遮罩、圆角与动画时间。": ["以指定方向和佔屏比例彈出控制器，統一控制遮罩、圓角與動畫時間。","ཁ་ཕྱོགས་དང་ཆེ་ཆུང་དུས་ཡུན་སྒྲིག།","Set direction, screen coverage, backdrop and duration.","方向、表示比率、背景と時間を設定します。","Réglez le sens, la taille, le fond et la durée.","Ajusta dirección, tamaño, fondo y duración.","Legt Richtung, Größe, Hintergrund und Dauer fest.","Задайте направление, размер, фон и длительность.","방향, 화면 비율, 배경과 시간을 설정합니다."],
  "展示任务完成比例，支持切换增长方向、进度标签、自动推进与拖动交互。": ["展示任務完成比例，支持切換增長方向、進度標籤、自動推進與拖動交互。","འཕེལ་ཚད་འདྲུད་དམ་རང་འགུལ་དུ་སྤོ།","Drag the bar or let it advance automatically in either direction.","ドラッグや自動進行に対応し、方向も変更できます。","Déplacez le curseur ou faites-le avancer automatiquement dans les deux sens.","Arrastra la barra o deja que avance automáticamente en ambas direcciones.","Lässt sich ziehen oder automatisch in beide Richtungen bewegen.","Перетаскивайте ползунок или включите движение в выбранную сторону.","막대를 끌거나 지정한 방향으로 자동 진행합니다."],
  "随机整数与范围工具": ["隨機整數與範圍工具","སྐབས་བསྟུན་ཧྲིལ་གྲངས།","Random integers","乱数と範囲","Entiers aléatoires","Enteros aleatorios","Zufallszahlen","Случайные числа","임의 정수"],
  "为抽样展示、演示数据和随机索引生成提供可选择是否包含边界的整型函数。": ["為抽樣展示、演示數據和隨機索引生成提供可選擇是否包含邊界的整型函數。","མཐའ་ཚད་ཚུད་མིན་འདེམས།","Generate sample values with optional range endpoints.","範囲の端点を含めるか選び、整数を生成します。","Générez des valeurs avec ou sans les bornes de l’intervalle.","Genera valores incluyendo o excluyendo los límites.","Erzeugt ganze Zahlen mit oder ohne Bereichsgrenzen.","Генерируйте целые числа с границами диапазона или без них.","범위 끝값 포함 여부를 선택해 정수를 생성합니다."],
  "富文本构建与样式": ["富文本構建與樣式","ཡིག་གེའི་རྣམ་པ།","Rich text styles","リッチテキスト","Texte enrichi","Texto enriquecido","Formatierter Text","Форматирование текста","서식 있는 텍스트"],
  "用字符串和样式片段组装标签内容，支持链接属性、字体和颜色等局部配置。": ["用字符串和樣式片段組裝標籤內容，支持鏈接屬性、字體和顏色等局部配置。","ཡིག་དུམ་རེར་སྦྲེལ་ཐག་དང་ཚོན་སྒྲིག།","Combine text spans with links, fonts and colours.","部分ごとにリンク、フォント、色を組み合わせます。","Associez liens, polices et couleurs à chaque portion de texte.","Combina enlaces, fuentes y colores por fragmento.","Kombiniert Links, Schriften und Farben je Textabschnitt.","Назначайте фрагментам ссылки, шрифты и цвета.","텍스트 구간마다 링크, 글꼴과 색상을 조합합니다."],
  "离线图片文字识别": ["離線圖片文字識別","དྲ་མེད་ཡིག་ངོས་འཛིན།","Offline OCR","オフライン OCR","OCR hors ligne","OCR sin conexión","Offline-Texterkennung","Локальное распознавание","오프라인 OCR"],
  "将图片交给本地 Rust 和 ONNX Runtime 推理，返回文字、行坐标及版面数据。": ["將圖片交給本地 Rust 和 ONNX Runtime 推理，返回文字、行坐標及版面數據。","Rust དང་ ONNX Runtime ཡིས་ཡི་གེ་དང་གནས་འཚོལ།","Extract text, coordinates and layout locally with Rust and ONNX Runtime.","Rust と ONNX Runtime で文字、座標、配置を端末内で取得します。","Extrayez texte, coordonnées et mise en page avec Rust et ONNX Runtime.","Extrae texto, coordenadas y diseño localmente con Rust y ONNX Runtime.","Erkennt Text, Koordinaten und Layout lokal mit Rust und ONNX Runtime.","Rust и ONNX Runtime извлекают текст, координаты и разметку на устройстве.","Rust와 ONNX Runtime으로 기기에서 텍스트, 좌표와 배치를 추출합니다."],
  "视图截图与截屏观察": ["視圖截圖與截屏觀察","བརྙན་ཡོལ་པར་ལེན།","Screen capture","画面キャプチャ","Capture d’écran","Capturas de pantalla","Bildschirmaufnahme","Снимки экрана","화면 캡처"],
  "生成指定视图的快照，并提供系统截屏通知观察、图片保存和敏感视图保护入口。": ["生成指定視圖的快照，並提供系統截屏通知觀察、圖片保存和敏感視圖保護入口。","མཐོང་ངོས་པར་ལེན་ཞིང་བརྡ་ལ་ལྟ།","Save view snapshots and observe screenshot notifications.","ビューを画像に保存し、スクリーンショット通知を監視します。","Enregistrez une vue et surveillez les notifications de capture.","Guarda imágenes de vistas y observa avisos de captura.","Speichert Ansichten und beobachtet Screenshot-Meldungen.","Сохраняйте вид и отслеживайте уведомления о снимках.","뷰를 이미지로 저장하고 스크린샷 알림을 관찰합니다."],
  "字符串与链接转换": ["字符串與鏈接轉換","ཡིག་ཕྲེང་དང་སྦྲེལ་ཐག།","Strings and links","文字列とリンク","Texte et liens","Texto y enlaces","Text und Links","Строки и ссылки","문자열과 링크"],
  "为可空字符串、文件路径和 URL 提供统一的转换函数，便于处理页面输入。": ["為可空字符串、文件路徑和 URL 提供統一的轉換函數，便於處理頁面輸入。","ཡིག་ཕྲེང་དང་ལམ་བུ་ URL ལ་བསྒྱུར།","Convert optional text, file paths and URLs.","省略可能な文字列、ファイルパス、URL を変換します。","Convertissez les chaînes facultatives, chemins et URL.","Convierte texto opcional, rutas y URL.","Wandelt optionale Zeichenketten, Dateipfade und URLs um.","Преобразуйте строки, пути к файлам и URL.","선택적 문자열, 파일 경로와 URL을 변환합니다."],
  "可拖动悬浮控件": ["可拖動懸浮控件","འདྲུད་རུང་མཐེབ།","Floating controls","フローティング操作","Éléments flottants","Controles flotantes","Schwebende Elemente","Плавающие элементы","플로팅 컨트롤"],
  "给页面添加可拖动按钮、标签或悬浮内容，提供安全区定位和停靠反馈。": ["給頁面添加可拖動按鈕、標籤或懸浮內容，提供安全區定位和停靠反饋。","མཐེབ་དང་བྱང་བུ་བདེ་འཇགས་ཁུལ་དུ་སྤོ།","Drag and dock buttons or labels within the safe area.","ボタンやラベルを安全領域内でドラッグして固定します。","Déplacez et ancrez boutons et libellés dans la zone sûre.","Arrastra y fija botones o etiquetas en el área segura.","Verschiebt und verankert Tasten und Texte im sicheren Bereich.","Перетаскивайте и закрепляйте кнопки и подписи в безопасной области.","안전 영역 안에서 버튼이나 레이블을 끌어 고정합니다."],
  "按钮与分页控制器": ["按鈕與分頁控制器","མཐེབ་དང་ཤོག་ངོས།","Tabs and pages","タブとページ","Onglets et pages","Pestañas y páginas","Tabs und Seiten","Вкладки и страницы","탭과 페이지"],
  "将一组按钮映射到对应的子控制器，联动标签选择和滚动分页。": ["將一組按鈕映射到對應的子控制器，聯動標籤選擇和滾動分頁。","མཐེབ་དང་ཤོག་ངོས་མཉམ་སྦྲེལ།","Keep tab selection in sync with page scrolling.","タブ選択とページスクロールを同期します。","Synchronisez l’onglet actif avec le défilement des pages.","Sincroniza la pestaña activa con el desplazamiento.","Synchronisiert die Tab-Auswahl beim Blättern.","Синхронизируйте выбор вкладки с прокруткой страниц.","탭 선택과 페이지 스크롤을 동기화합니다."],
  "时间戳与日期格式化": ["時間戳與日期格式化","དུས་ཚོད་དང་ཚེས་གྲངས།","Dates and timestamps","日時とタイムスタンプ","Dates et horodatages","Fechas y marcas de tiempo","Datum und Zeitstempel","Даты и время","날짜와 타임스탬프"],
  "在列表和详情页中格式化日期、计算时间差并转换秒或毫秒时间戳。": ["在列表和詳情頁中格式化日期、計算時間差並轉換秒或毫秒時間戳。","ཚེས་གྲངས་སྒྲིག་ཅིང་དུས་ཁྱད་རྩིས།","Format dates, calculate intervals and convert timestamps.","日付の書式設定、時間差の計算とタイムスタンプの変換を行います。","Formatez les dates, calculez les durées et convertissez les horodatages.","Formatea fechas, calcula intervalos y convierte marcas de tiempo.","Formatiert Daten, berechnet Zeitspannen und konvertiert Zeitstempel.","Форматируйте даты, вычисляйте интервалы и преобразуйте метки времени.","날짜 서식, 시간 차이 계산과 타임스탬프 변환을 지원합니다."],
  "上传进度提示": ["上傳進度提示","ཡར་འཇོག་འཕེལ་ཚད།","Upload progress","アップロード進捗","Envoi en cours","Progreso de subida","Upload-Fortschritt","Ход отправки","업로드 진행률"],
  "把上传状态和进度文字显示在指定容器中，支持设置圆环颜色和内部图标。": ["把上傳狀態和進度文字顯示在指定容器中，支持設置圓環顏色和內部圖標。","ཡར་འཇོག་གནས་བབ་སྒོར་རིས་ཀྱིས་སྟོན།","Display upload status with a custom ring colour and icon.","リングの色とアイコンを指定して進捗を表示します。","Affichez l’avancement avec un anneau et une icône personnalisés.","Muestra el avance con color de anillo e icono personalizables.","Zeigt den Status mit wählbarer Ringfarbe und eigenem Symbol.","Настройте цвет кольца и значок индикатора загрузки.","링 색상과 아이콘을 지정해 업로드 상태를 표시합니다."],
  "视图栈导航": ["視圖棧導航","མཐོང་ངོས་བརྩེགས་མ།","View stack","ビュースタック","Pile de vues","Pila de vistas","Ansichtenstapel","Стек представлений","뷰 스택"],
  "在同一控制器的局部区域管理多层 UIView，支持推入、逐级返回或直接回到根视图。": ["在同一控制器的局部區域管理多層 UIView，支持推入、逐級返回或直接回到根視圖。","UIView སྣོན་ཞིང་རྩ་བར་ལོག།","Push UIViews, step back or return to the root in one controller.","一つのコントローラー内で UIView を追加し、前の画面やルートに戻ります。","Empilez des UIView et revenez à la vue précédente ou à la racine.","Apila UIView y vuelve a la vista anterior o a la raíz.","Fügt UIViews hinzu und springt zurück oder zum Anfang.","Добавляйте UIView и возвращайтесь на шаг или к началу.","한 컨트롤러에서 UIView를 쌓고 이전 뷰나 루트로 돌아갑니다."],
  "视图推入与手势关闭": ["視圖推入與手勢關閉","འདྲུད་ནས་ཁ་རྒྱག།","Slide-in panels","スライドパネル","Panneau coulissant","Panel deslizante","Einschubansicht","Выдвижная панель","슬라이드 패널"],
  "从指定方向推出局部 UIView 面板，让用户通过拖动交互关闭详情区域。": ["從指定方向推出局部 UIView 面板，讓用戶通過拖動交互關閉詳情區域。","UIView ཤོག་ངོས་སྟོན་ནས་འདྲུད་དེ་ཁ་རྒྱག།","Present a UIView from a chosen edge and drag to dismiss.","指定方向から UIView を表示し、ドラッグで閉じます。","Faites entrer une UIView par le côté choisi et glissez pour la fermer.","Muestra una UIView desde un borde y arrastra para cerrarla.","Blendet eine UIView vom gewählten Rand ein und schließt sie durch Ziehen.","Открывайте UIView с нужного края и закрывайте перетаскиванием.","지정한 방향에서 UIView를 열고 끌어서 닫습니다."],
  "钱包卡片堆叠布局": ["錢包卡片堆疊佈局","བྱང་བུ་བརྩེགས་མ།","Wallet card stack","ウォレットのカード","Cartes empilées","Tarjetas apiladas","Kartenstapel","Стопка карт","지갑 카드 스택"],
  "把一组卡片模型排成重叠卡包，通过点选展开当前卡片或保留多张已展开卡片。": ["把一組卡片模型排成重疊卡包，通過點選展開當前卡片或保留多張已展開卡片。","བྱང་བུ་གཅིག་གམ་མང་པོ་ཁ་འབྱེད།","Tap to expand one card or keep several open.","タップでカードを展開し、複数を開いたままにできます。","Touchez une carte pour la déplier ou gardez-en plusieurs ouvertes.","Toca para expandir una tarjeta o deja varias abiertas.","Öffnet per Tippen eine oder mehrere Karten.","Коснитесь карты, чтобы раскрыть одну или оставить открытыми несколько.","카드를 눌러 하나 또는 여러 장을 펼쳐 둡니다."],
  "分类标签栏扩展": ["分類標籤欄擴展","རིགས་དབྱེའི་གདོང་འཛར།","Category tabs","カテゴリタブ","Onglets de catégories","Pestañas de categoría","Kategorie-Tabs","Вкладки категорий","분류 탭"],
  "为多页列表配置标题、默认选中项和内容滚动联动。": ["為多頁列表配置標題、默認選中項和內容滾動聯動。","ཁ་བྱང་དང་སྔོན་འདེམས་སྒྲིག།","Set titles, the initial tab and scrolling behaviour.","タイトル、初期タブ、スクロール連動を設定します。","Réglez les titres, l’onglet initial et le défilement.","Configura títulos, pestaña inicial y desplazamiento.","Konfiguriert Titel, Vorauswahl und Scrollverhalten.","Задайте заголовки, начальную вкладку и прокрутку.","제목, 기본 탭과 스크롤 연동을 지정합니다."],
  "下拉菜单按钮扩展": ["下拉菜單按鈕擴展","མར་འཐེན་མཐེབ།","Dropdown button","ドロップダウンボタン","Bouton de menu","Botón desplegable","Menüschaltfläche","Кнопка меню","드롭다운 버튼"],
  "为 LMJDropdownMenu 提供获取主按钮的入口，便于调整下拉入口的样式。": ["為 LMJDropdownMenu 提供獲取主按鈕的入口，便於調整下拉入口的樣式。","LMJDropdownMenu ཡི་མཐེབ་གཙོ་བོ་སྒྲིག།","Access and style the main LMJDropdownMenu button.","LMJDropdownMenu のメインボタンを取得し装飾します。","Accédez au bouton principal de LMJDropdownMenu et modifiez son style.","Accede al botón principal de LMJDropdownMenu para personalizarlo.","Passt die Hauptschaltfläche von LMJDropdownMenu an.","Меняйте стиль основной кнопки LMJDropdownMenu.","LMJDropdownMenu의 기본 버튼을 가져와 꾸밉니다."],
  "侧滑单元格配置": ["側滑單元格配置","གཞོགས་འདྲེད་སྡེ་ཚན།","Swipeable cells","スワイプセル","Cellules balayables","Celdas deslizantes","Wischbare Zellen","Сдвигаемые ячейки","스와이프 셀"],
  "给 MGSwipeTableCell 增加链式设置，统一侧滑代理和多行同时展开的策略。": ["給 MGSwipeTableCell 增加鏈式設置，統一側滑代理和多行同時展開的策略。","MGSwipeTableCell ཡི་གྲལ་མང་མཉམ་དུ་འབྱེད།","Set the MGSwipeTableCell delegate and whether multiple rows may stay open.","MGSwipeTableCell のデリゲートと複数行の展開を設定します。","Réglez le délégué de MGSwipeTableCell et l’ouverture simultanée de lignes.","Configura el delegado de MGSwipeTableCell y la apertura de varias filas.","Legt Delegate und gleichzeitiges Öffnen mehrerer Zeilen in MGSwipeTableCell fest.","Настройте делегат MGSwipeTableCell и одновременное открытие строк.","MGSwipeTableCell의 델리게이트와 여러 행의 동시 열기를 설정합니다."],
  "刷新控件样式扩展": ["刷新控件樣式擴展","གསར་སྒྱུར་རྣམ་པ།","Refresh styles","更新スタイル","Styles d’actualisation","Estilos de actualización","Aktualisierungsstile","Стили обновления","새로 고침 스타일"],
  "为 MJRefresh 页头和页尾封装配置入口，支持状态样式、动图和动画刷新控件。": ["為 MJRefresh 頁頭和頁尾封裝配置入口，支持狀態樣式、動圖和動畫刷新控件。","MJRefresh ཡི་མགོ་མཇུག་འགུལ་རིས་སྒྲིག།","Customise states and animations for MJRefresh headers and footers.","MJRefresh のヘッダーとフッターの状態やアニメーションを変更します。","Personnalisez les états et animations en haut et en bas de MJRefresh.","Ajusta estados y animaciones de cabecera y pie de MJRefresh.","Konfiguriert Zustände und Animationen für Kopf und Fuß in MJRefresh.","Настраивайте состояния и анимации верхней и нижней областей MJRefresh.","MJRefresh 헤더와 푸터의 상태와 애니메이션을 설정합니다."],
  "键路径与作用域宏": ["鍵路徑與作用域宏","ལྡེ་ལམ་དང་མེཀ་རོ།","Key paths and scope","キーパスとスコープ","Chemins de clés et portée","Rutas de claves y ámbito","Schlüsselpfade und Gültigkeit","Пути ключей и область видимости","키 경로와 범위"],
  "通过编译期键路径检查和作用域宏，帮助定位属性改名后遗留的字符串引用。": ["通過編譯期鍵路徑檢查和作用域宏，幫助定位屬性改名後遺留的字符串引用。","སྒྲིག་སྒྱུར་སྐབས་རྙིང་པའི་ལྡེ་ལམ་འཚོལ།","Catch stale property references with compile-time macros.","コンパイル時のマクロで古いプロパティ参照を検出します。","Repérez les anciennes références aux propriétés à la compilation.","Detecta referencias obsoletas a propiedades al compilar.","Findet veraltete Eigenschaftsverweise beim Kompilieren.","Выявляйте устаревшие ссылки на свойства при компиляции.","컴파일 시점에 이전 속성 이름의 참조를 찾습니다."],
  "蜂窝网络可达性配置": ["蜂窩網絡可達性配置","འགུལ་དྲའི་མཐུད་སྦྲེལ།","Cellular reachability","モバイル回線","Réseau mobile","Conectividad móvil","Mobilfunkstatus","Сотовая связь","모바일 연결"],
  "对 Reachability 实例设置蜂窝网络是否计入可达状态，便于区分不同下载策略。": ["對 Reachability 實例設置蜂窩網絡是否計入可達狀態，便於區分不同下載策略。","Reachability ནང་འགུལ་དྲ་རྩིས་མིན་འདེམས།","Choose whether Reachability counts cellular connections.","Reachability でモバイル回線を接続済みとみなすか選択します。","Indiquez si Reachability doit inclure le réseau mobile.","Elige si Reachability debe contar las conexiones móviles.","Legt fest, ob Reachability Mobilfunk als Verbindung zählt.","Выберите, учитывать ли мобильную сеть в Reachability.","Reachability에서 셀룰러 연결을 포함할지 선택합니다."],
  "WebSocket 请求与回调队列": ["WebSocket 請求與回調隊列","WebSocket རེ་ཞུ།","WebSocket requests","WebSocket リクエスト","Requêtes WebSocket","Peticiones WebSocket","WebSocket-Anfragen","Запросы WebSocket","WebSocket 요청"],
  "为 SocketRocket 提供从请求创建连接和指定代理队列的链式接口。": ["為 SocketRocket 提供從請求創建連接和指定代理隊列的鏈式接口。","SocketRocket མཐུད་ནས་ཕྱིར་འབོད་གྲལ་སྒྲིག།","Open SocketRocket from a request and set its delegate queue.","リクエストから SocketRocket を開き、デリゲートキューを設定します。","Créez une connexion SocketRocket et définissez la file du délégué.","Abre SocketRocket desde una solicitud y define la cola del delegado.","Öffnet SocketRocket per Anfrage und setzt die Delegate-Warteschlange.","Создайте соединение SocketRocket из запроса и задайте очередь делегата.","요청으로 SocketRocket을 열고 델리게이트 큐를 설정합니다."],
  "系统弹窗与操作菜单": ["系統彈窗與操作菜單","མ་ལག་བརྡ་སྒྲོམ།","Alerts and action sheets","アラートと操作シート","Alertes et menus","Alertas y menús","Dialoge und Aktionsmenüs","Диалоги и действия","알림과 동작 시트"],
  "将提示文案、按钮和展示控制器收进配置对象，统一弹窗和底部操作菜单的展示。": ["將提示文案、按鈕和展示控制器收進配置對象，統一彈窗和底部操作菜單的展示。","ཡི་གེ་དང་མཐེབ་དང་གཤམ་གྱི་འདེམས་ཐོ་སྒྲིག།","Configure messages, buttons and the presenting controller together.","文言、ボタン、表示元をまとめて設定します。","Configurez ensemble messages, boutons et contrôleur de présentation.","Configura mensajes, botones y controlador de presentación.","Konfiguriert Meldung, Schaltflächen und Controller gemeinsam.","Задайте текст, кнопки и контроллер показа вместе.","문구, 버튼과 표시할 컨트롤러를 함께 설정합니다."],
  "多行输入占位样式": ["多行輸入佔位樣式","ཡིག་ཕྲེང་མང་པོའི་གསལ་འདེབས།","Multiline placeholders","複数行の入力ヒント","Indications multilignes","Marcadores multilínea","Mehrzeilige Platzhalter","Многострочная подсказка","여러 줄 입력 힌트"],
  "通过 SZTextView 分类统一正文与占位文字的字体、颜色和内容。": ["通過 SZTextView 分類統一正文與佔位文字的字體、顏色和內容。","SZTextView ཡིག་གཟུགས་དང་ཚོན་སྒྲིག།","Style the text and placeholder fonts and colours in SZTextView.","SZTextView の本文とプレースホルダーのフォントや色を設定します。","Réglez la police et la couleur du texte et de l’indication dans SZTextView.","Ajusta fuente y color del texto y la sugerencia en SZTextView.","Legt Schrift und Farbe für Text und Platzhalter in SZTextView fest.","Настройте шрифт и цвет текста и подсказки в SZTextView.","SZTextView 본문과 힌트의 글꼴 및 색상을 설정합니다."],
  "骨架屏动画": ["骨架屏動畫","ཕབ་ལེན་འགུལ་རིས།","Skeleton animation","スケルトン表示","Animation de chargement","Esqueleto animado","Ladeanimation","Анимация загрузки","스켈레톤 애니메이션"],
  "在内容加载期间显示与列表或控件布局对应的占位动画。": ["在內容加載期間顯示與列表或控件佈局對應的佔位動畫。","ནང་དོན་མ་སླེབས་བར་མཐོང་ངོས་ཀྱི་བཀོད་པ་སྟོན།","Mirror the layout with animated placeholders while content loads.","読み込み中にレイアウトに沿ったアニメーションを表示します。","Reprenez la mise en page avec des formes animées pendant le chargement.","Anticipa el diseño con formas animadas mientras se carga el contenido.","Zeigt beim Laden animierte Platzhalter passend zum Layout.","Показывает контуры элементов до загрузки содержимого.","콘텐츠를 불러오는 동안 레이아웃에 맞춰 애니메이션을 표시합니다."],
  "使用节点组织图片、文本与布局，让复杂列表可以异步准备内容。": ["使用節點組織圖片、文本與佈局，讓複雜列表可以異步準備內容。","མཐུད་གནས་ཀྱིས་པར་དང་ཡི་གེ་སྔོན་སྒྲིག་བྱེད།","Prepare images, text and layout asynchronously using nodes.","ノードを使って画像、テキスト、レイアウトを非同期で準備します。","Préparez images, texte et mise en page de manière asynchrone avec des nœuds.","Prepara imágenes, texto y diseño de forma asíncrona con nodos.","Bereitet Bilder, Text und Layout mit Knoten asynchron vor.","Готовьте изображения, текст и разметку асинхронно с помощью узлов.","노드를 이용해 이미지, 텍스트와 레이아웃을 비동기로 준비합니다."],
  "自定义弹层": ["自定義彈層","རང་སྒྲིག་འཕར་སྒྲོམ།","Custom popups","カスタムポップアップ","Fenêtres personnalisées","Ventanas personalizadas","Eigene Pop-ups","Всплывающие окна","사용자 지정 팝업"],
  "让普通视图以缩放、滑动或气泡动画出现在指定容器中。": ["讓普通視圖以縮放、滑動或氣泡動畫出現在指定容器中。","མཐོང་ངོས་ཆེ་ཆུང་དང་འདྲེད་འགུལ་གྱིས་སྟོན།","Show a view with zoom, slide or bubble animation.","拡大縮小、スライド、吹き出しでビューを表示します。","Affichez une vue par zoom, glissement ou bulle.","Presenta la vista con zoom, deslizamiento o burbuja.","Zeigt eine Ansicht mit Zoom-, Schiebe- oder Blaseneffekt.","Открывайте вид с масштабированием, сдвигом или эффектом пузыря.","확대, 슬라이드 또는 말풍선 효과로 뷰를 표시합니다."],
  "自定义弹层与动画": ["自定義彈層與動畫","འཕར་སྒྲོམ་འགུལ་རིས།","Popup animations","ポップアップ効果","Animations de fenêtres","Animación de ventanas","Pop-up-Animationen","Анимация окон","팝업 애니메이션"],
  "为 TFPopup 组合弹层尺寸、背景、拖动和动画参数，可复用到筛选面板与提示视图。": ["為 TFPopup 組合彈層尺寸、背景、拖動和動畫參數，可復用到篩選面板與提示視圖。","TFPopup ཡི་ཆེ་ཆུང་དང་རྒྱབ་ལྗོངས་སྒྲིག།","Combine size, backdrop, dragging and animation options in TFPopup.","TFPopup のサイズ、背景、ドラッグ、アニメーションを組み合わせます。","Combinez taille, fond, déplacement et animation dans TFPopup.","Combina tamaño, fondo, arrastre y animación en TFPopup.","Kombiniert Größe, Hintergrund, Ziehen und Animation für TFPopup.","Задайте размер, фон, перетаскивание и анимацию в TFPopup.","TFPopup의 크기, 배경, 드래그와 애니메이션을 조합합니다."],
  "基础对象类型": ["基礎對象類型","གཞི་རྩའི་བྱ་ཡུལ།","Base object","基底オブジェクト","Objet de base","Objeto base","Basisobjekt","Базовый объект","기본 객체"],
  "提供一个继承 NSObject 的独立类型，供需要共同基类的业务模型派生使用。": ["提供一個繼承 NSObject 的獨立類型，供需要共同基類的業務模型派生使用。","NSObject ལས་བྱུང་བའི་སྤྱི་སྤྱོད་གཞི་རིགས།","Derive models from a shared NSObject subclass.","共通の NSObject サブクラスからモデルを派生させます。","Dérivez les modèles d’une sous-classe commune de NSObject.","Deriva modelos de una subclase común de NSObject.","Leitet Modelle von einer gemeinsamen NSObject-Unterklasse ab.","Создавайте модели на основе общего подкласса NSObject.","공용 NSObject 하위 클래스에서 모델을 파생합니다."],
  "系统权限管理": ["系統權限管理","མ་ལག་གི་དབང་ཆ།","System permissions","システム権限","Autorisations système","Permisos del sistema","Systemrechte","Системные разрешения","시스템 권한"],
  "集中查询和申请相机、麦克风、相册等系统权限。": ["集中查詢和申請相機、麥克風、相冊等系統權限。","པར་ཆས་དང་སྒྲ་ལེན་ཆས་ཀྱི་དབང་ཆ་ཞུ།","Check and request camera, microphone and photo access.","カメラ、マイク、写真の権限を確認し要求します。","Vérifiez et demandez l’accès à la caméra, au micro et aux photos.","Consulta y solicita acceso a cámara, micrófono y fotos.","Prüft und beantragt Zugriff auf Kamera, Mikrofon und Fotos.","Проверяйте и запрашивайте доступ к камере, микрофону и фото.","카메라, 마이크와 사진 접근 권한을 확인하고 요청합니다."],
  "自定义输入框链式样式": ["自定義輸入框鏈式樣式","འཇུག་སྒྲོམ་རྣམ་པ།","Text field styles","入力欄のスタイル","Champs de texte","Estilos de entrada","Eingabefelder","Стили полей ввода","입력란 스타일"],
  "给 JobsBaseUI 的多种输入框补充配置方法，集中处理边框、占位文字与清除按钮。": ["給 JobsBaseUI 的多種輸入框補充配置方法，集中處理邊框、佔位文字與清除按鈕。","JobsBaseUI ཡི་མཐའ་དང་གཙང་སེལ་མཐེབ་སྒྲིག།","Chain border, placeholder and clear button settings in JobsBaseUI.","JobsBaseUI の枠線、ヒント、クリアボタンを連続設定します。","Enchaînez bordure, indication et bouton d’effacement dans JobsBaseUI.","Encadena borde, marcador y botón de borrado en JobsBaseUI.","Verkettet Rahmen, Platzhalter und Löschtaste in JobsBaseUI.","Настройте границы, подсказки и кнопку очистки в JobsBaseUI.","JobsBaseUI에서 테두리, 힌트와 지우기 버튼을 연이어 설정합니다."],
  "轻量操作结果提示": ["輕量操作結果提示","འབྲས་བུའི་བརྡ་ཐུང་།","Toast messages","短い通知","Messages brefs","Avisos breves","Kurzhinweise","Краткие уведомления","짧은 알림"],
  "通过 NSObject 分类在保存或提交后显示普通、成功等不同类型的短提示。": ["通過 NSObject 分類在保存或提交後顯示普通、成功等不同類型的短提示。","ཉར་རྗེས་བརྡ་ཐུང་སྟོན།","Show brief feedback after saving or submitting.","保存や送信のあとに結果を短く表示します。","Confirmez l’enregistrement ou l’envoi par un message temporaire.","Muestra un mensaje al guardar o enviar.","Gibt nach dem Speichern oder Senden kurz Rückmeldung.","Показывайте результат сохранения или отправки.","저장하거나 제출한 뒤 간단한 결과를 표시합니다."],
  "滑块验证视图": ["滑塊驗證視圖","འདྲེད་མཐེབ་ར་སྤྲོད།","Slider challenge","スライダー認証","Vérification par curseur","Verificación deslizante","Schieberegler-Prüfung","Проверка ползунком","슬라이더 인증"],
  "把验证图片和滑块组合成可嵌入页面的交互控件。": ["把驗證圖片和滑塊組合成可嵌入頁面的交互控件。","པར་དང་འདྲེད་མཐེབ་སྦྲེལ།","Embed a verification image and slider in one control.","認証画像とスライダーを一つの部品にまとめます。","Intégrez l’image de vérification et le curseur dans un contrôle.","Integra imagen de verificación y deslizador en un control.","Kombiniert Prüfbild und Regler in einem Bedienelement.","Объедините изображение и ползунок в одном элементе.","인증 이미지와 슬라이더를 한 컨트롤로 결합합니다."],
  "动态颜色适配": ["動態顏色適配","རང་འགུལ་ཁ་དོག།","Adaptive colours","動的な色","Couleurs adaptatives","Colores adaptativos","Adaptive Farben","Адаптивные цвета","동적 색상"],
  "为 UIKit 和图层配置浅色、深色两套颜色。": ["為 UIKit 和圖層配置淺色、深色兩套顏色。","UIKit དང་རིམ་པར་དཀར་ནག་ཚོན་སྒྲིག།","Set light and dark colours for UIKit and layers.","UIKit とレイヤーのライト、ダーク両方の色を設定します。","Définissez les couleurs claires et sombres pour UIKit et les calques.","Define colores claros y oscuros para UIKit y las capas.","Legt helle und dunkle Farben für UIKit und Ebenen fest.","Задайте светлые и тёмные цвета для UIKit и слоёв.","UIKit과 레이어의 밝은 색과 어두운 색을 지정합니다."],
  "网络请求与参数过滤": ["網絡請求與參數過濾","དྲ་རྒྱའི་རེ་ཞུ།","Request filters","リクエストフィルター","Filtres de requêtes","Filtros de peticiones","Anfragefilter","Фильтры запросов","요청 필터"],
  "扩展 YTKNetwork 的请求封装和 URL 参数处理，为多个请求统一附加公共查询参数。": ["擴展 YTKNetwork 的請求封裝和 URL 參數處理，為多個請求統一附加公共查詢參數。","YTKNetwork ལ་སྤྱི་སྤྱོད་འདྲི་རྩད་གྲངས་སྣོན།","Add common URL query parameters across YTKNetwork requests.","YTKNetwork の複数のリクエストに共通 URL パラメータを追加します。","Ajoutez des paramètres d’URL communs aux requêtes YTKNetwork.","Añade parámetros de URL comunes a las solicitudes de YTKNetwork.","Ergänzt gemeinsame URL-Parameter in YTKNetwork-Anfragen.","Добавляйте общие параметры URL в запросы YTKNetwork.","YTKNetwork 요청에 공통 URL 매개변수를 추가합니다."],
  "帧率与弱引用工具": ["幀率與弱引用工具","བརྙན་ཚད་དང་ཞན་འབྲེལ།","FPS and weak references","フレームレートと弱参照","Fréquence et références faibles","FPS y referencias débiles","Bildrate und schwache Referenzen","FPS и слабые ссылки","프레임률과 약한 참조"],
  "本地包提供帧率指示器 YYFPSLabel 和弱引用代理 YYWeakProxy。": ["本地包提供幀率指示器 YYFPSLabel 和弱引用代理 YYWeakProxy。","YYFPSLabel གྱིས་བརྙན་ཚད་སྟོན་ཞིང་ YYWeakProxy སྤྱོད།","Monitor frame rate with YYFPSLabel and forward calls with YYWeakProxy.","YYFPSLabel で FPS を表示し、YYWeakProxy で呼び出しを転送します。","Suivez la cadence avec YYFPSLabel et déléguez les appels via YYWeakProxy.","Mide los FPS con YYFPSLabel y reenvía llamadas con YYWeakProxy.","Misst FPS mit YYFPSLabel und leitet Aufrufe per YYWeakProxy weiter.","Следите за FPS с YYFPSLabel и передавайте вызовы через YYWeakProxy.","YYFPSLabel로 FPS를 보고 YYWeakProxy로 호출을 전달합니다."],
  "网络请求与缓存": ["網絡請求與緩存","དྲ་རྒྱའི་རེ་ཞུ་དང་གནས་སྐབས་ཉར་ཚགས།","Requests and caching","通信とキャッシュ","Requêtes et cache","Peticiones y caché","Anfragen und Cache","Запросы и кеш","요청과 캐시"],
  "基于 AFNetworking 管理请求参数、响应回调及缓存策略。": ["基於 AFNetworking 管理請求參數、響應回調及緩存策略。","AFNetworking གི་རེ་ཞུ་དང་ལན་དོ་དམ།","Manage parameters, response callbacks and caching with AFNetworking.","AFNetworking でパラメータ、応答処理、キャッシュを管理します。","Gérez paramètres, rappels et cache avec AFNetworking.","Gestiona parámetros, respuestas y caché con AFNetworking.","Verwaltet Parameter, Rückrufe und Cache mit AFNetworking.","Управляйте параметрами, ответами и кешем через AFNetworking.","AFNetworking으로 매개변수, 응답 콜백과 캐시를 관리합니다."],
  "视频播放与控制层扩展": ["視頻播放與控制層擴展","བརྙན་གཏོང་ཚོད་འཛིན།","Video controls","動画の操作","Commandes vidéo","Controles de vídeo","Videosteuerung","Управление видео","동영상 제어"],
  "为 ZFPlayer 的播放管理器和短视频控制层提供链式配置，集中设置资源与音量。": ["為 ZFPlayer 的播放管理器和短視頻控制層提供鏈式配置，集中設置資源與音量。","ZFPlayer ཡི་བརྙན་དང་སྒྲ་ཚད་སྒྲིག།","Chain media source and volume settings for ZFPlayer.","ZFPlayer の再生元と音量を連続設定します。","Enchaînez les réglages de source et de volume dans ZFPlayer.","Encadena la fuente de vídeo y el volumen en ZFPlayer.","Verkettet Medienquelle und Lautstärke in ZFPlayer.","Настройте источник видео и громкость ZFPlayer одной цепочкой.","ZFPlayer의 미디어 소스와 음량을 연이어 설정합니다."],
  "甘特图单元格样式": ["甘特圖單元格樣式","གནད་དོན་རེའུ་མིག།","Gantt cells","ガントチャートのセル","Cellules de Gantt","Celdas de Gantt","Gantt-Zellen","Ячейки диаграммы Ганта","간트 차트 셀"],
  "为 ZMJCell 按需创建标题按钮和色带，便于在甘特图中区分任务状态。": ["為 ZMJCell 按需創建標題按鈕和色帶，便於在甘特圖中區分任務狀態。","ZMJCell གྱི་ཚོན་ཐིག་གིས་ལས་ཀའི་གནས་བབ་སྟོན།","Use title buttons and colour bands in ZMJCell to show task status.","ZMJCell のタイトルボタンと色帯でタスクの状態を表示します。","Indiquez l’état des tâches avec titres et bandes colorées dans ZMJCell.","Muestra el estado de tareas con títulos y bandas de color en ZMJCell.","Zeigt den Aufgabenstatus mit Titeln und Farbbändern in ZMJCell.","Показывайте статус задачи заголовком и цветной полосой ZMJCell.","ZMJCell의 제목 버튼과 색 띠로 작업 상태를 표시합니다."],
  "锚点下拉菜单": ["錨點下拉菜單","གནས་འཛིན་འདེམས་ཐོ།","Anchored menu","アンカーメニュー","Menu ancré","Menú anclado","Verankertes Menü","Привязанное меню","앵커 메뉴"],
  "把可选菜单定位在按钮或指定坐标旁，支持标题与图标。": ["把可選菜單定位在按鈕或指定坐標旁，支持標題與圖標。","མཐེབ་འགྲམ་དུ་ཁ་བྱང་དང་རིས་རྟགས་སྟོན།","Position titles and icons beside a button or at a chosen point.","ボタンの横や指定座標にタイトルとアイコンを配置します。","Placez titres et icônes près d’un bouton ou au point choisi.","Sitúa títulos e iconos junto al botón o en un punto elegido.","Platziert Titel und Symbole neben einer Taste oder am gewählten Punkt.","Разместите заголовки и значки у кнопки или в указанной точке.","버튼 옆이나 지정한 좌표에 제목과 아이콘을 표시합니다."],
  "Objective-C · 模块化工程": ["Objective-C · 模塊化工程","Objective-C / ལྷུ་ལག་རྣམ་གྲངས།","Objective-C / Modular project","Objective-C / モジュール構成","Objective-C / Projet modulaire","Objective-C / Proyecto modular","Objective-C / Modulares Projekt","Objective-C / Модульный проект","Objective-C / 모듈식 프로젝트"],
  "按用途浏览拆分后的 Objective-C 组件，区分本地开发模块和手工引入的依赖。": ["按用途瀏覽拆分後的 Objective-C 組件，區分本地開發模塊和手工引入的依賴。","Objective-C ལྷུ་ལག་བེད་སྤྱོད་ལྟར་འཚོལ། རང་བཟོས་དང་ལག་བསྣན་སོ་སོར་སྟོན།","Browse Objective-C components by purpose and distinguish in-house modules from manually added dependencies.","用途別に Objective-C 部品を探し、自作モジュールと手動で追加した依存関係を確認できます。","Parcourez les composants Objective-C par usage et distinguez modules internes et dépendances ajoutées manuellement.","Explora componentes Objective-C por uso y distingue los módulos propios de las dependencias añadidas a mano.","Durchsuchen Sie Objective-C-Komponenten nach Zweck und unterscheiden Sie eigene Module von manuell eingebundenen Abhängigkeiten.","Ищите компоненты Objective-C по назначению и отличайте собственные модули от подключённых вручную зависимостей.","용도별로 Objective-C 구성 요소를 찾고 자체 모듈과 수동으로 추가한 의존성을 구분합니다."],
  "本地自建 {0} 个，手工接入 {1} 个。自建模块和手工引入的依赖分别列出。同一 Pod 的多个子规格合并计数，接入方式以 byPods 分支的声明为准。": ["本地自建 {0} 個，手工接入 {1} 個。自建模塊和手工引入的依賴分別列出。同一 Pod 的多個子規格合併計數，接入方式以 byPods 分支的聲明為準。","རང་བཟོས་ {0} དང་ལག་བསྣན་ {1}། byPods ལྟར་ Pod རེ་ཐེངས་གཅིག་རྩི།","{0} in-house modules and {1} manual integrations. Subspecs count once per Pod, using the byPods declarations.","自作 {0} 件、手動追加 {1} 件。byPods の宣言に従い、サブスペックは Pod ごとにまとめます。","{0} modules internes et {1} intégrations manuelles. Les sous-spécifications sont regroupées par Pod selon byPods.","{0} módulos propios y {1} integraciones manuales. Se agrupan las subespecificaciones por Pod según byPods.","{0} eigene Module und {1} manuelle Einbindungen. Subspecs zählen laut byPods einmal je Pod.","Своих модулей — {0}, подключённых вручную — {1}. Подспецификации учитываются один раз на Pod по данным byPods.","자체 모듈 {0}개, 수동 추가 {1}개입니다. byPods 선언에 따라 하위 사양을 Pod별로 한 번만 셉니다."],
  "本目录读取组件清单生成静态页面，无需数据库。版本以各包的 {0} 为准。自建组件的分数反映接入就绪度，测试条件和存储方案见各组件官网。": ["本目錄讀取組件清單生成靜態頁面，無需數據庫。版本以各包的 {0} 為準。自建組件的分數反映接入就緒度，測試條件和存儲方案見各組件官網。","ཐོ་གཞུང་ལས་ཤོག་ངོས་བཟོ་བས་གཞི་གྲངས་མཛོད་མི་དགོས། པར་གཞི་ {0} ལ་གཟིགས།","This static catalog needs no database. Versions come from {0}. Scores reflect integration readiness. Each site lists test and storage details.","データベース不要の静的目録です。版は {0} に基づき、点数は導入準備度を示します。テスト条件と保存方法は各サイトをご覧ください。","Catalogue statique sans base de données. Versions selon {0}. La note indique la facilité d’intégration. Tests et stockage figurent sur chaque site.","Catálogo estático sin base de datos. Versiones según {0}. La puntuación indica la preparación para integrar. Consulta pruebas y almacenamiento en cada sitio.","Statischer Katalog ohne Datenbank. Versionen laut {0}. Die Bewertung zeigt die Integrationsreife. Tests und Speicherhinweise stehen auf der jeweiligen Seite.","Статический каталог без базы данных. Версии из {0}. Баллы отражают готовность к интеграции. Условия тестов и хранения указаны на страницах компонентов.","데이터베이스가 없는 정적 목록입니다. 버전은 {0} 기준이며 점수는 통합 준비도를 나타냅니다. 테스트와 저장 방식은 각 사이트에서 확인하세요."],
  "最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。": ["最低系統按組件清單列出。宿主還需滿足所選子模塊及傳遞依賴的要求。","མ་ལག་གི་ཚད་དམའ་ཤོས་ཐོ་ལྟར་ཡིན། རྒྱུད་བརྟེན་ཆ་རྐྱེན་ཡང་སྐོང་དགོས།","The manifest sets the minimum OS. The host must also satisfy submodule and transitive dependency requirements.","最小 OS はマニフェストに基づきます。ホストはサブモジュールと間接依存の条件も満たす必要があります。","Le manifeste indique le système minimal. L’hôte doit aussi satisfaire les sous-modules et dépendances transitives.","El manifiesto fija el sistema mínimo. El host debe cumplir los requisitos de submódulos y dependencias transitivas.","Die Mindestversion steht im Manifest. Der Host muss auch die Anforderungen der Untermodule und indirekten Abhängigkeiten erfüllen.","Минимальная ОС указана в манифесте. Учитывайте требования подмодулей и транзитивных зависимостей.","최소 OS는 매니페스트 기준입니다. 호스트는 하위 모듈과 전이 의존성의 요구 사항도 충족해야 합니다."],
  "在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。": ["在宿主 Podfile 的目標內聲明本地路徑，補齊本地依賴後運行 pod install，打開生成的工作空間。","Podfile ནང་ཉེ་ལམ་སྒྲིག རྟེན་ཆ་བསྣན་ནས་ pod install འཁོར་སྐྱོད་བྱོས། ལས་ས་ཁ་ཕྱེ།","Declare the local path in the host Podfile target, add its dependencies, run pod install and open the generated workspace.","ホストの Podfile のターゲットにローカルパスと依存関係を追加し、pod install を実行してワークスペースを開きます。","Ajoutez le chemin local et les dépendances à la cible du Podfile, exécutez pod install et ouvrez l’espace de travail généré.","Declara la ruta local y las dependencias en el destino del Podfile, ejecuta pod install y abre el espacio generado.","Lokalen Pfad und Abhängigkeiten im Podfile-Ziel angeben, pod install ausführen und den erzeugten Workspace öffnen.","Укажите локальный путь и зависимости в цели Podfile, выполните pod install и откройте созданное рабочее пространство.","호스트 Podfile의 대상에 로컬 경로와 의존성을 추가하고 pod install을 실행한 뒤 생성된 작업 공간을 엽니다."],
  "按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。": ["按本地包路徑添加組件，保留倉庫中的相對依賴。請勿在同一目標重復引入同名 Pod。","ཉེ་ལམ་ནས་ལྷུ་ལག་སྣོན། འབྲེལ་ལམ་ཉར་ཞིང་ Pod མིང་གཅིག་བསྐྱར་མི་བྱ།","Add the local package and keep relative dependencies. Avoid adding a Pod with the same name to that target.","相対依存を保ちローカルパッケージを追加します。同じターゲットに同名の Pod を追加しないでください。","Ajoutez le paquet local en conservant les chemins relatifs. Évitez un Pod du même nom dans cette cible.","Añade el paquete local y conserva las rutas relativas. Evita añadir un Pod homónimo al mismo destino.","Lokales Paket mit relativen Pfaden hinzufügen. Im selben Ziel keinen gleichnamigen Pod einbinden.","Добавьте локальный пакет, сохранив относительные пути. Не добавляйте одноимённый Pod в ту же цель.","상대 경로를 유지해 로컬 패키지를 추가하세요. 같은 대상에 동일한 이름의 Pod를 중복 추가하지 마세요."],
  "在 OC byPods 工程根目录运行。首次构建先执行": ["在 OC byPods 工程根目錄運行。首次構建先執行","OC byPods རྩ་བའི་དཀར་ཆག་ནས་ཐོག་མར་","From the OC byPods root, start the first build with","OC byPods のルートで初回はまず","À la racine de OC byPods, commencez par","En la raíz de OC byPods, ejecuta primero","Im Stammordner von OC byPods zuerst","В корне OC byPods сначала выполните","OC byPods 루트에서 처음 빌드할 때 먼저 실행"],
  "，再执行": ["，再執行","དེ་ནས་","then run","次に","puis","y después","danach","затем","다음으로 실행"],
  "单独添加本地包并保留随包的 XCFramework。": ["單獨添加本地包並保留隨包的 XCFramework。","རང་སའི་ཐུམ་བུ་སྣོན་ཞིང་ XCFramework ཉར།","Add the local package separately and keep its bundled XCFramework.","ローカルパッケージを個別に追加し、同梱の XCFramework を残します。","Ajoutez le paquet local séparément et conservez le XCFramework inclus.","Añade el paquete local por separado y conserva su XCFramework.","Lokales Paket einzeln hinzufügen und das mitgelieferte XCFramework behalten.","Добавьте локальный пакет отдельно и сохраните его XCFramework.","로컬 패키지를 별도로 추가하고 포함된 XCFramework를 유지합니다."],
  "此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。": ["此接入流程不要求獨立的業務數據庫。業務數據的持久化和遷移策略由宿主決定。","གཞི་གྲངས་མཛོད་ལོགས་སུ་མི་དགོས། ཉར་ཚགས་དང་སྤོ་སྒྱུར་མཉེན་ཆས་ཀྱིས་ཐག་གཅོད།","No separate database is needed. The host decides how to store and migrate data.","専用データベースは不要です。保存と移行はホスト側で決めます。","Aucune base distincte n’est requise. L’hôte gère le stockage et la migration.","No se necesita una base de datos aparte. El host gestiona el almacenamiento y la migración.","Keine eigene Datenbank erforderlich. Der Host bestimmt Speicherung und Migration.","Отдельная база не нужна. Хранение и миграцию определяет основное приложение.","별도 데이터베이스는 필요하지 않습니다. 저장과 마이그레이션은 호스트가 결정합니다."],
  "在当前工程的 Podfile.deps 中使用此路径。组件适用于 {0}，宿主和传递依赖可能有更高要求。": ["在當前工程的 Podfile.deps 中使用此路徑。組件適用於 {0}，宿主和傳遞依賴可能有更高要求。","Podfile.deps ནང་ལམ་འདི་སྤྱོད། {0} ལས་མཐོ་བའི་པར་གཞི་དགོས་སྲིད།","Use this path in Podfile.deps. The component supports {0}. The host and transitive dependencies may require a newer version.","Podfile.deps にこのパスを指定します。対応は {0} です。ホストや間接依存で上位版が必要な場合があります。","Utilisez ce chemin dans Podfile.deps. Compatible avec {0}. L’hôte et les dépendances peuvent exiger une version supérieure.","Usa esta ruta en Podfile.deps. Compatible con {0}. El host y las dependencias pueden exigir una versión más reciente.","Diesen Pfad in Podfile.deps verwenden. Unterstützt {0}. Host und Abhängigkeiten können neuere Versionen erfordern.","Укажите путь в Podfile.deps. Поддерживается {0}. Для приложения и зависимостей может понадобиться более новая версия.","Podfile.deps에 이 경로를 사용하세요. {0}을 지원하며 호스트와 의존성에 더 높은 버전이 필요할 수 있습니다."],
  "本页记录 OC byPods 对 {0} 的本地接入方式。版本取自当前 Podspec。生成时核对本机 Podfile.lock，锁文件缺失或版本不符时标为待核。手工包不计入自建组件的工程评分。": ["本頁記錄 OC byPods 對 {0} 的本地接入方式。版本取自當前 Podspec。生成時核對本機 Podfile.lock，鎖文件缺失或版本不符時標為待核。手工包不計入自建組件的工程評分。","OC byPods ལ་ {0} སྦྲེལ། Podspec དང་ Podfile.lock མ་མཐུན་ན་ཞིབ་དཔྱད་དགོས། སྐར་མི་རྩི།","OC byPods integrates {0} locally. Versions come from the Podspec. A missing or mismatched Podfile.lock requires review. Manual integrations are unscored.","OC byPods の {0} 接続です。版は Podspec に従い、Podfile.lock がないか不一致なら要確認です。手動導入は採点対象外です。","OC byPods intègre {0} localement. La version vient du Podspec. Un Podfile.lock absent ou différent exige un contrôle. Pas de note pour les ajouts manuels.","OC byPods integra {0} localmente. La versión procede del Podspec. Si Podfile.lock falta o difiere, revísalo. No se puntúan las integraciones manuales.","OC byPods bindet {0} lokal ein. Version laut Podspec. Fehlende oder abweichende Podfile.lock prüfen. Manuelle Einbindungen erhalten keine Punkte.","В OC byPods модуль {0} подключён локально. Версия из Podspec. Отсутствие или расхождение Podfile.lock требует проверки. Ручное подключение не оценивается.","OC byPods에서 {0}을 로컬로 연결합니다. 버전은 Podspec 기준입니다. Podfile.lock이 없거나 다르면 확인이 필요합니다. 수동 연결은 평가에서 제외합니다."],
  "查看历史验证记录，不计入本次评分 ↗": ["查看歷史驗證記錄，不計入本次評分 ↗","ལོ་རྒྱུས་ལྟ། ད་རེས་སྐར་མི་རྩི། ↗","Historical checks, excluded from score ↗","過去の検証記録（採点対象外）↗","Historique hors notation ↗","Historial sin puntuar ↗","Frühere Prüfungen ohne Wertung ↗","Архив проверок вне оценки ↗","이전 검증 기록 보기(점수 제외) ↗"],
  "验证记录": ["驗證記錄","ཞིབ་བཤེར་ཟིན་ཐོ།","Verification records","検証記録","Historique des vérifications","Registro de pruebas","Prüfprotokoll","Журнал проверок","검증 기록"],
  "当前版本没有匹配的运行证据。": ["當前版本沒有匹配的運行證據。","པར་གཞི་འདིར་འཁོར་སྐྱོད་དཔང་རྟགས་མེད།","No matching run for this version.","このバージョンに一致する実行記録はありません。","Aucune exécution pour cette version.","No hay ejecuciones para esta versión.","Kein passender Lauf für diese Version.","Нет записей о запуске этой версии.","현재 버전과 일치하는 실행 기록이 없습니다."],
  "源码、清单或测试有变化，请重新验证。": ["源碼、清單或測試有變化，請重新驗證。","ཁུངས་ཡིག་གམ་ཐོ་ཡང་ན་ཚོད་ལྟ་བསྒྱུར་བས་ཡང་བསྐྱར་ཞིབ་བཤེར་བྱོས།","Source, manifest or tests changed. Run the checks again.","ソース、マニフェスト、テストに変更があります。再検証してください。","Sources, manifeste ou tests modifiés. Relancez la vérification.","Se modificó el código, manifiesto o pruebas. Repite la verificación.","Quelle, Manifest oder Tests geändert. Bitte erneut prüfen.","Изменились исходники, манифест или тесты. Повторите проверку.","소스, 매니페스트 또는 테스트가 바뀌었습니다. 다시 확인하세요."],
  "清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。": ["清單、入口、接入與說明共 70 分。可復核檢查佔 5 分，自動化通過率佔 15 分，全過且無跳過再得 5 分，應用聯驗佔 5 分。網頁模擬不計分。","ཐོ་དང་འཇུག་སྒོ་སྦྲེལ་མཐུད་འགྲེལ་བཤད་ 70། བསྐྱར་ཞིབ་ 5། རང་འགུལ་ 15། ཆ་ཚང་འགྲུབ་ 5། མཉེན་ཆས་ 5། དྲ་ངོས་ལ་སྐར་མེད།","70 points for manifest, entry, integration and docs. Reproducible checks add 5, automated pass rate 15, all tests passing with none skipped 5, and app integration 5. Web demos are unscored.","仕様、入口、導入、説明で70点。再現可能な検証5点、自動テスト合格率15点、スキップなし全合格5点、アプリ連携5点。Web デモは対象外です。","70 points pour manifeste, entrée, intégration et documentation. Contrôles reproductibles 5, taux de réussite 15, réussite sans omission 5, application 5. Démo web hors note.","70 puntos por manifiesto, entrada, integración y documentación. Comprobaciones reproducibles 5, tasa de éxito 15, pleno sin omisiones 5 y aplicación 5. La demo web no puntúa.","70 Punkte für Manifest, Einstieg, Einbindung und Doku. Reproduzierbare Prüfungen 5, Erfolgsquote 15, alle Tests ohne Auslassung bestanden 5, App-Test 5. Webdemo ohne Wertung.","Манифест, вход, интеграция и документация — 70. Повторяемость проверок — 5, доля успеха — 15, все тесты без пропусков — 5, проверка приложения — 5. Веб-демо не оценивается.","매니페스트, 진입점, 통합과 문서 70점. 재현 가능성 5점, 자동 통과율 15점, 건너뛰기 없이 모두 통과 5점, 앱 연동 5점입니다. 웹 데모는 제외합니다."],
  "提供安装、调用、边界说明和两张可编辑图。": ["提供安裝、調用、邊界說明和兩張可編輯圖。","སྒྲིག་འཇུག་དང་འབོད་སྟངས་ཚད་དང་རིས་གཉིས།","Includes installation, calls, limitations and two editable diagrams.","導入、呼び出し、制限事項と編集可能な図 2 枚を含みます。","Installation, appels, limites et deux schémas modifiables.","Instalación, llamadas, límites y dos diagramas editables.","Installation, Aufrufe, Grenzen und zwei bearbeitbare Diagramme.","Установка, вызовы, ограничения и две редактируемые схемы.","설치, 호출, 제약 사항과 편집 가능한 도표 두 개가 포함됩니다."],
  "{0} 标明版本和适用环境。": ["{0} 標明版本和適用環境。","{0} ལ་པར་གཞི་དང་ཁོར་ཡུག་བཀོད།","{0} lists versions and requirements.","{0} にバージョンと環境を記載。","Versions et prérequis dans {0}.","Versiones y requisitos en {0}.","Version und Umgebung in {0}.","Версия и требования указаны в {0}.","{0}에 버전과 요구 사항이 표시됩니다."],
  "{0} 已出现在宿主依赖清单。": ["{0} 已出現在宿主依賴清單。","{0} མཉེན་ཆས་རྟེན་ཐོར་ཡོད།","The host declares {0}.","ホストで {0} を宣言済み。","L’hôte déclare {0}.","El host declara {0}.","Der Host deklariert {0}.","В приложении объявлен {0}.","호스트에서 {0}을 선언했습니다."],
  "{0} 可查。{1} 可查。": ["{0} 可查。{1} 可查。","{0} དང་ {1} ཡོད།","Found {0} and {1}.","{0} と {1} を確認。","Fichiers trouvés — {0}, {1}.","Se encontraron {0} y {1}.","{0} und {1} vorhanden.","Найдены {0} и {1}.","{0} 및 {1} 확인됨."],
  "{0} 可查。": ["{0} 可查。","{0} ཡོད།","Found {0}.","{0} を確認。","{0} trouvé.","Se encontró {0}.","{0} vorhanden.","Найдено {0}.","{0} 확인됨."],
  "包根未见独立许可证。": ["包根未見獨立許可證。","ཐུམ་བུའི་རྩ་བར་ཆོག་མཆན་ལོགས་སུ་མེད།","No separate license at package root.","パッケージ直下に独立したライセンスがありません。","Aucune licence distincte à la racine.","No hay licencia independiente en la raíz.","Keine separate Lizenz im Paketstamm.","Нет отдельной лицензии в корне пакета.","패키지 루트에 별도 라이선스가 없습니다."],
  "{0}，加减键缩放，方向键平移，数字零复位": ["{0}，加減鍵縮放，方向鍵平移，數字零復位","{0}། +/− ཆེ་ཆུང་། མདའ་རྟགས་སྤོ། 0 སླར་གསོ།","{0}. Zoom with +/−, pan with arrows, reset with 0.","{0}。＋/− で拡縮、矢印で移動、0 でリセット。","{0}. Zoom +/−, flèches pour déplacer, 0 pour réinitialiser.","{0}. Zoom con +/−, flechas para mover, 0 para restablecer.","{0}. Zoom mit +/−, Verschieben mit Pfeilen, 0 zum Zurücksetzen.","{0}. Масштаб +/−, перемещение стрелками, сброс 0.","{0}. +/− 확대·축소, 방향키 이동, 0 초기화."],
  "{0}，点按或拖动切换状态，方向键切换，Home 复位": ["{0}，點按或拖動切換狀態，方向鍵切換，Home 復位","{0}། མནན་ནས་འདྲུད་དམ་མདའ་རྟགས་སྤྱོད། Home སླར་གསོ།","{0}. Tap, drag or use arrow keys to switch. Home resets.","{0}。タップ、ドラッグ、矢印で切替。Home でリセット。","{0}. Touchez, glissez ou utilisez les flèches. Accueil réinitialise.","{0}. Toca, arrastra o usa las flechas. Inicio restablece.","{0}. Tippen, ziehen oder Pfeiltasten verwenden. Pos1 setzt zurück.","{0}. Нажимайте, тяните или используйте стрелки. Home для сброса.","{0}. 탭, 드래그, 방향키로 전환하고 Home으로 초기화합니다."],
  "{0}，上下拖动选择，回车确认，方向键切换，Home 复位": ["{0}，上下拖動選擇，回車確認，方向鍵切換，Home 復位","{0}། གོང་འོག་འདྲུད། Enter གཏན་འཁེལ། Home སླར་གསོ།","{0}. Drag vertically or use arrows, Enter confirms, Home resets.","{0}。上下ドラッグか矢印で選択、Enter で確定、Home でリセット。","{0}. Glissez ou utilisez les flèches. Entrée valide, Accueil réinitialise.","{0}. Arrastra o usa las flechas. Intro confirma, Inicio restablece.","{0}. Ziehen oder Pfeile nutzen, Eingabe bestätigt, Pos1 setzt zurück.","{0}. Перетащите или нажмите стрелку. Enter подтверждает, Home сбрасывает.","{0}. 위아래로 끌거나 방향키를 사용하고 Enter로 확인, Home으로 초기화합니다."],
  "{0}。使用方向键切换，回车操作，Home 重置。": ["{0}。使用方向鍵切換，回車操作，Home 重置。","{0}། མདའ་རྟགས་བརྗེ། Enter འགུལ། Home སླར་གསོ།","{0}. Switch with arrows, activate with Enter and reset with Home.","{0}。矢印で切替、Enter で実行、Home でリセット。","{0}. Flèches pour changer, Entrée pour agir, Accueil pour réinitialiser.","{0}. Flechas para cambiar, Intro para activar e Inicio para restablecer.","{0}. Pfeile wechseln, Eingabe aktiviert, Pos1 setzt zurück.","{0}. Стрелки для выбора, Enter для действия, Home для сброса.","{0}. 방향키로 전환, Enter로 실행, Home으로 초기화합니다."],
  "目录计数与安装边界": ["目錄計數與安裝邊界","ཐོ་གྲངས་དང་སྒྲིག་ཚད།","Counting and installation scope","集計と導入の範囲","Décompte et installation","Recuento e instalación","Zählung und Installation","Подсчёт и установка","집계와 설치 범위"],
  "架构脉络与关键设计": ["架構脈絡與關鍵設計","བཀོད་པ་དང་ཇུས་འགོད།","Architecture and design","構成と設計方針","Architecture et conception","Arquitectura y diseño","Architektur und Entwurf","Архитектура и проектирование","아키텍처와 설계"],
  "本轮单元验证": ["本輪單元驗證","ད་རེས་ཀྱི་ཚན་པའི་ཚོད་ལྟ།","Current unit tests","今回の単体テスト","Tests unitaires actuels","Pruebas unitarias actuales","Aktuelle Modultests","Текущие модульные тесты","이번 단위 테스트"],
  "验证方式": ["驗證方式","ཞིབ་བཤེར་ཐབས།","How to verify","検証方法","Méthode de vérification","Cómo verificar","Prüfverfahren","Метод проверки","검증 방법"],
  "目录结构": ["目錄結構","དཀར་ཆག་གྲུབ་ཆ།","Directory structure","ディレクトリ構成","Arborescence","Estructura de carpetas","Ordnerstruktur","Структура каталогов","디렉터리 구조"],
  "适用场景": ["適用場景","བེད་སྤྱོད་གནས་སྟངས།","Use cases","利用場面","Cas d’utilisation","Casos de uso","Anwendungsfälle","Сценарии применения","사용 사례"],
  "组件信息": ["組件信息","ལྷུ་ལག་གནས་ཚུལ།","Component details","コンポーネント情報","Détails du composant","Datos del componente","Komponentendetails","Сведения о компоненте","구성 요소 정보"],
  "风险说明": ["風險說明","ཉེན་ཁའི་གསལ་བཤད།","Risks","リスク","Risques","Riesgos","Risiken","Риски","위험 요소"],
  "引用方式": ["引用方式","འདྲེན་ཐབས།","Importing","参照方法","Importation","Importación","Einbindung","Подключение","참조 방법"],
  "资源说明": ["資源說明","ཐོན་ཁུངས་གསལ་བཤད།","Resources","リソース","Ressources","Recursos","Ressourcen","Ресурсы","리소스"],
  "公开能力与依赖": ["公開能力與依賴","སྤྱི་སྤྱོད་མཐུད་ཁ་དང་རྟེན་ཆ།","Public API and dependencies","公開 API と依存関係","API publique et dépendances","API pública y dependencias","Öffentliche API und Abhängigkeiten","Публичный API и зависимости","공개 API와 의존성"],
  "Core / Support 边界": ["Core / Support 邊界","Core / Support མཚམས།","Core / Support boundaries","Core / Support の境界","Limites Core / Support","Límites de Core / Support","Core / Support im Überblick","Границы Core / Support","Core / Support 경계"],
  "使用范围": ["使用範圍","སྤྱོད་ཁྱབ།","Scope","利用範囲","Périmètre","Alcance","Einsatzbereich","Область применения","사용 범위"],
  "明暗主题契约": ["明暗主題契約","དཀར་ནག་ཁ་དོག་སྒྲིག་ལམ།","Light and dark theme rules","ライトとダークの規則","Règles des thèmes clair et sombre","Temas claro y oscuro","Helles und dunkles Design","Светлая и тёмная темы","밝은 테마와 어두운 테마"],
  "运行合同与失败边界": ["運行合同與失敗邊界","འཁོར་སྐྱོད་དང་ནོར་འཁྲུལ།","Runtime behaviour and failures","実行時の動作と失敗条件","Exécution et erreurs","Ejecución y errores","Laufzeit und Fehlerfälle","Выполнение и ошибки","실행 동작과 오류"],
  "公开能力": ["公開能力","སྤྱི་སྤྱོད་མཐུད་ཁ།","Public API","公開 API","API publique","API pública","Öffentliche API","Публичный API","공개 API"],
  "依赖关系": ["依賴關係","རྟེན་འབྲེལ།","Dependencies","依存関係","Dépendances","Dependencias","Abhängigkeiten","Зависимости","의존성"],
  "上下拖动或滚动选择": ["上下拖動或滾動選擇","གོང་འོག་འདྲུད་ནས་འདེམས།","Drag or scroll to select","ドラッグまたはスクロールで選択","Glissez ou faites défiler pour choisir","Arrastra o desplázate para elegir","Zum Auswählen ziehen oder scrollen","Для выбора потяните или прокрутите","끌거나 스크롤하여 선택"],
  "每秒 {0} 帧": ["每秒 {0} 幀","སྐར་ཆ་རེར་ལྷེབ་ {0}","{0} fps","毎秒 {0} フレーム","{0} images/s","{0} fotogramas/s","{0} Bilder/s","{0} кадров/с","초당 {0}프레임"],
  "切换到侧轨": ["切換到側軌","ཟུར་སྒྱུར།","Use side tabs","サイドタブへ","Onglets latéraux","Pestañas laterales","Seitliche Tabs","Вкладки сбоку","측면 탭"],
  "切换到横滑": ["切換到橫滑","འཕྲེད་འདྲེད།","Use swipe cards","横スワイプへ","Cartes à balayer","Tarjetas deslizables","Wischkarten","Смахивание","스와이프 카드"],
  "点按卡片或左右滑动": ["點按卡片或左右滑動","བྱང་བུ་གནོན་ཡང་ན་གཡས་གཡོན་འདྲེད།","Tap a card or swipe sideways","カードをタップか横にスワイプ","Touchez ou balayez une carte","Toca o desliza una tarjeta","Karte antippen oder wischen","Нажмите или смахните карточку","카드를 누르거나 옆으로 미세요"],
  "{0}，左右滑动或方向键切换，回车下一步，Home 复位": ["{0}，左右滑動或方向鍵切換，回車下一步，Home 復位","{0}། གཡས་གཡོན་འདྲེད། Enter རྗེས་མ། Home སླར་གསོ།","{0}. Swipe or use arrows. Enter advances, Home resets.","{0}。横スワイプか矢印で切替、Enter で次へ、Home でリセット。","{0}. Balayez ou utilisez les flèches. Entrée avance, Accueil réinitialise.","{0}. Desliza o usa flechas. Intro avanza, Inicio restablece.","{0}. Wischen oder Pfeile nutzen. Eingabe geht weiter, Pos1 setzt zurück.","{0}. Смахните или используйте стрелки. Enter — далее, Home — сброс.","{0}. 스와이프 또는 방향키로 전환, Enter로 진행, Home으로 초기화합니다."],
  "表单样式": ["表單樣式","རེའུ་མིག་རྣམ་པ།","Form style","フォームの形式","Style de formulaire","Estilo de formulario","Formularstil","Вид формы","양식 스타일"],
  "在线客服": ["在線客服","ཞབས་ཞུ།","Live support","サポート","Assistance","Asistencia","Support","Поддержка","고객 지원"],
  "用户名": ["用戶名","སྤྱོད་མཁན།","Username","ユーザー名","Identifiant","Usuario","Nutzername","Имя пользователя","사용자 이름"],
  "密码": ["密碼","གསང་ཨང་།","Password","パスワード","Mot de passe","Contraseña","Passwort","Пароль","비밀번호"],
  "手机号": ["手機號","ཁ་པར།","Phone","携帯電話","Téléphone","Teléfono","Telefon","Телефон","휴대전화"],
  "🇨🇳 +86  手机号": ["🇨🇳 +86  手機號","🇨🇳 +86 ཁ་པར།","🇨🇳 +86 Phone","🇨🇳 +86 携帯電話","🇨🇳 +86 Téléphone","🇨🇳 +86 Teléfono","🇨🇳 +86 Telefon","🇨🇳 +86 Телефон","🇨🇳 +86 전화번호"],
  "验证码": ["驗證碼","ར་སྤྲོད་ཨང་།","Code","認証コード","Code","Código","Code","Код","인증 코드"],
  "确认密码": ["確認密碼","གསང་ཨང་གཏན་འཁེལ།","Confirm password","パスワード確認","Confirmer le mot de passe","Confirmar contraseña","Passwort bestätigen","Повторите пароль","비밀번호 확인"],
  "新密码": ["新密碼","གསང་ཨང་གསར་པ།","New password","新しいパスワード","Nouveau mot de passe","Contraseña nueva","Neues Passwort","Новый пароль","새 비밀번호"],
  "获取验证码": ["獲取驗證碼","ཨང་ལེན།","Get code","コード取得","Obtenir","Pedir código","Code holen","Получить код","코드 받기"],
  "记住我": ["記住我","དྲན་པར་གྱིས།","Remember me","記憶する","Rester connecté","Recordarme","Merken","Запомнить","기억하기"],
  "去注册": ["去注冊","ཐོ་འགོད།","Sign up","新規登録","S’inscrire","Registrarse","Registrieren","Регистрация","가입"],
  "返回登录": ["返回登錄","ནང་འཛུལ།","Back to login","ログインに戻る","Se connecter","Volver al inicio","Zur Anmeldung","Ко входу","로그인으로"],
  "请完整填写表单": ["請完整填寫表單","རེའུ་མིག་ཆ་ཚང་སྐོང་།","Complete all fields","全項目を入力してください","Remplissez tous les champs","Rellena todos los campos","Alle Felder ausfüllen","Заполните все поля","모든 항목을 입력하세요"],
  "模拟回调 · 未发送请求": ["模擬回調 · 未發送請求","ཚོད་ལྟ་ཙམ། རེ་ཞུ་བསྐུར་མེད།","Simulated callback / no request sent","模擬応答 / 送信なし","Simulation / aucun envoi","Simulación / sin envío","Simulation / keine Anfrage","Имитация / запрос не отправлен","모의 콜백 / 요청 전송 없음"],
  "已勾选，演示不保存凭据": ["已勾選，演示不保存憑據","བདམས་ཟིན། གསང་ཨང་མི་ཉར།","Checked. The demo saves no credentials.","選択済み。認証情報は保存しません。","Coché. Aucun identifiant enregistré.","Marcado. No se guardan credenciales.","Aktiviert. Keine Anmeldedaten gespeichert.","Включено. Данные входа не сохраняются.","선택됨. 인증 정보는 저장되지 않습니다."],
  "已取消记住": ["已取消記住","དྲན་འཛིན་བཀག།","Remember me is off","記憶を解除","Mémorisation désactivée","Recordatorio desactivado","Merken deaktiviert","Запоминание отключено","기억하기 꺼짐"],
  "沿进度条拖动": ["沿進度條拖動","འཕེལ་ཚད་ཐིག་འདྲུད།","Drag along the progress bar","進捗バーをドラッグ","Faites glisser sur la barre","Arrastra por la barra","Am Balken ziehen","Тяните по полосе","진행 막대를 따라 끌기"],
  "沿弧线拖动滑块": ["沿弧線拖動滑塊","གུག་ཐིག་ལྟར་འདྲུད།","Drag along the arc","弧に沿ってドラッグ","Glissez le long de l’arc","Arrastra por el arco","Am Bogen ziehen","Тяните по дуге","호를 따라 끌기"],
  "点按模型上的 − 或 +": ["點按模型上的 − 或 +","− ཡང་ན་ + མནོན།","Tap − or + on the model","モデルの − か + をタップ","Touchez − ou + sur le modèle","Toca − o + en el modelo","Am Modell − oder + antippen","Нажмите − или + на модели","모델에서 − 또는 + 누르기"],
  "点选左侧分类": ["點選左側分類","གཡོན་གྱི་རིགས་འདེམས།","Choose a category on the left","左の分類を選択","Choisissez une catégorie à gauche","Elige una categoría a la izquierda","Links eine Kategorie wählen","Выберите категорию слева","왼쪽 분류 선택"],
  "点选栏目或滑动": ["點選欄目或滑動","ཚན་པ་འདེམས་སམ་འདྲེད།","Tap a tab or swipe","タブを選択かスワイプ","Touchez un onglet ou balayez","Toca una pestaña o desliza","Tab wählen oder wischen","Выберите вкладку или смахните","탭을 누르거나 밀기"],
  "点选相册、拍摄或取消": ["點選相冊、拍攝或取消","པར་མཛོད་དམ་པར་ཆས་སམ་ཕྱིར་འཐེན་འདེམས།","Choose photos, camera or cancel","写真、カメラ、キャンセルを選択","Choisissez photos, caméra ou annuler","Elige fotos, cámara o cancelar","Fotos, Kamera oder Abbruch wählen","Выберите фото, камеру или отмену","사진, 카메라 또는 취소 선택"],
  "向左滑动列表行": ["向左滑動列表行","གྲལ་གཡོན་དུ་འདྲེད།","Swipe a row left","行を左にスワイプ","Balayez une ligne vers la gauche","Desliza la fila a la izquierda","Zeile nach links wischen","Смахните строку влево","행을 왼쪽으로 밀기"],
  "向下拖动刷新": ["向下拖動刷新","མར་འཐེན་ནས་གསར་སྒྱུར།","Pull down to refresh","引いて更新","Tirez pour actualiser","Tira para actualizar","Zum Aktualisieren ziehen","Потяните для обновления","당겨서 새로 고침"],
  "已返回 · {0}": ["已返回 · {0}","ཕྱིར་ལོག {0}","Returned {0}","戻り値 {0}","Résultat {0}","Resultado {0}","Rückgabe {0}","Результат {0}","반환값 {0}"],
  "通知": ["通知","བརྡ་ཐོ།","Alerts","通知","Alertes","Avisos","Hinweise","Уведомления","알림"],
  "主页": ["主頁","མདུན་ངོས།","Home","ホーム","Accueil","Inicio","Start","Главная","홈"],
  "联系人": ["聯繫人","འབྲེལ་མི།","Contacts","連絡先","Contacts","Contactos","Kontakte","Контакты","연락처"],
  "帐号": ["帳號","ཐོ་ཁ།","Account","アカウント","Compte","Cuenta","Konto","Аккаунт","계정"],
  "继续": ["繼續","མུ་མཐུད།","Continue","続ける","Continuer","Seguir","Weiter","Далее","계속"],
  "切换配置": ["切換配置","སྒྲིག་བཀོད་བརྗེ།","Switch configuration","設定を切替","Changer de configuration","Cambiar configuración","Konfiguration wechseln","Сменить конфигурацию","설정 전환"],
  "{0} · 图标绶带": ["{0} · 圖標綬帶","{0} / རིས་རྟགས་དར་ཐག།","{0} / Icon ribbon","{0} / アイコンリボン","{0} / Ruban d’icône","{0} / Cinta de icono","{0} / Symbolband","{0} / Лента значка","{0} / 아이콘 리본"],
  "回到下限": ["回到下限","ཚད་དམའ་ཤོས།","Back to minimum","最小値に戻す","Revenir au minimum","Volver al mínimo","Zum Minimum","К минимуму","최솟값으로"],
  "当前值 {0} · 范围 {1} – {2}": ["當前值 {0} · 範圍 {1} – {2}","ད་ལྟ་ {0} / ཚད་ {1} – {2}","Value {0} / Range {1} – {2}","現在値 {0} / 範囲 {1} – {2}","Valeur {0} / Plage {1} – {2}","Valor {0} / Rango {1} – {2}","Wert {0} / Bereich {1} – {2}","Значение {0} / Диапазон {1} – {2}","현재 값 {0} / 범위 {1} – {2}"],
  "{0}内容 · 索引 {1}": ["{0}內容 · 索引 {1}","{0} / དཀར་ཆག་ {1}","{0} / Index {1}","{0} / インデックス {1}","{0} / Indice {1}","{0} / Índice {1}","{0} / Index {1}","{0} / Индекс {1}","{0} / 인덱스 {1}"],
  "就绪": ["就緒","གྲ་སྒྲིག་ཟིན།","Ready","準備完了","Prêt","Listo","Bereit","Готово","준비됨"],
  "倒计时 {0} 秒": ["倒計時 {0} 秒","ཕྱིར་རྩིས་ {0} སྐར་ཆ།","Countdown of {0} s","{0} 秒カウントダウン","Décompte de {0} s","Cuenta atrás de {0} s","Countdown {0} s","Отсчёт {0} с","{0}초 카운트다운"],
  "快进 {0} 秒": ["快進 {0} 秒","སྐར་ཆ་ {0} སྔོན་སྤོ།","Skip {0} s","{0} 秒進める","Avancer de {0} s","Avanzar {0} s","{0} s vorspulen","Вперёд на {0} с","{0}초 앞으로"],
  "剩余 {0} 秒": ["剩餘 {0} 秒","སྐར་ཆ་ {0} ལྷག།","{0} s left","残り {0} 秒","Encore {0} s","Quedan {0} s","Noch {0} s","Осталось {0} с","{0}초 남음"],
  "等待 {0} 秒": ["等待 {0} 秒","སྐར་ཆ་ {0} སྒུག།","Wait {0} s","{0} 秒待機","Attendre {0} s","Esperar {0} s","{0} s warten","Ждать {0} с","{0}초 대기"],
  "计时已结束": ["計時已結束","དུས་རྫོགས།","Timer finished","計時終了","Minuterie terminée","Temporizador finalizado","Timer beendet","Таймер завершён","타이머 종료"],
  "结束": ["結束","མཇུག་སྒྲིལ།","Finish","終了","Terminer","Terminar","Beenden","Завершить","종료"],
  "再试一次": ["再試一次","བསྐྱར་ཚོད།","Try again","再試行","Réessayer","Reintentar","Erneut versuchen","Повторить","다시 시도"],
  "完成": ["完成","གྲུབ།","Done","完了","Terminé","Hecho","Fertig","Готово","완료"],
  "选择下一位": ["選擇下一位","རྗེས་མ་འདེམས།","Next contact","次の連絡先","Contact suivant","Siguiente contacto","Nächster Kontakt","Далее","다음 연락처"],
  "已选联系人 · {0}": ["已選聯繫人 · {0}","བདམས་པའི་འབྲེལ་མི་ {0}","Selected contact / {0}","選択した連絡先 / {0}","Contact choisi / {0}","Contacto elegido / {0}","Gewählter Kontakt / {0}","Выбран контакт / {0}","선택한 연락처 / {0}"],
  "切换姓名": ["切換姓名","མིང་བརྗེ།","Switch name","名前を切替","Changer de nom","Cambiar nombre","Namen wechseln","Сменить имя","이름 전환"],
  "切换越南语": ["切換越南語","ཝེ་ཐེ་ནམ་ཡི་གེ།","Switch to Vietnamese","ベトナム語へ","Passer au vietnamien","Usar vietnamita","Vietnamesisch","На вьетнамский","베트남어로"],
  "{0} · 示例译文": ["{0} · 示例譯文","{0} / དཔེ་སྒྱུར།","{0} / Sample translation","{0} / 翻訳例","{0} / Exemple traduit","{0} / Traducción de ejemplo","{0} / Beispielübersetzung","{0} / Пример перевода","{0} / 번역 예시"],
  "返回首页": ["返回首頁","མདུན་ངོས་ལོག།","Back home","ホームに戻る","Retour à l’accueil","Volver al inicio","Zur Startseite","На главную","홈으로"],
  "记住密码": ["記住密碼","གསང་ཨང་ཉར།","Remember password","パスワードを記憶","Mémoriser le mot de passe","Recordar contraseña","Passwort merken","Запомнить пароль","비밀번호 저장"],
  "重置密码": ["重置密碼","གསང་ཨང་བསྐྱར་སྒྲིག།","Reset password","パスワードを再設定","Réinitialiser","Restablecer contraseña","Passwort zurücksetzen","Сбросить пароль","비밀번호 재설정"],
  "相机": ["相機","པར་ཆས།","Camera","カメラ","Caméra","Cámara","Kamera","Камера","카메라"],
  "摄影": ["攝影","པར་ལེན།","Photos","写真","Photo","Fotos","Fotos","Фото","사진"],
  "旅行": ["旅行","ཡུལ་སྐོར།","Travel","旅行","Voyage","Viajes","Reise","Поездки","여행"],
  "咖啡": ["咖啡","ཁོ་ཧྥེ།","Coffee","コーヒー","Café","Café","Kaffee","Кофе","커피"],
  "音乐节": ["音樂節","རོལ་དབྱངས་དུས་ཆེན།","Festival","音楽祭","Festival","Festival","Musikfest","Фестиваль","음악제"],
  "自然": ["自然","རང་བྱུང་།","Nature","自然","Nature","Naturaleza","Natur","Природа","자연"],
  "滑雪": ["滑雪","གངས་ཤུད།","Skiing","スキー","Ski","Esquí","Skifahren","Лыжи","스키"],
  "收款": ["收款","དངུལ་ལེན།","Income","入金","Recette","Ingreso","Eingang","Доход","입금"],
  "支出": ["支出","འགྲོ་སོང་།","Expenses","支出","Dépense","Gasto","Ausgabe","Расход","지출"],
  "退款": ["退款","དངུལ་ཕྱིར་སློག།","Refund","返金","Remboursement","Reembolso","Erstattung","Возврат","환불"],
  "提现": ["提現","དངུལ་ལེན།","Withdraw","出金","Retrait","Retirada","Abheben","Снятие","출금"],
  "消费": ["消費","ཉོ་སྒྲུབ།","Purchase","購入","Achat","Compra","Kauf","Покупка","구매"],
  "转账": ["轉賬","དངུལ་སྤོ།","Transfer","振込","Virement","Transferencia","Überweisung","Перевод","송금"],
  "确定": ["確定","གཏན་འཁེལ།","OK","決定","OK","Aceptar","OK","ОК","확인"],
  "暂无内容": ["暫無內容","ནང་དོན་མེད།","No content","内容なし","Aucun contenu","Sin contenido","Kein Inhalt","Нет данных","내용 없음"],
  "下一条": ["下一條","རྗེས་མ།","Next","次へ","Suivant","Siguiente","Weiter","Далее","다음"],
  "第 {0} 条公告 · {1}": ["第 {0} 條公告 · {1}","བརྡ་ཐོ་ {0} / {1}","Notice {0} / {1}","お知らせ {0} / {1}","Annonce {0} / {1}","Aviso {0} / {1}","Mitteilung {0} / {1}","Объявление {0} / {1}","공지 {0} / {1}"]
}
window.jobsTraditional = {"万":"萬","与":"與","专":"專","业":"業","丢":"丟","两":"兩","严":"嚴","个":"個","临":"臨","为":"為","举":"舉","么":"麼","义":"義","乐":"樂","习":"習","书":"書","争":"爭","于":"於","产":"產","亲":"親","仅":"僅","从":"從","仓":"倉","仪":"儀","们":"們","价":"價","优":"優","会":"會","传":"傳","伦":"倫","伪":"偽","体":"體","侧":"側","偿":"償","储":"儲","关":"關","内":"內","册":"冊","写":"寫","农":"農","冲":"衝","决":"決","况":"況","冻":"凍","净":"淨","减":"減","凑":"湊","几":"幾","凭":"憑","击":"擊","刘":"劉","则":"則","创":"創","删":"刪","别":"別","办":"辦","务":"務","动":"動","励":"勵","势":"勢","匀":"勻","区":"區","协":"協","单":"單","占":"佔","卫":"衛","却":"卻","厂":"廠","历":"歷","压":"壓","参":"參","双":"雙","发":"發","变":"變","叠":"疊","叶":"葉","号":"號","后":"後","听":"聽","启":"啓","员":"員","响":"響","唤":"喚","团":"團","围":"圍","国":"國","图":"圖","圆":"圓","场":"場","坏":"壞","块":"塊","声":"聲","壳":"殼","处":"處","备":"備","复":"復","够":"夠","头":"頭","奖":"獎","妈":"媽","学":"學","宁":"寧","实":"實","审":"審","宫":"宮","宽":"寬","宾":"賓","对":"對","寻":"尋","导":"導","将":"將","尔":"爾","尝":"嘗","尽":"盡","层":"層","屉":"屜","属":"屬","帐":"帳","帜":"幟","带":"帶","帧":"幀","帮":"幫","幂":"冪","干":"乾","并":"並","广":"廣","库":"庫","应":"應","废":"廢","开":"開","异":"異","弃":"棄","张":"張","弥":"彌","弹":"彈","强":"強","归":"歸","当":"當","录":"錄","征":"徵","径":"徑","怀":"懷","态":"態","总":"總","恒":"恆","悬":"懸","惯":"慣","战":"戰","户":"戶","扑":"撲","执":"執","扩":"擴","扫":"掃","扰":"擾","抛":"拋","抢":"搶","护":"護","报":"報","担":"擔","拟":"擬","拥":"擁","拦":"攔","拨":"撥","择":"擇","挂":"掛","挡":"擋","损":"損","换":"換","据":"據","携":"攜","摄":"攝","摇":"搖","撑":"撐","敛":"斂","数":"數","断":"斷","无":"無","旧":"舊","时":"時","昵":"暱","显":"顯","晓":"曉","暂":"暫","术":"術","机":"機","杀":"殺","杂":"雜","权":"權","杆":"桿","杠":"槓","条":"條","来":"來","构":"構","栅":"柵","标":"標","栈":"棧","栏":"欄","树":"樹","样":"樣","档":"檔","桥":"橋","桩":"樁","检":"檢","槛":"檻","横":"橫","欢":"歡","残":"殘","毁":"毀","气":"氣","汇":"匯","汉":"漢","没":"沒","泄":"洩","浅":"淺","测":"測","浏":"瀏","温":"溫","湾":"灣","溃":"潰","滚":"滾","滞":"滯","满":"滿","滤":"濾","滥":"濫","滨":"濱","灯":"燈","灵":"靈","点":"點","热":"熱","状":"狀","独":"獨","狱":"獄","献":"獻","环":"環","现":"現","电":"電","画":"畫","盐":"鹽","监":"監","盖":"蓋","盘":"盤","着":"著","码":"碼","础":"礎","确":"確","碍":"礙","禄":"祿","离":"離","种":"種","积":"積","称":"稱","稳":"穩","穷":"窮","窝":"窩","竖":"竪","竞":"競","笔":"筆","筛":"篩","签":"簽","简":"簡","类":"類","紧":"緊","纠":"糾","红":"紅","约":"約","级":"級","纬":"緯","纯":"純","纳":"納","纵":"縱","纹":"紋","线":"線","练":"練","组":"組","细":"細","织":"織","终":"終","绍":"紹","经":"經","绑":"綁","结":"結","绕":"繞","绘":"繪","给":"給","络":"絡","绝":"絕","统":"統","继":"繼","绪":"緒","续":"續","维":"維","绶":"綬","综":"綜","绿":"綠","缀":"綴","缓":"緩","编":"編","缘":"緣","缩":"縮","网":"網","职":"職","联":"聯","肤":"膚","胜":"勝","胶":"膠","脉":"脈","脚":"腳","脱":"脫","舍":"捨","节":"節","苏":"蘇","苹":"蘋","范":"範","荐":"薦","获":"獲","蓝":"藍","虑":"慮","虚":"虛","衔":"銜","补":"補","装":"裝","见":"見","观":"觀","规":"規","视":"視","览":"覽","觉":"覺","触":"觸","计":"計","订":"訂","认":"認","讨":"討","让":"讓","议":"議","讯":"訊","记":"記","许":"許","论":"論","设":"設","访":"訪","证":"證","评":"評","识":"識","诊":"診","词":"詞","译":"譯","试":"試","话":"話","询":"詢","该":"該","详":"詳","语":"語","误":"誤","说":"說","请":"請","诺":"諾","读":"讀","谁":"誰","调":"調","谢":"謝","谱":"譜","贝":"貝","负":"負","贡":"貢","责":"責","败":"敗","账":"賬","质":"質","贴":"貼","费":"費","资":"資","赋":"賦","赖":"賴","赛":"賽","赞":"贊","趋":"趨","跃":"躍","踪":"蹤","车":"車","轨":"軌","转":"轉","轮":"輪","软":"軟","轴":"軸","轻":"輕","载":"載","较":"較","辅":"輔","辑":"輯","输":"輸","辞":"辭","边":"邊","达":"達","迁":"遷","过":"過","运":"運","还":"還","这":"這","进":"進","远":"遠","连":"連","迟":"遲","迹":"跡","适":"適","选":"選","递":"遞","逻":"邏","遗":"遺","邮":"郵","采":"採","释":"釋","鉴":"鑒","针":"針","钟":"鐘","钥":"鑰","钩":"鈎","钮":"鈕","钱":"錢","钳":"鉗","铰":"鉸","银":"銀","铺":"鋪","链":"鏈","销":"銷","锁":"鎖","错":"錯","锚":"錨","键":"鍵","镜":"鏡","长":"長","门":"門","闪":"閃","闭":"閉","问":"問","闰":"閏","闲":"閒","间":"間","闸":"閘","阅":"閱","阈":"閾","队":"隊","阴":"陰","阵":"陣","阶":"階","际":"際","险":"險","随":"隨","隐":"隱","静":"靜","韩":"韓","页":"頁","顶":"頂","项":"項","顺":"順","须":"須","顾":"顧","顿":"頓","预":"預","领":"領","颉":"頡","频":"頻","题":"題","颜":"顏","额":"額","颠":"顛","风":"風","饮":"飲","饰":"飾","饱":"飽","馈":"饋","马":"馬","驱":"驅","驻":"駐","验":"驗","骤":"驟","鲜":"鮮","鸣":"鳴","鸭":"鴨","鸿":"鴻","麦":"麥","黄":"黃","齐":"齊","龄":"齡"}

;
// 组件站共用同一份离线界面词典。站点专有词条和带参数的句子由各自的内容脚本提供。
;(() => {
  'use strict'
  const theme = document.querySelector('header #theme, header select[aria-label="主题"], header .theme select')
  if (!theme || document.querySelector('header #language-choice')) return
  const languages = new Map([
    ['zh-CN', '🇨🇳 简体中文'], ['zh-TW', '🇨🇳 繁體中文'], ['bo', '🇨🇳 བོད་ཡིག'],
    ['en', '🇬🇧 English'], ['ja', '🇯🇵 日本語'], ['fr', '🇫🇷 Français'],
    ['es', '🇪🇸 Español'], ['de', '🇩🇪 Deutsch'], ['ru', '🇷🇺 Русский'], ['ko', '🇰🇷 한국어'],
  ])
  const key = 'jobs-component-language'
  const words = {
    // 繁中、藏文、英文、日文、法文、西班牙文、德文、俄文、韩文
    "数据库与版本": ["資料庫與版本","གཞི་གྲངས་མཛོད་དང་པར་གཞི།","Databases and versions","データベースとバージョン","Bases de données et versions","Bases de datos y versiones","Datenbanken und Versionen","Базы данных и версии","데이터베이스 및 버전"],
    "复制": ["複製","འདྲ་བཤུས།","Copy","コピー","Copier","Copiar","Kopieren","Копировать","복사"],
    "主题": ["主題","མཐོང་སྣང་།","Theme","テーマ","Thème","Tema","Design","Тема","테마"],
    "跟随系统": ["跟隨系統","མ་ལག་ལྟར།","Follow system","システムに合わせる","Selon le système","Según el sistema","Wie im System","Как в системе","시스템 설정 따르기"],
    "白天": ["淺色","ཉིན་མོ།","Light","ライト","Clair","Claro","Hell","Светлая","밝게"],
    "黑夜": ["深色","མཚན་མོ།","Dark","ダーク","Sombre","Oscuro","Dunkel","Тёмная","어둡게"],
    "回到顶部": ["回到頂部","ཐོག་ལ་ལོག","Back to top","ページ上部へ","Retour en haut","Volver arriba","Nach oben","В начало","맨 위로"],
    "媒体九宫格": ["媒體九宮格","སྨྱན་སྦྱོར་དྲ་མིག","Media grid","メディアグリッド","Grille de médias","Cuadrícula multimedia","Medienraster","Сетка медиафайлов","미디어 그리드"],
    "到底部": ["到頁底","མཇུག་ཏུ་འགྲོ།","Go to bottom","ページ下部へ","Aller en bas","Ir al final","Nach unten","В конец","맨 아래로"],
    "登录": ["登錄","ནང་འཛུལ་བྱེད་","Log In","ログインする","Se connecter","Iniciar sesión","Anmelden","Войти","로그인"],
    "二维码与条形码": ["QR 碼與條碼","QR ཨང་དང་ཐིག་ཨང་།","QR codes and barcodes","QR コードとバーコード","QR codes et codes-barres","Códigos QR y de barras","QR- und Barcodes","QR- и штрихкоды","QR 코드 및 바코드"],
    "相册": ["相簿","པར་དེབ།","Photo library","写真ライブラリ","Photothèque","Galería","Galerie","Галерея","앨범"],
    "开始": ["開始","འགོ་འཛུགས།","Start","開始","Démarrer","Iniciar","Starten","Начать","시작"],
    "注册": ["註冊","ཐོ་འགོད།","Register","新規登録","S’inscrire","Registrarse","Registrieren","Регистрация","회원 가입"],
    "读取": ["讀取","ཀློག","Read","読み込む","Lire","Leer","Lesen","Прочитать","읽기"],
    "置顶": ["置頂","སྟེང་མཐར་འཇོག","Pin","上部に固定","Épingler en haut","Fijar arriba","Oben anheften","Закрепить сверху","상단 고정"],
    "重复确认": ["重複確認","བསྐྱར་ངེས་གཏན།","Confirm twice","2 回確認","Confirmer deux fois","Confirmar dos veces","Zweimal bestätigen","Подтвердить дважды","두 번 확인"],
    "暂停": ["暫停","མཚམས་འཇོག","Pause","一時停止","Pause","Pausar","Pause","Пауза","일시 정지"],
    "语言": ["語言","སྐད་ཡིག","Language","言語","Langue","Idioma","Sprache","Язык","언어"],
    "重置": ["重置","སླར་སྒྲིག","Reset","リセット","Réinitialiser","Restablecer","Zurücksetzen","Сбросить","초기화"],
    "取消": ["取消","འདོར་བ།","Cancel","キャンセル","Annuler","Cancelar","Abbrechen","Отмена","취소"],
    "预览": ["預覽","སྔོན་ལྟ།","Preview","プレビュー","Aperçu","Vista previa","Vorschau","Предпросмотр","미리보기"],
    "返回": ["返回","ཕྱིར་ལོག","Back","戻る","Retour","Atrás","Zurück","Назад","뒤로"],
    "下一页": ["下一頁","ཤོག་ངོས་རྗེས་མ།","Next","次へ","Suivant","Siguiente","Weiter","Вперёд","다음"],
    "上一页": ["上一頁","ཤོག་ངོས་སྔ་མ།","Previous","前へ","Précédent","Anterior","Zurück","Назад","이전"],
    "关闭": ["關閉","ཁ་རྒྱག","Close","閉じる","Fermer","Cerrar","Schließen","Закрыть","닫기"],
    "复制失败": ["複製失敗","འདྲ་བཤུས་བྱེད་མ་ཐུབ།","Copy failed","コピーできませんでした","Échec de la copie","No se pudo copiar","Kopieren fehlgeschlagen","Не удалось скопировать","복사 실패"],
    "示例": ["範例","དཔེ་མཚོན།","Example","例","Exemple","Ejemplo","Beispiel","Пример","예시"],
    "删除": ["刪除","སུབ་པ།","Delete","削除","Supprimer","Eliminar","Löschen","Удалить","삭제"],
    "搜索": ["搜尋","འཚོལ།","Search","検索","Rechercher","Buscar","Suchen","Поиск","검색"],
    "选择": ["選取","འདེམས།","Select","選択","Sélectionner","Seleccionar","Auswählen","Выбрать","선택"],
    "保存": ["保存","ཉར་ཚགས།","Save","保存","Enregistrer","Guardar","Speichern","Сохранить","저장"],
    "接入示例": ["接入範例","སྦྲེལ་མཐུད་དཔེ་གཞི།","Integration examples","導入例","Exemples d’intégration","Ejemplos de integración","Integrationsbeispiele","Примеры интеграции","연동 예제"],
    "组件目录": ["元件目錄","གྲུབ་ཆའི་དཀར་ཆག","Component catalog","コンポーネント一覧","Catalogue des composants","Catálogo de componentes","Komponentenkatalog","Каталог компонентов","구성 요소 목록"],
    "架构与流程": ["架構與流程","སྒྲོམ་གཞི་དང་རྒྱུད་རིམ།","Architecture and flow","構成とフロー","Architecture et flux","Arquitectura y flujo","Architektur und Ablauf","Архитектура и процессы","구조와 흐름"],
    "工程评分": ["工程評分","ལས་གཞིའི་སྐར་གྲངས།","Project score","プロジェクト評価","Note du projet","Puntuación del proyecto","Projektbewertung","Оценка проекта","프로젝트 평가"],
    "适用环境": ["適用環境","འོས་འཚམ་ཁོར་ཡུག","Requirements","動作環境","Prérequis","Requisitos","Voraussetzungen","Требования","요구 사항"],
    "放大": ["放大","ཆེར་གཏོང་།","Zoom in","拡大","Agrandir","Ampliar","Vergrößern","Увеличить","확대"],
    "缩小": ["縮小","ཆུང་དུ་གཏོང་།","Zoom out","縮小","Réduire","Reducir","Verkleinern","Уменьшить","축소"],
    "搜索组件": ["搜尋元件","གྲུབ་ཆ་འཚོལ།","Search components","コンポーネントを検索","Rechercher un composant","Buscar componentes","Komponenten suchen","Поиск компонентов","구성 요소 검색"],
    "Mermaid 源码": ["Mermaid 原始碼","Mermaid ཁུངས་ཨང་།","Mermaid source","Mermaid ソース","Source Mermaid","Código Mermaid","Mermaid-Quelltext","Исходный код Mermaid","Mermaid 소스"],
    "全部": ["全部","ཚང་མ།","All","すべて","Tout","Todo","Alle","Все","전체"],
    "组件版本": ["元件版本","གྲུབ་ཆའི་པར་གཞི།","Component version","バージョン","Version du composant","Versión del componente","Komponentenversion","Версия компонента","구성 요소 버전"],
    "关键流程": ["關鍵流程","གཙོ་བོའི་བརྒྱུད་རིམ།","Key flow","主な処理","Flux principal","Flujo principal","Kernablauf","Основной процесс","주요 흐름"],
    "清空筛选": ["清除篩選","འདེམས་སེལ་གཙང་སེལ།","Clear filters","絞り込みを解除","Effacer les filtres","Borrar filtros","Filter löschen","Сбросить фильтры","필터 초기화"],
    "数据与网络": ["資料與網路","གཞི་གྲངས་དང་དྲ་བ།","Data and networking","データと通信","Données et réseau","Datos y red","Daten und Netzwerk","Данные и сеть","데이터 및 네트워크"],
    "调用示例": ["呼叫範例","འབོད་སྤྱོད་དཔེ་གཞི།","Usage example","呼び出し例","Exemple d’appel","Ejemplo de uso","Aufrufbeispiel","Пример вызова","호출 예제"],
    "和": ["和","དང་།","and","と","et","y","und","и","및"],
    "上一项": ["上一項","གོང་མ།","Previous item","前の項目","Élément précédent","Anterior","Voriger Eintrag","Предыдущий элемент","이전 항목"],
    "下一项": ["下一項","རྗེས་མ།","Next item","次の項目","Élément suivant","Siguiente","Nächster Eintrag","Следующий элемент","다음 항목"],
    "统计概览": ["統計概覽","བསྡོམས་རྩིས་སྤྱི་བཤད།","Overview","統計概要","Vue d’ensemble","Resumen","Überblick","Обзор","통계 개요"],
    "收录说明": ["收錄說明","བསྡུ་རུབ་གསལ་བཤད།","Scope","収録範囲","Périmètre","Alcance","Umfang","Состав каталога","수록 범위"],
    "全部组件": ["全部元件","གྲུབ་ཆ་ཚང་མ།","All components","すべてのコンポーネント","Tous les composants","Todos los componentes","Alle Komponenten","Все компоненты","모든 구성 요소"],
    "按用途筛选": ["依用途篩選","བེད་སྤྱོད་ལྟར་འདེམས།","Filter by purpose","用途で絞り込み","Filtrer par usage","Filtrar por uso","Nach Zweck filtern","По назначению","용도별 필터"],
    "名称 A–Z": ["名稱 A–Z","མིང་ A–Z","Name A–Z","名前 A–Z","Nom A–Z","Nombre A–Z","Name A–Z","Имя A–Z","이름 A–Z"],
    "名称 Z–A": ["名稱 Z–A","མིང་ Z–A","Name Z–A","名前 Z–A","Nom Z–A","Nombre Z–A","Name Z–A","Имя Z–A","이름 Z–A"],
    "没有匹配的组件": ["沒有相符的元件","མཐུན་པའི་གྲུབ་ཆ་མི་འདུག","No matching components","該当なし","Aucun composant trouvé","Sin coincidencias","Keine Treffer","Ничего не найдено","일치하는 구성 요소 없음"],
    "试试其他关键词，或清除当前筛选条件。": ["請試試其他關鍵字，或清除篩選。","ཚིག་གཞན་འཚོལ་བའམ་འདེམས་སེལ་གསུབ།","Try another keyword or clear the filters.","別の語句を試すか、絞り込みを解除してください。","Modifiez la recherche ou effacez les filtres.","Prueba otra palabra o borra los filtros.","Anderen Suchbegriff wählen oder Filter löschen.","Измените запрос или сбросьте фильтры.","검색어를 바꾸거나 필터를 지우세요."],
    "显示全部": ["顯示全部","ཚང་མ་སྟོན།","Show all","すべて表示","Tout afficher","Mostrar todo","Alle anzeigen","Показать все","모두 표시"],
    "组件来源": ["元件來源","གྲུབ་ཆའི་ཁུངས།","Component source","提供元","Origine des composants","Origen de componentes","Komponentenquelle","Источник компонентов","구성 요소 출처"],
    "目录 README": ["目錄 README","དཀར་ཆག README","Catalog README","一覧 README","README du catalogue","README del catálogo","Katalog-README","README каталога","목록 README"],
    "页内导航": ["頁內導覽","ཤོག་ངོས་དཀར་ཆག","On this page","ページ内目次","Sur cette page","En esta página","Auf dieser Seite","На этой странице","페이지 목차"],
    "功能分类分布": ["功能分類分佈","བྱེད་ནུས་དབྱེ་བ།","Components by category","機能別の内訳","Répartition par catégorie","Distribución por categoría","Nach Kategorie","Распределение по категориям","기능별 분포"],
    "搜索名称、用途或依赖": ["搜尋名稱、用途或依賴","མིང་དང་བེད་སྤྱོད་དམ་བརྟེན་ཆ་འཚོལ།","Search name, purpose or dependency","名前・用途・依存関係で検索","Nom, usage ou dépendance","Nombre, uso o dependencia","Name, Zweck oder Abhängigkeit","Имя, назначение или зависимость","이름, 용도 또는 종속성 검색"],
    "排序方式": ["排序方式","རིམ་སྒྲིག་ཐབས།","Sort by","並べ替え","Trier par","Ordenar por","Sortieren nach","Сортировка","정렬 기준"],
    "卡片视图": ["卡片檢視","བྱང་བུ།","Card view","カード表示","Cartes","Tarjetas","Kartenansicht","Карточки","카드 보기"],
    "列表视图": ["清單檢視","ཐོ་གཞུང་།","List view","リスト表示","Liste","Lista","Listenansicht","Список","목록 보기"],
    "直接依赖": ["直接依賴","ཐད་ཀར་བརྟེན་ཆ།","Direct dependencies","直接依存","Dépendances directes","Dependencias directas","Direkte Abhängigkeiten","Прямые зависимости","직접 종속성"],
    "模块依赖": ["模組依賴","ལྷུ་ལག་བརྟེན་ཆ།","Module dependencies","モジュール依存関係","Dépendances des modules","Dependencias del módulo","Modulabhängigkeiten","Зависимости модуля","모듈 종속성"],
    "复验命令": ["複驗指令","ཡང་བསྐྱར་ཞིབ་བཤེར་བཀའ།","Retest commands","再検証コマンド","Commandes de vérification","Comandos de verificación","Prüfbefehle","Команды проверки","재검증 명령어"],
    "左滑": ["向左滑動","གཡོན་དུ་འདྲུད།","Swipe left","左にスワイプ","Balayer à gauche","Deslizar a la izquierda","Nach links wischen","Смахнуть влево","왼쪽으로 밀기"],
    "重开": ["重新開啟","ཡང་བསྐྱར་ཁ་ཕྱེ།","Reopen","再度開く","Rouvrir","Reabrir","Erneut öffnen","Открыть заново","다시 열기"],
    "已复制": ["已複製","བཤུས་ཟིན།","Copied","コピーしました","Copié","Copiado","Kopiert","Скопировано","복사됨"],
    "请手动复制": ["請手動複製","ལག་བཤུས་བྱེད་རོགས།","Copy manually","手動でコピー","Copier manuellement","Copiar manualmente","Manuell kopieren","Скопируйте вручную","직접 복사하세요"],
    "查看源码": ["檢視原始碼","ཁུངས་ཨང་ལ་ལྟ།","View source","ソースを見る","Voir le code","Ver código","Quelltext anzeigen","Исходный код","소스 보기"],
    "调用顺序": ["呼叫順序","འབོད་སྤྱོད་རིམ་པ།","Call sequence","呼び出し順","Ordre des appels","Secuencia de llamadas","Aufrufreihenfolge","Порядок вызовов","호출 순서"],
    "登录与注册": ["登入與註冊","ནང་འཛུལ་དང་ཐོ་འགོད།","Sign-in and registration","ログインと登録","Connexion et inscription","Acceso y registro","Anmeldung und Registrierung","Вход и регистрация","로그인 및 가입"],
    "计时器": ["計時器","དུས་ཚོད་འཇལ་ཆས།","Timer","タイマー","Minuteur","Temporizador","Timer","Таймер","타이머"],
    "确认": ["確認","གཏན་འཁེལ།","Confirm","確認","Confirmer","Confirmar","Bestätigen","Подтвердить","확인"],
    "高对比": ["高對比","ཁ་དོག་ཁྱད་པར་ཆེན་པོ།","High contrast","高コントラスト","Contraste élevé","Alto contraste","Hoher Kontrast","Высокая контрастность","고대비"],
    "浅色": ["淺色","ཉིན་མོ།","Light","ライト","Clair","Claro","Hell","Светлая","밝게"],
    "深色": ["深色","མཚན་མོ།","Dark","ダーク","Sombre","Oscuro","Dunkel","Тёмная","어둡게"],
    "回到页首": ["回到頂部","ཐོག་ལ་ལོག","Back to top","ページ上部へ","Retour en haut","Volver arriba","Nach oben","В начало","맨 위로"],
    "去页尾": ["到頁底","མཇུག་ཏུ་འགྲོ།","Go to bottom","ページ下部へ","Aller en bas","Ir al final","Nach unten","В конец","맨 아래로"],
    "复位": ["重置","སླར་སྒྲིག","Reset","リセット","Réinitialiser","Restablecer","Zurücksetzen","Сбросить","초기화"],
    "切换主题": ["主題","མཐོང་སྣང་།","Theme","テーマ","Thème","Tema","Design","Тема","테마"],
    "未找到组件": ["沒有相符的元件","མཐུན་པའི་གྲུབ་ཆ་མི་འདུག","No matching components","該当なし","Aucun composant trouvé","Sin coincidencias","Keine Treffer","Ничего не найдено","일치하는 구성 요소 없음"],
    "返回顶部": ["回到頂部","ཐོག་ལ་ལོག","Back to top","ページ上部へ","Retour en haut","Volver arriba","Nach oben","В начало","맨 위로"],
    "页首": ["回到頂部","ཐོག་ལ་ལོག","Back to top","ページ上部へ","Retour en haut","Volver arriba","Nach oben","В начало","맨 위로"],
    "页尾": ["到頁底","མཇུག་ཏུ་འགྲོ།","Go to bottom","ページ下部へ","Aller en bas","Ir al final","Nach unten","В конец","맨 아래로"],
    "与": ["和","དང་།","and","と","et","y","und","и","및"],
    "查看代码": ["檢視原始碼","ཁུངས་ཨང་ལ་ལྟ།","View source","ソースを見る","Voir le code","Ver código","Quelltext anzeigen","Исходный код","소스 보기"],
    "页面导航": ["頁內導覽","ཤོག་ངོས་དཀར་ཆག","On this page","ページ内目次","Sur cette page","En esta página","Auf dieser Seite","На этой странице","페이지 목차"],
    "本页目录": ["頁內導覽","ཤོག་ངོས་དཀར་ཆག","On this page","ページ内目次","Sur cette page","En esta página","Auf dieser Seite","На этой странице","페이지 목차"],
    ...window.jobsSiteWords,
  }
  const patterns = []
  for (const [source, row] of Object.entries(words)) {
    if (!/\{\d+\}/.test(source)) continue
    const order = []
    const pattern = source.split(/(\{\d+\})/).map(part => {
      if (!/^\{\d+\}$/.test(part)) return part.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')
      order.push(part)
      return '(.+?)'
    }).join('')
    patterns.push({ test: new RegExp('^' + pattern + '$'), order, row })
  }
  const codes = [...languages.keys()]
  let locale, column
  function systemLanguage() {
    for (const entry of navigator.languages?.length ? navigator.languages : [navigator.language]) {
      const tag = entry.toLowerCase().replaceAll('_', '-')
      const base = tag.split('-')[0]
      if (base === 'zh') return /^zh-(hant|tw|hk|mo)(-|$)/.test(tag) ? 'zh-TW' : 'zh-CN'
      if (languages.has(base)) return base
    }
    return 'zh-CN'
  }
  function translate(source) {
    if (column < 0 || typeof source !== 'string') return source
    if (Object.hasOwn(words, source)) return words[source][column] || source
    if (!/[\u3400-\u9fff]/.test(source)) return source
    for (const { test, row, order } of patterns) {
      const match = test.exec(source)
      if (!match || !row[column]) continue
      return row[column].replace(/\{\d+\}/g, token => {
        const value = match[order.indexOf(token) + 1]
        return Object.hasOwn(words, value) ? words[value][column] || value : value
      })
    }
    if (locale === 'zh-TW' && window.jobsTraditional) {
      return window.jobsTraditional[source] || source.replace(/[\u3400-\u9fff]/g, ch => window.jobsTraditional[ch] || ch)
    }
    return source
  }
  window.jobsTranslate = translate
  const style = document.createElement('style')
  style.textContent = `
    header .site-preferences{display:inline-flex;flex:none;gap:8px;align-items:center;justify-self:end;white-space:nowrap}
    header .site-preferences label.site-choice{box-sizing:border-box;display:inline-flex;position:relative;align-items:center;justify-content:center;gap:7px;flex:none;margin:0;padding:0 10px;width:auto;height:40px;min-height:0;border:1px solid var(--line,currentColor);border-radius:9px;background:var(--panel,transparent);color:inherit;font:600 14px/1.3 system-ui,sans-serif;cursor:pointer}
    header .site-preferences .site-choice::before,header .site-preferences .site-choice::after{content:none}
    header .site-preferences .site-choice svg{width:18px;height:18px;flex:none;color:var(--accent,currentColor);pointer-events:none}
    header .site-preferences .site-choice .site-caption{display:inline;font:inherit;white-space:nowrap;pointer-events:none}
    header .site-preferences .site-choice .site-arrow{display:block;width:6px;height:6px;transform:rotate(45deg);margin:-3px 2px 0;border:solid currentColor;border-width:0 1.5px 1.5px 0}
    header .site-preferences label.site-choice select{display:block;position:absolute;inset:0;opacity:0;cursor:pointer;width:100%;height:100%;max-width:none;min-height:0;min-width:0;margin:0;padding:0;border:0;outline:0;font:16px system-ui,sans-serif}
    header .site-preferences label.site-choice:is(:hover,:focus-within){border-color:var(--accent,currentColor)}
    header .site-preferences label.site-choice:has(:focus-visible){outline:2px solid var(--accent,currentColor);outline-offset:2px;box-shadow:none}
    @media(max-width:1050px){header .site-preferences .site-theme :is(.site-caption,.site-arrow){display:none}}
    @media(max-width:720px){header .site-preferences {gap:6px}header .site-preferences label.site-choice{width:40px;padding:0}header .site-preferences .site-choice :is(.site-caption,.site-arrow){display:none}}
    @media(forced-colors:active){header .site-preferences label.site-choice:focus-within{outline:2px solid Highlight}}
    @media(prefers-reduced-motion:no-preference){header .site-preferences label.site-choice{transition:border-color .15s ease-out}}
    @supports (appearance:base-select) and selector(::picker(select)){
      header .site-preferences .site-choice select,header .site-preferences .site-choice select::picker(select){appearance:base-select}
      header .site-preferences label.site-choice select{opacity:1;font-size:0;color:transparent;background:none;outline:0;box-shadow:none}
      header .site-preferences .site-choice select::picker-icon{display:none}
      header .site-preferences .site-choice select::picker(select){
        inset:auto;top:anchor(bottom);right:anchor(right);margin:0;position-try-fallbacks:none;
        min-width:min(208px,calc(100vw - 88px));max-width:calc(100vw - 20px);max-height:min(70dvh,510px);overflow:auto;overscroll-behavior:contain;
        border:1px solid var(--line,ButtonBorder);border-radius:10px;background:var(--panel,Canvas);color:var(--ink,CanvasText);padding:5px;
        clip-path:inset(0 0 100%);transition:clip-path .14s ease-in,display .14s allow-discrete,overlay .14s allow-discrete
      }
      header .site-preferences .site-choice select::picker(select):popover-open{clip-path:inset(0);transition-timing-function:ease-out}
      @starting-style{header .site-preferences .site-choice select::picker(select):popover-open{clip-path:inset(0 0 100%)}}
      header .site-preferences .site-choice option{font:15px/1.45 system-ui,"Kailasa","Noto Sans Tibetan",sans-serif;color:var(--ink,CanvasText);border-radius:6px;padding:7px 10px;min-height:40px}
      header .site-preferences .site-choice option:checked{background:color-mix(in srgb,currentColor 11%,transparent);font-weight:650}
      header .site-preferences .site-choice option:is(:hover,:focus-visible){background:color-mix(in srgb,currentColor 17%,transparent)}
      @media(max-width:380px){
        header .site-preferences .site-theme select::picker(select){max-width:calc(100vw - 88px)}
        header .site-preferences .site-choice option{white-space:normal;overflow-wrap:anywhere}
      }
      @media(prefers-reduced-motion:reduce){header .site-preferences .site-choice select::picker(select){transition:none}}
    }
  `
  document.head.append(style)
  const language = document.createElement('select')
  language.id = 'language-choice'
  language.add(new Option('跟随系统', 'system'))
  for (const [code, name] of languages) {
    const option = new Option(name, code)
    option.lang = code
    language.add(option)
  }
  const pair = document.createElement('span')
  pair.className = 'site-preferences'
  pair.translate = false
  const previous = theme.closest('label') || theme
  previous.replaceWith(pair)
  // 移动原生控件，保留已有事件、键盘操作及宿主的主题存储逻辑。
  function choice(select, kind, shape) {
    const label = document.createElement('label')
    label.className = 'site-choice site-' + kind + (select === theme ? ' theme' : '')
    label.innerHTML = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><circle cx="12" cy="12" r="9"/>' + shape + '</svg><span class="site-caption" aria-hidden="true"></span><i class="site-arrow" aria-hidden="true"></i>'
    label.append(select)
    pair.append(label)
    return label.querySelector('.site-caption')
  }
  const mode = choice(theme, 'theme', '<path fill="currentColor" d="M12 3a9 9 0 0 1 0 18Z"/>')
  const name = choice(language, 'language', '<ellipse cx="12" cy="12" rx="4" ry="9"/><path d="M3 12h18"/>')
  const attributes = ['aria-label', 'title', 'placeholder', 'alt', 'aria-description', 'aria-valuetext']
  const ignore = 'pre,code,kbd,samp,script,style,textarea,svg,.mermaid,[translate="no"],[data-no-i18n]'
  const cache = new WeakMap()
  // 只记录文本节点及属性的原文。切换时保留筛选、焦点、折叠状态和演示对象。
  function localize(node, attr) {
    const current = attr ? node.getAttribute(attr) : node.data
    if (!current?.trim()) return
    const state = cache.get(node) || new Map()
    const saved = state.get(attr)
    const source = saved?.rendered === current ? saved.source : current
    const key = source.trim()
    const value = translate(key)
    if (value === key && !saved) return
    const rendered = source.replace(key, () => value)
    state.set(attr, { source, rendered })
    cache.set(node, state)
    if (current === rendered) return
    if (attr) node.setAttribute(attr, rendered)
    else node.data = rendered
  }
  function walk(node) {
    if (node.nodeType === Node.TEXT_NODE) return localize(node)
    if (node.nodeType !== Node.ELEMENT_NODE || node.matches(ignore)) return
    for (const attr of attributes) if (node.hasAttribute(attr)) localize(node, attr)
    for (const child of node.childNodes) walk(child)
  }
  const observer = new MutationObserver(records => {
    for (const record of records) {
      const parent = record.target.nodeType === Node.TEXT_NODE ? record.target.parentElement : record.target
      if (!parent?.isConnected || parent.closest(ignore)) continue
      if (record.type === 'attributes') localize(record.target, record.attributeName)
      else if (record.type === 'characterData') localize(record.target)
      else for (const node of record.addedNodes) walk(node)
    }
  })
  function captions() {
    mode.textContent = theme.selectedOptions[0]?.textContent || translate('跟随系统')
    name.textContent = languages.get(locale).split(' ').slice(1).join(' ')
    theme.parentNode.title = translate('切换主题') + '/' + mode.textContent
    language.parentNode.title = translate('语言') + '/' + language.selectedOptions[0].textContent
  }
  function apply() {
    locale = language.value === 'system' ? systemLanguage() : language.value
    column = codes.indexOf(locale) - 1
    document.documentElement.lang = locale
    observer.disconnect()
    language.setAttribute('aria-label', translate('语言'))
    theme.setAttribute('aria-label', translate('切换主题'))
    language.options[0].textContent = '🌐 ' + translate('跟随系统')
    for (const option of theme.options) {
      option.textContent = translate(({light:'白天', dark:'黑夜'})[option.value] || '跟随系统')
    }
    captions()
    walk(document.querySelector('title') || document.head)
    const description = document.querySelector('meta[name="description"]')
    if (description) localize(description, 'content')
    walk(document.body)
    observer.observe(document.body, { subtree:true, childList:true, characterData:true, attributeFilter:attributes })
    window.dispatchEvent(new CustomEvent('jobs-site-language', { detail:locale }))
  }
  function restore(value) {
    language.value = languages.has(value) ? value : 'system'
    apply()
  }
  theme.addEventListener('change', captions)
  language.addEventListener('change', () => {
    try { localStorage.setItem(key, language.value) } catch {}
    apply()
  })
  window.addEventListener('languagechange', () => { if (language.value === 'system') apply() })
  window.addEventListener('storage', event => {
    if (event.key === key || event.key === null) restore(event.newValue)
  })
  let saved
  try { saved = localStorage.getItem(key) } catch {}
  restore(saved)
})()
