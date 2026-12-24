"""Numerical checks in corrections.tex, using only the standard library.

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

def count(index, strong):
    h = F(11,10)**index
    n = (165 if strong else 148) - index
    choices = [(F(a), F(b)) for a,b in (
        ('.00000027','.29'),('.00000039','.75'),('.00000054','1.30'),('.000016','60'))]
    if strong:
        choices = [(a, F(2)*b) for a,b in choices[:3]]
    orders = 1 if strong else 3
    a = []
    prev = [F(0)]*(n+2)
    for q in range(1, orders+1):
        m = [F(0)]*(n+2)
        last = n+1-q
        m[last+1] = fixed = F(3*q)
        for i in range(last,-1,-1):
            d = F('.26') * F(11,10)**(i-n)
            eps = d/1000
            new_f, new_m = [], []
            for price, saving in choices:
                first = F('1.60')*d+h*price+prev[i+1]
                fc = max(first, fixed-saving*d) + eps
                mc = max(first+(q+F('.01'))*d, m[i+1]+eps-saving*d,
                         (q*d+eps)+fc) + eps
                new_f.append(fc)
                new_m.append(mc)
            fixed, m[i] = min(new_f), min(new_m)
        limit = '.000000371' if strong else ('.000000778','.00000193','.00000349')[q-1]
        require(f"count({index}, {strong}, {q})", m[0] < h*F(limit))
        a.append(m[0]/h)
        prev = m
    return a


def recursions():
    print("Maximum first moment cost divided by h across strong cases")
    print(float(max(count(i,True)[0] for i in range(146))))
    for i in (78,82,85):
        print(f"Moment costs divided by h, index {i}")
        print(list(map(float,count(i,False))))

if __name__ == '__main__':
    recursions()
    L = D("1e13")
    k = L+1
    lk = k.ln()
    Z = D("9.9e6")
    h = lambda j: D('1.1')**j
    gt("minimum log horizon",L/h(145),Z)
    gt("strong price",D('.55'),D('.00000054')*h(145))
    gt("weak price",D('.55'),D('.000016')*h(85))
    gt("median",D('.01'),2*D(2).ln()*D(10)**D('-2.4')+(D('1e8')+1)/L**24)
    for eta, b, c in [('.27',38,'.29'),('.39',90,'.75'),('.54',160,'1.30'),('16',6500,'60')]:
        J = D(eta)*D('1e-6')*L
        M = D('.105')*J.sqrt()
        T = 30*J**D('.7')
        j = J//100
        print("Checking price",eta)
        gt("chord argument",D('1.07')*J.sqrt(),D(1000))
        gt("price multiple",D('.107')*J.sqrt()-D(3).ln()-2,M)
        gt("point versus prescribed tail", D('.59')*J, D('1.07')**2*J/2+J.ln()+3)
        gt("log tail bound", D('.001')*J,J.ln()+3)
        gt("price tail at T",(T-2)*(j/D('1.001'))**D('.3'),220*j+2*J+D('1e24').ln()+4*j.ln())
        gt("monotone after T",T*(j/D('1.001'))**D('.30'), D('1.08')*J/L.ln())
        gt("price cutoff",D('.35')*L.ln(),(T/M).ln())
        gt("lower probability",D('.97'),D('.591')+D('1.08')*D('.35'))
        gt("relaxed threshold",D('.73')*M,D('.728')*M+D('.272')*D('.01'))
        gt("normal chord tail",D('.728')**2*D('.59')*J,D('.52')*(D('.59')*J+J.ln()+3))
        gt("lower multiple",M,D('5e-5')*k.sqrt())
        gt("price size",M,D(172))
        gt("spatial ratio", D(5)**2*M,D(4096))
        gt("upper multiple",D('.15')*L,T)
        gt("median displacement",D('.052')*M,D('.051')*M+D('.01'))
        gt("lower error",D('.59')*D('.051')**2*J/lk,D(b+72))
        gt("upper error",D('.58')*J*((D('.054')*M-D('1.11'))/(M+2))**2/lk,D(b+72))
        gt("normal extension",D('.59')*J,D('.58')*J+J.ln()+3)
        gt("overshoot",D('1.08')*J*D('1.039').ln()/lk**2,D(b+72))
        gt("two crossings",D('.04')*D('.59')*J/lk,D(b+140))
        gt("failed trials",D('.00078')*b*L.ln()/D(10).ln(),D(c))
    gt("motion growth",D('2e13'),D('1e8')*D(46)**D('.55')/D('5e-5'))
    gt("motion coefficient",D('4e21'),D('1e14')*(45*(D('2e13')+1)).sqrt())
    gt("motion allowance",3*L**D('1.75'),D('4e21'))
    gt("pairs of squares",L,D(6)**4)
    gt("short corrections",D('1e-6'),D('1e11')*k*(3/L**8)**D('.30'))
    gt("copying",L**D('1.5'),6+D('5e15'))
    gt("copying in reverse",L**2/2,k**D('1.5')+D('5e15'))
    gt("prefix errors",D('.001'),6*D('1e-6')+3*17/L**2+20/L**10+2/L**3)
    gt("retention",D('.148'),D('1.093')-D('.947'))
    gt("exchange",D('.947')-D('.149')-D('.054'),D('.74'))
    gt("terminal tolerance",D('.007')*Z,3*lk+D('1e8').ln())
    loss = 12*D(2).ln()+2*D('1e8').ln()+D('.25')*(D(256)*k**20).ln()
    gt("loss at both ends",D(197),loss)
    for n, delta, scale, dmin, rate, debit in [
            (165,'.02495','2',384750,'.00053','4.34e-11'),
            (148,'.00995','1',1944700,'.000105','1.45e-9')]:
        gt("initial length",D('.26')*L/h(n),D(dmin))
        gt("loss rate",D(rate)*dmin,loss)
        gt("available growth",D(delta)/11-D(rate),D(scale)*D('.00078'))
        gt("initial growth",D(delta)-D(debit)*L/dmin-D(rate),D(scale)*D('.00078'))
        gt("position count",D('.05')*dmin,100*(lk+D(10).ln()))
    gt("column terms",D('.001')*Z,D('1e100').ln()+100*(h(145)*Z).ln())
    gt("column costs",D('1e-9')*L,D('1e800').ln()+20*L.ln())
    gt("column tolerances",D('4e-11')*L,10*L.ln())
    gt("finite exponent",D('.00000026'),D(2)/3*(D('.000000375')+D('1e-9')))
    gt("short comparison",D('2.8e6'),(D('.55')-D('.333334'))*D('1e7')+D('1e8').ln())
    gt("restored units",D('2.9e6'),D('.00000026')*D('1.1e13')+24*D(2).ln()-D('.99').ln())
    m = D('9e9')
    G = m*D(2).ln()
    P = D('1e60')
    gt("least parent",G,D('6.238e9'))
    gt("log width",D('.00047')*G,D('2.9e6'))
    for a,b in [('1','1.60'),('.28','.48'),('2','3.16')]:
        gt("parent selection",D('.015')*D(b),D('.000471')+D('.023334')*D(a))
    gt("next diameter",D('.55'),D('3.16')*D('.17'))
    gt("intermediate diameter",D('.65')*D('.28')-D('.17'),D('.01'))
    gt("intermediate tolerance",D('.30')*D('.28')-D('2e-5'),D('.01'))
    gt("triple repetition",D('.0000072')*G,D(2).ln()+321*P.ln()+2*G.ln())
    gt("regularity",D('.000023')*G,1000*P.ln())
    gt("choice of D",D('.042'),D('.124')*D('.333334')+D('.00047'))
    gt("minimization",D('.00357'),D('.042')-D('.31')*D('.124')+12*D(2).ln()/G)
    gt("length of W",D('.24'),D('.238')+D('.0000072')+D(8).ln()/G)
    gt("cost at W",D('.081'),D('.00047')+D('.24')*D('.333334'))
    gt("shape prefactor",D('1e8'),D(64)*16*4*2**12)
    gt("tolerance factor",D('.00443'),200000*P.ln()/G)
    gt("band error",D('.042')-D('2e-5')-D('.0374'),(D('2e8').ln()+200000*P.ln())/G+2*D('.0000072'))
    gt("copying",D('.165'),D('.004')+D('.1605')+D('1e15').ln()/G)
    gt("copy aperture",D('.17'),D('.165')+D(1000).ln()/G)
    gt("affine mesh",D('.009')*G,400000*P.ln())
    gt("cell motion",D('.161'),D('.1605')+(D('1e25')*G).ln()/G)
    gt("compact motion",D('.1'),D('.24')*D('.35'))
    gt("compact endpoints",D('.76')/30,D(1)/50)
    gt("coarse horizon",D('.76')*h(82)*G,L)
    gt("coarse tolerances",D('1e-10')*D('.76')*h(82)*G,5*G.ln())
    gt("coarse rounding",D('1.1e-9')*D('.76')*h(82),
       D('.24')*D('.0000072')+(D('1e9').ln()+D('.24')*D(8).ln())/G)
    gt("coarse trade",D('1.45e-9'),D('1.1e-9')+D('.835')*D('1e-10'))
    gt("retest margins",G**4,D('1e33'))
    gt("coarse moment",D('.001929'),h(82)*D('.000000778'))
    gt("M power in cells",D('.00194'),D('.001929')+D(15).ln()/G)
    gt("joint exception",D('.0374')-D('.00194')-D(4).ln()/G,D('.0354'))
    gt("fixed cut",D('.0374')-D(4).ln()/G,D('.03739'))
    gt("short U",h(85)*D('.52')*G,L)
    gt("U moment",D('.00637'),h(85)*D('.00000193'))
    gt("U failure",D('.52')*(1-D('.00637')),D('.1')+D('1e8').ln()/G)
    gt("parent exception",D('.0354')-D(1612).ln()/G,D('.0353'))
    gt("child horizon",h(78)*G,L)
    gt("child trade",D('1.45e-9'),D('1e-11')+D('.835')*D('1.6e-9'))
    gt("child tolerance",D('1.6e-9')*h(78),D('.0000025'))
    gt("regularity bound",D('.00000045'),20*P.ln()/G+D('2e-31'))
    gt("regularity motion",D('.00000205'),D('.00000090')+50*P.ln()/G)
    gt("third moment",D('.00591'),h(78)*D('.00000349'))
    gt("first moment",D('.001318'),h(78)*D('.000000778'))
    gt("retained with failure",D('.0353')*2/3,D('.0214')+D('.00591')/3+D(240).ln()/G)
    gt("retained with contact",D('.00132'),D('.001318')+D(240).ln()/G)
    gt("sum of failures",D('.0214')*D('.065'),D('.00132')+D('.000070')+D('.00000013')+D('4e-9'))
    gt("interval cost",D('.00000013')*G,5*P.ln()+2+2*m.ln())
    gt("failure weight",D('.001115'),D('.008334')*(D('.13')+D('.065')/m)+D('.00047')*D('.065'))
    gt("unpaired weight",D('.006832'),(D('.008334')*D('1.01')+2*D('.00047'))/D('1.37'))
    gt("partner count",D('.008333')-D('.001115')-D('.000250')-D('.006832'),D('1e-5')*12)
    gt("exchange tolerance",D('.464')-D('.005'),D('.00047')+D('.333334')*D('1.37'))
    gt("anchor",D('.2795'),D('1.60')*D('.17')+D('1e-6'))
    for d in [D('.01'),D('.37')]:
        r=D('.34')+D('.775')*d
        z=D('.464')-D('.30')*d
        v=max(r+D('.005'),D('1.5')*z+D('.02'))
        gt("radius before rotation",r,(D('.43')+d)*D('.775')+D('1e-40')+(D('2e4').ln()+90*P.ln()+D('.775')*D(32).ln())/G)
        gt("speed",v,max(r,D('.001')+(4*z+D('.024')+1/m)*3/8)+D(201).ln()/G)
        gt("kinetic cost",D('1.62'),r+v+z)
        gt("quadratic cost",D('3.12'),2*r+5*z+D('.025'))
        gt("corrections",D('.006'),D('.001')+D(200).ln()/G+2*D('1e-43'))
    gt("averaging",D('3.28'),2*D('1.63')+(D('2e26')*m).ln()/G)
    gt("final contradiction",D(10)/3,D('3.30')+D(3).ln()/G)
