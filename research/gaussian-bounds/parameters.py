"""Numerical checks in ladder.tex. All contact recursions use exact fractions.
Run with standard Python 3, no dependencies. The preceding local tests in
lag.tex are checked separately by the accompanying lag-parameters.py.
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
    n = 131 - index
    choices = [(F(a), F(b)) for a,b in (
        ('.000013','.29'),('.00002','.75'),('.00003','1.30'),('.0011','60'))]
    if strong:
        choices = [(a, F('2.5')*b) for a,b in choices[:3]]
    orders = 1 if strong else 3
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
        require(f"count({index}, {strong}, {q})",m[0] < h*F(['.0000157','.000040','.000075'][q-1]))
        prev = m
    return m[0]/h

def recursions():
    print("Maximum first moment cost divided by h across strong cases")
    print(float(max(count(i,True) for i in range(108))))
    for i in (41,49):
        print(f"Third moment cost divided by h, index {i}")
        print(float(count(i,False)))

if __name__ == '__main__':
    recursions()

    from pathlib import Path
    from runpy import run_path
    run_path(str(Path(__file__).with_name("lag-parameters.py")),run_name="__main__")
    print("Additional comparisons in ladder.tex")
    m = D('3e11')
    G = m*D(2).ln()
    P = D('1e60')
    h = lambda j: D('1.1')**j
    Z = D('3.72e8')
    L = D('1e13')
    lk = (L+1).ln()
    gt("minimum log horizon",L/h(107),Z)
    gt("strong price",D('.81'),D('.00003')*h(107))
    gt("weak price",D('.12'),D('.0011')*h(49))
    gt("terminal tolerance",D('.007')*Z,3*lk+D('1e8').ln())
    gt("position count",D('.05')*D('9.82e6'),100*(lk+D(10).ln()))
    for delta,scale in [('.00995','1'),('.02495','2.5')]:
        gt("usable length increase",D(delta)/11-D('.00004'),D(scale)*D('.00086'))
    gt("column radii",D('.001')*Z,D('1e100').ln()+100*(h(107)*Z).ln())
    gt("column cost",D('1e-9')*L,D('1e800').ln()+20*L.ln())
    gt("finite exponent",D('.0000106'),D(2)/3*(D('.0000158')+D('1e-9')))
    gt("intermediate loss",D('1.17e8'),D('.0000106')*D('1.1e13'))
    gt("short comparison",D('1e8'),(D('.55')-D('.333345'))*D('4e8'))
    gt("restored units",D('1.2e8'),D('1.17e8')+24*D(2).ln()-D('.99').ln())
    gt("least parent",G,D('2.079e11'))
    gt("log width",D('.00058')*G,D('1.2e8'))
    for a,b in [('1','1.60'),('.28','.48'),('2','3.16')]:
        gt("parent selection",D('.015')*D(b),D('.000581')+D('.023345')*D(a))
    gt("next diameter",D('.55'),D('3.16')*D('.17'))
    gt("intermediate diameter",D('.65')*D('.28')-D('.17'),D('.01'))
    gt("intermediate tolerance",D('.30')*D('.28')-D('2e-5'),D('.01'))
    gt("triple repetition",D('2.2e-7')*G,D(2).ln()+321*P.ln()+2*G.ln())
    gt("regularity",D('7e-7')*G,1000*P.ln())
    gt("choice of D",D('.042'),D('.124')*D('.333345')+D('.00058'))
    gt("minimization",D('.00357'),D('.042')-D('.31')*D('.124')+12*D(2).ln()/G)
    gt("length of W",D('.24'),D('.238')+D('2.2e-7')+D(8).ln()/G)
    gt("cost at W",D('.081'),D('.00058')+D('.24')*D('.333345'))
    gt("shape prefactor",D('1e8'),D(64)*16*4*2**12)
    gt("band error",D('.042')-D('2e-5')-D('.0418'),(D('2e8').ln()+200000*P.ln())/G+2*D('2.2e-7'))
    gt("copying",D('.165'),D('.004')+D('.1605')+D('1e15').ln()/G)
    gt("copy aperture",D('.17'),D('.165')+D(1000).ln()/G)
    gt("affine mesh",D('.00027')*G,400000*P.ln())
    gt("cell motion",D('.161'),D('.1605')+(D('1e25')*G).ln()/G)
    gt("compact motion",D('.1'),D('.24')*D('.35'))
    gt("compact endpoints",D('.76')/30,D(1)/50)
    gt("weak tolerances",D('.76')*D('3e-9')*h(49),
       D('.24')*D('2.2e-7')+(D('2e9').ln()+D('.24')*D(8).ln()+4*G.ln())/G)
    gt("retest margins",G**3,D('1e33'))
    gt("coarse moment",D('.001676'),h(49)*D('.0000157'))
    gt("M power in cells",D('.00168'),D('.001676')+D(15).ln()/G)
    gt("joint exception",D('.0418')-D('.00168')-D(4).ln()/G,D('.0401'))
    gt("fixed cut",D('.0418')-D(4).ln()/G,D('.04179'))
    gt("short U",h(49)*D('.52')*G,L)
    gt("U moment",D('.00427'),h(49)*D('.00004'))
    gt("U failure",D('.52')*(1-D('.00427')),D('.1')+D('1e8').ln()/G)
    gt("parent exception",D('.0401')-D(1612).ln()/G,D('.040'))
    gt("child horizon",h(41)*G,L)
    gt("child tolerance",D('2e-9')*h(41),D('9.5e-8'))
    gt("regularity bound",D('1.5e-8'),20*P.ln()/G+D('2e-31'))
    gt("regularity motion",D('7.5e-8'),D('3e-8')+50*P.ln()/G)
    gt("third moment",D('.003734'),h(41)*D('.000075'))
    gt("first moment",D('.000782'),h(41)*D('.0000157'))
    gt("retained with failure",D('.040')*2/3,D('.025')+D('.003734')/3+D(240).ln()/G)
    gt("retained with contact",D('.000783'),D('.000782')+D(240).ln()/G)
    gt("sum of failures",D('.025')*D('.04'),D('.000783')+D('.00021')+D('4e-9')*D('.04'))
    gt("interval cost",D('4e-9')*G,5*P.ln()+2+2*m.ln())
    gt("failure weight",D('.00070'),D('.008345')*(D('.08')+D('.04')/m)+D('.00058')*D('.04'))
    gt("unpaired weight",D('.00706'),(D('.008345')*D('1.01')+2*D('.00058'))/D('1.36'))
    gt("partner count",D('.008333')-D('.00070')-D('.000250')-D('.00706'),D('1e-5')*12)
    gt("exchange tolerance",D('.46')-D('.005'),D('.00058')+D('.333345')*D('1.36'))
    gt("anchor",D('.2795'),D('1.60')*D('.17')+D('1e-6'))
    for d in [D('.01'),D('.36')]:
        r=D('.34')+D('.775')*d
        z=D('.46')-D('.30')*d
        v=max(r+D('.005'),D('1.5')*z+D('.02'))
        gt("radius before rotation",r,(D('.43')+d)*D('.775')+D('1e-40')+(D('2e4').ln()+90*P.ln()+D('.775')*D(32).ln())/G)
        gt("speed",v,max(r,D('.001')+(4*z+D('.024')+1/m)*3/8)+D(201).ln()/G)
        gt("kinetic cost",D('1.60'),r+v+z)
        gt("quadratic cost",D('3.12'),2*r+5*z+D('.025'))
        gt("corrections",D('.006'),D('.001')+D(200).ln()/G+2*D('1e-43'))
    gt("averaging",D('3.26'),2*D('1.62')+(D('9e21')*(D('2e4')*m+1)*D(2).ln()).ln()/G)
    gt("final contradiction",D(10)/3,D('3.30')+D(3).ln()/G)
