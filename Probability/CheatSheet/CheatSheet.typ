#import "Symbols.typ" as Sym
#import "Styles.typ" as Sty

// Page & Typography Setup (Double-Sided A4)

#set page(
  paper: "a4", margin: 0.6cm,
  background: rotate(
    -45deg,
    text(100pt, fill: luma(240), weight: "bold")[#v(1em) AndyWong2718 \ def6]
  )
)

#set text(size: 10pt, font: "New Computer Modern")
#set par(leading: 0.42em, spacing: 0.45em)
#set math.equation(numbering: none)

#show math.equation.where(block: true): set align(left)



// --- CONTENT START ---

#grid(
  columns: (1fr, 1fr),
  column-gutter: 2em,
  [
    #Sty.card[
      #Sty.sec-header("Probability Identities")
      #Sty.indent-blk[
        #Sty.card-list[
          *3 Union Events:*
          #Sty.indent-blk[$
            Sym.P(A union B union C) &= Sym.P(A) + Sym.P(B) + Sym.P(C) \
            &- Sym.P(A inter B) - Sym.P(A inter C) - Sym.P(B inter C) \
            &+ Sym.P(A inter B inter C)
          $]
        ][
          *For disjoint events* $B_1, B_2, dots, B_n$*:*
          #Sty.indent-blk[
            *Total Probability:*
            #Sty.indent-blk[$ Sym.P(A) = sum_(k=1)^n Sym.P(A mid(|) B_k) Sym.P(B_k) $]
            *Bayes' Theorem:*
            #Sty.indent-blk[$ Sym.P(B_j mid(|) A) = (Sym.P(A mid(|) B_j) Sym.P(B_j)) / (sum_(k=1)^n Sym.P(A mid(|) B_k) Sym.P(B_k)) $]
          ]
        ]
      ]
    ]
    #Sty.card[
      #Sty.sec-header("Independence")
      #Sty.indent-blk[
        $Sym.P(A) dot Sym.P(B) = Sym.P(A inter B)$
      ]
    ]
  ],
  [
    
    #Sty.card[
      #Sty.sec-header("Two Random Variables")
      #Sty.indent-blk[
        #stack(
          spacing: 0.5em,
          [
            *Marginal Probability:*
            #Sty.indent-blk[$Sym.P(X = x) = sum_(y) Sym.P(X = x\, Y = y)$]
          ],
          [
            *Independence:*
            #Sty.indent-blk[$ forall (x, y), Sym.pmf(X, x) Sym.P(Y = y) = Sym.P(X = x\, Y = y) $]
          ],
          [
            *Covariance:*
            #Sty.indent-blk[$ Sym.Cov(X, Y) &= Sym.Expect((X-Sym.Expect(X))(Y-Sym.Expect(Y))) \ &= Sym.Expect(X Y) - Sym.Expect(X) Sym.Expect(Y)$]
            #Sty.indent-blk[$ (X "and" Y "are independent") ==> (Sym.Cov(X, Y) = 0) $]
          ],
          [
            *Correlation:*
            #Sty.indent-blk[$ Sym.Corr(X, Y) = frac(style: "horizontal", Sym.Cov(X, Y) med , med (sigma_(X) sigma_(Y))) $]
            #Sty.indent-blk[#grid(
              columns: (auto, auto),
              $ (Sym.Corr(X, Y) = 0) $, $ "" <==> (Sym.Cov(X, Y) = 0) $,
              [], $ "" ==> (X "and" Y "are uncorrelated") $
            )]
          ],
          [
            *Expected Value and Variance:*
            #Sty.indent-blk[
              $Sym.Expect(a X + b Y + c) = a Sym.Expect(X) + b Sym.Expect(Y) + c$ \
              $Sym.Var(a X + b Y + c)$ \
              #Sty.indent() $"" = a^2 Sym.Var(X) + b^2 Sym.Var(Y) + 2 a b Sym.Cov(X, Y)$
            ]
          ]
        )
      ]
    ]
  ],
)

#Sty.sec-header("Expected Value and Variance")
#Sty.card[
  #Sty.indent-blk[
    #grid(
      columns: (4fr, 3fr),
      [$
        Sym.Expect(X) &= sum_x x Sym.pmf(X, x) \
        sigma^2 = Sym.Var(X) &= Sym.Expect((X - Sym.Expect(X))^2) = sum_x (x - Sym.Expect(X))^2 Sym.pmf(X, x) \
        &= Sym.Expect(X^2) - (Sym.Expect(X))^2 \
        &= Sym.Expect(X(X-1)) - (Sym.Expect(X))^2 + Sym.Expect(X)
      $],
      Sty.card-list(below: 0em)[
        $Sym.Expect(g(X)) &= sum_x g(x) Sym.pmf(X, x)$
      ][
        $
          Sym.Expect(a X + b) = a Sym.Expect(X) + b \
          Sym.Var(a X + b) = a^2 Sym.Var(X)
        $
      ][
        $Sym.Expect(X mid(|) A) = sum_x x Sym.P(X = x mid(|) A)$
      ],
    )
  ]
]

#Sty.sec-header("Discrete Distributions")
#Sty.card[
  #Sty.indent-blk[
    #Sty.card-list(
      below: 0em,

      // Binomial
      Sty.disc-card(
        left-w: 30%, right-w: 45%,
        "Binomial Distribution:",
        [$X = "num of success"$],
        [
          $Sym.pmf(X, x) = Sym.numCombin(n, x) p^x (1-p)^(n-x)$ #h(1fr) $x in {0, 1, dots, n}$ \ #v(0.3em)
          $Sym.Expect(X) = n p$ #h(1.5em) $Sym.Var(X) = n p(1-p)$
        ],
      ),
      // Geometric
      Sty.disc-card(
        left-w: 30%, right-w: 45%,
        "Geometric Distribution:",
        [
          trial repeated until 1st success \
          $X = "num of trials"$
        ],
        [
          $Sym.pmf(X, x) = (1-p)^(x-1) p$ #h(1fr) $x in {1, 2, dots}$ \ #v(0.3em)
          $Sym.Expect(X) = 1/p$ #h(1.5em) $Sym.Var(X) = (1-p)/p^2$
        ],
      ),

      // Negative Binomial
      Sty.disc-card(
        left-w: 30%, right-w: 45%,
        "Negative Binomial:",
        [
          trial repeated until $a$-th success \
          $X = "num of trials"$
        ],
        [
          $Sym.pmf(X, x) = Sym.numCombin(x-1, a-1) (1-p)^(x-a) p^a$ #h(1fr) $x in {a, a+1, dots}$ \ #v(0.3em)
          $Sym.Expect(X) = a/p$ #h(1.5em) $Sym.Var(X) = (a(1-p))/p^2$
        ],
      ),

      // Hypergeometric (Scoped variables via code block)
      {
        let N_e = $N$
        let N_s = $N_S$
        let N_f = $N_F$

        Sty.disc-card(
          "Hypergeometric:",
          left-w: 30%,
          [
            #Sty.indent() *draw without replacement* \
            $N_e = "num of entries"$ \
            $N_s = "num of \"success\" in entries"$ \
            $n = "num of draws"$ \
            $X = "num of \"success\" obtained"$ \
            _note:_ $(N_e - N_s) = N_f$
          ],
          [
            #grid(
              columns: (auto, 15%, auto),
              align: horizon,
              $ Sym.pmf(X, x) = (Sym.numCombin(N_s, x) Sym.numCombin(N_e - N_s, n-x)) / Sym.numCombin(N_e, n) $,
              [],
              $ max(0, n-(N_e - N_s)) <= x <= min(N_s, n) $,
            )
            $Sym.Expect(X) = n dot N_s / N_e$ \
            $Sym.Var(X) = n dot N_s / N_e (1 - N_s / N_e)((N_e - n)/(N_e - 1))$
            #line(length: 100%, stroke: 0.3pt + luma(180))
            _Approx.:_ Hypergeom. $approx$ Binomial when $N_e >> n$: \
            $Sym.pmf(X, x) approx Sym.numCombin(n, x) p^x (1-p)^(n-x), quad p = N_s / N_e$
          ],
        )
      },

      // Poisson
      Sty.disc-card(
        "Poisson Distribution:",
        left-w: 40%,
        [
          $n = "num of " Delta t$ \
          $X = "occurrences in " t = n Delta t$ \
          $mu = Sym.Expect(X) = n p = lambda t$ \
          $p = Sym.P(1 "occurrence in each" Delta t)$ \
          - $n -> oo, p -> 0, mu "is finite"$
          - $Sym.P(>= 2 "occ. in" Delta t) -> 0 (= Sym.littleO(Delta t))$
          - occurrences in each $Delta t$ are independent
        ],
        [
          #grid(
            columns: (auto, 10%, auto),
            align: horizon,
            $ Sym.pmf(X, x) = mu^x / x! e^(-mu) = ((lambda t)^x) / x! e^(-lambda t) $,
            [],
            $x in {0, 1, dots}$,
          )
          $ Sym.Expect(X) = mu = lambda t $
          $ Sym.Var(X) = mu = lambda t $
        ],
      ),

      // Multinomial (no more manual `below: 0em, end-line: none` needed!)
      Sty.disc-card(
        "Multinomial Distribution:",
        [
          #Sty.indent-blk[Similar to Binomial Distribution but each trial has *multiple* mutually exclusive outcomes]
          $n = "num of trials"$ \
          $m = "num of possible outcomes each trial"$ \
          let $k in {1, dots, m}$ be a specific outcome,
          #Sty.indent-blk[
            $p_k = $ probability of getting $k$ in each trial \
            $X_k = $ num of $k$ over the $n$ trials
          ]
        ],
        [
          $ Sym.P(X_1 = x\, dots \, X_m = x_m) = Sym.numCombin(n, x\, dots\, x_m) med p_1^(x)dots p_m^(x_m) $ #v(0.3em)
          #h(1fr) where $x_k in {0, dots, n}$ and $sum_k x_k = n$ #h(10%)
        ],
      ),
    )
  ]
]

#pagebreak()

#Sty.sec-header("Continuous Distributions")
#Sty.card[
  #Sty.indent-blk[
    #Sty.card-list(
      // Normal
      Sty.cont-card("Normal Distribution:", inline: true, body-indent: 2)[
        $Sym.pdf(X_("N.D."), x) = 1 / (sigma sqrt(2pi)) e^(-(x-mu)^2 / (2sigma^2)), quad x in (-oo, +oo)$
      ],

      // Standard Normal (with introductory note grouped cleanly inside the item)
      [
        Let $Z$ follow S.N.D. \
        #Sty.cont-card("Standard Normal Distribution:")[
          #grid(
            columns: (auto, 1fr),
            column-gutter: 6pt,
            row-gutter: 0.5em,
            [*PDF:*], [$Sym.pdf(Z, z)$: N.D. with $mu = 0, sigma = 1$],
            [*CDF:*], [$F(z) = Sym.cdf(Z, z) = 1 / sqrt(2pi) integral_(-oo)^z e^(-t^2 / 2) dif t$],
            [*Critical Value:*], [$z_alpha : quad Sym.P(Z > z_alpha) = Sym.P(Z < -z_alpha) = alpha, quad alpha in (0, 1)$],
            [$bold(Z(X) = (X - mu)/sigma)$:], [$Z(X)$ follows *S.N.D.* for *N.D.* random variables $X$],
            [$bold(Sym.pBetween(X_("N.D."), a, b))$:], [$= F((b-mu)/sigma) - F((a-mu)/sigma)$, where $F$ is CDF of $Z$],
          )
        ]
      ],

      // Log-Normal
      Sty.cont-card("Log-Normal Distribution:", inline: true, body-indent: 2)[
        $X_("L.N.D.")(Z, mu, sigma) = e^(mu + sigma Z)$
      ],

      // Normal Approx to Binomial
      Sty.cont-card("Normal Approx. to Binomial:", body-indent: 2)[
        Let $X_("B.D.") ~ "Bin"(n, p)$ and $X_("N.D.") ~ "N"(mu = n p, sigma^2 = n p(1 - p))$. \
        Suitable when expected successes $n p > 15$ and failures $n(1 - p) > 15$. \
        *Continuity Correction:* $Sym.pmf(X_("B.D."), x) approx Sym.pBetween(X_("N.D."), x-0.5, x+0.5)$
      ],

      // Gamma
      Sty.cont-card("Gamma Distribution:", body-indent: 2)[
        Predicts waiting time until the $alpha$-th event occurs, i.e., $(alpha - 1)$ events over waiting time:
        $
          Sym.pdf(X, x) = cases(
            1 / (beta^alpha Gamma(alpha)) x^(alpha-1) e^(-x/beta) & "for " x > 0\, alpha > 0\, beta > 0\,,
            0 & "otherwise"
          )
        $
        where $Gamma(x) = (x - 1)Gamma(x - 1)$ and $Gamma(1) = 0! = 1$ \
        $Sym.Expect(X) = alpha beta quad Sym.Var(X) = alpha beta^2$
      ],

      // Exponential
      Sty.cont-card("Exponential Distribution:", body-indent: 2)[
        Special Gamma Distribution with $alpha = 1$ ($beta > 0$):
        $
          Sym.pdf(X, x) = cases(
            1 / beta e^(-x/beta) & "for " x >= 0\,,
            0 & "otherwise"
          )
        $
        *CDF:* $Sym.cdf(X, x) = 1 - e^(-x/beta)$ for $x >= 0$ $quad$ *Memoryless:* $Sym.P(X > t + s mid(|) X > t) = Sym.P(X > s)$ \
        $Sym.Expect(X) = beta quad Sym.Var(X) = beta^2$
      ],
    )
  ]
]
#Sty.sec-header("Definition")
#Sty.card[#Sty.indent-blk[
  #Sty.card-list[
    *Convergence in Probability*
    #Sty.indent-blk[
      We define that a sequence $X_1, X_2, dots $ converges to $alpha$ in probability
      #stack(
        dir: ltr,
        "if ",
        $
          forall epsilon > 0, med lim_(n->infinity) Sym.P(abs(X_n - alpha) >= epsilon) = 0
        $, 
        1.5em,
        $(alpha in bb(R))$
      )
    ]
  ]
]]
#Sty.sec-header("Theorems")
#Sty.card[#Sty.indent-blk[
  #grid(
    columns: (2fr, 3fr), column-gutter: 2em,
    Sty.card[
      *Markov Inequality*
      #Sty.indent-blk[
        for any $X$ that only takes nonnegative values,
        $
          forall a > 0, Sym.P(X >= a) <= frac(Sym.Expect(X), a)
        $
      ]
    ],
    Sty.card[
      *Chebyshev's Inequality*
      #Sty.indent-blk[
        for any $X$ with mean $mu$ and s.d. $sigma$,
        $
          forall k > 0, Sym.P(|X - mu| >= k sigma) <= frac(1, k^2)
        $
      ]
    ]
  )
  #Sty.card-list[
    *Weak Law of Large Numbers*
    #Sty.indent-blk[Sample mean $M_n$ converges in probability to mean $mu$.] #v(0.2em)
    #Sty.indent-blk(lev: 2)[
      for some _independent_ $X_1, X_2, dots, X_n$ with the _same_ mean $mu$ and variance $sigma^2$, we have
      $
        forall epsilon > 0, "as "n->infinity, Sym.P(abs(M_n - mu) >= epsilon) = Sym.P(abs(frac(1,n) sum_(k=1)^n X_k  - mu) >= epsilon) -> 0
      $
    ]
  ][
    *Central Limit Theorem*
    #Sty.indent-blk[
      for _independent_ and _identically distributed_ $X_1, dots, X_n$ with mean $mu$ and _finite_ non-zero variance $sigma^2$, 
      #grid(
        columns: (auto, auto, auto),
        column-gutter: 0.3em,
        align: (right, left, left),
        "we have: ",
        $
          "sample mean" = M_n = frac(1,n) sum_(k=1)^n X_k 
        $, [],
        "and: ",
        $
          Sym.Expect(M_n) = frac(1,n) sum_(k=1)^n Sym.Expect(X_k) = mu 
        $, 
        $
          Sym.Var(M_n) = frac(1,n^2) sum_(k=1)^n Sym.Var(X_k) = frac(sigma^2, n)
        $,
        [], 
        $
          Z_n = frac(M_n - mu, frac(sigma, sqrt(n), style: "horizontal"))
        $
      )
      It is stated that: as $n -> infinity$, *$Z_n$ converges* in distribution *to S.N.D.*
    ]
  ]
]]
#Sty.sec-header("Summation Formulas")
#Sty.card(below: 0em)[#Sty.indent-blk[
  // #set text(size: 8pt)
  #grid(
    columns: (auto, auto),
    column-gutter: 1em,
    stack(
      spacing: 0.7em,
      [*Binomial Thm.:* $sum_(k=0)^n Sym.numCombin(n, k) a^k b^(n-k) = (a + b)^n$],
      [#Sty.indent(lev: 1) $sum_(k=0)^n Sym.numCombin(n, k) = 2^n$, #h(0.8em) $sum_(k=0)^n (-1)^k Sym.numCombin(n, k) = 0 med (n >= 1)$],
      [*Absorption:* $k Sym.numCombin(n, k) = n Sym.numCombin(n-1, k-1)$, #h(0.5em) $sum_(k=0)^n k Sym.numCombin(n, k) = n 2^(n-1)$],
      [#Sty.indent(lev: 1) $sum_(k=a)^n k Sym.numCombin(n, k) = n sum_(k=a-1)^(n-1) Sym.numCombin(n-1, k)$ #h(0.4em) $(1 <= a <= n)$],
      [#Sty.indent(lev: 1) $sum_(k=a)^n k(k-1) Sym.numCombin(n, k) = n(n-1) sum_(k=a-2)^(n-2) Sym.numCombin(n-2, k)$ #h(0.4em) $(2 <= a <= n)$],
      [*Vandermonde:* $sum_(k=0)^n Sym.numCombin(m, k) Sym.numCombin(r, n-k) = Sym.numCombin(m+r, n)$],
    ),
    stack(
      spacing: 0.7em,
      [*Finite Geom.:* $sum_(k=a)^b r^k = (r^a - r^(b+1)) / (1 - r)$ #h(0.5em) $(r != 1)$],
      [*Inf. Geom.* ($|r| < 1$)*:* $sum_(k=a)^oo r^k = r^a / (1 - r)$],
      [#Sty.indent(lev: 1) $sum_(k=1)^oo k r^(k-1) = 1 / (1 - r)^2$, #h(0.6em) $sum_(k=2)^oo k(k-1) r^(k-2) = 2 / (1 - r)^3$],
      [*Neg. Binom.:* $sum_(k=a)^oo Sym.numCombin(k-1, a-1) r^(k-a) = 1 / (1 - r)^a$ #h(0.4em) $(|r| < 1, med a >= 1)$],
      [*Exp.:* $sum_(k=0)^oo x^k / k! = e^x$, #h(0.4em) $sum_(k=1)^oo (k x^k) / k! = x e^x$, #h(0.4em) $sum_(k=2)^oo (k(k-1) x^k) / k! = x^2 e^x$],
      [*Power Sums:* $sum_(k=1)^n k^2 = (n(n+1)(2n+1)) / 6$, #h(0.6em) $sum_(k=1)^n k^3 = frac(n^2 (n+1)^2, 4) $],
    ),
  )
]]