# Rebuilding the papers

Use Node.js and npm from the repository root. The PDFs are already included. To regenerate them locally, run

~~~sh
npm install --prefix Source --no-save --no-package-lock @myriaddreamin/typst-ts-node-compiler@0.7.0
node Source/build.cjs --all
~~~

Omit the --all flag to rebuild only [Paper.pdf](../Paper.pdf). The full command also writes [rate.pdf](../Companions/rate.pdf) and [converse.pdf](../Companions/converse.pdf). It overwrites these local outputs. Installed fonts may affect line breaks. PDF metadata can vary between builds.

The [verification scripts](../reports/verification.md) run independently of the compiler.
