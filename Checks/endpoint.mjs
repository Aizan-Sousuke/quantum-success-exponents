import assert from 'node:assert/strict'
const edges=[]
for(let i=0;i<4;i++)for(let j=0;j<8;j++){
 edges.push(['a'+i,'b'+j])
 edges.push([j===0?'a0':'c'+j,'d'+i])
}
assert.equal(new Set(edges.map(e=>e.join(','))).size,64)
const degree=new Map()
for(const v of edges.flat())degree.set(v,(degree.get(v)??0)+1)
const seen=new Set(['a0'])
for(let i=0;i<degree.size;i++)for(const [u,v] of edges)if(seen.has(u)||seen.has(v)){seen.add(u);seen.add(v)}
assert.equal(seen.size,degree.size)
const a=edges.flat().map(v=>degree.get(v))
assert.deepEqual([4,8,12].map(t=>a.filter(x=>x===t).length),[60,56,12])
assert(a.reduce((p,x)=>p*BigInt(x+1),18n**128n)<128n**128n)
const L=x=>(x+1+Math.sqrt((x-1)**2+4))/2
const rate=f=>(7-a.reduce((s,x)=>s+Math.log2(f(x)),0)/128)/2
assert(rate(L)>2.17629 && rate(L)<2.17631)
console.log("PASS connected example", rate(L),rate(x=>x+1),Math.log2(18)/2)
