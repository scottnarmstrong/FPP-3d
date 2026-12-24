"""Numerical checks in cadence.tex, with the auxiliary estimates of levels.tex, using only the standard library.

The three moment recursions use exact fractions. The additional comparisons
at the limiting parameters are numerical cross-checks at 50 decimal digits.
The proof of uniformity and all probability arguments are in the manuscript.
"""
from fractions import Fraction as F
from decimal import Decimal as D, getcontext
getcontext().prec = 50

def require(name, ok):
    if not ok:
        raise ArithmeticError(name)

def gt(name, a, b):
    require(f"{name}: {a}, {b}", a > b)
    print(f"{name:<39} {a:.8g} > {b:.8g}")

prices = [(23,16),(32,60),(95,360),(1200,6500)]


def count(n, strong):
    """Compute upper exponents divided by h from the terminal depth n."""
    d0 = F(4 if strong else 16,10**9)
    step = F(7,5)
    rate = F(44 if strong else 21,1000)
    choices = [(F(a,10**9),rate*b) for a,b in prices]
    if strong:
        choices = choices[:3]
    orders = 1 if strong else 3
    a = []
    prev = [F(0)]*(n+2)
    for q in range(1, orders+1):
        m = [F(0)]*(n+2)
        last = n+1-q
        m[last+1] = fixed = 3*q*d0*step**(n+1)/F('.26')
        for i in range(last,-1,-1):
            d = d0*step**i
            eps = d/1000
            new_f, new_m = [], []
            for price, saving in choices:
                first = F('1.60')*d+price+prev[i+1]
                fc = max(first, fixed-saving*d) + eps
                mc = max(first+(q+F('.01'))*d, m[i+1]+eps-saving*d,
                         (q*d+eps)+fc) + eps
                new_f.append(fc)
                new_m.append(mc)
            fixed, m[i] = min(new_f), min(new_m)
        limit = 43 if strong else (74,244,459)[q-1]
        require(f"count({n}, {strong}, {q})", m[0] < F(limit,10**9))
        a.append(m[0])
        prev = m
    return a


def recursions():
    for strong,lo,hi,z0 in [(True,6,53,1400000),(False,14,49,90000000)]:
        d0 = F(4 if strong else 16,10**9)
        require("first depth", d0*F(10**13,z0)*F(7,5)**lo <= F('.26'))
        require("last depth", d0*F(7,5)**(hi+1) > F('.26'))
        answers = [count(n,strong) for n in range(lo,hi+1)]
        print("Maximum moment exponents divided by h for", "strong" if strong else "weak")
        print([float(max(row)) for row in zip(*answers)])


if __name__ == '__main__':
    recursions()
    L = D("1e13")
    k = L+1
    lk = k.ln()
    Z = D('1.4e6')
    gt("strong price",D('.70')*Z,D('950000'))
    gt("weak price",D('.70')*D('9e7'),D('12000000'))
    gt("median",D('.01'),2*D(2).ln()*D(10)**D('-2.4')+(D('1e8')+1)/L**24)
    for eta,b in prices:
        J = D(eta)*D('1e-9')*L
        M = D('.13')*J.sqrt()
        T = 30*J**D('.7')
        j = J//100
        print("Checking price",eta)
        gt("chord argument",D('1.38')*J.sqrt(),D(100))
        gt("price multiple",D('.138')*J.sqrt()-D(3).ln()-2,M)
        gt("point versus prescribed tail", D('.99')*J, D('1.38')**2*J/2+J.ln()+3)
        gt("log tail bound", D('.005')*J,J.ln()+3)
        gt("price tail at T",(T-2)*(j/D('1.001'))**D('.3'),220*j+2*J+D('1e24').ln()+4*j.ln())
        gt("relaxed threshold",D('.721')*M,D('.719')*M+D('.281')*D('.01'))
        gt("normal chord tail",D('.719')**2*D('.99')*J,D('.515')*(D('.99')*J+J.ln()+3))
        gt("lower multiple",M,D('1.9e-5')*k.sqrt())
        gt("price size",M,D(62))
        gt("spatial ratio", D(9)**2*M,D(4096))
        gt("upper multiple",D('.15')*L,T)
        gt("median displacement",D('.134')*M,D('.132')*M+D('.01'))
        gt("lower error",D('.99')*D('.132')**2*J/lk,D(b+72))
        gt("upper error",D('.98')*J*((D('.135')*M-D('1.11'))/(M+3))**2/lk,D(b+72))
        gt("normal extension",D('.99')*J,D('.98')*J+J.ln()+3)
        gt("two crossings",D('.03')*D('.99')*J/lk,D(b+140))
    gt("motion growth",D('5e13'),D('1e8')*D(46)**D('.55')/D('1.9e-5'))
    gt("motion coefficient",D('5e21'),D('1e14')*(45*(D('5e13')+1)).sqrt())
    gt("motion allowance",3*L**D('1.75'),D('5e21'))
    gt("pairs of squares",L,D(6)**4)
    gt("short corrections",D('1e-6'),D('1e11')*k*(3/L**8)**D('.30'))
    gt("copying",L**D('1.5'),6+D('9e15'))
    gt("copying in reverse",L**2/2,k**D('1.5')+D('9e15'))
    gt("prefix errors",D('.001'),6*D('1e-6')+3*17/L**2+20/L**10+2/L**3)
    gt("levels",L*62/2,D('4e10')*4096)
    gt("motion with larger excess",96*L,D('1e14')*D(45).sqrt())
    gt("exchange",D('.863')-D('.135'),D('.725'))
    gt("terminal tolerance",D('.007')*Z,3*lk+D('1e8').ln())
    loss = 12*D(2).ln()+2*D('1e8').ln()+D('.25')*(D(256)*k**20).ln()
    gt("loss at both ends",D(197),loss)
    gt("initial loss",D(210),loss+D('.30')/D('.55')*D('1e8').ln())
    for delta, rate, size, debit in [
            ('.02495','.044',40000,282),('.00995','.021',160000,1000)]:
        gt("available growth",D(delta)*2/7-D(197)/(D('1.4')*size),D(rate)/13)
        gt("initial growth",D(delta)-(D(debit)+210)/size,D(rate)/13)
        gt("position count",D('.05')*size,55*(lk+D(10).ln()))
    gt("column terms",D('.001')*Z,D('1e100').ln()+30*L.ln())
    gt("column costs",D('1e-9')*L,D('1e800').ln()+20*L.ln())
    gt("column tolerances",D('4e-11')*L,10*L.ln())
    gt("finite exponent",D('.000000031'),D(2)/3*(D('.000000044')+D('1e-9')))
    gt("short comparison",D('304000'),(D('.55')-D('.333334'))*(Z+D(4).ln())+D('1e8').ln())
    gt("restored units",D('315000'),max(D('.000000031')*L,D('304000'))+24*D(2).ln()-D('.99').ln())
    m = D('3e8')
    G = m*D(2).ln()
    P = D('1e60')
    gt("least parent",G,D('2.079e8'))
    gt("log width",D('.00155')*G,D('315000'))
    for a,b in [('1','1.66'),('.28','.54'),('2','3.22')]:
        gt("parent selection",D('.015')*D(b),D('.001551')+D('.023334')*D(a))
    gt("next diameter",D('.55'),D('3.22')*D('.17'))
    gt("intermediate diameter",D('.65')*D('.28')-D('.17'),D('.01'))
    gt("intermediate tolerance",D('.30')*D('.28')-D('2e-5'),D('.01'))
    gt("separation",D('1e-715')-D('1e-800'),4*(D('1e-718')+D('1e-716')))
    gt("central price",D('1e-1470'),D('1e-1471')+D('3e9')*D('1e-1482')+3*D('1e-1600'))
    gt("end changes",D('1e-1520'),8*D('1e67')*D('1e-1600')+4*D('1e10')*D('1e-1920'))
    gt("triple repetition",D('.000017')*G,D(2).ln()+1500*D(10).ln()+2*G.ln())
    gt("regularity",D('.00067')*G,1000*P.ln())
    gt("choice of D",D('.0285'),D('.0808')*D('.333334')+D('.00155'))
    gt("minimization",D('.00346'),D('.0285')-D('.31')*D('.0808')+12*D(2).ln()/G)
    gt("length of minimizer",D('.231')*D('.015'),D('.00346'))
    gt("length of W",D('.235'),D('.231')+D('.000017')+D(8).ln()/G)
    gt("cost at W",D('.081'),D('.00155')+D('.235')*D('.333334'))
    gt("shape prefactor",D('1e8'),D(64)*16*4*2**12)
    gt("tolerance factor",D('.000178'),16000*D(10).ln()/G)
    gt("band error",D('.0285')-D('2e-5')-D('.02826'),(D('2e8').ln()+16000*D(10).ln())/G+2*D('.000017'))
    gt("copying",D('.165'),D('.004')+D('.1605')+D('1e15').ln()/G)
    gt("copy aperture",D('.17'),D('.165')+D(1000).ln()/G)
    gt("affine mesh",D('.00036')*G,32000*D(10).ln())
    gt("cell motion",D('.161'),D('.1605')+(D('1e25')*G).ln()/G)
    gt("compact motion",D('.1'),D('.24')*D('.35'))
    gt("compact endpoints",D('.76')/30,D(1)/50)
    gt("coarse horizon",D('.76')*G,D('9e7'))
    gt("coarse tolerances",D('1.6e-11')*L,5*(L/D('.76')).ln())
    gt("coarse rounding",D('9e-11')*L,D('1e9').ln()+D('.24')*(D(16).ln()+1500*D(10).ln()+2*(L/D('.76')).ln()))
    gt("coarse trade",D('1e-10'),D('9e-11')+D('.455')*D('1.6e-11'))
    gt("retest margins",G**4,D('1e33'))
    gt("coarse moment",D('.00357')*G,D('7.4e-8')*L)
    gt("M power in cells",D('.00358'),D('.00357')+D(15).ln()/G)
    gt("joint exception",D('.02825')-D('.00358')-D(4).ln()/G,D('.0246'))
    gt("fixed cut",D('.02826')-D(4).ln()/G,D('.02825'))
    gt("short U",D('.46')*G,D('9e7'))
    gt("U endpoints",D('.46')/30,D('.01'))
    gt("U motion",D('.46')/10,D('.04'))
    gt("radius excess",D('.04')-D('.01'),D(4).ln()/G)
    gt("radius comparison",D('.04')*(2-D('1e-43')),D('1e-25')+(D(240).ln()+10*P.ln())/G)
    gt("U moment",D('.026')*D('.46')*G,D('2.44e-7')*L)
    gt("U failure",D('.46')*(1-D('.026')),D('.1')+D('1e8').ln()/G)
    gt("parent exception",D('.0246')-D(1612).ln()/G,D('.0245'))
    gt("child horizon",G,D('9e7'))
    gt("child trade",D('1e-10'),D('1e-12')+D('.455')*D('1.5e-10'))
    gt("dyadic sum",D('1e3'),1/(1-D(2)**D('-.05'))**2)
    gt("sum over scales",D('1e6'),D(200)/(1-D(2)**D('-.0005')))
    gt("irregular fraction",D('2e-5'),4*D('1e6')*P/(D('1e-40')*P**2))
    gt("child tolerance",D('1.5e-10')*L,D('10.5')*P.ln()+D('1e-24')*L)
    gt("regularity margin",D('.000008')*G,D('10.5')*P.ln()+D('1e-24')*G)
    gt("retaining changes",D('.00001'),D('.000008')+D('1e12').ln()/G)
    gt("third moment",D('.0222')*G,D('4.59e-7')*L)
    gt("first moment",D('.00357')*G,D('7.4e-8')*L)
    gt("retained with failure",D('.0245')*2/3,D('.0089')+D('.0222')/3+D(240).ln()/G)
    gt("retained with contact",D('.00358'),D('.00357')+D(240).ln()/G)
    gt("fixed term",D('.00358')*G,D(48).ln()+D('7.4e-8')*(L+D(5).ln()))
    gt("sum of failures",(D('.0089')-D('.00358')-D('4e-9'))*D('.005'),D('.000020')+D('.0000001')+D('.000004'))
    gt("interval cost",D('.000004')*G,5*P.ln()+2+2*m.ln())
    gt("failure weight",D('.000092'),D('.008334')*(D('.010')+D('.005')/m)+D('.00155')*D('.005'))
    gt("unpaired weight",D('.0073'),(D('.008334')*D('1.01')+(1+D('.008334')/D('.023334'))*D('.00155'))/D('1.45'))
    gt("partner count",D('.008333')-D('.000092')-D('.000250')-D('.0073'),D('1e-5')*12)
    gt("exchange tolerance",D('.491')-D('.005'),D('.00155')+D('.333334')*D('1.45'))
    gt("anchor",D('.283'),D('1.66')*D('.17')+D('1e-6'))
    gt("motion length",D('.286'),D('.283'))
    for d in [D('.01'),D('.45')]:
        r=D('.305')+D('.667')*d
        z=D('.491')-D('.30')*d
        v=max(r+D('.005'),D('1.5')*z+D('.02'))
        gt("radius before rotation",r,D('.000775')+D('1.66')*D('.004167')+(D('.44')+d)*D('.666667')+D('1e-40')+(D(2).ln()+90*P.ln()+D('.666667')*D(32).ln())/G)
        gt("speed",v,max(r,D('.001')+(4*z+D('.024')+1/m)*3/8)+D(201).ln()/G)
        gt("kinetic cost",D('1.62'),r+v+z)
        gt("quadratic cost",D('3.12'),2*r+5*z+D('.025'))
        gt("corrections",D('.006'),D('.001')+D(200).ln()/G+2*D('1e-43'))
    gt("averaging",D('3.28'),2*D('1.63')+(D('2e26')*m).ln()/G)
    require("saving",10*m/3 == 10**9)
    gt("final contradiction",D(10)/3,D('3.30')+D(3).ln()/G)
