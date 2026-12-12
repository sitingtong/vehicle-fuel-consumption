from pathlib import Path
import pandas as pd
import statsmodels.formula.api as smf
ROOT=Path(__file__).resolve().parent
d=pd.read_csv(ROOT/'data/my2025-fuel-consumption-ratings.csv',encoding='latin1').rename(columns={'Combined (L/100 km)':'fuel','Engine size (L)':'engine','Vehicle class':'cls'})
assert d.shape==(701,15) and not d.isna().any().any() and d.cls.nunique()==13
m=smf.ols('fuel ~ engine + C(cls, Treatment(reference="Compact"))',d).fit()
assert round(m.params['engine'],4)==1.5841 and round(m.rsquared,4)==0.6629
idx=m.model.exog_names.index('engine')
rows=[]
for name,fit in [('conventional',m),('HC3',m.get_robustcov_results(cov_type='HC3')),('manufacturer_cluster',m.get_robustcov_results(cov_type='cluster',groups=d.Make,use_t=True))]:
    ci=fit.conf_int(); ci=ci.to_numpy() if hasattr(ci,'to_numpy') else ci
    rows.append(dict(method=name,estimate=float(m.params['engine']),se=float(fit.bse.iloc[idx] if hasattr(fit.bse,'iloc') else fit.bse[idx]),lower=ci[idx,0],upper=ci[idx,1]))
(ROOT/'results').mkdir(exist_ok=True)
pd.DataFrame(rows).to_csv(ROOT/'results/inference.csv',index=False)
print(f'Rows: {len(d)}, manufacturers: {d.Make.nunique()}, R2: {m.rsquared:.4f}')
print(pd.DataFrame(rows).to_string(index=False))
