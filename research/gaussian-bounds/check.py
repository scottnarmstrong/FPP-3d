"""Verify the finite inequalities for the pathwise count using integers.

Run with Python 3.9 or later and the standard library. The table and the
argument in the accompanying note are the complete inputs.
"""
from bisect import bisect_right
from fractions import Fraction as F
from pathlib import Path
from math import isqrt

G = 10**14   # denominator of stored prices and coefficients
Q = 10**5    # denominator of the prefix lengths
P = 24       # number of comparison slopes
R = 10**16   # denominator used in rounding costs
B = F(3, 4)
ELL = F(126,13)
R_POWER = 2 / (2 + B)
KNOTS = [F(1), F(5,6), F(2,3), F(1,2), F(0)]


def check(test, note):
    if not test:
        raise ValueError(note)


def floor_power(z, p):
    """floor(R z**p) by integer root, with the result checked by powers."""
    a, b = p.numerator, p.denominator
    check(z >= 0 and a > 0 and b > 0, 'bad base or exponent')
    n = R**b * z.numerator**a // z.denominator**a
    if n == 0:
        return 0
    x = 1 << ((n.bit_length() + b - 1) // b)
    while True:
        y = ((b - 1) * x + n // x**(b - 1)) // b
        if y >= x:
            break
        x = y
    check(x**b <= n < (x + 1)**b, 'integer root')
    return x


ETA = F(97,100)
PART = F(2,5)
SHARES = [ETA*PART, ETA*(1-PART), 1-ETA]


def lower_prefix(masses, norms):
    """Cover masses at the first levels with squared norm at most one."""
    out = [0]
    for end in range(1,len(masses)+1):
        cap = 10**17
        total = 0
        order = sorted(range(end),key=lambda j:F(norms[j],masses[j]))
        available = sum(masses[j]**2//norms[j] for j in order)
        for j in order:
            m, n = masses[j], norms[j]
            if cap*m*m <= available*n*n:
                total += isqrt(cap*available)
                break
            cap -= n
            check(cap >= 0,'negative norm budget')
            total += m
            available -= m*m//n
        out.append(total)
    return out



def class_prefix(masses,norms,cut):
    """The interval endpoints are supplied in hundredths."""
    T = 10**17
    lower = lower_prefix(masses,norms)
    if cut is None:
        return lower
    for point,left in [(cut[0],True),(cut[1],False)]:
        if not point:
            continue
        saturated=mass=free=miss=0
        for end in range(len(lower)):
            if end:
                m,n=masses[end-1],norms[end-1]
                if 100*m>=point*n:
                    saturated+=n
                    mass+=m
                else:
                    free+=m*m//n
                    miss+=1
            lhs=(T-saturated)*point**2
            if (left and lhs>=100**2*(free+miss)) or (not left and lhs<=100**2*free):
                value=mass+(lhs+100**2*free)//(200*point)
                lower[end]=max(lower[end],value)
    return lower


def nonnegative(a,b,c,lo,hi):
    """a+b*x+c/x on [lo,hi], using pairs of integers for endpoints.
    hi=None stands for infinity. Assumes c>=0.
    """
    if lo[0]*lo[0]*b >= lo[1]*lo[1]*c and b >= 0:
        u,v = lo
        if not u:
            return a >= 0
        return a*u*v+b*u*u+c*v*v >= 0
    if hi is None:
        if b <= 0:
            return b == 0 and a >= 0
    elif hi[0]*hi[0]*b <= hi[1]*hi[1]*c:
        u,v = hi
        return a*u*v+b*u*u+c*v*v >= 0
    return a >= 0 or a*a <= 4*b*c


def joint_test(entries,allocation,xi,u,i,profile=None,last=None,via=None,cut=None,gates=None):
    """Verify all interval and second-prefix conditions in Section 7 of the accompanying note."""
    T = 10**17
    def first(x):
        return x.numerator,x.denominator
    def terms(pos,count):
        weights = [w for w,_ in entries[pos:pos+count][::-1]]
        m = [(T*w*c)//G for w,c in zip(weights,allocation[2*pos:2*pos+count][::-1])]
        n = allocation[2*pos+count:2*pos+2*count][::-1]
        check(min(m)>0 and min(n)>0,'joint masses')
        return weights,m,n
    w1,m1,r1 = terms(0,28)
    if last and via is None:
        w2,m2,r2 = [F(1)],[T*last[0]//G],[last[1]]
        check(min(m2)>0 and min(r2)>0,'terminal masses')
    else:
        w2,m2,r2 = terms(28,24)
    U = class_prefix(m1,r1,cut)
    # Twice the intercept and twice the slope, scaled by T.
    pieces=[]
    def include(left,right,a,b):
        x,y = first(2*a)
        v,w = first(2*b)
        pieces.append((first(left),None if right is None else first(right),x*w,v*y,y*w))
    z=F(0)
    if profile is not None:
        lengths,lines=profile
        end=sum(lengths)
        first_holds=all(a+b*end>=lines[0][1]*end for a,b in lines)
        for k,h in enumerate(lengths):
            slope = (U[k+1]-U[k])/h
            for a,b in (lines[:1] if first_holds else lines):
                include(z,z+h,U[k]-slope*z+T*a,slope+T*b)
            z+=h
        for a,b in lines:
            check(a>=0 and b>=0, 'initial profile')
            include(z,None,U[-1]+T*a,T*b)
    else:
        grid = [1]*4+[xi+(1-xi)*F(j,P)**2 for j in range(P,0,-1)]
        for k,(wt,d) in enumerate(zip(w1,grid)):
            h = 2*wt/(d*d-xi*xi)
            slope = (U[k+1]-U[k])/h
            include(z,z+h,U[k]-slope*z,slope+T*xi*xi/2)
            z+=h
        check(z <= 1/xi, 'last signal')
        for s in KNOTS:
            d=2*xi*s/(1+u+(1-u)*s*s)
            include(z,None,U[-1]+T*(xi-d),T*d*d/2)
    if via is None:
        cover(pieces,w2,m2,r2,T,i,1)
        return
    # The intermediate envelope ordinates have denominator T.
    check(len(via)==23 and 0<via[0] and via[-1]<T and
          all(a<b for a,b in zip(via,via[1:])), 'intermediate ordinates')
    V=[0]+via+[T]
    checks=None
    if gates is not None:
        # Store segment endpoints and the six lines once for this class.
        knots=[0]
        for x in lengths:
            knots.append(knots[-1]+(G*x)//1)
        affine=[]
        for a,b in lines:
            x,y=first(2*T*a)
            v,w=first(2*T*b)
            affine.append((x*w,v*y,y*w))
        checks={}
        for j in range(1,25):
            test=[]
            base=Q*U[0]
            for k,(x,y) in enumerate(zip(knots,knots[1:])):
                m,t=divmod(gates[k][j],Q)
                value=Q*U[m]+(t*(U[m+1]-U[m]) if t else 0)
                delta=value-base
                h=y-x
                # Twice the interpolated lower bound, with denominator Q*h.
                d=2*(base*h-delta*x)
                e=2*delta*G
                for a,b,c in (affine[:1] if first_holds else affine):
                    test.append(((x,G),(y,G),a*Q*h+c*d,b*Q*h+c*e,c*Q*h))
                base+=delta
            for a,b,c in affine:
                test.append(((knots[-1],G),None,a*Q+c*2*base,b*Q,c*Q))
            checks[j]=test
    cover(pieces,[F(b-a,T) for a,b in zip(V,V[1:])],m2,r2,T,i,1,checks)
    # Construct the affine pieces of the intermediate envelope.
    pieces=[]
    z=F(0)
    for k,(wt,y) in enumerate(entries[28:52][::-1]):
        h=2*wt/y
        slope=(V[k+1]-V[k])/h
        include(z,z+h,V[k]-slope*z,slope)
        z+=h
    include(z,None,F(T),F(0))
    if last:
        w3,m3,r3=[F(1)],[T*last[0]//G],[last[1]]
        check(min(m3)>0 and min(r3)>0,'terminal masses')
    else:
        w3,m3,r3=terms(52,24)
    cover(pieces,w3,m3,r3,T,i,2)


def cover(pieces,w2,m2,r2,T,i,label,checks=None):
    def later(x,y):
        return y is not None and (x is None or x[0]*y[1]>y[0]*x[1])
    for end in range(1,len(w2)+1):
        need = -((-T*sum(w2[:end]))//1)
        order = sorted(range(end),key=lambda j:F(m2[j],r2[j]))
        # On a segment, twice the covered mass is 2*H-Rs*x+J/x
        # up to rounding J down.
        H = sum(m2[:end])
        Rs = sum(r2[:end])
        J = 0
        L = (0,1)
        for j in order+[None]:
            Rgt = None if j is None else (m2[j],r2[j])
            for x,y,a,b,c in (pieces if checks is None else checks[end]):
                left = x if later(x,L) else L
                right = Rgt if later(y,Rgt) else y
                if later(left,right):
                    continue
                check(nonnegative(a+2*c*(H-need),b-c*Rs,c*J,left,right),
                      ('joint level',i,label,end,j,x,y))
            if j is not None:
                H -= m2[j]
                Rs -= r2[j]
                J += m2[j]**2//r2[j]
                L = Rgt


def lower_convex(g,y):
    """Floor the lower convex envelope of the linear grid interpolation."""
    h=[]
    for j in range(len(g)):
        while len(h)>=2:
            l,r=h[-2],h[-1]
            if (y[r]-y[l])*(g[j]-g[r]) < (y[j]-y[r])*(g[r]-g[l]):
                break
            h.pop()
        h.append(j)
    for l,r in zip(h,h[1:]):
        p,q=y[r]-y[l],g[r]-g[l]
        for j in range(l+1,r):
            y[j]=y[l]+p*(g[j]-g[l])//q
    return y


def continuation(anchors,shares,net,coeff,pd,tag,chi,scale,bonus,shifts):
    """Sufficient dual test for adaptive second and third comparisons.

    Prices d and supports v are divided by the row price lambda.
    The beta grid and stored support values use a common denominator R.
    """
    check(len(net)==len(coeff)==24*(len(shares)-1) and min(net)>0 and min(coeff)>0,'late list')
    check(len(pd)==29, 'first list')
    start = anchors[0][0]
    end = anchors[-1][0]
    check(0<=start<end and all(start<=p<=end for p,d in pd),'pair domain')
    hull=[]
    for p,d in anchors:
        if hull:
            check(p>hull[-1][0] and d>hull[-1][1],'support order')
        while len(hull)>=2:
            x,y=hull[-2]
            u,v=hull[-1]
            if (v-y)*(p-u)<(d-v)*(u-x):
                break
            hull.pop()
        hull.append((p,d))
    crossings=[(d-y)/(p-x) for (x,y),(p,d) in zip(hull,hull[1:])]
    check(0<min(crossings) and max(crossings)<7,('slope range',tag))
    cuts=set((R*s)//1 for s in crossings)
    cuts.update(R*j//32 for j in range(225))
    cuts.add(R//128)
    cuts.add(10*R)
    g=sorted(cuts)
    ref=[]
    j=0
    for b in g:
        while j<len(crossings) and R*crossings[j]<=b:
            j+=1
        p,d=hull[j]
        ref.append((b*p-R*d)//1)
    # Lower tangent to beta**2 at (k+1/2)/32, or zero.
    psi=[]
    for b in g:
        k=min(447,2*(32*b//R)+1)
        psi.append(max(0,128*k*b-k*k*R))
    # psi=4096*R*tangent. The final tangent continues from seven.
    def bounds(shares,net,coeff,saved,start):
        v=[0]*len(g)
        for t in range(len(shares)-1,-1,-1):
            v=[x+int(shares[t]*y//1) for x,y in zip(v,ref)]
            if t==0:
                break
            base=v
            slope=end*sum(shares[t:])
            rise=[(slope*(r-l))//1 for l,r in zip(g,g[1:])]
            # For a two-comparison row only a suffix of the recurrence has
            # changed. Reuse the calculation just before that suffix.
            if start:
                v=saved[start]
            for j in range((t-1)*24+start,t*24):
                saved[j]=v
                c=coeff[j]/4096
                a,b=c.numerator,c.denominator
                z=net[j]*R
                h=-((-z)//1)
                v=lower_convex(g,[min(y,x+(a*w)//b-h)
                                  for x,y,w in zip(v,base,psi)])
                # In exact arithmetic clip all slopes exceeding the right ray.
                # Flooring each increment and the hull ordinates gives a lower bound.
                for k,delta in enumerate(rise):
                    if v[k+1]>v[k]+delta:
                        v[k+1]=v[k]+delta
        return v

    if chi>1:
        alt=[F(0)]+[chi*x for x in shares[1:]]
        penalties=[chi*c for c in coeff[:24]]+[chi*chi*c for c in coeff[24:]]
        shift=(R*bonus)//1
    saved,saved_alt={},{}
    for j,(p,d) in enumerate(pd):
        if j==0 or shifts is not None:
            start=0
            if j:
                check(len(shares)==2 and len(shifts)==28,'deferred list')
                start=min(k for k,price in shifts[j-1])
                for k,price in shifts[j-1]:
                    net[k]+=price
            v=bounds(shares,net,coeff,saved,start)
            if chi>1:
                prices=net[:24]+[scale*a for a in net[24:]]
                w=bounds(alt,prices,penalties,saved_alt,start)
                w=[x+shift for x in w]
            else:
                w=v
        m=-((-R*p)//1)
        n=(R*d-end)//1
        left=right=None
        for b,y,z in zip(g,v,w):
            k=n*R-b*m
            a=k+R*y
            c=k+R*z
            check(max(a,c)>=0,('grid',tag,j,b,a,c))
            if left is not None and (left<0 or a<0) and (right<0 or c<0):
                # If neither line works at both ends, their positive parts
                # must cover the interval together.
                check((left*c>=a*right) if left>=0 else (a*right>=left*c),
                      ('crossing',tag,j,b))
            left,right=a,c
        check(left>=0,('right ray',tag,j))


def main():
    directory = Path(__file__).parent
    data = [list(map(int, row.split())) for row in (
        directory / 'coefficients.txt').read_text(encoding='ascii').splitlines()]
    prices = [F(row[0], G) for row in data]
    costs = [F(row[1], G) for row in data]
    price_units=[row[0] for row in data]
    cost_units=[row[1] for row in data]

    def price_hi(z):
        k=bisect_right(price_units,z)-1
        check(k>=0,'upper interpolation below grid')
        if k+1==len(data):
            return cost_units[k]
        return cost_units[k]-(cost_units[k]-cost_units[k+1])*(z-price_units[k])//(price_units[k+1]-price_units[k])
    check(len(data) == 343, 'table length')
    check(prices[0] > 1 and min(costs) > 0, 'sign')
    check(all(a < b for a,b in zip(prices, prices[1:])), 'price order')
    check(all(a>=b for a,b in zip(costs,costs[1:])), 'cost order')
    check(B / (ELL + 3) == F(13,220), 'exponent')
    counts = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0}
    worst = F(0)

    def upper(z, r=ELL/2):
        return F(floor_power(z,r)+1,R)

    def ceil_pow(z):
        return floor_power(z,R_POWER)+1

    def ceiling(z):
        return F(-((-R*z)//1),R)

    for i,row in enumerate(data):
        joint = row.pop()
        eps5 = F(row.pop(),G) if joint >= 2 else F(1)
        check(joint in (0,1,2,3,4,7) and (i>0 or joint==0),"joint flag")
        lam, rho, m = prices[i], costs[i], row[2]
        check(m in (1,2,3,4,5,6) and (i != 0 or m == 1), ('type', i))
        counts[m] += 1
        swing=m==5
        bounce=m==6
        bonus=F(0)
        dynamic=m>=4
        chi=F(1)
        scale=F(1)
        ratio=F(1)
        if dynamic:
            m=2 if bounce else 3
        shares=SHARES

        def value(z):
            k = bisect_right(prices, z) - 1
            check(k >= 0, ('interpolation below grid', i, z))
            if k+1 == len(data):
                return costs[k]
            t = (z - prices[k]) / (prices[k+1] - prices[k])
            check(0 <= t < 1, 'interpolation')
            return (1-t)*costs[k] + t*costs[k+1]

        n1 = P + len(KNOTS)-1
        n = n1 + (m-1)*P
        stop = 13+2*n-m if m <= 2 else 13+n+80+156
        if dynamic:
            stop=13+28+m+n+2*(swing or bounce)
        profile = last = None

        gates=None
        deferred = joint == 7
        if deferred:
            check(bounce, ('prefix matrix',i))
            entries0=row[-28*24:]
            row=row[:-28*24]
            check(len(entries0)==28*24, ('matrix length',i))
            gates=tuple([0]+entries0[24*j:24*j+24] for j in range(28))
            check(all(v==sorted(v) and v[-1]<=Q*(k+1)
                      for k,v in enumerate(gates)), ('second order',i))
            check(all(all(x<=y for x,y in zip(u,v)) for u,v in
                      zip(gates,gates[1:])), ('first order',i))
            joint=4
        classes=None
        if joint==4:
            check(m==1 or swing or bounce,('prior',i))
            width=2 if m==1 else 48
            extra_count=5 if swing or bounce else 3
            extension=row[-extra_count*width:]
            row=row[:-extra_count*width]
            check(len(extension)==extra_count*width and min(extension)>0,('classes',i))
            classes=[extension[k*width:(k+1)*width] for k in range(extra_count)]
            joint=2 if m==1 else 3
        if m==3:
            ratios=[F(k,G) for k in row[-56:-28]]
            tau_list=[F(k,G) for k in row[-28:]]
            check(min(ratios)>0 and 0<min(tau_list)<=max(tau_list)<1,'channels')
            row=row[:-56]
        via=None
        if joint==3:
            check(swing or bounce,('triple transfer',i))
            via=row[-23:]
            row=row[:-23]
            if bounce:
                last=row[-2:]
                row=row[:-2]
        if joint >= 2:
            if m == 1:
                last=row[-2:]
                row=row[:-2]
            lengths=[F(x,G) for x in row[-32:-4]]
            slopes=[F(x,G) for x in row[-4:]]+[eps5,F(1)]
            check(len(lengths)==28 and min(lengths)>0, ('signal lengths',i))
            check(len(slopes)==6 and min(slopes)>0 and max(slopes)<=1, ('signal slopes',i))
            row=row[:-32]
        check(len(row) == stop+2*n, ('length', i))
        allocation = row[stop:]
        row = row[:stop]
        gam, theta, tau, xi, u, shift = [F(k,G) for k in row[3:9]]
        D2, D3, p0, b0 = [F(k,G) for k in row[9:13]]
        check((p0 == b0 == 0) or (i>0 and p0 > 0 and (b0 > 0 if m <= 2 and not bounce else b0 == 0)), ('offset',i))
        mult = [F(k,G) for k in row[13:13+n]]
        listed = [F(k,G) for k in row[13+n:]]
        if dynamic:
            mult=mult[:28]+[F(1)]*(n-28)
            shares=[F(k,G) for k in row[41:41+m]]
            check(min(shares)>0 and sum(shares)==1, 'continuation shares')
            signal=[F(k,G) for k in row[41+m:41+m+n]]
            if swing:
                chi,scale=[F(k,G) for k in row[120:122]]
                ratio=chi*(1-shares[0])
                check(chi>1 and scale>0 and shift<ratio<=1,('plans',i))
            if bounce:
                chi,late=[F(k,G) for k in row[95:97]]
                ratio=chi*shares[1]
                bonus=(gam-late)/lam
                check(chi>1 and 0<ratio<=1 and late>=prices[0],('double plan',i))
            check(len(signal)==n and min(signal)>0, 'signal signs')
        check(min(mult)>0, ('multipliers',i))
        check(0 < xi < 1 and 0 < u < 1, ('parameters',i))
        check((m == 3 and theta >= prices[0] and 0 < tau < 1)
              or (m <= 2 and theta == 1 and tau == 0), i)
        D = (1-u*u)/(xi*xi)
        sigma = (1-u)/(1+u)
        r0 = xi/(1+u)
        early = wa = F(0)
        entries = []
        prev_d, prev_e = xi, u
        for j,(t,s) in enumerate(zip(KNOTS,KNOTS[1:])):
            check(0 <= s < t <= 1, 'order')
            d = 2*r0*s/(1+sigma*s*s)
            e = (1-sigma*s*s)/(1+sigma*s*s)
            check(0 <= d < prev_d and 0 < prev_e < e <= 1, ('lines',i,j))
            check(e*e == 1-D*d*d, ('slope',i,j))
            stop = (prev_d*e - d*prev_e)/(e-prev_e)-xi
            check(stop>early, ('breakpoint',i,j))
            w = (stop-early)/mult[n1-1-j]
            entries.append((w,(1-xi*xi)/(prev_e*prev_e)))
            wa += w
            early = stop
            prev_d, prev_e = d, e
        check(prev_d == 0 and prev_e == 1, 'last slope')
        grid = [xi+(1-xi)*F(j,P)**2 for j in range(P+1)]
        pairs = []
        for j in range(1,P+1):
            x = grid[j]
            y = x*x-xi*xi
            wt = y*(1/(grid[j-1]+x) - (1/(grid[j+1]+x) if j<P else 0))
            if j == P:
                wt -= wa
            check(y > 0 and wt > 0, ('knot',i,j))
            pairs.append((wt,y))
        wr = sum(w for w,_ in pairs)
        check(wr + wa == 1-xi, ('mass',i))
        # Read the intervals backwards, accumulating each possible suffix.
        entries = pairs + entries[::-1]
        check(len(entries)==n1, ('length',i))
        if joint>=2:
            # P(z) = sqrt(D/2) (Q(z)+a)/e on the piece.
            qsum=F(0)
            a=F(0)
            lines=[]
            for j in range(28):
                bnd=27-j
                wt,_=entries[bnd]
                e=slopes[min(j,5)]
                entries[bnd]=(wt,2*wt/(lengths[j]*e*e))
                if j<=5:
                    lines.append((a,(1-e*e)/(2*D)))
                qsum+=mult[bnd]*wt
                if j<5:
                    a=slopes[j+1]*(qsum+a)/e-qsum
            check(lines[0][0]==0 and lines[-1][1]==0,'profile endpoints')
            profile=lengths,lines
        tau_upper = upper(tau) if m == 3 else F(0)
        if m==3:
            if profile:
                lengths,lines=profile
            else:
                xgrid = [1]*4+[xi+(1-xi)*F(j,P)**2 for j in range(P,0,-1)]
                lengths=[2*w/(x*x-xi*xi) for (w,_),x in zip(entries[::-1],xgrid)]
            z=x=F(0)
            zeta=[]
            tests=[]
            newscale=[]
            for j in range(28):
                bnd=27-j
                wt,y=entries[bnd]
                x+=lengths[j]
                end=x/ratios[j]
                check(end>z,'nonpositive interval')
                entries[bnd]=(wt,y*lengths[j]/(end-z))
                z=end
                zeta.append(min(ratios[j-1],ratios[j]) if j else ratios[0])
                tests.append(((G*theta*zeta[-1])//1, floor_power(tau_list[j],ELL/2)+1))
                newscale.append(upper(1-tau_list[j]))
            zeta=zeta[::-1]
            newscale=newscale[::-1]

        def residual(p, d):
            check(p > 0 and d > 0, ('right pair',i))
            cost = p*value(d/p)
            if m == 3:
                a = 1+shift*p
                b = (1-shift)*p
                check(a > 0 and b > 0 and a+b == 1+p, ('split',i))
                # Use integer upper bounds at the alternative matching prices.
                ah=-((-G*a)//1)
                bound=max(tp*price_hi(th*G//ah) for th,tp in tests)
                alternative=F(ah*bound,G*G*R)
                match=max(a*tau_upper*value(theta/a),alternative)
                cost=max(cost, match+b*value(d/b))
                if swing:
                    altb=(ratio-shift)*p
                    check(altb>0 and a+altb==1+ratio*p,'alternative split')
                    cost=max(cost, (match+altb*value(ratio*d/altb))/ratio)
            return ceiling(cost)

        if m >= 2:
            if m == 3:
                check(D2 > 0 and D3 > 0 and 0 < shift < 1 and p0 > 0, ('later entries', i))
            elif bounce:
                check(D2>0 and D3==0 and shift==0 and p0>0 and gam>=prices[0],('double entries',i))
            else:
                check(D2 > 0 and D3 >= prices[0] and shift == 0 and gam > 0, ('second comparison', i))
            grid2 = [F(j,P)**2 for j in range(P+1)]
            pieces = []
            for j in range(1,P+1):
                x = grid2[j]
                w = x*x*(1/(x+grid2[j-1]) - (1/(x+grid2[j+1]) if j<P else 0))
                check(w > 0, ('later slope',i,j))
                pieces.append((w,x*x))
            check(sum(w for w,_ in pieces) == 1, ('later mass',i))
            entries.extend(pieces)
            if m == 3:
                entries.extend(pieces)
        else:
            check(D2 == D3 == shift == 0, ('one comparison',i))
        check(len(entries)==n, ('piece count',i))

        masses = [w*q for (w,_),q in zip(entries,mult)]
        if m <= 2 and not bounce:
            U = 1+p0+sum(masses[:n1])
            p, d = p0, p0*b0
            actual = []
            right = residual(p,d) if p else F(0)
            for k,dp in enumerate(masses[:n1]):
                end = U*lam-gam if k+1 == n1 else (p+dp)*listed[k]
                beta = (end-d)/dp
                check(beta > 0, ('slope',i,k))
                actual.append(beta)
                p += dp
                d = end
                right = max(right,residual(p,d))
            check(1+p == U and gam+d == U*lam, ('budget',i))
            if m == 2:
                # The first budget ends at U1*lam-gam. The final price occupies D3.
                p2 = sum(masses[n1:])
                U += p2
                p = e = F(0)
                right2 = F(0)
                for k,dp in enumerate(masses[n1:]):
                    end = p2*lam+gam-D3 if k+1 == P else (p+dp)*listed[n1-1+k]
                    beta = (end-e)/dp
                    check(beta > 0, ('second slope',i,k))
                    actual.append(beta)
                    p += dp
                    e = end
                    right2 = max(right2, residual(p,e))
                check(p == p2 and D3+d+e == U*lam, ('second budget',i))
        elif dynamic:
            U=1+p0
            S=U*lam-gam
            low=S-F(1,10**6)*lam
            K=p0*value(S/p0)
            anchors=[(F(0),F(0))] if bounce else []
            right=F(0)
            for x,y in zip(prices,costs):
                if p0*x>=low:
                    break
                p=K/y
                d=p*x
                anchors.append((p,d/lam))
                right=max(right,residual(p,d))
            anchors.append((p0,low/lam))
            right=max(right,residual(p0,low))
            raw=[F(0)]*n
            p,d=p0,S/lam
            seq=[(p,d)]
            for j in range(28):
                h=27-j
                w,y=entries[h]
                raw[h]=signal[j]*lam/(theta*w)
                p-=masses[h]
                d-=(0 if deferred else signal[j])+theta*w*D*mult[h]**2*y/(4*lam)
                seq.append((p,d))
            coeff=[]
            for j in range(28,n):
                w,y=entries[j]
                raw[j]=signal[j]*lam/w
                c=D2 if j<52 else D3
                coeff.append(lam*w/(c*y))
            shifts=None
            if gates is not None:
                # Signed increments maintain the actual nonnegative payments.
                amounts=[F(0)]
                for t in signal[:28]:
                    amounts.append(amounts[-1]+t)
                shifts=[]
                old=[F(0)]*24
                for vals in gates:
                    cumulative=[]
                    for q in vals:
                        idx,t=divmod(q,Q)
                        cumulative.append(amounts[idx]+(signal[idx]*F(t,Q) if t else 0))
                    new=[b-a for a,b in zip(cumulative,cumulative[1:])]
                    check(min(new)>=0, ('matrix payments',i))
                    update=[(23-k,b-a) for k,(a,b) in enumerate(zip(old,new)) if a!=b]
                    shifts.append(update or [(23,F(0))])
                    old=new
            continuation(anchors,shares,signal[28:],coeff,seq,i,chi,scale,bonus,shifts)
        else:
            # For these rows the stored p0 is the common terminal mass.
            U = 1+p0
            S = U*lam-gam
            f1 = listed[:28]+[F(0)]*48
            f2 = listed[28:80]+[F(0)]*24
            f3 = [1-a-b for a,b in zip(f1,f2)]
            check(min(f1+f2+f3) >= 0, ('allocation',i))
            actual = [F(0)]*n
            start = 80
            right = F(0)
            for t, (eta,weights,count) in enumerate(zip(SHARES,[f1,f2,f3],[28,52,76])):
                increments = []
                for k,price in enumerate(listed[start:start+count]):
                    check(price > 0, ('auxiliary price',i,t,k))
                    actual[k] += weights[k]*price
                    if weights[k]:
                        increments.append((price,weights[k]*masses[k]/eta))
                start += count
                p = p0-sum(dp for _,dp in increments)
                d = S-sum(beta*dp for beta,dp in increments)
                check(p>0 and d>0, ('offset',i,t))
                right = max(right,residual(p,d))
                for beta,dp in sorted(increments):
                    p += dp
                    d += beta*dp
                    right = max(right,residual(p,d))
                check(1+p == U and gam+d == U*lam, ('budget',i,t))
            check(start == len(listed), ('length',i))
        coefficients = [F(0)]*m
        if dynamic:
            actual=[]
        else:
            raw = []
        for k,((w,y),q,beta) in enumerate(zip(entries,mult,actual)):
            group = 0 if k < n1 else 1+(k-n1)//P
            Dj = [D,D2,D3][group]
            tj = theta if group == 0 else F(1)
            alpha = q*beta/tj - Dj*q*q*y/4
            check(0 < tj*alpha < q*beta, ('prices',i,k))
            if i == 0:
                check(gam == beta == lam and alpha > lam, 'starting price')
            raw.append(alpha)

        if joint:
            check(m>=2 or last,"joint length")

            if classes:
                cuts=[(0,2),(2,7),(7,17)]
                cuts+=([(17,31),(31,52),(52,None)] if swing or bounce else [(17,None)])
                joint_test(entries,allocation,xi,u,i,profile,last,via,cuts[0],gates)
                check(len(classes)+1==len(cuts), ('class count',i))
                for extra,cut in zip(classes,cuts[1:]):
                    a=allocation if m==1 else allocation[:56]+extra+allocation[104:]
                    end=extra if m==1 else last
                    joint_test(entries,a,xi,u,i,profile,end,via,cut,gates)
            else:
                joint_test(entries,allocation,xi,u,i,profile,last,via)
        start_index = 0
        for stage in range(m):
            count = n1 if stage == 0 else P
            pos = 2*start_index
            caps = [F(x,G) for x in allocation[pos:pos+count]]
            norm = allocation[pos+count:pos+2*count]
            check(min(caps) > 0 and min(norm)>0, ('level weights', i, stage))
            # Entries are in descending level order. The eligible set at
            # each corner runs from that corner through the last entry.
            # Use a lower bound on each cap's mass and an upper bound on
            # the requested mass. The common mass unit is 1/R.
            weight = [w for w,_ in entries[start_index:start_index+count]]
            capmass = [(R*w*c)//1 for w,c in zip(weight,caps)]
            demand = [-((-R*w)//1) for w in weight]
            check(min(capmass)>0, ('cap resolution',i))
            reserve = [(a*a)//d for a,d in zip(capmass,norm)]
            target = worst_norm = 0
            if joint and (stage<2 or via is not None):
                worst_norm = 10**17
            for start in ([] if joint and (stage<2 or via is not None) else range(count-1,-1,-1)):
                target += demand[start]
                need = target
                free = sum(reserve[start:])
                expense = 0
                order = sorted(range(start,count),
                               key=lambda j:F(norm[j],capmass[j]))
                for k in order:
                    if need <= 0:
                        break
                    if need*capmass[k] <= norm[k]*free:
                        expense += (need*need+free-1)//free
                        need = 0
                        break
                    expense += norm[k]
                    need -= capmass[k]
                    free -= reserve[k]
                check(need <= 0, ('level mass',i,start))
                worst_norm = max(worst_norm,expense)
            upper2 = 0
            alt2 = 0
            for k in range(count):
                z = raw[start_index+k]/caps[k]
                if i == 0:
                    check(z>lam, ('initial price',k))
                if m==3 and stage==0:
                    amount=newscale[k]*value(z/zeta[k])
                else:
                    amount=value(z)
                p = -((-R*weight[k]*caps[k]*amount)//1)
                upper2 += (p*p+norm[k]-1)//norm[k]
                if stage==2 and swing:
                    q=-((-R*weight[k]*caps[k]*value(scale*z))//1)
                    alt2 += (q*q+norm[k]-1)//norm[k]
            coefficients[stage] = F(isqrt(worst_norm*upper2)+1,R)

            if classes and stage==1:
                for extra in classes:
                    caps=[F(x,G) for x in extra[:24]]
                    norm=extra[24:]
                    upper2=0
                    for k,(w,c,nr) in enumerate(zip(weight,caps,norm)):
                        amount=value(raw[start_index+k]/c)
                        p=-((-R*w*c*amount)//1)
                        upper2+=(p*p+nr-1)//nr
                    coefficients[stage]=max(coefficients[stage],F(isqrt(worst_norm*upper2)+1,R))
            if stage==2 and swing:
                alternative=F(isqrt(worst_norm*alt2)+1,R)
            start_index += count
        check(start_index == n, ('number of levels', i))
        s = F(1)
        total = ceil_pow(s*coefficients[0])
        if m == 1:
            if last:
                modes=[last]+(classes if classes else [])
                val=0
                for m0,n0 in modes:
                    c=F(m0,G)
                    nr=F(n0,10**17)
                    val=max(val,floor_power((c*value(gam/c))**2/(D*nr), R_POWER/2)+1)
                total+=val
            else:
                total += floor_power(value(gam)**2/D, R_POWER/2) + 1
            total += ceil_pow(right)
        elif bounce:
            k1,k2=[u*right for u in shares]
            c,nr=(F(last[0],G),F(last[1],10**17)) if last else (F(1),F(1))
            mid=max(floor_power((c*value(gam/c))**2/(D2*nr),R_POWER/2)+1,
                    floor_power((c*value(late/c))**2/(chi*D2*nr),R_POWER/2)+1)
            inner=upper(F(mid+ceil_pow(k2),R),1/R_POWER)
            block=max(k1+inner,chi*inner)
            total += floor_power(coefficients[1]**2/D, R_POWER/2) + 1
            total += ceil_pow(block)
        elif m == 2:
            end = floor_power(value(D3)**2/D2, R_POWER/2) + 1
            block = right + upper(F(end+ceil_pow(right2),R),1/R_POWER)
            total += floor_power(coefficients[1]**2/D, R_POWER/2) + 1
            total += ceil_pow(block)
        else:
            _, A2, A3 = coefficients
            k1,k2,k3 = [u*right for u in shares]
            end = floor_power(value(gam)**2/D3, R_POWER/2) + 1
            tail = k2 + upper(F(end+ceil_pow(k3),R),1/R_POWER)
            mid = floor_power(A3**2/D2, R_POWER/2) + 1
            if swing:
                mid=max(mid,floor_power(alternative**2/(chi*D2),R_POWER/2)+1)
            inner=upper(F(mid+ceil_pow(tail),R),1/R_POWER)
            block=max(k1+inner,chi*inner)
            total += floor_power(A2**2/D, R_POWER/2) + 1
            total += ceil_pow(block)
        bound = floor_power(U*rho, R_POWER)
        check(total*10**6 <= 999998*bound, ('coefficient inequality',i,total,bound))
        worst = max(worst, F(total,bound))
    print(len(data), 'rows checked, by type', counts)
    print('Minimum relative slack at least', ((1-worst)*10**9)//1, 'parts per billion')
    print('Lower threshold',B/(ELL+3))


if __name__ == '__main__':
    main()
