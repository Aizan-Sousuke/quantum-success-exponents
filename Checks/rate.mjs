/*
   Deterministic sanity checks for the companion manuscript.
   Run with node check.mjs. No external packages, floating point except for
   the combinatorial checks. These tests do not prove asymptotic statements.
*/
import assert from 'node:assert/strict'
let seed = 0x2687cdef
function random() {
  seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0
  return seed/4294967296
}
const list = (n, f) => Array.from({length:n}, (_,i)=>f(i))
const zero = () => [0,0]
const plus = ([a,b],[c,d]) => [a+c,b+d]
const mulConj = ([a,b],[c,d]) => [a*c+b*d,b*c-a*d]
const times = (x,[a,b]) => [x*a,x*b]
const scale = (x,V) => V.map(z=>times(x,z))
const sq = ([a,b]) => a*a+b*b
const normSq = V => V.reduce((a,z)=>a+sq(z),0)
const mass = state => state.reduce((a,V)=>a+normSq(V),0)
const close = (x,y,tol=2e-11) => assert.ok(Math.abs(x-y)<=tol,JSON.stringify({x,y,tol}))
const max = Math.max
let residual=0, normError=0, pairs=0, count=0
// State represented by an array indexed by Alice's basis, with entries
// the complex column vectors on Bob.  Contract Alice, retaining all of Bob.
function cross(v,w,b,c) {
  let value = zero()
  for(let a=0;a<v.length;a++) value = plus(value,mulConj(v[a][b],w[a][c]))
  return value
}
function gramTrial(N,B,d,eps) {
  const output=list(N,i=>i%d), A=d*2
  const phi=output.map(z=>{
    const u=list(A,()=>list(B,()=>[2*random()-1,2*random()-1]))
    const good=i=>i%d===z
    const e=eps*random()
    const p=mass(u.filter((_,i)=>good(i))), q=mass(u)-p
    return u.map((v,i)=>scale(good(i)?Math.sqrt((1-e)/p):Math.sqrt(e/q),v))
  })
  const s=2*(N-1)*Math.sqrt(eps), t=s/(1+s)
  close(1-t,t/s)
  // Instead of an SVD, split each G_ij into bounded rank-one terms
  // in an Alice basis refining the output projectors. Sums of norm
  // products are bounded by 2 sqrt(eps) by Cauchy-Schwarz in the
  // correct-output subspace of i and in its complement.
  const chi=list(N,()=>[])
  const addBasis = row => {
    for(let i=0;i<N;i++) chi[i].push(row[i] ?? list(B,zero))
  }
  for(let i=0;i<N;i++) for(let j=i+1;j<N;j++) {
    if(output[i]===output[j]) continue
    let spent=0
    for(let a=0;a<A;a++) {
      const u=phi[i][a], v=phi[j][a]
      const x=Math.sqrt(normSq(u)), y=Math.sqrt(normSq(v))
      if(x*y===0) continue
      addBasis({[i]:scale(Math.sqrt(y/(x*s)),u),[j]:scale(-Math.sqrt(x/(y*s)),v)})
      spent+=x*y/s
    }
    assert.ok(spent<=1/(N-1)+1e-12)
  }
  for (let i=0;i<N;i++) {
    const v=list(B,zero), deficit=1-mass(chi[i])
    assert.ok(deficit>=-1e-12)
    v[0][0]=Math.sqrt(max(0,deficit))
    addBasis({[i]:v})
  }
  const psi=phi.map((u,i)=>u.map(v=>scale(Math.sqrt(1-t),v))
             .concat(chi[i].map(v=>scale(Math.sqrt(t),v))))
  for(let i=0;i<N;i++) {
    for (const states of [phi,chi,psi]) normError=max(normError,Math.abs(1-mass(states[i])))
    for(let j=i+1;j<N;j++) if(output[i]!==output[j]) {
      for(let b=0;b<B;b++) for(let c=0;c<B;c++) {
        const r=Math.sqrt(sq(cross(psi[i],psi[j],b,c)))
        residual=max(residual,r)
        const G=cross(phi[i],phi[j],b,c), H=cross(chi[i],chi[j],b,c)
        close(Math.sqrt(sq(plus(G,times(s,H)))),0)
      }
      pairs++
    }
  }
  count++
}
for(const n of [2,3,5,8]) for(const b of [1,2,4]) for(const d of [2,3])
  for(const eps of [1e-24,1e-12,1e-6,.03,.93]) gramTrial(n,b,d,eps)
close(residual,0)
close(normError,0)
console.log('Gram correction:',{count,pairs,residual,normError})
// Directly iterate the two reflections for a singleton marked set.
let rotError=0
for(let h=2;h<=4096;h++) {
  let j=0
  while(Math.PI/(4*j+2)>Math.asin(1/Math.sqrt(h))) j++
  const theta=Math.PI/(4*j+2), x=Math.sin(theta), y=Math.cos(theta)
  assert.ok(h*x*x<=1+1e-13)
  let a=x,b=y
  for(let i=0;i<j;i++) {
    a=-a
    const dot=x*a+y*b
    a=2*dot*x-a
    b=2*dot*y-b
  }
  rotError=max(rotError,Math.abs(a-1),Math.abs(b))
}
close(rotError,0)
console.log('Exact search: h=2..4096, largest numerical deviation',rotError)
// Exhaustively check halving on a small explicit test family. Deliberately
// do nothing on multi-marked groups. This test uses small illustrative
// group sizes independent of the (much looser) asymptotic constants.
function bits(v) {let w=0; while(v) {w++;v&=v-1} return w}
function randomGroups(n,size) {
  const a=list(n,i=>i)
  for(let i=n-1;i>0;i--){const j=Math.floor(random()*(i+1)); [a[i],a[j]]=[a[j],a[i]]}
  const masks=[]
  for(let j=0;j<n;j+=size) masks.push(a.slice(j,j+size).reduce((v,b)=>v|(1<<b),0))
  return masks
}
const stages=[4,2,1].map((k,i)=>({k,P:list(20,()=>randomGroups(16,3+2*i))}))
let sets=0
for(let init=0;init<2**16;init++) {
  if(bits(init)>4) continue
  sets++
  let err=init
  for(const {k,P} of stages) {
    assert.ok(bits(err)<=k)
    if(bits(init)<=k && 2*bits(init)>k) {
      assert.ok(P.some(p=>2*p.filter(m=>bits(m&init)===1).length>=bits(init)))
    }
    for(const p of P) for(const group of p) if(bits(err&group)===1) err&=~group
    assert.ok(bits(err)<=Math.floor(k/2))
  }
  assert.equal(err,0)
}
let stagesTested=0
for(const k0 of [1,2,3,4,7,128,255,1025,1048577]) for(const ratio of [512,513,767,1000,16001]) {
  const n=ratio*k0
  for(let k=k0;k>0;k=Math.floor(k/2)){
    const r=Math.ceil(4*Math.log2(Math.E*n/k)), s=Math.floor(n/(256*k))
    assert.ok(s>=n/(512*k) && 128*k*s<=n-k)
    assert.ok(k*Math.log2(Math.E*n/k)-3*r*k/8<0)
    stagesTested++
  }
}
console.log('Sparse repair:',{sets,stagesTested})
// Check packing stages of many independent blocks into common width slots.
let schedules=0
for(let S=1;S<=11;S++) for(const K of [1,2,3,17,32,101]) {
  const stages=list(S,()=>[Math.floor(random()*100),Math.floor(random()*160)])
  const total=[0,1].map(d=>stages.reduce((sum,u)=>sum+u[d],0))
  const events=list(K+S-1,()=>[])
  for(let j=0;j<K;j++) for(let i=0;i<S;i++) events[j+i].push([j,i])
  const last=list(K,()=>-1)
  for(const ev of events){
    assert.equal(new Set(ev.map(([,i])=>i)).size,ev.length)
    for(const [j,i] of ev) {assert.equal(last[j],i-1);last[j]=i}
    for(const d of [0,1]) assert.ok(ev.reduce((a,[,i])=>a+stages[i][d],0)<=total[d])
  }
  assert.ok(last.every(i=>i===S-1))
  schedules++
}
console.log('Directional packing:',schedules,'schedules')
// Independent finite-dimensional check of the reverse-state estimates.
// Work in a real two-dimensional subspace. Components indexed by the
// subsets of [n] are ordinary Walsh coefficients for binary uniform inputs.
const sum=A=>A.reduce((x,y)=>x+y,0)
const dot=(a,b)=>sum(a.map((x,i)=>x*b[i]))
const length=a=>Math.sqrt(dot(a,a))
const minus=(a,b)=>a.map((x,i)=>x-b[i])
const factor=(r,v)=>v.map(x=>x*r)
const apply=([x,y,z],[a,b])=>[x*a+y*b,y*a+z*b]
const outer=theta=>[Math.cos(theta)**2,Math.cos(theta)*Math.sin(theta),Math.sin(theta)**2]
let tested=0, leak=0, largestVar=0
for (const n of [3,5,7,8]) for(const D of [1,2]) {
  const M=2**n, gamma=[.6,.8]
  const terms=list(n,i=>list(2**D,()=>outer(2*Math.PI*random())))
  const ops=list(M,mask=>[0,1,2].map(b=>sum(terms.map((P,i)=>{
    let j=0
    for(let k=0;k<D;k++) j=2*j+((mask>>((i+k)%n))&1)
    return P[j][b]/n
  }))))
  const P=terms[0][0], Q=terms[1][0]
  assert.ok(length(minus(apply(P,apply(Q,gamma)),apply(Q,apply(P,gamma))))>1e-8)
  let v=list(M,()=>gamma)
  for(let m=1;m<=5;m++) {
    v=v.map((a,i)=>apply(ops[i],a))
    const Z=sum(v.map(a=>dot(a,a)))/M
    const h=v.map(a=>factor(1/Math.sqrt(Z),a))
    const delta=1-sum(h.map((a,i)=>dot(a,apply(ops[i],a))))/M
    assert.ok(delta<=-Math.log(Z)/(2*m)+1e-11)
    const variance=list(n,i=>sum(h.map((a,j)=>length(minus(a,h[j^(1<<i)]))**2))/(4*M))
    const level=list(M,S=>[0,1].map(b=>sum(h.map((a,u)=>a[b]*(-1)**bits(u&S)))/M))
    close(sum(level.map(z=>dot(z,z))),1)
    close(sum(variance),sum(level.map((v,s)=>bits(s)*dot(v,v))))
    assert.ok(sum(variance)<=m*D+1e-11)
    for(let S=0;S<M;S++) if(bits(S)>m*D) leak=max(leak,length(level[S]))
    largestVar=max(largestVar,sum(variance))
    tested++
  }
}
close(leak,0)
console.log('Reverse moments and coordinate variances:',{tested,leak,largestVar})

let trials=0
for(const u of [1e-10,1e-5,.01,.3,1,3,100]) for(let i=0;i<40;i++){
  const w=[.6,.8], theta=2*Math.PI*random(), rad=random()
  const r=[rad*Math.cos(theta),rad*Math.sin(theta)]
  const v=w.map((z,j)=>z+u*r[j])
  const normal=factor(1/Math.sqrt(1+u),w), correction=factor(Math.sqrt(u/(1+u)),r)
  const reject=Math.sqrt(u/(1+u)*(1-rad*rad))
  close(dot(normal,normal)+dot(correction,correction)+reject**2,1)
  const projected=normal.map((a,j)=>(a+Math.sqrt(u)*correction[j])/Math.sqrt(1+u))
  close(length(minus(projected,factor(1/(1+u),v))),0)
  trials++
}
console.log('Exact heralded preparation:',trials,'vector identities')
// Half-success example. Pull back H Z^parity, keeping the work state
// coherent on all other labels. The four conditional vectors have one
// common direction for 00, 01 and 10, and its orthogonal for 11.
for(let n=1;n<=6;n++) for(let i=0;i<n;i++) {
  const families=list(4,xy=>{
    const result=[]
    for(let x=0;x<2**n;x++) for(let y=0;y<2**n;y++) {
      if(2*((x>>i)&1)+((y>>i)&1)!==xy) continue
      const a=1/Math.sqrt(2*4**(n-1))
      result.push(a,a*(-1)**bits(x&y))
    }
    return result
  })
  for(let a=0;a<4;a++) for(let b=0;b<4;b++) close(dot(families[a],families[b]),Number((a===3)===(b===3)))
}
console.log('Half-success counterexample: n=1..6, all coordinates')
// Check the commuting approximation in a small basis. Each address
// has 4 possible codes, only 3 of which name a position. Check all
// possible contents, including unused codes, with one write per layer.
let lists=0
for(let init=0;init<8;init++) for(let a=0;a<8;a++) for(let b=0;b<8;b++) {
  function edit(word,code) {
    const pos=code&3
    return pos===3 ? word : ((word & ~(1<<pos)) | ((code>>2)<<pos))
  }
  const prefix=edit(init,a), final=edit(prefix,b)
  assert.ok(bits(prefix^final)<=1 && bits(init^final)<=2)
  for(let target=0;target<8;target++) {
    assert.ok(Math.abs(bits(prefix^target)-bits(final^target))<=1)
    lists++
  }
}
let moments=0
for(const e of [.0001,.02,.1,.33,.75,.99]) {
  const delta=e/8
  assert.ok(e-delta+Math.log1p(-e/4)>0)
  for (let m=1;m<=30;m++) {
    const p=list(13,()=>random())
    const q=factor(1/sum(p),p)
    const W=list(p.length,i=>i/(p.length-1))
    const B=W.map(w=>Math.min(1,max(0,w+(2*random()-1)*delta)))
    const tilt=B.map((b,i)=>q[i]*b**(2*m))
    const Z=sum(tilt), normalized=factor(1/Z,tilt)
    const err=1-dot(normalized,W)
    assert.ok(err<=delta-Math.log(Z)/(2*m)+1e-11)
    const high=sum(q.filter((_,i)=>1-W[i]<=e/8))
    assert.ok(high*(1-e/4)**(2*m)<=Z+1e-11)
    moments++
  }
}
console.log('Capped edits and joint spectral moments:',{lists,moments})
// Random-depth amplitude amplification. Compare a truncated geometric
// series to the exact rational expression and check monotonicity.
let seriesError=0, formulaTests=0
for(const ell of [1,1.2,1.8,2,3,6,11,30,75]) {
  const z=(ell-1)/(ell+1)
  let prev=-1
  for(let l=0;l<=128;l++) {
    const a=l/128, theta=Math.asin(Math.sqrt(a))
    const exact=(1-(1-2*a)/(1+4*(ell**2-1)*a*(1-a)))/2
    assert.ok(exact>=prev-1e-15)
    let value=0
    for(let j=0,w=1-z;j<5000 && w>1e-20;j++,w*=z){
      value+=w*Math.sin((2*j+1)*theta)**2
    }
    seriesError=max(seriesError,Math.abs(value-exact))
    prev=exact
    formulaTests++
  }
}
close(seriesError,0)
// Cyclic control on N registers. In a basis with the resource in state 0,
// the N shifts of a single orthogonal excitation are distinct. Measure the
// norm after reflecting the uniform index, undoing the shifts and comparing
// with minus identity. No exponentially large tensor product is needed.
for(let n=2;n<=32;n++) {
  let dist2=0
  for(let i=0;i<n;i++) for(let j=0;j<n;j++) {
    const y=(2/n-Number(i===j))/Math.sqrt(n)
    const target=-Number(i===j)/Math.sqrt(n)
    dist2+=(y-target)**2
  }
  close(Math.sqrt(dist2),2/Math.sqrt(n))
}
console.log('Random amplification:',{formulaTests,seriesError},'cyclic reflection N=2..32')
console.log('PASS')
