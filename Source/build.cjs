const fs=require('node:fs'),path=require('node:path');
const {NodeCompiler}=require(require.resolve('@myriaddreamin/typst-ts-node-compiler',{paths:[path.resolve(__dirname,'../../../../paper'),__dirname]}));
process.chdir(__dirname);
const c=NodeCompiler.create(),o={mainFilePath:path.resolve('paper.typ')},r=c.compile(o);
if(r.hasError()){console.error(JSON.stringify(c.fetchDiagnostics(r.takeError()),null,2));process.exit(1)}
fs.writeFileSync('../Paper.pdf',c.pdf(o))
