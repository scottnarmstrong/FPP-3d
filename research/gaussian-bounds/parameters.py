"""Evaluate the numerical margins in tiling.tex at the shortest horizon.

This is a numerical cross-check, using 50-digit Decimal arithmetic. The
monotonicity arguments and probability estimates are in the manuscript.
"""
from decimal import Decimal as D, getcontext
getcontext().prec=50
Z=D('1e16')
k=Z+1
L=k.ln()
nu=D('1.8e-10')
d0=D('.26')/(2**22)
def gt(label,left,right):
    if left<=right:
        raise ArithmeticError((label,left,right))
    print('%-34s %13.7g > %13.7g' % (label,left,right))
for eta,b,c in [('7.15e-7',1350,D('2.8')),('1.5e-5',28000,60)]:
    J=D(eta)*Z
    M=D('.134')*J.sqrt()
    print('Checking price',eta)
    gt('price chord',D('.135')*J.sqrt()-D(3).ln()-2,M)
    gt('likelihood ratio',D('.72')*Z.ln(),(10**4*J/M).ln())
    gt('price lower',M,11300)
    gt('center on short interval',D('.01'),2*D('1e-8')**D('.3')*D(2).ln()+D('5e-13')/D('1e-8'))
    gt('center on larger interval',1,2*D('1e-3')**D('.3')*D(2).ln()+D('.05'))
    gt('negative tail',D('.91')*((D('.0122')*M-D('.64'))/(M+10))**2*J/16/L,b+200)
    gt('positive tail',D('.91')*((D('.0111')*M-D('13.6'))/(M+10))**2*J/9/L,b+300)
    gt('two velocities',D('.075')*J*D('1.0045').ln()/L**2,D('1.30')*b)
    gt('failed tests',(b-20)*D('.00456')/D('2.1'),c)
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
gt('motion',k**D('1.75'),D('3e28')/4)
gt('truncation',D('1e-4'),D('1.4e15')*Z**D('-1.3'))
gt('growth short step',D('.00005')*d0*Z,D('.01')*D(2).ln())
gt('unused increases',D('.00001')*d0*Z,2*D('1e8').ln()+D('.25')*(256*k**20).ln()+12*D(2).ln())
gt('separation cost',D('2.1')*Z.ln(),D('1e8').ln()+D('.25')*(512*k**6).ln())
gt('first moment',D('8.9e-7'),D('2.7')*d0+D('7.15e-7'))
gt('second moment',D('1.7e-5'),D('9.2')*d0+D('1.572e-5'))
P=D('1e60')
m=3*Z
G=m*D(2).ln()
gt('parent ratio',G,2*Z)
gt('regularity factor',D('1e-11')*G,1000*P.ln())
gt('parent length',D('6.7e-10')*G,D(2).ln()+100000*P.ln()+2*G.ln())
gt('rounding',D('.9')*nu,D('.24')*D('6.7e-10')+(D('1e9').ln()+D('.24')*D(8).ln()+D(2).ln())/G)
gt('grid costs',D('1e-13'),(5*P.ln()+2*(1+m.ln()))/D(2).ln()/m)
gt('final failure saving',D('.000041')*D('.025'), D('9e-7')+D('4e-9')*D('.025')+D('1e-7'))
gt('earliest growth',(D('.00995')-D('.00460'))*d0,D('1.835')*nu)
eps=D('.00003')
theta=D(100)/99
gt('median',D('1.98'),(D('.63')*theta).exp()*(D('.5')+(D('.5')+D('.0399')*theta)*(D('.005')*theta**2).exp())+D('.001'))
gt('extension',D('.078'),D('.000001')/(2*eps)+2*D(2).ln()*eps**D('.3'))
gt('sum over squares',D('.4'),(2+(2*D('3.14160')/(D('.9')*55)).sqrt()*1000)**2*3*(55*D('-.527')+D('.005')*55**2).exp())
gt('upper estimate',D('.02'),D('1e-6')*D('2e20').ln()**D('1.5'))
gt('coefficient in motion',D('7e12'),D('1e12')*D(33)**D('.55'))
gt('continued failure (first)',D('2.7'),D('.04')-D('2.8')+D('5.4'))
gt('continued failure (last)',(60-D('.04'))*D('.13'),6)
