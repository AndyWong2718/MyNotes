#let P(event) = $P(#event)$
#let pmf(X, x) = P($#X = #x$)
#let pdf(X, x) = $f_(#X)(#x)$
#let cdf(X, x) = P($#X <= #x$)
#let pBetween(X, a, b) = P($#a < #X <= #b$)
#let Expect(X) = $op("E")[#X]$
#let Var(X) = $op("Var")[#X]$
#let Cov(X, Y) = $op("Cov")[#X, #Y]$
#let Corr(X, Y) = $op("Corr")[#X, #Y]$
#let littleO(x) = $op("o")(#x)$
#let numCombin(n, r) = $binom(#n, #r)$