const fs = require('node:fs')
const path = require('node:path')
const { NodeCompiler } = require('@myriaddreamin/typst-ts-node-compiler')
const root = path.resolve(__dirname, '..')
process.chdir(root)
const targets = [['Source/paper.typ', 'Paper.pdf']]
if (process.argv.includes('--all')) {
  for (const name of ['rate', 'converse']) targets.push(['Companions/'+name+'.typ','Companions/'+name+'.pdf'])
}
for (const [source, target] of targets) {
  const compiler = NodeCompiler.create()
  const opts = { mainFilePath: path.resolve(source) }
  const result = compiler.compile(opts)
  if (result.hasError()) {
    console.error(compiler.fetchDiagnostics(result.takeError()))
    process.exit(1)
  }
  fs.writeFileSync(target,compiler.pdf(opts))
  console.log('Built',target)
}
