# MoneyButton | Prize costs and cash flow

[Read the paper](MoneyButton-Study.pdf) · [View the website](https://moneybutton.org) · [Reproduce the analysis](REPRODUCE.md)

How often would a profitable daily rewards game run short of cash? I built MoneyButton and modeled its prize rules with 100 million simulated entries. Oscar Mantville and I developed the concept together in summer 2023. I launched the website in summer 2026 using JavaScript, TypeScript, Cloudflare and Supabase/PostgreSQL.

**All financial results are hypothetical.** The site is in development and no cash prizes have been distributed. The project uses simulated entries, with no participant records or website credentials.

## Findings

| Scenario | Result |
|---|---:|
| Mean prizes per day, 10,000 entries | $20.20 |
| Mean break-even revenue per thousand impressions | $3.02 |
| Loss days at $5 eCPM | 11.09% |
| 30-day paths that ever fell below zero | 31.92% |
| 30-day paths that ended below zero | 0.16% |

The model assumes one paid impression per entry, $10 of other daily costs, no hint use, standard prize windows and daily settlement. The domain fee is the only reported actual expense. The results depend on the scenario.

![Operating profit across 2,052 economic scenarios](figures/grid.png)

The dark curve shows break-even. The white point marks 10,000 participants and a $5 eCPM. Increasing the advertising rate can reduce the size of losses without changing how often they occur.

## Project contents

- [Editable paper](MoneyButton.qmd) and [bibliography](references.bib)
- [R analysis](R/) and [checks](tests/)
- [Daily simulated payouts](data/simulated_daily_payouts.csv) and [derived tables](data/results/)
- [Screenshots](images/) and [research figures](figures/)

I used AI assistance for web development, statistical programming, writing and verification. This independent student project is separate from the production website.

**Anthony Dabizha** · Financial Mathematics and Statistics · UC Santa Barbara
