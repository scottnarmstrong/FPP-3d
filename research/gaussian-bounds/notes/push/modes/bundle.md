# A Gaussian representation of a pair of directed fields

This result concerns any law \(F\) of the compact family. There is no exact scaling hypothesis and no assumption on a slow mode or on a departure. Assume *Content*, *Rate*, *Rotations* and *Reversal* with their continuum inputs. We will state separately where we use *The marked spectral measure and geodesic overlap* (Overlap). We use \(F\) for the random field too.

Let \(P_b=\exp(-bM)\) be the time mass semigroup of *Content*, where \(M\) is the time mass of the spectral set in the interval under consideration. We use its consistent couplings on the entire time axis with \(b\) always in the original units. Write \(P_b^I\) for the same operator acting just on the factor of a subinterval \(I\). Take all trips \(i\) with dyadic time endpoints and rational space endpoints, with cost \(Z_i\) and path \(\gamma_i\) in \(F\). Put
\[
                  H_{ij}(F)=\int_{I_i\cap I_j}
                           \mathbf1_{\{\gamma_i(t)=\gamma_j(t)\}}\,dt .    \tag{1}
\]
In particular \(H_{ii}=|I_i|\).

**Theorem 1.** Suppose \(F,G\) have the coupling \(P_b\), \(0<b<\infty\). There is a countable real vector \(U=U(F,G)\) with conditional law
\[
                             U\mid F\sim N(0,2b H(F)).
\]
It is determined by the two fields, and conversely \(G\) is determined by \(F,U\). The representation respects time layers, common affine frames and rotations. There is a canonical choice, given in §1. For the axial cost on a dyadic interval of length \(s\) it satisfies
\[
           \mathbf E\,|Z_s(G)-Z_s(F)-U_s|^2=o(s)\qquad(s\downarrow0).
                                                                         \tag{2}
\]
This choice is unique among representations with the time and space properties and (2) in the sense made precise in §4.

**Theorem 2.** There is a family \(X_v\), indexed by vectors \(v\) in any real separable Hilbert space, with marginal law \(F\), independent joint time layers and pair conditional operators
\[
                           P_{\|v-w\|^2/2}\quad\text{for }X_v,X_w .        \tag{3}
\]
These properties determine all the joint laws. The field \(X_0\) can be taken to be \(F\), and conditionally on it the vectors \(U(F,X_v)\) are centered jointly Gaussian with covariances
\[
                   \mathbf E[U_i(F,X_v)U_j(F,X_w)\mid F]
                             =\langle v,w\rangle H_{ij}(F).               \tag{4}
\]
Use \(U(F,F)=0\). Conversely, any finite list with independent joint layers and all pair conditional operators \(P_{b_{ij}}\), \(0\le b_{ij}<\infty\), has this law for some Euclidean configuration, with \(b_{ij}=\|v_i-v_j\|^2/2\).

## 1. A sum of centered replacements on infinitesimal intervals

For any observation \(f=f(F)\) in the form domain of \(M\) on a bounded dyadic interval, let \(F^{G_I}\) use just the time layer of \(G\) on the cell \(I\) and otherwise \(F\). Set
\[
              U_h(f)=\sum_{|I|=h}
                     \big[f(F^{G_I})-(P_b^I f)(F)\big],                   \tag{5}
\]
where the sum uses a dyadic partition of that interval. Given the whole \(F\), the \(G\) layers are independent with the respective conditional kernels. In particular these summands are conditionally independent and centered.

For a vector \(f\) write \(\nu_f\) for its squared time spectral measure and \(m(I)\) for the mass in \(I\) on this resolution. If \(h'\le h\) are dyadic, direct conditioning gives
\[
 \mathbf E[U_h(f)U_{h'}(f)]
  =\int \sum_{\substack{|I|=h,\ |J|=h'\\J\subset I}}
                e^{-b m(I\setminus J)}(1-e^{-2b m(J)})\,d\nu_f.          \tag{6}
\]
Indeed the disjoint terms vanish. In a nested term the two refilled fields share \(G\) on \(J\), are coupled by \(P_b\) on \(I\setminus J\), and use the same \(F\) everywhere else. Subtracting the product of the two conditional predictions inserts \(P_{2b}\) on \(J\). This gives (6) by multiplication of the commuting factors.

The integrand is bounded by \(2b M\) and tends to \(2b M\) as both meshes go to zero by diffuseness. The form domain condition is precisely integrability of \(M\). Hence \(U_h(f)\) converges in \(L^2\) on the given pair to a linear map \(U(f)\), with
\[
           \mathbf E[U(f)U(g)]=2b\langle M^{1/2}f,M^{1/2}g\rangle .
\]
An observation depending on a dyadic subinterval gives the same answer using only that interval, since the summands outside it vanish. Put \(U_i=U(Z_i)\), using the cost and overlap form in *Content*.

## 2. The conditional law

Use first smooth bounded functions \(f,g,k\) of finite lists of the costs with bounded first two derivatives. In particular all their products lie in the form domain. Writing \(D_I=1-P_b^I\), we have
\[
\begin{split}
 \mathbf E[k U_h(f)U_h(g)]
   &=\sum_I \mathbf E\,k\{P_b^I(fg)-(P_b^I f)(P_b^I g)\}\\
   &=\sum_I \mathbf E\,k\{f D_I g+g D_I f-D_I(fg)-D_I f D_I g\}.
\end{split}
\]
As forms \(\sum_I D_I\to bM\) by diffuseness and dominated convergence on the spectral resolution. The final product contributes \(o(1)\) since \(\sum_I\|D_I f\|_2^2\to0\) by the same reasoning, and likewise for \(g\). The overlap identity of *Content* and the product rule for ordinary derivatives of the tests now give
\[
        \mathbf E[U(f)U(g)\mid F]
            =2b\sum_{i,j} \partial_i f\,\partial_j g\, H_{ij}(F).         \tag{7}
\]
Indeed testing against \(k\) cancels both derivatives of \(k\), and the tests generate the field, allowing enlargement of the initial interval. Smooth truncation with bounded derivatives extends (7) to the costs themselves by form convergence.

For a finite real linear combination \(f\) of costs, the conditional variance sum of (5) tends in \(L^1\) to (7) with \(g=f\), since the sum equals \(\mathbf E[U_h(f)^2\mid F]\). The Lindeberg condition holds in probability. For details, each cost change on one cell, compared with using kinetic cost there, is at most \(q_F(h)(1+|\log h|)^C\) outside probability \(O_N(h^N)\), with bounded fourth moments. This applies to either marginal, by conditioning on the ordinary exterior of that cell, using its induced count moments by drift from the given point pair, and applying the correction tail bound and kinetic tile comparison of *Rate*. The same holds for conditional means by clipping first and applying the moment bound to the omitted part. More directly, center the difference from the kinetic trial after clipping at the indicated bound. The sum of the \(L^2\) errors of the summands can be made \(o(1)\) by choosing \(N\) large. The centered clipped summands are uniformly \(o(1)\) in absolute value, and the total conditional variance still converges in \(L^1\).

Thus the conditional characteristic functions converge in probability to the centered Gaussian characteristic function with variance (7), for instance by taking almost surely converging subsequences of the variance sums and using the independent array theorem conditionally. But (5) converges in \(L^2\), so the conditional characteristic functions also converge to those of \(U(f)\). This proves the claimed conditional law.

Here is a detail on the choice of trips and partitions in §§1–2. The direct form identity of *Content* uses aligned dyadic cells. The reasoning to this point applies first on those cells. To extend to arbitrary dyadic endpoints and to check locality of the resulting vector, partition a trip into finitely many aligned cells. Approximate the true endpoint positions and the joins on these cells by grids of rational points in increasing boxes of vanishing mesh. For the two outer positions use prescribed convergent approximants. Minimize over the internal grids, using the smooth minimum \(-\beta^{-1}\log\sum_\ell e^{-\beta C_\ell}\) on the finitely many itinerary costs \(C_\ell\). Take \(\beta\) large enough for the logarithm of their count divided by \(\beta\) to tend to zero. The smooth minimum tends in \(L^2\) to the true cost, by continuity and the correction bounds using also one fixed bounded trial.

For the energy use the Hilbert space over the union of the countably many path graphs, with measure \(dt\) times counting measure on the distinct positions at \(t\). This can be done by enumerating the graphs and ignoring positions already enumerated at each time. Write \(e_i\) for the function equal to one on graph \(i\) and zero elsewhere. Its inner products are \(H_{ij}\). The form for the smooth minimum is exactly the expected squared norm of the weighted average of graph indicators of its itineraries, with weights proportional to \(e^{-\beta C_\ell}\), by the chain rule in *Content*. The analogous formula holds for differences. All these vectors have norm at most the square root of the duration.

Almost surely every sequence of itineraries with costs tending to the true minimum converges uniformly to the true geodesic by compactness, lower semicontinuity and uniqueness. Their paths eventually agree exactly on every compact subinterval of the interior of each fixed cell by the finite restrictions property of *Midpoints*. Thus their graph indicators converge in the indicated Hilbert norm to the indicator of the true trip, enlarging the graph family by the latter if needed. The total weight of itineraries at any fixed excess tends to zero by the choice of \(\beta\). Hence the weighted averages converge in norm to the same limit, and also in mean square by boundedness. Closedness of the spectral form gives the extension, also for smooth bounded cylinders by the same calculation with their derivatives. This argument additionally gives two useful facts.
* The closed span of the \(e_i\) contains restrictions of every such graph to subintervals with dyadic endpoints, by taking a partition at the desired cuts. It is the entire Hilbert space of functions on the graph union, since time cuts generate the Borel sets there.
* \(U\) of each approximating smooth minimum is the same weighted sum of the \(U\)'s for the individual aligned subtrips, summing the pieces of each itinerary. This follows by (7), since the conditional variance of the difference from this sum is zero. It converges in \(L^2\) to \(U\) of the true minimum by (6). In particular \((F,U)\) over a finite dyadic partition is generated by its separate restrictions to the parts. Also any fixed spatial endpoints can be included by the same approximation.

## 3. Short-time approximation and inversion

For any given cost \(Z\), taking the product with \(Z(G)\) in (5) as in (6) gives
\[
  \mathbf E[(Z(G)-Z(F))U(Z)]
                      = 2b\int M e^{-b M}\,d\nu_Z .                       \tag{8}
\]
Indeed the integrand at mesh \(h\) is the sum of \(e^{-b(M-m(I))}(1-e^{-2b m(I)})\) and is dominated by \(2b M\).

For \(Z=Z_s\) one has \(\int M\,d\nu_Z=s\) by *Content*. By the recovery formula of *Rate*,
\[
           \int(1-e^{-bM})\,d\nu_Z
              =\tfrac12\mathbf E|Z(G)-Z(F)|^2=bs+o(s).
\]
Since \(x(1-e^{-x})\le2(x-1+e^{-x})\) for \(x\ge0\), it follows that \(\int M(1-e^{-bM})\,d\nu_Z=o(s)\). Together with (7) and (8) this proves (2).

Now sample two copies \(G',G''\) independently given \((F,U)\). Their joint time layers are independent. Indeed on a dyadic partition the original pair law is a product and the conditioning information splits by parts as verified above, so the conditional laws tensorize. Use a countable exhaustion for the entire time axis. Independence on all other intervals follows by approximation and continuity of costs at positive time gaps. The pair is stationary under dyadic time translations, and hence under all translations. It has common moving frame and rotation invariance. To see the required equivariance of the information, the conditional operators \(P_b^I\) commute with the corresponding frame and rotation on each time layer since mass is constructed from occupation counts. The replacement sum (5) transforms on a cost by applying the same construction at the transformed endpoints, the deterministic kinetic compensation cancelling. For dyadic time translations the fine meshes agree exactly after translating. The endpoint extension above then applies in both directions. Thus the conditioning sigma field is carried to itself under each fixed transformation. These assertions about completed sigma fields suffice for the symmetries of the disintegration.

By *Rotations* and *Reversal* the new pair therefore has the classified coupling or is independent. But (2) gives
\[
                         \mathbf E|Z_s(G')-Z_s(G'')|^2=o(s).
\]
Independence is excluded since \(q_F(s)^2/s\to\infty\). The classified parameter is zero by recovery, so \(G'=G''\) almost surely. This proves that \(G\) is a measurable function of \((F,U)\), denoted by \(B_b(F,U)\) on its distribution. The same argument on the dyadic time factors, or independence of the exterior information, shows the reconstruction on each dyadic interval uses its own information alone. All measurability assertions can use the countable cost coordinates and the stated countable vector, with Borel versions on standard probability spaces.

## 4. Euclidean configurations

The asserted uniqueness for Theorem 1 is the following. On a triple \((F,G,U')\) suppose the pair has law \(P_b\), \(U'\) has the specified conditional law given \(F\), and (2) holds with \(U'\). Require joint independence of the time layers of this triple, using the subtrip convention above, with dyadic stationarity, common moving frames and rotations acting on the vector by the corresponding changes of the trips. Then \(U'=U(F,G)\) almost surely. Indeed \(G'=B_b(F,U')\) has the same joint law with \(F,U'\) as \(G,F,U\) in the corresponding order. The pair \(G,G'\) again satisfies the classification hypotheses by the time and space properties just proved, and has short difference \(o(\sqrt{s})\) in \(L^2\) by (2). Thus \(G'=G\), proving the claim.

For Theorem 2 sample conditionally on \(F\) centered Gaussian vectors \(U^v\) with the covariance on the right of (4). These kernels exist since both factors are Gram matrices. Equivalently take independent copies of the conditional vector with covariance \(H\) on an orthonormal basis, and combine them linearly in \(L^2\). Put
\[
             X_v=B_{\|v\|^2/2}(F,U^v)\quad(v\ne0),\qquad X_0=F .
\]
Then \(U(F,X_v)=U^v\) by the reconstruction above. The whole family has independent time layers by construction. Indeed the restricted Gaussian vectors in separate layers have zero conditional cross covariance, and their marginal covariances use the corresponding \(F\) layer alone. Symmetries are preserved because the conditional covariances are defined by overlap, and each individual reconstruction is equivariant. More explicitly for a fixed transformed rational trip use the \(L^2\) approximations above for the changed endpoints. The covariance of the enlarged Gaussian lists is again given by overlap by their Hilbert norm convergence, and the transformed reconstructing maps agree for each index almost surely by their single-index laws. This suffices for every finite joint law.

For each pair \(X_v,X_w\), (2) in the common representation and (4) give
\[
            \lim_{s\downarrow0}\frac{\mathbf E|Z_s(X_v)-Z_s(X_w)|^2}{2s}
                                      =\tfrac12\|v-w\|^2 .
\]
Apply *Rotations*, *Reversal* and recovery as before to obtain (3). The uniqueness of finite lists given their pairs is the last section of Couplings induced by a small shift (`turn.md`). Only the cell comparison there is being used, with its single-law count and form inputs. Thus (4) also holds for any other realization of the same family. Conversely, for a prescribed finite coupling list, the matrices
\[
           \left(\frac{\mathbf E|Z_s(X_i)-Z_s(X_j)|^2}{s}\right)_{ij}
\]
are squared Euclidean distance matrices and converge to \((2b_{ij})_{ij}\). This class of matrices is closed, by forming the Gram matrices of the differences to any one index. So some Euclidean configuration realizes the parameters and uniqueness proves Theorem 2. \(\square\)

## 5. The derivative in a parameter direction

One consequence of the representation is an identity of random variables. For every fixed \(v,w\), at \(X_v\) the vector \(U(X_v,X_{v+w})\) is the derivative along \(w\) of the costs in this family. This derivative uses \(L^2\) convergence. It exists since the covariance kernel of a trip \(Z\) along the line is
\[
                   C(r)=\int e^{-\|w\|^2 r^2 M/2}\,d\nu_Z,
\]
which is twice continuously differentiable by \(\int M\,d\nu_Z<\infty\). The covariance of two difference quotients tends to \(-C''(0)\), and hence these quotients are Cauchy. By (4) the vectors \(U(X_v,X_{v+rw})\) equal \(r U(X_v,X_{v+w})\) almost surely for each fixed \(r\), using the translation invariance in parameter space given by uniqueness. For the pair \(X_v,X_{v+rw}\), (8) thus gives
\[
 \mathbf E\!\left[\frac{Z(X_{v+rw})-Z(X_v)}{r}
                   U(X_v,X_{v+w})(Z)\right]
         =\|w\|^2\int M e^{-\|w\|^2 r^2 M/2}\,d\nu_Z
                \longrightarrow \|w\|^2\,|I_Z| ,
\]
where \(I_Z\) is the trip interval. The limiting second moments on both sides are this same number. This proves the identity. In particular any two fields at different points of a parameter line determine all other fields at prescribed points on that line by taking the vector (5), multiplying by the signed displacement ratio and reconstructing.

## 6. The same Gaussian vector on the shared graph

Here use also the identity at positive \(b\) of *Overlap*, Theorem 1. We show that the Gaussian representation gives a pathwise rule for a derivative **orthogonal** to the line of a given pair. In particular this derivative, even after conditioning on the two fields, uses the same Gaussian randomness at exactly equal positions.

In (3) take orthonormal \(e_1,e_2\) in the parameter space, \(F=X_0\), \(G=X_{r e_1}\), \(r>0\), \(b=r^2/2\). Denote by \(V_F,V_G\) the derivatives in direction \(e_2\) at those two points, as in §5. Given \((F,G)\), each of the two vectors separately is a standard Gaussian process on its own graph Hilbert space, with covariance (1) at its own field. Indeed at \(F\) this vector is independent conditionally on \(F\) of \(U(F,G)\) by (4), and \(G\) is a function of \(F,U(F,G)\). The same holds at \(G\) by translation and the reconstruction in the reverse direction.

**Theorem 3.** Given \((F,G)\), the two graph unions agree up to time-null sets on each graph, and the two derivative vectors are restrictions of **one** standard Gaussian process on this common Hilbert space. In particular
\[
    \mathbf E[V_F(i)V_G(j)\mid F,G]
     =\int_{I_i\cap I_j}\mathbf1_{\{\gamma_i^F(t)=\gamma_j^G(t)\}}\,dt .    \tag{10}
\]
The graph agreement is already in *Overlap*; we will derive it in the course of identifying the derivatives.

For each field denote its graph indicators by \(p_i^F,p_i^G\), in the common ambient Hilbert space of functions on the union of both families. The conditional Gaussian vectors define linear isometries \(V_F(p),V_G(p)\) into conditional \(L^2\) on their respective closed spans, determined on the countable graph lists. Random coefficients measurable with respect to \((F,G)\) are allowed. Orthogonality of vectors living on disjoint time cells holds **between** the two families too, conditionally on \((F,G)\), since the entire list including the auxiliary parameter fields has independent time layers. Use the subtrip representation of §2 on a dyadic partition. These conditional statements can all be made simultaneously on the countable rational lists.

For a fixed point pair in a cell \(I\) of length \(h\), use \(p^F,p^G\) for the corresponding two indicators and \(Z\) for its cost test. Differentiating the parameter covariance from (3) in the two \(e_2\) directions, justified as in §5, gives
\[
        \mathbf E[V_F(p^F)V_G(p^G)]
                    =\int M e^{-bM}\,d\nu_Z
                    =\mathbf E\langle p^F,p^G\rangle .
\]
The last equality uses *Overlap*. Thus both
\[
   \mathbf E|V_F(p^F)-V_G(p^G)|^2,\qquad
   \mathbf E\|p^F-p^G\|^2
\]
equal \(2\int M(1-e^{-bM})\,d\nu_Z=o(h)\) by §3. These estimates are uniform in the endpoints by the common affine frame.

We explain why these short-time comparisons suffice for an entire random graph from \(F\), whose positions can depend on both sides of each cell. Fix a trip \(i\) in \(F\). For any \(\epsilon>0\) and each small cell of its dyadic partition of mesh \(h\), expose its ordinary \(F\) exterior. We can choose from this exterior a list of at most \(N_\epsilon\) deterministic point pairs on the cell. The full graph restricted to the cell can be approximated in expected squared norm within \(\epsilon h\) by the graph of one pair in this list in \(F\), where the **selection** can use the whole \(F\) and the zero function is allowed as a default.

Here are details. Counts of exposed prices have bounded moments by the drift. Discard excessive counts and a fixed high kinetic level, with arbitrarily small probability by the correction tails. Cover the remaining kinetic sublevel by a bounded number of closed product tiles of bounded aperture in cell units. This bound is fixed before \(h\); the covering can use grid cells. For a selected tile containing the full winning pair, its path in the cell minimizes for the prices restricted to that tile. After moving to the tile frame these prices lie on fixed compact sets. Normalize each separately to have minimum zero. We need only retain offers below a sufficiently large fixed bound, since the oscillation of the bounded-aperture cost array is tight. This last assertion is uniform across the bounded number of tiles. Use rational grids in physical positions with mesh a sufficiently small fixed multiple of \(W(h)\) on these tiles, allowing a small enlargement.

For clarity, we justify uniformly the approximation by these grids for a single deterministic compact pair of offer sets. If it failed along finer grids, take a subsequence in the normalized units and the moving frames on which the laws converge and the compact offer sets converge in Hausdorff distance. Realize convergence of fields locally uniformly and of the corresponding priced optimizing paths. Indeed compactness, motion bounds and uniqueness for the limiting deterministic prices give the latter convergence. Rounding the two selected sites to the grid gives point trips in the same marginal converging to the same unique path, again by compactness, since a different limiting path with those sites would give another priced minimizer. Convergence of paths here is in probability, obtainable also by passing to joint subsequential limits. On any fixed compact interior strip they agree exactly with probability tending to one by the near-path meeting estimate on both sides and uniqueness of the priced optimizer. In detail the twins estimate first forces a meeting on either side under the uniform position and upper action bounds, which are tight. Between meetings a different piece of the grid optimizer would contradict uniqueness by exchanging the two minimizing pieces. Take the omitted fraction arbitrarily small. This proves the claimed uniformity, and the bounded union of tiles gives the assertion by conditioning on the exterior. No grid selection needs information about \(G\).

With these same selected labels form the two piecewise graph functions \(p_h^F,p_h^G\). Use identical zero defaults. Then
\[
 \mathbf E\|p_i^F-p_h^F\|^2\le\epsilon |I_i|,\qquad
 \mathbf E\|p_h^F-p_h^G\|^2+
 \mathbf E|V_F(p_h^F)-V_G(p_h^G)|^2=o(1)
\]
for fixed \(\epsilon\). Indeed the latter two comparisons sum by disjoint supports and the conditional orthogonality above. Bound each cell by summing the errors over its entire list before selection. Conditional on the exterior used to choose the list these errors have the uniform \(o(h)\) estimate just proved, by joint time independence. The list size is bounded.

Letting \(\epsilon\downarrow0\) along a diagonal sequence shows that \(p_i^F\) belongs to the closed \(G\) span almost surely, and \(V_G(p_i^F)=V_F(p_i^F)\) by conditional isometry. This holds simultaneously on the countable family. Reverse the roles for the other inclusion and use the density in §2. This proves Theorem 3. \(\square\)

## 7. Shifts of the conditional Gaussian input

Still write \(r=\sqrt{2b}>0\). Denote by \(\mathcal H_F\) the graph Hilbert space of §2 on the whole time axis. Given \(F\), let \(W\) be its standard Gaussian process, so
\[
                           G=B_b(F,rW).
\]
Here \(rW\) denotes its evaluations on the countable graph list. If \(h\in\mathcal H_F\) is chosen measurably from \(F\), the notation \(W+h\) means addition of \(\langle h,p\rangle\) to \(W(p)\). Put \(G_\lambda=B_b(F,r(W+\lambda h))\). This is defined for each fixed \(\lambda\) by absolute continuity of the Gaussian translation given \(F\). Representatives of \(h\) can be taken measurable on the countable union and zero elsewhere.

**Proposition 4.** For any prescribed trip with dyadic time endpoints, almost surely the cost has a locally absolutely continuous version in \(\lambda\), with
\[
              \frac{d}{d\lambda} Z_i(G_\lambda)
                         = r\int_{I_i} h(t,\gamma_i^{G_\lambda}(t))\,dt  \tag{11}
\]
for almost every \(\lambda\).

Take an independent standard Gaussian process \(V\) on \(\mathcal H_F\) given \(F\). Rotation of \(W,V\) gives the pair of coordinates of the Euclidean family in the plane, using
\[
          G(\theta)=B_b(F,r(\cos\theta\,W+\sin\theta\,V)).
\]
By §5 the \(L^2\) derivative at \(\theta=0\) of \(Z_i(G(\theta))\) is \(r\) times the derivative at \(G\) in the orthogonal direction. Indeed the parameter curve differs from its tangent line by \(O(\theta^2)\), and costs are Lipschitz in the parameter in \(L^2\) by \(1-e^{-x}\le x\) and the form identity in *Content*. By §6 this derivative is \(rV(p_i^G)\), where the vector inserted in \(V\) is known given \((F,W)\).

For clarity this implies the conditional Gaussian weak derivative formula directly. For a finite smooth bounded cylinder \(\phi(W)\) with bounded first derivatives, differentiate
\[
           \mathbf E[Z_i(G(\theta))\,\phi(W)\,V(h)]
\]
at zero. First take \(h\) of bounded norm. The derivative just computed gives \(r\mathbf E[\phi(W)\langle p_i^G,h\rangle]\). Alternatively rotate \((W,V)\) back in the expectation and differentiate the two test factors, giving
\[
          \mathbf E[Z_i(G)(W(h)\phi(W)-\partial_h\phi(W))].
\]
One may include arbitrary bounded \(F\)-measurable multipliers. The formula can be used conditionally by choosing a measurable orthonormal basis of \(\mathcal H_F\) from the graph indicators and approximating in norm. In particular take the unit direction of \(h\) as first basis vector wherever \(h\ne0\). Test against finite cylinders in the remaining coordinates to disintegrate. On the first coordinate this is the usual weak derivative formula for a Gaussian density, or equivalently the ordinary weak derivative formula after dividing compactly supported tests by that density. Thus the cost on almost every such line has the absolutely continuous version with (11), also for unbounded random norms by restriction in \(F\). Fixed translations still evaluate this version almost surely by absolute continuity.

## 8. Exact insertion of a potential

**Theorem 5.** For any \(h\) as in §7 the fields \(G=G_0\) and \(G'=G_1\) have almost surely the same finite-action paths and, simultaneously on all such paths \(\gamma\),
\[
             \mathcal A_{G'}(\gamma)-\mathcal A_G(\gamma)
                       =r\int h(t,\gamma(t))\,dt .                         \tag{12}
\]
Thus for each fixed input shift one can obtain the new costs by minimizing the old action with this potential, including potentials of either sign. For any finite-dimensional list of such directions the costs have versions concave in the list of coefficients, with Lipschitz bound in the \(\mathcal H_F\) norm equal to \(r\) times the square root of the duration.

We first take bounded \(h\), say \(|h|\le L\), working on sets of bounded \(\mathcal H_F\) norm in \(F\) if necessary. We write \(\Delta(\gamma,J)\) for the action difference on a subinterval \(J\). Formula (11) gives
\[
 |Z_J(G')-Z_J(G)|\le r L |J|,
 \qquad |Z_J(G')-Z_J(G)|\le
                        r\sqrt{|J|}\,\|h\mathbf1_J\|_{\mathcal H_F} .     \tag{13}
\]
Take these statements simultaneously on the countable trip list, then for every positive duration and pair of positions by continuity. Summing over partitions and using Cauchy–Schwarz proves equality of finite-action classes and both bounds for \(\Delta\). In particular \(\Delta(\gamma,dt)\) is a signed measure with density bounded by \(rL\).

### 8.1. A lower bound on ordinary geodesics

For every trip on the countable list with optimizer \(\gamma_i\) in \(G\), we have almost surely
\[
                     \Delta(\gamma_i,dt)\ge r h(t,\gamma_i(t))\,dt .     \tag{14}
\]
Fix a dyadic subinterval \(J\) and divide it into cells \(I\) of length \(u\). Write \(G^{(I)}=B_b(F,r(W+h\mathbf1_I))\). This field uses \(G'\) on \(I\) and \(G\) outside it, by the separate time reconstruction of §3. Therefore
\[
               \Delta(\gamma_i,J)\ge
                      \sum_{I\subset J}\big(Z_i(G^{(I)})-Z_i(G)\big).
\]
Indeed on the right use \(\gamma_i\) as a trial for each minimum. The sum has a weak limit against every bounded measurable multiplier \(\psi(F,W)\), namely \(r\int_J h(t,\gamma_i(t))\,dt\).

To verify this claim insert (11) on the line in direction \(h\mathbf1_I\). Translate the Gaussian input in the expectation at parameter \(0\le z\le1\). This leaves \(r\int_I h(t,\gamma_i(t))\,dt\) at the original input and replaces \(\psi\) by
\[
 \psi(F,W-zh\mathbf1_I)\exp\left(z W(h\mathbf1_I)
                               -z^2\|h\mathbf1_I\|^2/2\right).
\]
The multiplier difference tends to zero in \(L^1\) uniformly in \(I,z\), since \(\max_I\|h\mathbf1_I\|\to0\) for each \(F\). Indeed approximate the multiplier by bounded Lipschitz cylinders of fixed Gaussian coordinates given \(F\), allowing measurable factors of \(F\). Translation with this density is an isometry on \(L^1\), and for cylinders the assertion follows from the norm bound and Gaussian translation. Use dominated convergence in \(F\). The path integral is bounded by \(rLu\), so summing the errors costs \(o(1)\). This proves the weak limit, and testing against nonnegative \(\psi\) proves (14) first on every dyadic subinterval, then as measures.

Applying the same argument to \(-h\) and using absolute continuity of the translated Gaussian law gives
\[
                   \Delta(\gamma'_i,dt)\le r h(t,\gamma'_i(t))\,dt        \tag{15}
\]
for the corresponding \(G'\) geodesics.

### 8.2. Matching the two bounds

For any two finite-action paths \(\gamma,\pi\) in the realization, the densities of \(\Delta(\gamma,\cdot)\) and \(\Delta(\pi,\cdot)\) agree almost everywhere on their closed coincidence set \(S\). Here is a deterministic argument. Take \(a<b\) in \(S\). Use one partition of \([a,b]\) giving action sums within \(\epsilon\) of the four actions for the two paths and the two metrics. Common refinement is possible since refinement only increases these sums. Add the endpoints of every complementary interval of \(S\) containing any partition point outside \(S\). Outside these finitely many touched intervals the two paths now give exactly the same partition terms in either metric. Inside them the difference of the two partition sums for the same path across the two metrics is bounded by \(rL\) times the total length, by (13). Thus
\[
           |\Delta(\gamma,[a,b])-\Delta(\pi,[a,b])|
                          \le 4\epsilon+2rL |[a,b]\setminus S|.
\]
Let \(\epsilon\to0\) and differentiate at Lebesgue density points of \(S\), using endpoints in \(S\). This proves the assertion.

The countable geodesic graph unions for \(G,G'\) agree up to time-null sets on every graph, since each agrees with that for \(F\) by Theorem 3 and absolute continuity. The deterministic argument and (14)–(15) now give equality on the countable geodesics, almost everywhere on each. They also give equality on every finite-action path for almost every time at which it belongs to the graph union. This last assertion is simultaneous in paths. For each given path use the deterministic comparison with the countably many geodesics.

### 8.3. Off the graph union

We verify the bound
\[
                   |\Delta(\gamma,J)|
                          \le r\int_J |h(t,\gamma(t))|\,dt                \tag{16}
\]
on every finite-action path. This in particular proves that the difference density vanishes where the path is outside the graph union.

Use a realization satisfying (11) on the countable list with its integral identity between 0 and 1. For almost every intermediate parameter \(z\) the field \(G_z\) has the ordinary correction bound on every bounded time range and agrees on this list with the absolutely continuous versions. First work on a dyadic time domain \(J\). Approximate both actions on \(\gamma\) by partition sums on finer dyadic grids. The sums tend to the actions by refinement and continuity at positive gaps. For the calculation at each mesh approximate the positions by rational ones so closely that the two sums change by \(o(1)\), and require also position errors at most the time mesh.

For each such intermediate \(z\), the optimizers of \(G_z\) between the successive rational sites stay uniformly close to \(\gamma\) as the mesh tends to zero. Indeed the action of \(\gamma\) in \(G\) has an upper bound on all subintervals by additivity and the lower correction bounds on the two complementary pieces. Therefore the squared displacements divided by duration remain bounded, by the correction bound and also for the rational sites by their errors. On a segment of length \(u\) and chord deviation \(R\), the kinetic excess at a cut of maximal deviation is at least \(c R^2/u\), whereas the correction terms are bounded by a fixed power of \(1+\log(2+R)\) times a realization-dependent constant in \(G_z\). This gives the claimed confinement.

Apply (11) to every summand and integrate in \(z\). At almost every time the values of \(h\) on the distinct graph positions are square summable. Thus the limsup of the absolute values along any positions converging to \(\gamma(t)\) is at most \(|h(t,\gamma(t))|\), with the zero extension used here. The bound by \(L\) and the preceding confinement yield (16) by dominated upper limits. For general domains use interior dyadic cuts and (13) on the vanishing end pieces. This proof works simultaneously on all paths on the indicated event. Together with §8.2 it proves (12) for bounded \(h\).

Finally truncate \(h\) at integral levels. The second bound of (13) holds without pointwise boundedness, and for comparing any two fixed shifts with their difference on the right, by translation of the Gaussian law. Thus on each bounded time interval the action differences for the truncations converge to the desired ones, uniformly on all finite-action paths. The integrals converge by the same norm bound. This proves (12). For a finite list of directions use every rational combination simultaneously. The minimum over paths of the resulting affine functions of the coefficients is concave, with the claimed Lipschitz bound by Cauchy–Schwarz. This gives versions also at each fixed real combination by (13). \(\square\)
