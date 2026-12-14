# The terminal reference square

Theorem `subpower_terminal` in `FPP3.Prism.SubpowerTerminal`
proves the terminal half of the two endpoint estimates for the selected
continuum crossing process. The hypothesis on the sequence is
\(\log B/K\to0\), with \(B=(2+\sqrt{\operatorname{Var}T})\log n\)
and \(K=\lfloor\log_2 n\rfloor\). The sequence constructed from failure
of the positive lower exponent has this property.

## Indexing the rows

Number rows starting with zero, and let \(h\) be the ceiling of
\(\log_2(K^{10})\). At each exposure level \(k\) in the working range,
\[
   r_{jk}=2^{k-h}2^j,\qquad
   S_j=\sqrt{2^{-k}r_{jk}}=\sqrt{2^{j-h}} .
\]
Set \(Q=B^{1100}\), \(\eta=(\log B/K)^{1/4}\). The last index is
\(J=h+\lfloor\log_2((\eta Q)^2)\rfloor\). The code proves for all
sufficiently large members of the sequence
\[
  \eta/2\le S_J/Q\le\eta,\quad
  J\le4422\log B,\quad
  \sum_{j<J} S_j/Q\le3\eta .
\]
All radii have \(B^{1000}\le r_{jk}\le\sqrt n\). This upper bound
suffices for the boundary terms here.

## The signed actual mean

Fix an exposure level, and abbreviate \(r=r_{jk}\). At the two
planes \(i\) and \(i+r\) the prices with respective ages \(r\)
and \(2r\) have exactly the same cut. On the common alignment event
one can extend the first path by the relevant original subarc.
Off that event one pays the price range. Averaging over planes, the
index shift adds at most \(r\) copies of the price range divided
by the number of planes.

These costs, including the mesh error and divided by \(S_j\), sum
to at most \(1/K\) on each row. Inserting that estimate into
[the square inequality](RowMoments.md) gives
\[
  F_1^{(J)}(x^2)
  \le 4C\big((K^{-1}+\sqrt{\log B/K})/\eta+\eta\big)
  \longrightarrow 0 .
\]
Here the expectation defining \(F_1^{(J)}\) keeps the actual
crossing record and coarse observation fixed while completing the
innovation independently.

The companion result `arraySquare_double` compares adjacent
second moments on the same indexing scheme. The vanishing terminal
estimate alone does not give a contradiction. This still requires the
first endpoint and control of the changes in the square averages
across the intervening rows.
