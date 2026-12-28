const sq2 = Math.sqrt(2);
const dLower = 1 / (2 * sq2);

// Rectangle bound: sqrt(2) - 2d <= ||W11-W01|| = ||W10-W00|| <= 2d.
const residual = sq2 - 4 * dLower;
if (Math.abs(residual) > 1e-12) {
  throw new Error(`rectangle bound failed: ${residual}`);
}

const alphabetPairs = 4;
const kappa = 1;
const conditionalLemmaFactor = 32 * alphabetPairs * kappa ** 2;
const dSquaredSumPerCopy = dLower ** 2;
const cLowerPerCopy = dSquaredSumPerCopy / conditionalLemmaFactor;

if (Math.abs(dSquaredSumPerCopy - 1 / 8) > 1e-12) {
  throw new Error('d_i^2 lower bound mismatch');
}
if (Math.abs(cLowerPerCopy - 1 / 1024) > 1e-12) {
  throw new Error('C lower bound mismatch');
}

const messageBitsPerCopy = 1;
const qPerCopy = 1;
const successProbability = 0.5;
const jUpperPerCopy = messageBitsPerCopy / 2;

console.log({
  d_i_lower: dLower,
  d_i_squared_lower: dSquaredSumPerCopy,
  rectangleResidual: residual,
  q_over_n: qPerCopy,
  p: successProbability,
  J_over_n_upper: jUpperPerCopy,
  C_over_n_lower_nats: cLowerPerCopy,
});