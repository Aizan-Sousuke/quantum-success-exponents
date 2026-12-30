import assert from 'node:assert/strict'

// Left vertices 0..3 and 0,4..10. Right vertices 0..7 and 8..11.
const edges = []
for (const [left, right] of [
  [[0,1,2,3], [0,1,2,3,4,5,6,7]],
  [[0,4,5,6,7,8,9,10], [8,9,10,11]]
]) for (const x of left) for (const y of right) edges.push([x,y])
assert.equal(new Set(edges.map(String)).size,64)
const degrees = edges.map(e=>e.map((v,i)=>edges.filter(f=>f[i]===v).length))
const counts = {}
for (const pair of degrees) {
  const key = [...pair].sort((a,b)=>a-b).join(',')
  counts[key]=(counts[key]??0)+1
}
assert.deepEqual(counts,{'4,8':52,'4,12':8,'8,12':4})
const L = d => (d+1+Math.hypot(d-1,2))/2
const uniform = (7-degrees.flat().reduce((s,d)=>s+Math.log2(L(d)),0)/128)/2
const z = degrees.reduce((s,[a,b])=>s+(L(a)**(-.25)+L(b)**(-.25))**4/8,0)
assert(Math.abs(uniform-2.1762993510015)<1e-12)
assert(Math.abs(z-20.901112440446898)<1e-12)

// Prove w[d]/scale < L(d)^(-1/4) by testing the larger quadratic root.
const scale=1000000n, num=scale**4n
const w={4:694325n,8:592029n,12:536280n}
for (const [key,v] of Object.entries(w)) {
  const d=BigInt(key), den=v**4n
  assert(num>d*den && (num-d*den)*(num-den)>den**2n)
}
const top=degrees.reduce((s,[a,b])=>s+(w[a]+w[b])**4n,0n)
assert(top*1000n>20901n*8n*num)
assert(20901n**5000n>2n**21927n*1000n**5000n)
console.log({counts,uniform,z,refined:Math.log2(z)/2,certified:'> 2.1927'})
