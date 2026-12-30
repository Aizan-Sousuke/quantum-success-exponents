// Run with Node. No external dependencies. These finite checks accompany the proofs.
import assert from 'node:assert/strict';
const sum = a => a.reduce((s,t)=>s+t,0), log = Math.log2;
const H = ps => sum(ps.map(p=>p>0?-p*log(p):0));
const h = p => H([p,1-p]);
function near(x,y,tol=2e-10){assert.ok(Math.abs(x-y)<=tol, x+" vs "+y)}
function le(x,y){assert.ok(x<=y+2e-10, x+" > "+y)}
function ent(db,cols){
  const dist=new Map();
  for(const obj of db){
    const key=cols.map(c=>obj[c]).join("/");
    dist.set(key,(dist.get(key)??0)+obj.p)
  }
  return H([...dist.values()]);
}
function hc(db,keys,given){return ent(db,[...given,...keys])-ent(db,given)}
const cube = Array.from({length:16},(_,i)=>i).filter(i=>i!==1&&i!==3)
  .map(i=>({x1:i>>3,y1:(i>>2)&1,x2:(i>>1)&1,y2:i&1,p:1/14}));
const nats = Math.LN2, D = Math.log(16/14);
const b=[1-hc(cube,['x1'],['y1','y2']),1-hc(cube,['x2'],['y1','y2','x1'])].map(x=>x*nats);
const a=[1-hc(cube,['y1'],['x1','x2','y2']),1-hc(cube,['y2'],['x1','x2'])].map(x=>x*nats);
near(sum(a),D-(2-ent(cube,['x1','x2']))*nats);
near(sum(b),D-(2-ent(cube,['y1','y2']))*nats);
le(sum(a)+sum(b),2*D);
const other = nats*(8-hc(cube,['x1','y1'],['y2'])-hc(cube,['x2','y2'],['x1','y1'])
  -hc(cube,['x1','y1'],['x2','y2'])-hc(cube,['x2','y2'],['x1']));
near(other,.3698769502951469);
console.log('Ordered increments (nats)',{a,b,total:sum(a)+sum(b),bound:2*D,other});
// Lambda = (y,b), with the common y tag already restricted to its matching subspace.
// Conditional Bell density is the partial trace over the other half of the pair.
const range = n=>Array.from({length:n},(_,i)=>i);
function bell(x){return range(4).map(i=>range(4).map(j=>
  (i%2===j%2)?(-1)**(x*(i%2)*((i>>1)+(j>>1)))/4:0))}
const ev=(rho,v)=>sum(v.map((x,i)=>x*sum(v.map((y,j)=>y*rho[i][j]))));
const basis=[[1,0,1,0],[1,0,-1,0],[0,1,0,1],[0,1,0,-1]].map(v=>v.map(x=>x/Math.SQRT2));
const s0=basis.map(v=>ev(bell(0),v)), s1=basis.map(v=>ev(bell(1),v));
const mix=s0.map((x,i)=>(x+s1[i])/2);
near(H(mix)-(H(s0)+H(s1))/2,.5);
near(bell(0)[1][3],.25);near(bell(1)[1][3],-.25);
const z=sum(range(4).map(i=>sum([0,1].map(j=>((i&&j)?0:.5)))))/4;
near(z,5/8);
console.log('Bell reference spectrum',mix,'squared norm of projection example',z);
// A real, noncommuting two-dimensional example with a correlated full-support law.
const I=[1,0,0,1], sigma=[.5,0,0,.5];
function mul([a,b,c,d],[e,f,g,h]){return [a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h]}
const transpose=([a,b,c,d])=>[a,c,b,d],tr=u=>u[0]+u[3];
function E(x,z){
  const s=x===0?.77:.51,t=x===0?.15:-.72,sgn=z===1?1:-1;
  return [(1+s*sgn)/2,t*sgn/2,t*sgn/2,(1-s*sgn)/2];
}
const run=(rho,K)=>tr(mul(mul(K,rho),transpose(K)));
const resp=[ [.91,.08,.08,.09],[.55,.42,.42,.45],[.3,-.31,-.31,.7],[.13,.1,.1,.87] ];
for(const r of resp){near(tr(r),1);le(r[1]**2,r[0]*r[3])}
assert.ok(Math.abs(mul(E(0,1),E(1,1))[1]-mul(E(1,1),E(0,1))[1])>.1)
const tag=y=>y>>1, f=(x,y)=>x?(y&1):tag(y);
const py=[.18,.32,.21,.29],px=(x,d)=>x?(d?.83:.27):(d?.17:.73);
const mu=range(4).flatMap(y=>[0,1].map(x=>({x,y,d:tag(y),z:f(x,y),p:py[y]*px(x,tag(y))})));
const guess=(x,z,d)=>sum(mu.filter(o=>o.x===x&&o.z===z&&o.d===d).map(o=>o.p))/
  sum(mu.filter(o=>o.x===x&&o.z===z).map(o=>o.p));
const orig=sum(mu.map(({x,y,p,z})=>p*tr(mul(resp[y],E(x,z)))));
const bit=(mask,j)=>(mask>>j)&1;
for(let k=1;k<=6;k++){
  const rows=[];
  for(let m=0;m<2**k;m++){
    for(let y=0;y<4;y++){
      const d=tag(y),x0=bit(m,0), z=f(x0,y);
      let K=I,p=py[y],ans=0;
      for(let j=0;j<k;j++){
        const x=bit(m,j), zz=f(x,y);
        K=mul(E(x,zz),K);p*=px(x,d);ans+=zz<<j;
      }
      const ok=run(resp[y],K), ell=run(sigma,K);
      le(ok,2*ell);
      const l1=sum([0,1].map(u=>run(sigma,E(x0,u))*guess(x0,u,d)));
      rows.push({m,y,d,x0,z,ans,prob:p,ok,ell,l1,p:p*ok});
    }
    for(const d of [0,1]){
      const unique=new Map(rows.filter(o=>o.m===m&&o.d===d).map(o=>[o.ans,o]));
      le(sum([...unique.values()].map(o=>o.ell*guess(o.x0,o.z,d))),unique.values().next().value.l1);
    }
  }
  const w=sum(rows.map(o=>o.p)); le(orig**(2*k),w);
  for(const o of rows)o.p/=w;
  le(sum(rows.map(o=>o.p*log(o.p/o.prob))),-log(w));
  const penalty=sum(rows.map(o=>-o.p*log(guess(o.x0,o.z,o.d))));
  const lhs=hc(rows,['ans'],['m','d'])+hc(rows,['d'],['x0']);
  le(lhs,1-log(w)+penalty);
  // Verify the grouped likelihood at each C before averaging.
  for(const o of rows){
    const cell=rows.filter(r=>r.m===o.m&&r.d===o.d), group=cell.filter(r=>r.ans===o.ans);
    const pc=sum(cell.map(r=>r.prob)), qc=sum(cell.map(r=>r.p));
    const p0=sum(group.map(r=>r.prob))/pc, qa=sum(group.map(r=>r.p))/qc;
    le(qa*(qc*w/pc),2*p0*o.ell);
  }
  console.log('Instrument',k,'w',w.toFixed(7),'Jensen lower bound',(orig**(2*k)).toFixed(7),'table and label',lhs.toFixed(7));
}
// The price of restricting all test rows to the same surprisal interval.
let seed=190921;
const random=()=>((seed=(Math.imul(1664525,seed)+1013904223)>>>0)/2**32);
for(let trial=0;trial<2000;trial++){
  const k=2+(trial%33),lambda=k**(-.5),ps=range(k).map(()=>random()**3),s=sum(ps);
  const miss=ps.filter(p=>p>=lambda).length/k*ps.reduce((a,b)=>a*(1-b),1);
  le(miss,s*Math.exp(-s)/(k*lambda));le(miss,1/(Math.E*k*lambda));
  const count=4+trial%9;
  let pp=range(count).map(()=>random()**5+.0000001);
  pp=pp.map(p=>p/sum(pp));
  const hit=pp.map(()=>random()**4),acc=sum(pp.map((p,i)=>p*hit[i])),q=pp.map((p,i)=>p*hit[i]/acc);
  const cost=sum(q.map((p,i)=>p*log(p/pp[i])));
  le(cost,-log(acc));
  const ce=sum(q.map((p,i)=>-p*log(pp[i])));
  le(ce,log(count)-log(acc));
  // Each row within the same bin contributes log(1 / P(bin)) relative to independent rows.
  near(sum(q.map((p,i)=>p*(log(p)-k*log(pp[i])))),cost+(k-1)*ce);
}
for(let i=1;i<=500;i++){
  const e=i/501;
  assert.ok(7*e/8+Math.log(1-e/4)>0);
  const c=1+random(),L=random()*3,n=200;
  const m=Math.floor(c*n/(8*(1+L)));
  le(4*m*L+4*m*7*e/8,c*n/2);
}
const alpha=2-Math.sqrt(2);
near((2*h(alpha)+1+alpha)/2,log(2+Math.sqrt(2)));
assert.ok(h(3/8)>h(1/4));
const edges=range(9).filter(e=>Math.floor(e/3)!==e%3);
let area=0;
for(let u=1;u<4;u++)for(let v=1;v<64;v++){
  const subset=edges.filter((_,j)=>bit(v,j)),active=[0,1].filter(x=>bit(u,x));
  if(active.every(x=>new Set(subset.map(e=>x?e%3:Math.floor(e/3))).size===1))
    area=Math.max(area,active.length*subset.length);
}
assert.equal(area,2);
console.log('PASS: C6',log(12/area)/2,'mixed graph',log(2+Math.sqrt(2)),'extra leakage',h(3/8)-h(1/4));

// Exact enumeration of an adaptive variable-length prefix on a correlated prior.
// Bit indices have opposite chain directions. Every record keeps the speaker implicit.
function transcript(x,y,n){
  const a=bit(x,0)^bit(x,n-1), b=bit(y,0)^bit(y,n-1-a);
  const t=[[0,a],[1,b]];
  if(b)t.push([1,bit(y,1)], [0,bit(x,1)^bit(x,0)]);
  if(!a)t.push([0,bit(x,n-1)]);
  return t;
}
function KL(atoms,key,q='q',p='p'){
  const map=new Map();
  for(const o of atoms){
    const label=key(o), cell=map.get(label)??[0,0];
    cell[0]+=o[q];cell[1]+=o[p];map.set(label,cell)
  }
  return sum([...map.values()].map(([a,b])=>a===0?0:a*log(a/b)));
}
for(const n of [2,3,4]){
  const prior=[.31,.14,.06,.49],all=[];
  for(let x=0;x<2**n;x++)for(let y=0;y<2**n;y++){
    const path=transcript(x,y,n),t=path.map(a=>a[1]).join('');
    const p=range(n).reduce((v,i)=>v*prior[2*bit(x,i)+bit(y,i)],1);
    all.push({x,y,path,t,p,q:p*(.05+random()**3)})
  }
  const norm=sum(all.map(o=>o.q));
  for(const o of all)o.q/=norm;
  const kl=KL(all,o=>o.x+':'+o.y);
  const Qmass=pred=>sum(all.filter(pred).map(o=>o.q));
  const qcoords=[];
  let div=0;
  for(const u of all){
    let product=1,contexts=1;
    for(let i=0;i<n;i++){
      const l=(1<<i)-1,r=(1<<(i+1))-1;
      const xl=o=>((o.x^u.x)&l)===0, xi=o=>((o.x^u.x)&r)===0;
      const yr=o=>(o.y>>>(i+1))===(u.y>>>(i+1)), yi=o=>(o.y>>>i)===(u.y>>>i);
      let S=prior[2*bit(u.x,i)+bit(u.y,i)]*Qmass(xl)*Qmass(o=>xi(o)&&yr(o))/Qmass(xi);
      for(let j=0;j<u.path.length;j++){
        const sender=u.path[j][0];
        const history=o=>o.t.startsWith(u.t.slice(0,j))&&(sender===0?(xi(o)&&yr(o)):(xl(o)&&yi(o)));
        S*=Qmass(o=>history(o)&&o.t[j]===u.t[j])/Qmass(history);
      }
      const target=Qmass(o=>xi(o)&&yi(o)&&o.t===u.t);
      div+=u.q*log(target/S);
      product*=S;
      if(i<n-1)contexts*=Qmass(o=>xi(o)&&yr(o)&&o.t===u.t);
      qcoords.push({x:bit(u.x,i),y:bit(u.y,i),v:[i,u.x&l,u.y>>>(i+1),u.t].join('-'),p:u.q/n});
    }
    near(product/(u.p*contexts),1);
  }
  le(div,kl);
  const ic=db=>hc(db,['x'],['y'])+hc(db,['y'],['x'])-hc(db,['x'],['y','v'])-hc(db,['y'],['x','v']);
  const raw=ic(all.map(u=>({...u,p:u.q,v:u.t})));
  le(n*ic(qcoords),raw+2*kl);
  le(raw,sum(all.map(o=>o.q*o.t.length)));
  console.log('Classical simulation',{n,div,kl,raw});
}
// Direct reconstruction of an arbitrary pair of real unit vectors using a small branch.
for(let i=1;i<=360;i++){
  const angle=i*Math.PI/180, u=[1,0], v=[Math.cos(angle),Math.sin(angle)];
  const d=Math.hypot(v[0]-u[0],v[1]);
  const amp=u.map((x,j)=>(x+Math.sqrt(d)*Math.sqrt(d)*((v[j]-x)/d))/(1+d));
  near(sum(amp.map(x=>x*x)),1/(1+d)**2);
  amp.forEach((x,j)=>near(x*(1+d),v[j]));
}

// Verify the row-set inequalities with general dependent tilted laws for k=2,3.
const cmi=(db,a,b,c)=>hc(db,a,c)-hc(db,a,[...c,...b]);
let sweeps=0;
for(let trial=0;trial<22;trial++){
  const n=2,k=trial%2+2,N=4**k,db=[];
  const baseX=[.28,.16,.05,.51],baseY=[.14,.47,.13,.26];
  for(let y=0;y<4;y++)for(let mask=0;mask<N;mask++){
    const o={y,mask,all:0,y0:bit(y,0),y1:bit(y,1)};
    let p=baseY[y];
    for(let j=0;j<k;j++){
      const x=(mask>>(2*j))&3;p*=baseX[x];o['x'+j]=x;
      for(let i=0;i<n;i++)o['x'+j+i]=bit(x,i);
    }
    for(let i=0;i<n;i++){
      const set=range(k).reduce((acc,j)=>acc|(1<<o['x'+j+i]),0);
      o['s'+i]=set;
      o['g'+i]=(set&2)?o['y'+i]:2;
      const answers=range(k).reduce((acc,j)=>acc|((o['x'+j+i]&o['y'+i])<<j),0);
      o.all|=answers<<(i*k);
    }
    o.base=p;o.p=p*(trial===0?1:.006+random()**(trial%4+1));db.push(o);
  }
  const norm=sum(db.map(o=>o.p));for(const o of db)o.p/=norm;
  const d=sum(db.map(o=>o.p*log(o.p/o.base)))/n;
  let share=0,leak=0,reply=0;
  for(let i=0;i<n;i++)for(let j=0;j<k;j++){
    const x='x'+j+i,y='y'+i,s='s'+i,g='g'+i,past=i?['x'+j+'0']:['y1'];
    share+=cmi(db,[x],[s],past.concat(y))/(n*k);
    leak+=cmi(db,[y],[s],past.concat(x))/(n*k);
    reply+=hc(db,[g],past.concat(x,s))/(n*k);
    for(const row of db)assert.ok(row[s]&(1<<row[x]));
    const counts=new Map();
    for(const o of db){
      const key=[o[x],...past.map(v=>o[v])].join('/');
      const block=counts.get(key)??[0,0,0,0];block[o[s]]+=o.p;block[0]+=o.p;counts.set(key,block);
    }
    const cond=hc(db,[s],[x,y,...past]);
    const ce=sum(db.map(o=>{
      const block=counts.get([o[x],...past.map(v=>o[v])].join('/'));
      return -o.p*log(block[o[s]]/block[0]);
    }));
    near(ce-cond,cmi(db,[y],[s],past.concat(x)));
    sweeps++;
  }
  le(share,(2+d)/k);le(leak,d);le(reply,hc(db,['all'],['mask'])/n+d);
}
const C=j=>2/Math.LN2*Math.sqrt(Math.log(j)**2+2*Math.log(j)+2);
function parameters(delta,r,s,out,minMu){
  const A=log(1/minMu)+Math.SQRT2*(2*C(r)+2*C(s)+C((1+out)**r));
  const k=Math.ceil(4*r/delta);
  const t=Math.min(delta/24,delta**2/(16*A*A*Math.LN2));
  const phi=5*t+(r+t)/k+A*Math.sqrt(t*Math.LN2);
  le(phi,.75*delta);
  return {k,t,phi,exponent:t/(3*k-1)};
}
for(let i=1;i<=120;i++)for(let j=1;j<=7;j++)parameters(i/120,j,9,4,.01);
console.log('Set simulation checks',sweeps,'C6 at R=1',parameters(log(6)-2,2,6,3,1/12));
console.log('PASS all follow-up checks');
