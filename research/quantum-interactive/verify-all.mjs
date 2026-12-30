import {spawnSync} from 'node:child_process'
import {readFileSync, writeFileSync, rmSync} from 'node:fs'
import {createHash} from 'node:crypto'
import {fileURLToPath} from 'node:url'
const root = fileURLToPath(new URL('../../',import.meta.url))
const output = new URL('verification-summary.json',import.meta.url)
const checks = []
rmSync(output,{force:true})
for (const name of ['endpoint','matrix-exponent-check','variational-messages','rate','converse','graph-prior']) {
  const file = 'Checks/'+name+'.mjs'
  const sha256 = createHash('sha256').update(readFileSync(new URL('../../'+file,import.meta.url))).digest('hex')
  console.log('Running',file)
  const result = spawnSync(process.execPath,[file],{cwd:root,stdio:'inherit'})
  if (result.error) throw result.error
  if (result.status!==0) process.exit(result.status??1)
  checks.push({file,sha256,status:'passed'})
}
writeFileSync(output,JSON.stringify({checks},null,2)+'\n')
console.log('Passed',checks.length,'check suites')
