// Deterministic, offline checks of the identities in iid-exponent, matrix-exponent,
// soft-endpoint, schatten-four, and critical-trajectory. Run with recent Node.js.
import assert from "node:assert/strict";
const log = Math.log2;
const arr = (n,f) => Array.from({length:n},(_,i)=>f(i));
const sum = a => a.reduce((s,t)=>s+t,0);
const normalize = a => a.map(x=>x/sum(a));
const H = a => sum(a.map(x=>x>0?-x*log(x):0));
const KL = (a,b) => sum(a.map((x,i)=>x>0?x*log(x/b[i]):0));
const h = x => H([x,1-x]);
let seed = 307905;
function rnd() {seed=(Math.imul(1664525,seed)+1013904223)>>>0;return (seed+.5)/4294967296;}
let tests=0;
function close(x,y,e=1e-9) {assert.ok(Math.abs(x-y)<=e*(1+Math.abs(x)+Math.abs(y)),x+" != "+y); tests++;}
function le(x,y,e=1e-9) {assert.ok(x<=y+e*(1+Math.abs(y)),x+" > "+y); tests++;}
const fact = n => n===0?1n:BigInt(n)*fact(n-1);
const choose=(n,k)=>fact(n)/(fact(k)*fact(n-k));
// Zero communication on y -> y with binary y. S_n(type) = 1.
// At positive rate the optimal type mass is min(|type|,4^q) by dense coding and guessing.
for (let n=1;n<=38;n++) {
  for(let q=0;q<=Math.ceil(n/2);q++) {
    const F=arr(n+1,k=>Math.min(2*q,log(Number(choose(n,k))))/n);
    for(let k=0;k<=n;k++) for(let l=0;l<=n;l++) {
      const v=Math.abs(l-k)/n;
      le(Math.abs(F[k]-F[l]),h(v)+v);
    }
    const exponent=Math.max(0,1-2*q/n);
    const EH=Math.max(...F.map((x,i)=>h(i/n)-x));
    le(Math.abs(EH-exponent),2*log(n+1)/n);
    const mass = Math.min(2**n,4**q);
    le(mass,sum(F.map(x=>2**(n*x))));
    le(Math.max(...F.map(x=>2**(n*x))),mass);
  }
}
// Nonuniform saddle on a concave test function. H(t)-F(t)=t-t^3 peaks at p=1/sqrt(3).
{
  const p=1/Math.sqrt(3), F=t=>h(t)-t+t**3;
  for(let j=0;j<=1000;j++) {
    const t=j/1000;
    le(F(t)-F(p),(t-p)*log((1-p)/p));
    le(h(p)-F(p),-t*log(p)-(1-t)*log(1-p)-F(t));
  }
}
const rates=[0.1,0.2,0.55,0.8];
for(const R of rates) {
  // Binary lossless guessing with Bernoulli(a): the Gibbs intercept at the uniform prior.
  const p=[.5,.5], entropy=H(p), F=t=>Math.min(h(t),2*R);
  const E=entropy-F(.5);
  for(let j=0;j<=300;j++) {
    const t=j/300;
    le(h(t)-F(t),E); le(F(t)-F(.5),0);
    le(E,1-F(t));
  }
  let e=0;
  for(let j=0;j<=100;j++) {
    const beta=j/100;
    const d=Math.min(beta,1); // uniform y, sending one dense-coded bit per copy
    e=Math.max(e,d-2*beta*R);
  }
  close(e,Math.max(0,1-2*R));
}
for(let z=0;z<200;z++) {
  const b=.01+.95*rnd(), s=1/(1-b), lambda=5*rnd();
  const n=4, tsize=5,K=arr(tsize*(n+1),i=>i%(n+1));
  const P=normalize(K.map(()=>rnd())), weights=P.map((p,i)=>p*2**(-2*b*lambda*K[i]));
  const w=arr(tsize,i=>sum(weights.slice(i*(n+1),(i+1)*(n+1))));
  const q=normalize(w.map(x=>x**s)), ls=sum(w.map(x=>x**s))**(1/s);
  const Q=weights.map((p,i)=>{let t=Math.floor(i/(n+1));return q[t]*p/w[t];});
  close(-log(ls),KL(q,w)+b*H(q));
  close(-log(ls),KL(Q,P)+2*b*lambda*sum(Q.map((x,i)=>x*K[i]))+b*H(q));
  const q2=normalize(w.map(()=>rnd()));
  close(KL(q2,w)+b*H(q2)+log(ls),KL(q2,q)/s);
  const a=2**(-2*b*lambda), outputs=4;
  for(let k=0;k<=n;k++) {
    close((1/(1+3*a))**(n-k)*(a/(1+3*a))**k,2**(-2*b*lambda*k)/(1+(outputs-1)*a)**n);
  }
  const [i,j,k,l,m]=arr(5,()=>Math.floor(12*rnd()));
  const N=i+j+k+l+m;
  assert.equal(choose(N,i+j)*choose(i+j,i)*choose(k+l+m,k)*choose(l+m,l),
    fact(N)/(fact(i)*fact(j)*fact(k)*fact(l)*fact(m)));
  // Collapse the low-mass tail, then replace it by at most 5m leaves.
  const q0=normalize(arr(300,i=>rnd()**3/(i+1)));
  const p0=q0.map((x,i)=>.98*x+.02*q0[(i+41)%q0.length]);
  const u=.5*sum(p0.map((x,i)=>Math.abs(x-q0[i])));
  const M=10, keep=arr(300,i=>i).filter(i=>q0[i]>=2**(-M));
  const tail=1-sum(keep.map(i=>q0[i])), missing=1-sum(keep.map(i=>p0[i]));
  const after=H(keep.map(i=>p0[i]).concat(missing))+missing*log(5*keep.length);
  le(after-H(q0),h(u)+u*(2*M+1)+(tail+u)*log(5)-tail*log(tail));
}
console.log("PASS types, Gibbs, exact branch counts and entropy tails",tests);

// Small real matrices. Off-diagonal blocks and the local measurement effects
// need not commute. Eigenvalues are computed by Jacobi rotations, not by a library.
const mat=(n,m,f)=>arr(n,i=>arr(m,j=>f(i,j)));
const tr=A=>mat(A[0].length,A.length,(i,j)=>A[j][i]);
const dot=(x,y)=>sum(x.map((u,i)=>u*y[i]));
const mul=(A,...rest)=>rest.reduce((P,Q)=>{const B=tr(Q);return P.map(r=>B.map(c=>dot(r,c)));},A);
const add=(...X)=>mat(X[0].length,X[0][0].length,(i,j)=>sum(X.map(A=>A[i][j])));
const scale=(A,a)=>A.map(r=>r.map(x=>a*x));
const eye=n=>mat(n,n,(i,j)=>+(i===j));
const trace=A=>sum(A.map((r,i)=>r[i]));
const frob2=A=>sum(A.flat().map(x=>x*x));
const S4pow=A=>frob2(mul(tr(A),A));
const randmat=(n,m)=>mat(n,m,()=>rnd()-.5);
function jacobi(A) {
  let D=A.map(r=>r.slice()), n=D.length, V=eye(n);
  for(let step=0;step<80*n*n;step++){
    let a=0,b=0,t=1e-13;
    for(let i=0;i<n;i++) for(let j=i+1;j<n;j++) {
      if(Math.abs(D[i][j])>t){t=Math.abs(D[i][j]);a=i;b=j;}
    }
    if(a===b) return [D.map((r,i)=>r[i]), V];
    const angle=.5*Math.atan2(2*D[a][b],D[b][b]-D[a][a]);
    const c=Math.cos(angle),s=Math.sin(angle);
    const U=eye(n);U[a][a]=U[b][b]=c;U[a][b]=s;U[b][a]=-s;
    D=mul(tr(U),D,U);V=mul(V,U);
  }
  throw Error("eigensolver failed");
}
function power(A,p){
  const [v,U]=jacobi(A);
  return mul(U.map(r=>r.map((x,k)=>x*(v[k]>1e-11?v[k]**p:0))),tr(U));
}
const density=n=>{const A=randmat(n,n),R=add(mul(A,tr(A)),scale(eye(n),.02));return scale(R,1/trace(R));};
const normop=A=>Math.sqrt(Math.max(...jacobi(mul(tr(A),A))[0]));
const noncomm=(A,B)=>frob2(add(mul(A,B),scale(mul(B,A),-1)));
let noncommuting=0;
for(let k=0;k<90;k++){
  let r=3;
  const w=normalize(arr(r,()=>rnd())).map(Math.sqrt);
  const ts=arr(r,()=>density(3)),T=add(...ts.map((A,i)=>scale(A,w[i]**2)));
  if(noncomm(ts[0],ts[1])>1e-10)noncommuting++;
  const Ys=arr(r,()=>{let A=randmat(4,3);return scale(A,S4pow(A)**(-.25));});
  const stacked=Ys.flatMap((A,i)=>scale(mul(A,power(ts[i],.125),power(T,-.125)),w[i]));
  le(S4pow(stacked),1);
  // A split Alice effect under the Schmidt pairing. Check the branch masses
  // by constructing the actual cumulative Kraus operators as well.
  const rho=density(3), E=density(3), B=density(3);
  const roots=power(rho,.5), V=power(B,.5);
  const masses=[E,add(eye(3),scale(E,-1))].map(A=>{
    const U=power(A,.5), M=mul(roots,tr(A),roots);
    close(trace(mul(M,B)),frob2(mul(U,roots,tr(V))));
    return trace(mul(M,B));
  });
  close(sum(masses),trace(mul(rho,B)));
}
assert.equal(noncommuting,90);
function local(G) {
  let m=0;
  G.forEach((row,j)=>row.forEach((edge,k)=>{
    if(edge) m=Math.max(m,normop(G.filter(r=>r[k]).map(r=>r.filter((_,l)=>row[l]))));
  }));
  return m;
}
function graph(k) {
  return mat(k*k,k*k,(i,j)=>+(i%k===(Math.floor(i/k)*Math.floor(j/k)+j%k)%k));
}
const cycle=mat(6,6,(i,j)=>+(j===i||j===(i+1)%6));
for(const k of [2,3,5]) close(local(graph(k))**2,k-.5+Math.sqrt(k-.75));
close(local(cycle)**2,(3+Math.sqrt(5))/2);
const kron=(A,B)=>mat(A.length*B.length,A[0].length*B[0].length,(i,j)=>
 A[Math.floor(i/B.length)][Math.floor(j/B[0].length)]*B[i%B.length][j%B[0].length]);
const pair=kron(cycle,cycle);
close(local(pair),local(cycle)**2);
let worst=0;
for(const G of [cycle,graph(3),[[1,1,1,1],[1,1,0,0],[1,0,0,1]],pair]) {
  const a=G.length,b=G[0].length,M=local(G);
  for(let trial=0;trial<15;trial++){
    const W=G.map(r=>r.map(g=>scale(randmat(2,2),g)));
    const c=1/Math.sqrt(sum(W.flat().map(frob2)));
    const X=W.map(r=>r.map(B=>scale(B,c)));
    const S=X.map(row=>add(...row.map(A=>mul(A,tr(A)))));
    const T=arr(b,j=>add(...X.map(row=>mul(tr(row[j]),row[j]))));
    close(sum(S.map(trace)),1); close(sum(T.map(trace)),1);
    const L=S.map(A=>power(A,-.125)),R=T.map(A=>power(A,-.125));
    const F=X.flatMap((row,i)=>tr(row.flatMap((A,j)=>tr(mul(L[i],A,R[j])))));
    const actual=S4pow(F);
    le(actual,M); worst=Math.max(worst,actual/M);
    const r2=sum(X.map((row,i)=>{
      const V=tr(row.flatMap(A=>tr(A)));
      return frob2(mul(tr(V),power(S[i],-.5),V));
    }));
    close(r2,1,1e-7);
  }
}
// Sharpness on a matching with arbitrary noncommuting private factors.
const Z=randmat(3,3),W=scale(Z,1/Math.sqrt(frob2(Z)));
close(S4pow(mul(power(mul(W,tr(W)),-.125),W,power(mul(tr(W),W),-.125))),1);
console.log("PASS noncommuting splits and support fourth moments, maximum sampled ratio",worst);
le(-log(.75),h(.75)); // strict recovery counterexample
for(let m=2;m<=10;m+=2){
  const d=2**m, spectrum=[(d+1)/(2*d),...Array(d-1).fill(1/(2*d))],s=H(spectrum);
  close(s,h((d+1)/(2*d))+(d-1)/(2*d)*log(d-1));
  if(m<=4) {
    const gram=mat(d,d,(i,j)=>(1+(i===j?1:0))/(2*d));
    const eig=jacobi(gram)[0].sort((a,b)=>b-a);
    eig.forEach((x,i)=>close(x,spectrum[i]));
  }
  let flagEntropy=0;
  for(let x=0;x<d;x++) {
    let even=0;
    for(let y=0;y<d;y++){
      let t=x&y,parity=0;
      while(t){parity^=1;t&=t-1;}
      even+=1-parity;
    }
    flagEntropy+=h(even/d)/d;
  }
  close(flagEntropy,1-1/d);
  for (const k of [0,1,6,17]){
    const C=k+2*s-flagEntropy,n=k+m;
    le(n,C);le(C,n+1);
    close(2**(m-n)/2,2**(-k-1));
    le(m/2-(m-flagEntropy)/2,.5);
  }
}
console.log("PASS trajectory spectrum and information. Total checks",tests);
