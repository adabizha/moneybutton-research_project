from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.colors import TwoSlopeNorm,LinearSegmentedColormap
from matplotlib.ticker import PercentFormatter
root=Path(__file__).resolve().parent
z=np.genfromtxt(root/'data/simulated_daily_payouts.csv',names=True,delimiter=',',deletechars='"')
x=z['total_payout']
assert np.all(z['day']==np.arange(1,10001)) and np.all(x==sum(z[k] for k in z.dtype.names[:5])) and np.allclose(z['running_mean'],x.cumsum()/z['day'])
pr=40-x
print(z.dtype.names,x.mean(),pr.std(ddof=1),-pr[pr<0].mean(),x.mean()+np.array([-1,1])*1.96*pr.std(ddof=1)/100)
# Reproduce R's seeded Mersenne Twister state and rejection sampling for n=10000.
s=456
for _ in range(51): s=(69069*s+1)%2**32
state=[]
for _ in range(624):
 s=(69069*s+1)%2**32; state.append(s)
rng=np.random.RandomState()
rng.set_state(('MT19937',np.array(state,dtype='uint32'),624,0,0.0))
a=(rng.randint(0,2**32,600000,dtype='uint32')>>16)&16383
paths=pr[a[a<10000][:300000]].reshape(-1,30)
m=paths.sum(1); reserve=np.maximum(0,-paths.cumsum(1).min(1))
print(m.mean(),m.std(ddof=1),sum(m<0),np.sort(reserve)[[9499,9899]],sum(reserve>0))
S=86400
def cost(n,d=4):
 q=1-((2*d+1)*S-d*(d+1))/S**2
 return 100*(1-(1-1/S)**n)+10*(1-q**n-n/S*q**(n-1))+3
n=np.arange(2500,20001,500); c=np.arange(1,15.01,.25)
g=c[:,None]*n/1000-10-cost(n)
print(g.min(),g.max(),sum(g.ravel()>0))
teal='#00796d'; blue='#254664'; red='#ad4834'
plt.rcParams.update({'font.size':10,'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,'axes.spines.bottom':False,'axes.axisbelow':True,'text.color':blue,'axes.labelcolor':blue,'xtick.color':blue,'ytick.color':blue})
def plot():
 fig,ax=plt.subplots(figsize=(7,2.8),layout='constrained');ax.grid(axis='y',color='#dee6e7');ax.tick_params(length=0,pad=6);return ax
def save(name):
 plt.savefig(root/'figures'/f'{name}.png',dpi=240);plt.close()
ax=plot();ax.plot(z['day'][99:],z['running_mean'][99:],color=teal,lw=1.3);ax.axhline(cost(10000),color=red,ls='--');ax.set(xlabel='Simulated days (log scale)',ylabel='Running mean (USD)',xscale='log',xlim=(100,10000));ax.set_xticks([100,300,1000,3000,10000],['100','300','1,000','3,000','10,000']);ax.minorticks_off();save('mean')
ax=plot();rates=np.arange(100,1501)/100;loss=np.array([(pr+(r-5)*10 < -1e-8).mean() for r in rates]);ax.step(rates,loss,where='post',color=teal,lw=2.5);ax.axvline(3.0198,color=red,ls='--');ax.text(3.21,.82,'Mean break-even: $3.02',color=red);ax.text(6,.16,'11.09% of days');ax.yaxis.set_major_formatter(PercentFormatter(1));ax.set(xlabel='Revenue per 1,000 monetized impressions (USD)',ylabel='Days with a loss',xlim=(1,15));save('risk')
ax=plot();bins=np.arange(-510,1151,40);ax.hist(m,bins=bins,color=teal,edgecolor='white');ax.axvline(0,color=red,ls='--');ax.text(-375,1090,'16 losses',color=red);ax.set(xlabel='30-day profit (USD)',ylabel='Periods',xlim=(-400,1150));save('months')
ax=plot();ax.grid(False);im=ax.pcolormesh(n,c,g,cmap=LinearSegmentedColormap.from_list('money',[red,'#fbf8ed',teal]),norm=TwoSlopeNorm(0,g.min(),g.max()));ax.contour(n,c,g,levels=[0],colors=blue,linewidths=1.7);ax.scatter(10000,5,c='white',edgecolors=blue,s=50);ax.text(10600,5,'Baseline',va='center');ax.set(xlabel='Daily participants',ylabel='eCPM (USD)',xticks=n[::7],yticks=[1,5,10,15]);plt.colorbar(im,ax=ax,label='Daily profit (USD)',ticks=[-20,0,50,100,150,200,250]);save('grid')
import csv
out=root/'data/results'
out.mkdir(parents=True,exist_ok=True)
def export(name,header,rows):
 with (out/name).open('w',newline='') as f:
  writer=csv.writer(f);writer.writerow(header.split(','));writer.writerows(rows)
export('paths.csv','profit,reserve',zip(m.astype(int),reserve.astype(int)))
export('grid.csv','users,ecpm,cost,profit',((u,r,cost(u),r*u/1000-cost(u)-10) for r in c for u in n))
export('economics.csv','ecpm,revenue,mean_profit,loss_rate,worst_profit',((r,10*r,10*r-10-x.mean(),(x>10*r-10).mean(),10*r-10-x.max()) for r in [2,3,5,10,15]))
assert len(x)==10000 and sum(g.ravel()>0)==1708 and sum(reserve>0)==3192 and sum(m<0)==16
assert np.all(np.sort(reserve)[[9499,9899]]==[99,163])
