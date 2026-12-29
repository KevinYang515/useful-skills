# Empirical Evidence & Backtest Reference (`2015-01-02` to `2026-12-24`)

All numbers below use local data (`E:\stock\data\us_daily\`), cleanly truncated at **`2026-12-24`** (excluding incomplete intraday bar `2026-12-28`), 20-trading-day rebalance, with transaction costs deducted.

---

## 1. Horizon & Moving Average Comparison (2015–2026, 10bps one-way)

| Strategy | 56-ETF Pool (Top 5)<br>1Y / 3Y / 5Y / Full (MDD) | 676-Stock Pool (Top 15)<br>1Y / 3Y / 5Y / Full (MDD) |
|---|---|---|
| **SPY Benchmark** | +9.8% / +17.7% / +10.7% / **+13.2%** (-33.7%) | +9.8% / +17.7% / +10.7% / **+13.2%** (-33.7%) |
| Pure 1M Momentum | +21.0% / +36.3% / +22.1% / +18.4% (-52.0%) | +17.5% / +41.2% / +12.9% / +15.4% (-55.8%) |
| Pure 3M Momentum | +8.2% / +22.9% / +9.1% / +8.6% (-52.0%) | +86.0% / +59.9% / +22.7% / +27.7% (-54.4%) |
| Pure 6M Momentum | -5.4% / +9.5% / +2.3% / +9.2% (-45.8%) | +69.4% / +67.2% / +42.4% / +43.0% (-51.7%) |
| Pure 12M-1w Momentum | -7.5% / +26.2% / +21.7% / +17.2% (-38.5%) | +25.8% / +70.5% / +46.3% / +33.6% (-56.6%) |
| MA Alignment Only (`>20>50>200`) | -3.6% / +5.7% / -5.1% / **+4.9%** (-44.1%) | +9.6% / +17.3% / +7.3% / **+12.4%** (-32.5%) |
| `#12` (`3M + 120d Active IR + >MA200`) | -1.7% / +14.9% / +4.7% / +11.3% (-42.1%) | +84.7% / +65.4% / +33.7% / **+31.5%** (-44.1%) |
| `ETF_12c` (`12M-1w + 120d IR + >MA200`) | +6.3% / +19.2% / +13.0% / **+15.8%** (-37.0%) | — |

---

## 2. Portfolio Combinations, Risk Controls & Attribution (10bps one-way)

| Portfolio | 1Y (2026) | 3Y (24–26) | 5Y (22–26) | Full (15–26) | Full MDD | Sharpe | 2022 Bear |
|---|---:|---:|---:|---:|---:|---:|---:|
| **SPY** | +9.8% | +17.5% | +10.8% | +13.2% | -33.7% | 0.79 | -18.2% |
| **ETF_12c + `-12%` Trailing Stop** | +4.9% | **+21.3%** | **+15.9%** | **+15.2%** | **-31.6%** | 0.73 | +1.6% *(10%)* |
| Stock `#12` (Pure) | +92.6% | +63.9% | +33.9% | +31.4% | -44.1% | 0.99 | -29.9% |
| Stock 50/50 Dual Engine (`#12 + Pullback E`) | +81.9% | +46.3% | +26.8% | +26.2% | -41.6% | 1.00 | -21.7% |
| Dual Engine + `SPY<MA200 -> 0%` (`P4`) | +51.1% | +38.7% | +18.4% | +20.7% | -36.1% | 0.87 | -28.0% |
| **Dual Engine + `-12%` Trail (`U1`)** | +20.3% | +32.2% | +20.5% | **+20.5%** | **-26.9%** | **1.04** | **-12.1%** |
| **Dual Engine + Half-Def (30%) + `-12%` Trail (`U3`)** | +25.3% | +35.2% | +21.2% | **+19.5%** | **-24.4%** | **1.06** | **-12.3%** |

- **Sector P&L Attribution (`U1`)**: Tech/AI/Semi = `28.4%`; Healthcare `13.7%`, Energy/Power/Nuclear `10.5%`, Defense/Space `8.9%`, Financials `8.2%`, Consumer `7.5%`, Industrials/Grid `7.1%`, Materials `6.7%`, Comm/Media `6.4%`, REIT/Util `2.6%`.
- **Sector P&L Attribution (`ETF_12c`)**: Materials/Metals `36.1%`, Tech/AI/Semi `29.7%`, Comm/Media `16.0%`, Energy/Uranium `14.8%`.

---

## 3. Falling Knife vs Fresh MA200 Reclaim (T+1 Close Entry, 20bps Round-Trip)

| Setup (Sampled every 20d, 2015–2026) | 56-ETF Pool<br>1M / 3M / 6M Excess vs SPY | 676 Stocks (`>=$50M`)<br>1M / 3M / 6M Excess vs SPY | Still `>MA200` 3M Later | 3M Crash `<-15%` |
|---|---|---|---|---:|
| **Dead-Cat Bounce (`<MA200, 3M<-15%, 1M>0`)** | +0.90% / **-0.06%** / +2.54% *(Port CAGR -3.9%)* | +0.34% / **-0.69%** / +1.55% *(2026 -21.9%)* | **25.5%–26.3%** | **15.1%** |
| **Slow MA200 Reclaim (`1M <= +15%`)** | **-0.61% / -1.04% / +0.05%** | **-0.46% / -0.85% / -0.21%** | 70.3%–75.1% | 10.0% |
| **Forceful MA200 Reclaim (`1M > +15%`)** | **+1.70% (62.5%) / +2.92% / +6.16%** | **+0.94% / +2.89% / +6.53%** | **75.9%–82.1%** | 11.3% |
| Established Leader (`>MA200` >25d + 6M beat) | +0.02% / +0.64% / +1.65% | +0.01% / +0.59% / +1.37% | 84.5%–87.6% | 10.4% |

---

## 4. Liquidity Threshold Study (Dual Engine + `-12%` Trail, T+1 Close, Tiered Slippage)

| Threshold (`Price >= $5`) | Avg Qual | Full CAGR (Real Slippage) | Sharpe | Full MDD | 1-Day `<-15%` (`<-20%`) Hits | Tiered Vol / Crash Rate |
|---|---:|---:|---:|---:|---:|---|
| No Filter (`<$5` incl.) | 618 | +23.1% | 1.07 | -27.7% | 90 (21) | `<$5M`: 82.3% vol, 0.68/yr `<-20%` |
| `>= $20M/day` ⭐ | 555 | **+23.5%** | **1.10** | -27.2% | 67 (15) | `$20–50M`: 45.2% vol, 0.11/yr |
| `>= $50M/day` ⭐ | 505 | +22.3% | 1.07 | -27.6% | 64 (15) | `$50–100M`: 37.9% vol, 0.06/yr |
| `>= $100M/day` | 415 | +20.6% | 1.03 | -28.7% | 59 (15) | `$100–250M`: 35.5% vol, 0.06/yr |
| `>= $500M/day` | 103 | **+12.2%** | 0.72 | -26.0% | 41 (12) | Underperforms SPY (+13.1%) |

---

## 5. Peer Divergence & MA50 Overextension (4,239 Leader Breakouts, T+1 Close)

| Condition on Strong Leader (`>MA200, >MA50, 1M>10%, <=8% off 52wH`) | N | 1M Excess | 3M Excess | 6M Excess | 1M `<-10%` Risk | 3M `<-15%` Risk |
|---|---:|---:|---:|---:|---:|---:|
| Clean Group (`0` peers at 5d low) | 2,302 | +0.79% | +2.56% | +5.06% | 13.2% | 14.1% |
| Mild Split (`1%–35%` peers at 5d low) | 1,413 | +1.25% | +2.22% | +5.21% | 13.3% | 14.7% |
| **Severe Split (`>35%` peers at 5d low)** | 524 | **-0.23%** | +1.89% | +4.74% | **17.4%** | 15.7% |
| Extended `> +20%` above MA50 | 1,095 | +2.28% | **+7.07%** | **+11.67%** | **19.5%** | **20.6%** |
| Extended `> +20%` + Core Peer at 5d low | 204 | +4.69% | +6.05% | +14.60% | 16.7% | **22.4%** |

---

## 6. Short-Horizon Momentum (1W / 2W / 1M) & "1M Surge + 1W Pause" Timing (T+1 Close, 10bps One-Way)

| Strategy (`>MA200`, 2015–2026) | 56-ETF Pool<br>1Y / 3Y / 12Y (MDD) | 676 Stocks (`>=$50M`)<br>1Y / 3Y / 12Y (MDD) | Annual Turnover |
|---|---|---|---|
| **SPY Benchmark** | +9.8% / +17.4% / +13.1% (-33.7%) | +9.8% / +17.4% / +13.1% (-33.7%) | 0% |
| **1W Strongest, 5d Rebal (DO NOT USE)** | -29.1% / -4.6% / **-1.9%** (-53.0%) | -19.6% / +6.2% / **+2.1%** (-60.8%) | **4,019%–4,620%** |
| 2W Strongest, 10d Rebal | +34.3% / +16.4% / +13.6% (-37.7%) | +23.2% / +41.7% / +21.7% (-43.9%) | 2,030%–2,304% |
| **1M Strongest, 20d Rebal** | **+28.6% / +45.0% / +17.9%** (-45.0%) | +9.9% / +35.0% / +17.2% (-50.9%) | 1,008%–1,167% |
| Reference `#12` (`3M + 120d IR`, 20d) | +2.2% / +17.0% / +12.1% (-43.3%) | **+81.8% / +63.4% / +31.9%** (-41.7%) | 644%–707% |

### Event Study: High-Liquidity Stocks (`>=$50M`, `>MA200`) After `1M >= +30%` Surge (T+1 Close, -20bps)
| Setup | N | Next 1W Excess (Win%) | Next 2W Excess (Win%) | Next 1M Excess | Next 3M Excess (Win%) | 1M `<-10%` Risk |
|---|---:|---:|---:|---:|---:|---:|
| Mild `1M +5% ~ +15%` | 14,614 | -0.29% (45.8%) | -0.16% (47.6%) | -0.21% | -0.23% (46.9%) | 9.6% |
| **Surge `1M >= +30%` + Still Spiking (`1W > +8%`)** | 390 | **-0.23% (45.5%)** | +0.75% (49.0%) | +1.75% | +7.86% (50.9%) | **24.9%** |
| **Surge `1M >= +30%` + 1W Tight Pause (`-5% ~ +2%`) ⭐** | 166 | **+0.59% (49.4%)** | **+1.55% (53.0%)** | **+2.18%** | **+7.79% (57.3%)** | 20.5% |

---

## 7. Independent Codex Audit Caveats (Always Keep in Mind)

1. **Survivorship Bias**: Both 676-stock and 56-ETF pools contain 0 delisted/liquidated tickers over 2015–2026; discount stock CAGR expectations accordingly.
2. **Concentration Risk**: `#12` gained `+151.8%` in 2026 H1 (10/15 holdings in Memory/Optics/Test/RF at peak) and gave back `-25.7%` in H2; excluding those 4 groups drops 2026 YTD from `+87.2%` to `+9.0%`.
3. **Rebalance Timing Sensitivity**: Shifting `#12` start date across all 20 possible offsets yields 2026 returns ranging from `+48.3%` to `+109.2%`.
4. **Retired / Unproven Ideas**: Intraday-vs-overnight return decomposition (`-0.28%`, CI spans 0 → **retired**); dual-pool breadth gate (edge vanished after 2021 → **observe only**).
