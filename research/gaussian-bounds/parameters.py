"""Evaluate the numerical margins in coupled.tex at the shortest horizon.

This is a numerical cross-check, using 50-digit Decimal arithmetic. The
monotonicity arguments and probability estimates are in the manuscript.
"""
from decimal import Decimal as D, getcontext
getcontext().prec=50
Z=D('1e15')
k=Z+1
L=k.ln()
nu=D('1.8e-10')
d0=D('.26')/(D('1.1')**160)
def gt(label,left,right):
    if left<=right:
        raise ArithmeticError((label,left,right))
    print('%-34s %13.7g > %13.7g' % (label,left,right))
for eta,b,c in [('2.5e-6',710,D('.29')),('1.1e-5',2400,1),('4e-4',100000,42)]:
    J=D(eta)*Z
    M=D('.134')*J.sqrt()
    print('Checking price',eta)
    gt('price chord',D('.135')*J.sqrt()-D(3).ln()-2,M)
    gt('likelihood ratio',D('.35')*Z.ln(),(30*J**D('.7')/M).ln())
    gt('price lower',M,6699)
    gt('center on short interval',D('.01'),2*D('1e-8')**D('.3')*D(2).ln()+D('5e-13')/D('1e-8'))
    gt('center on larger interval',1,2*D('1e-3')**D('.3')*D(2).ln()+D('.05'))
    T=30*J**D('.7')
    j=J//100
    gt('price tail at T',(T-1)*(j/D('1.001'))**D('.3'),220*j+2*J+D('1e24').ln()+4*j.ln())
    gt('upper multiple',D('.15')*Z,T)
    for e,n,N in [('.03125',16,32),('.03750',18,52),('.03445',17,33)]:
        a=(D(e)*M-D('1.4')*n-D('2.64'))/(M+10)
        gt('combined error '+e,D('.91')*a*a*J/N/L,b+650)
    gt('two velocities',D('.13')*J*D('1.0045').ln()/L**2,D('1.30')*b)
    gt('failed tests',(b-20)*D('.00089')/D('2.1'),c)
gt('tail of velocity sum',D('9e-11')*D('1.01')**2000,D('.03'))
gt('interpolation constant',D('.000063'),D('1e-5')/(1-2**D('-.25')))
gt('interpolation slope',D('.00042'),4*2**D('-15')/(1-2**D('-.5')))
gt('displacement slope',D('1.452'),D('1.01')/D('.7')+2*D('.00042'))
gt('copy',D('.051'),D('.00013')+(D('.001')+D('1.452')*D('.0045').sqrt())/2)
rad=lambda x:D('.053')+D('1.452')*(x+D('.0045')).sqrt()
for x,c in [('.086','0'),('.245','.135')]:
    x,c=map(D,(x,c))
    gt('interchange bound',x,D('.0699')+c+(rad(x)**2+D('.052')**2)/16)
    gt('derivative',D('.16'),D('1.452')*rad(x)/(x+D('.0045')).sqrt()/16)
gt('prefix retained',D('.0675'),D('.0351')+rad(D('.086'))**2*(1/D(14)+1/D(16)))
gt('motion',k**D('1.75'),D('3e21')/4)
gt('truncation',D('1e-4'),D('1.4e15')*Z**D('-1.3'))
gt('growth short step',D('.00005')*d0*Z,D('.01')*D(2).ln())
gt('unused increases',D('.00001')*d0*Z,2*D('1e8').ln()+D('.25')*(256*k**20).ln()+12*D(2).ln())
gt('separation cost',D('2.1')*Z.ln(),D('1e8').ln()+D('.25')*(512*k**6).ln())
gt('first moment',D('2.68e-6'),D('2.64')*d0+D('2.5e-6'))
gt('second moment',D('1.45e-5'),D('6.6')*d0+D('1.35e-5'))
P=D('1e60')
m=3*Z
G=m*D(2).ln()
gt('parent ratio',G,2*Z)
gt('regularity factor',D('7e-11')*G,1000*P.ln())
gt('parent length',D('2.2e-11')*G,D(2).ln()+321*P.ln()+2*G.ln())
gt('rounding',D('.9')*nu,D('.24')*D('2.2e-11')+(D('1e9').ln()+D('.24')*D(8).ln()+D(2).ln())/G)
gt('grid costs',D('1e-12'),(5*P.ln()+2*(1+m.ln()))/D(2).ln()/m)
gt('final failure saving',D('.000050')*D('.055'), D('2.7e-6')+D('4e-9')*D('.055')+D('4e-8'))
gt('earliest growth',(D('.00995')-D('.00460'))*d0,D('1.835')*nu)
eps=D('.00003')
theta=D(100)/99
gt('median',D('1.98'),(D('.63')*theta).exp()*(D('.5')+(D('.5')+D('.0399')*theta)*(D('.005')*theta**2).exp())+D('.001'))
gt('extension',D('.078'),D('.000001')/(2*eps)+2*D(2).ln()*eps**D('.3'))
gt('sum over squares',D('.4'),(2+(2*D('3.14160')/(D('.9')*55)).sqrt()*1000)**2*3*(55*D('-.527')+D('.005')*55**2).exp())
gt('upper estimate',D('.02'),D('1e-6')*D('2e20').ln()**D('1.5'))
gt('coefficient in motion',D('7e12'),D('1e12')*D(33)**D('.55'))
gt('continued failure (first)',D('2.64'),D('.001')-D('.29')+D('1.1')*D('2.64'))
gt('continued failure (second)',D('6.6'),D('.001')-1+D('1.1')*D('6.6'))
gt('continued failure (last)',(42-D('.001'))*D('.26')/D('1.1'),6)
gt('available increase',D('.00995')/11-D('.00001'),D('.00089'))
gt('smaller aperture factor',D('1.5e-12')*G,20*P.ln()+D('2e-31')*G)
gt('parent errors',D('1e-11')*G,D('3e-12')*G+50*P.ln())
gt('first term in band',D('1e-6')*G,D('2e5').ln()+100000*P.ln()+D('3.3e-11')*G)
gt('finite comparison',Z**2,1+D('1e22')*Z.sqrt()+D('4e10')*Z)
gt('short duration',Z**D('2.5'),D('1e21')*(Z+4*Z**2).sqrt()+D('1e13'))
gt('joint failure weight',D('.000924'),D('.008336')*D('.11')+D('.000006'))
gt('isolated weight',D('.00703'),D('.008336')*D('1.01')/D('1.2')+D('.000012'))
gt('paired indices',D('.008333')-D('.000924')-D('.00025')-D('.00703'),D('.00001')*12)
gt('incidental terms',Z.sqrt(),200000*L)
gt('copy motion',D('.99'),(D(4096)/6700).sqrt())
gt('detecting a crossing',D('.00013'),(D('1e-4')/13400).sqrt())
