"""Numerical checks for offsets.tex with the estimates of levels.tex and cadence.tex.

The three moment sums use integers and exact fractions. The additional
comparisons at the limiting parameters are numerical cross-checks at 50
decimal digits. The proof of uniformity is in the manuscript.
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

def counts():
    for Z0, u, v, sigma, d, limits in [
            (500000,310,10,F('.025'),[11000],[138000]),
            (1000000,1500,10,F('.01'),[82000,93000,104000],[302000,630000,982000]),
            (1000000,160,900,F('.01'),[111000],[370000])]:
        last = None
        total = 0
        for i, di in enumerate(d):
            g = sigma*di-v-1
            require("duration", g > (F('.455')*u+113 if i==0 else last+103))
            require("longest wait", di+34 < F('.26')*Z0)
            require("price retest", 80+F('.55')*di < F('.15')*Z0)
            last = g
            total += F('2.30')*di+g+111500
            require("count", total < limits[i])
            print(f"order {i+1}, duration {di}, growth {g}, total {total} < {limits[i]}")

if __name__ == '__main__':
    counts()
    L = D("1e13")
    k = L+1
    lk = k.ln()
    Z = D('5e5')
    gt("median",D('.01'),2*D(2).ln()*D(10)**D('-2.4')+(D('1e8')+1)/L**12)
    J = D('110000')
    M = D('.128')*J.sqrt()
    T = 30*J**D('.7')
    j = J//100
    print("Checking price",J)
    gt("chord argument",D('1.38')*J.sqrt(),D(100))
    gt("price multiple",D('.138')*J.sqrt()-D(3).ln()-2,M)
    gt("point versus prescribed tail", D('.99')*J, D('1.38')**2*J/2+J.ln()+3)
    gt("log tail bound", D('.005')*J,J.ln()+3)
    gt("price tail at T",(T-2)*(j/D('1.001'))**D('.3'),220*j+2*J+D('1e24').ln()+4*j.ln())
    gt("relaxed threshold",D('.721')*M,D('.719')*M+D('.281')*D('.01'))
    gt("normal chord tail",D('.719')**2*D('.99')*J,D('.515')*(D('.99')*J+J.ln()+3))
    gt("price size",M,D(42))
    gt("spatial ratio", D(10)**2*M,D(4096))
    gt("upper multiple",D('.15')*L,T)
    gt("median displacement",D('.120')*M,D('.119')*M+D('.01'))
    gt("lower error",D('.99')*D('.119')**2*J/lk,D(49))
    gt("upper error",D('.98')*J*((D('.149')*M-D('1.11'))/(M+D('1.11')))**2/lk,D(49))
    gt("normal extension",D('.99')*J,D('.98')*J+J.ln()+3)
    gt("two crossings",D('.03')*D('.99')*J/lk,D(95))
    gt("motion", L**3,
       D('1e14')*(6*L*(D('1e8')*(7*L)**D('.55')*L/42+L**2)).sqrt()+D('12e13')*L)
    gt("short motion",D('.5'),(3/L**8)**D('.30')*k+1/L)
    gt("pairs of squares",L,D(6)**4)
    gt("short corrections",D('1e-6'),D('1e11')*k*(3/L**8)**D('.30'))
    gt("copying",L**D('3.5'),6*L**3+D('1e16')*L**2)
    gt("copying in reverse",L**2/2,k**D('1.5')+D('1e16'))
    gt("prefix errors",D('.001'),6*D('1e-6')+3*D('4e14')/L**2+10/L**3+2/L)
    gt("levels",L*42/2,D('4e10')*4096)
    gt("levels and exchange",D('.877')-D('.149'),D('.725'))
    gt("absorbing failures",16*L.ln(),D(470))
    gt("duration loss",D(103),12*D(2).ln()+D('1e8').ln()+D('2.5')*lk)
    gt("first duration",D(113),12*D(2).ln()+(1+D('.30')/D('.55'))*D('1e8').ln()+D('2.5')*lk)
    gt("offset choice",D(1100),(D('1e18')*4096*k**20).ln())
    gt("column terms",D('.003')*Z,D('1e100').ln()+30*L.ln())
    gt("good integral",D(1000),D(8).ln()+12*L.ln())
    gt("column costs",D(2500),D('1e800').ln()+20*L.ln())
    gt("column tolerances",D(310),10*L.ln())
    gt("finite exponent",D(95000),D(2)/3*(139000+2500))
    gt("short comparison",D('109000'),(D('.55')-D('.333334'))*(Z+D(4).ln())+D('1e8').ln())
    gt("restored units",D('110000'),D('109000')+24*D(2).ln()-D('.99').ln())
    m = D('105000000')
    G = m*D(2).ln()
    P = D('1e60')
    gt("least parent",G,D('7.278e7'))
    gt("log width",D('.00155')*G,D('110000'))
    for a,b in [('1','1.66'),('.28','.54'),('2','3.22')]:
        gt("parent selection",D('.015')*D(b),D('.001551')+D('.023334')*D(a))
    gt("next diameter",D('.55'),D('3.22')*D('.17'))
    gt("intermediate diameter",D('.65')*D('.28')-D('.17'),D('.01'))
    gt("intermediate tolerance",D('.30')*D('.28')-D('6e-5'),D('.01'))
    gt("separation",D('1e-715')-D('1e-800'),4*(D('1e-718')+D('1e-716')))
    gt("central price",D('1e-1470'),D('1e-1471')+D('3e9')*D('1e-1482')+3*D('1e-1600'))
    gt("end changes",D('1e-1520'),8*D('1e67')*D('1e-1600')+4*D('1e10')*D('1e-1920'))
    gt("triple repetition",D('.000049')*G,D(2).ln()+1500*D(10).ln()+2*G.ln())
    gt("regularity",D('.00020')*G,100*P.ln())
    gt("choice of D",D('.0285'),D('.0808')*D('.333334')+D('.00155'))
    gt("minimization",D('.00346'),D('.0285')-D('.31')*D('.0808')+12*D(2).ln()/G)
    gt("length of minimizer",D('.231')*D('.015'),D('.00346'))
    gt("length of W",D('.235'),D('.231')+D('.000049')+D(8).ln()/G)
    gt("cost at W",D('.081'),D('.00155')+D('.235')*D('.333334'))
    gt("shape prefactor",D('1e8'),D(64)*16*4*2**12)
    gt("tolerance factor",D('.000507'),16000*D(10).ln()/G)
    gt("band error",D('.0285')-D('6e-5')-D('.02780'),(D('2e8').ln()+16000*D(10).ln())/G+2*D('.000049'))
    gt("copying",D('.165'),D('.004')+D('.1605')+D('1e15').ln()/G)
    gt("copy aperture",D('.17'),D('.165')+D(1000).ln()/G)
    gt("affine mesh",D('.00102')*G,32000*D(10).ln())
    gt("cell motion",D('.161'),D('.1605')+(D('1e25')*G).ln()/G)
    gt("compact motion",D('.1'),D('.24')*D('.35'))
    gt("compact endpoints",D('.76')/30,D(1)/50)
    gt("coarse horizon",D('.76')*G,D('1e6'))
    gt("coarse tolerances",D('1.6e-11')*L,D('5.25')*(L/D('.76')).ln())
    gt("coarse rounding",D('9e-11')*L,D('1e9').ln()+D('.24')*(D(16).ln()+1500*D(10).ln()+2*(L/D('.76')).ln()))
    gt("retest margins",G**D('4.25'),D('1e33'))
    gt("coarse moment",D('.0051')*G,D('3.7e-8')*L)
    gt("M power in cells",D('.00511'),D('.0051')+D(15).ln()/G)
    gt("joint exception",D('.02779')-D('.00511')-D(4).ln()/G,D('.02265'))
    gt("fixed cut",D('.02780')-D(4).ln()/G,D('.02779'))
    gt("short U",D('.46')*G,D('1e6'))
    gt("U endpoints",D('.46')/30,D('.01'))
    gt("U motion",D('.46')/10,D('.04'))
    gt("radius excess",D('.04')-D('.01'),D(4).ln()/G)
    gt("radius comparison",D('.04')*(2-D('1e-43')),D('1e-25')+(D(240).ln()+10*P.ln())/G)
    gt("U moment",D('.026')*D('.46')*G,D('6.3e-8')*L)
    gt("U failure",D('.46')*(1-D('.026')),D('.1')+D('1e8').ln()/G)
    gt("parent exception",D('.02265')-D(1612).ln()/G,D('.0226'))
    gt("child horizon",G,D('1e6'))
    gt("dyadic sum",D('1e3'),1/(1-D(2)**D('-.05'))**2)
    gt("sum over scales",D('1e6'),D(200)/(1-D(2)**D('-.0005')))
    gt("irregular fraction",D('2e-5'),4*D('1e6')*P/(D('1e-40')*P**2))
    gt("child tolerance",D('1.5e-10')*L,D('10.5')*P.ln()+D('1e-24')*L)
    gt("regularity margin",D('.000021')*G,D('10.5')*P.ln()+D('1e-24')*G)
    gt("retaining changes",D('.00003'),D('.000021')+D('1e12').ln()/G)
    gt("third moment",D('.0136')*G,D('9.82e-8')*L)
    gt("first moment",D('.00416')*G,D('3.02e-8')*L)
    gt("retained with failure",D('.0226')*2/3,D('.0105')+D('.0136')/3+D(240).ln()/G)
    gt("retained with contact",D('.00416'),D('.00415')+D(240).ln()/G)
    gt("fixed term",D('.00416')*G,D(48).ln()+D('3.02e-8')*(L+D(5).ln()))
    gt("sum of failures",(D('.0105')-D('.00416')-D('4e-9'))*D('.005'),D('.000020')+D('.0000001')+D('.000011'))
    gt("interval cost",D('.000011')*G,5*P.ln()+2+2*m.ln())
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
    require("saving",10*m/3 == 350000000)
    gt("final contradiction",D(10)/3,D('3.30')+D(3).ln()/G)
