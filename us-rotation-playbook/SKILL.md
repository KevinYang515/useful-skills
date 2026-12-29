---
name: us-rotation-playbook
description: >-
  Empirical US stock and sector rotation playbook, screening rules, risk controls,
  and backtest audit discipline derived from 12 years (2015–2026) of local US daily
  data (`E:\stock\data\us_daily\`), `E:\stock\us_rotation_site\groups.yaml`, and
  independent Codex risk audits. Use whenever the user asks to analyze US stocks,
  sector/group rotation, momentum or pullback candidates, "bottoming / reclaiming MA200"
  themes, liquidity filtering, peer divergence, or to run/upgrade US equity backtests
  and cross-check Wall Street reports (`tencent-ima`) against actual price action.
---

# US Stock & Sector Rotation Playbook (`us-rotation-playbook`)

Empirical rules distilled from 12-year backtests (2015–2026) on the user's local US dataset (`E:\stock\data\us_daily\`) and independent adversarial verification. Detailed backtest tables live in [references/evidence-and-backtests.md](./references/evidence-and-backtests.md).

## 0. Mandatory Communication & Data Hygiene Rules

1. **Plain Traditional Chinese (白話優先)**: Explain all findings to the user in plain, everyday Traditional Chinese. Avoid raw quant jargon (`Sharpe`, `IR`, `MDD`, `CAGR`, `OOS`, `T+1`) without immediate plain-language translation (e.g., 風險報酬比、過去半年穩贏大盤、最慘從高點跌多少、平均每年報酬、隔天收盤買進).
2. **Market Reaction First, Research Reports Second**: Never label a Wall Street Top Pick (from `tencent-ima` or sell-side reports) as "market buying it" until checking its exact price position (`1M`, `3M`, `6M`, `% vs MA50`, `% vs MA200`, `% off 52wH`, 20d avg dollar volume).
3. **Python Environment & Data Cutoff**:
   - Always run pandas/parquet quant scripts with `E:\stock\venv_us\Scripts\python.exe`.
   - Always check the last row of `SPY` volume in `E:\stock\data\us_daily\` before backtesting — drop any incomplete intraday bar (e.g., `2026-12-28` had only ~10M SPY volume vs normal).
   - `E:\stock\us_rotation_site\groups.yaml` stores group members under `stocks: {ticker: name}` (not `tickers`).
4. **Anti-Bias Backtest Discipline**:
   - Use **T+1 close (or T+1 open)** execution (never T+0 close fill on T+0 close signal).
   - Apply **volume-tiered slippage** (`<$5M: 0.8%`, `$5–20M: 0.4%`, `$20–50M: 0.2%`, `$50–200M: 0.1%`, `>$200M: 0.05%` one-way) in addition to fixed-cost checks.
   - Always report **1Y / 3Y / 5Y / Full** horizons side-by-side AND explicitly remind the user that the 676-stock pool carries **survivorship bias** (compare against the cleaner 56-ETF pool `etf_adj_close.parquet`, noting ETFs also have mild survivorship/theme selection bias).

---

## 1. Liquidity Gate (必設成交量門檻)

- **Standard Filter**: `Close >= $5` **AND** `20d avg dollar volume >= $20M–$50M` (`$20M` = best return/risk sweet spot; `$50M–$100M` for larger capital).
- **Also Check Share Volume**: Flag stocks with `20d avg share volume < 200k shares/day` (e.g., high-priced thin names like `UI` at `$842` can show `$58M` dollar volume on only `78k` shares/day).
- **Why**: Sub-`$5M` stocks have **11x higher** frequency of single-day `-20%+` gap crashes (which trailing stops cannot prevent) and `82%` annualized volatility.
- **Do NOT Over-Restrict**: Capping at `>= $500M/day` (mega-caps only) cuts out emerging mid/large-cap leaders and underperforms SPY (`+12.2%` vs `+13.1%`).

---

## 2. Core Selection Rules (個股 vs ETF 週期相反！)

- **Moving Averages Alone Fail**: Simply buying `Close > MA20 > MA50 > MA200` underperforms SPY on both ETFs (`+4.9%`) and stocks (`+12.4%`). Moving averages are a **safety helmet** (avoid broken downtrends), NOT a return engine.
- **For Individual Stocks (中期動能 + 健康拉回雙引擎)**:
  - **Engine A — 強勢主角 (`#12`)**: `Close > MA200`, ranked by `Rank(3M return) + Rank(120d Active IR vs SPY)`. Pure 1M is too noisy; pure 12M adapts too slowly on regime turns.
  - **Engine B — 強勢健康拉回 (`Pullback E`)**: `Close > MA200`, `6M return > +15%`, `1M return in [-12%, 0%]`, ranked by `120d Active IR`. Treat this as a **volatility-smoothing & anti-knife filter** (~53%–56% monthly beat-SPY rate), NOT a 90% magic bullet.
  - **Group Health Check**: Prefer stocks whose own group equal-weight index is also `> MA200` (or at least `> MA50`), and cap single-group exposure (max 2 stocks per group) to prevent concentration blowups (like 2026 H1/H2 semiconductor/optics whiplash).
- **For Sector/Theme ETFs (要看長或看 1M，別疊太多均線)**:
  - **Steady Core ETF Rule**: `12M-1w return + 120d Active IR` with `Close > MA200` (`+15.8%` CAGR, `-37.0%` MDD; with `-12%` trailing stop: `+15.2%` CAGR, `-31.6%` MDD beating SPY `-33.7%`).
  - **Fast Rotation ETF Rule**: `1M (20d) strongest` with `Close > MA200`, 20d rebalance (`+17.9%` 12Y CAGR, `+45.0%` 3Y, `+28.6%` 2026 — great for catching fresh leadership turns, though higher drawdown `-45.0%`).
  - **NEVER** chase **1W (5d) strongest with weekly rebalance** on either ETFs (`-1.9%` CAGR, `-53%` MDD) or stocks (`+2.1%` CAGR, `-61%` MDD) — US equities exhibit strong 1-week short-term reversal plus `4000%+` annual turnover cost.
  - **NEVER** add strict `>MA50 & >MA200` or `>MA20>MA50>MA200` filters to ETFs — it forces late entries and shakes out healthy pullbacks, collapsing CAGR to `+3%–+7%`.

---

## 3. Four-Bucket Trend Classification (絕不接弱勢飛刀！)

Classify every stock and group into one of four buckets before discussing entry:

1. **真強勢主角**: `Close > MA200` + 6M beating SPY + strong 3M momentum. → **Core hold / trend follow**.
2. **強勢健康拉回**: `Close > MA200` + `6M > +15%` + `1M in [-12%, 0%]`. → **Lower-beta pullback candidate**.
3. **右側強勢站回年線 (新題材啟動)**: Spent `>= 40` of prior 120 trading days `< MA200`, freshly reclaimed **BOTH MA50 & MA200** within `<= 25` trading days.
   - **Critical Distinction**:
     - **急飆站回 (`1M > +15%`) + 大成交額主力集體發動** → **Worth trying!** Outperforms SPY across ETFs, groups, and stocks over 1M/3M/6M, with `76%–85%` still above MA200 3 months later.
     - **慢慢爬回 (`1M <= +15%`)** → **Skip / wait.** Historically underperforms SPY over 1M and 3M.
     - **Single-Stock Illusion Check**: Always inspect all group members! If only 1 small-cap stock is dragging the group index above MA200 while large leaders remain weak/below MA200, do NOT treat the group as a broad breakout.
4. **年線下死貓跳 (紅燈警告 — 禁止當反彈買)**: `Close < MA200` + `3M < -15%` (or new 120d low in past 30d) + `1M > 0%`.
   - Statistically the **worst strategy across every pool** (negative CAGR on ETFs, `-21.9%` in 2026 on stocks, `74%` fall back/stay below MA200 3 months later, highest `>15%` crash tail).
   - **Year-End / January Loser Nuance**: Tax-loss bounce only works when beaten-down groups sell off *into* late December (`SPY_m1 < 0`). If December already bounced sharply (`20/22` beaten-down groups up `+6% to +34%` in 1M), chasing them underperforms SPY over the next 3 months (`2/9` beat rate).

---

## 4. Peer Divergence, Overextension & Short-Horizon Timing (同業分化與短線切入密碼)

When evaluating a breakout leader (e.g., `TLN`, `PANW`, `FTNT`, `U`, `RBLX`):
1. **Verify True Correlated Peers (1Y / 60d Return Correlation)**:
   - Group definitions sometimes mix different risk profiles (e.g., merchant IPPs `TLN/VST/CEG/NRG` correlate `0.73–0.82`, while regulated `AEP/ETR` correlate `0.84–0.85` with `XLU` and only `0.17–0.28` with `TLN`).
   - Similarly, treat `U` (Unity — correlates `0.73` with `APP` & `0.69` with `MGNI`, traded as AI AdTech) and `RBLX` (Roblox — correlates only `0.39` with `U`, traded as entertainment/UGC platform) as **separate exposures**, not duplicates.
2. **Peer 5-Day Low Warning**: If **`> 35%` of peers simultaneously hit 5-day lows** while the leader holds high, 3–6M trend stays intact (`+1.9%` / `+4.7%`), **BUT 1M forward excess turns negative (`-0.23%`) and 1M `>10%` pullback risk jumps from `13.2%` to `17.4%`**.
3. **Short-Horizon Entry Timing ("1M Surge + 1W Pause" + Mandatory Group Backing)**:
   - For high-liquidity stocks (`>= $50M/day`) above MA200 that just surged **`1M >= +20% / +30%`**:
     - **MANDATORY Group Backing Filter**: Only take these setups when the stock's **group index is `> MA200` AND `>= 50%` of group members are `> MA200`** (even better: group `1M > +10%`). With strong group backing (`N=315–391`), next-1W (`+1.0%–1.2%`), next-1M (`+3.5%–3.8%`), and next-3M (`+8.3%–8.9%`, **60% beat-SPY**) are all strongly positive. **Lone-wolf breakouts** (group `< MA200`) LOSE `-6.95%` vs SPY over 3M (32% win rate) with **2x crash rate (`36%–44%`)**!
     - **Wait for Pause Instead of Chasing `1W > +6% / +8%`**: Waiting up to 10 trading days for `1W` to pause into `[-5%, +2%]` while holding `> MA20` succeeds **80%–83% of the time** at a cheaper average entry (`-0.7%`), boosts 1M excess (`+2.14% -> +3.23%`), cuts intraday `>15%` trap risk (`30.4% -> 25.0%`), and dodges **~9% immediate breakdowns** that would otherwise lose `-10.4%` (`-23.8%` max trap) — while missing only ~10% runaways.
     - **Two-Stage Entry (Consolidation + Volume Breakout)**:
       - *Stage 1 (Half size in tight consolidation)*: Buy half when `1W in [-5%, +2%]` holding `> MA20` (captures lowest cost and highest 3M excess `+4.47%`, 52.8% win).
       - *Stage 2 (Add second half on volume breakout)*: Add the remaining half when price breaks out to a fresh 10-day high after tight 10-day consolidation (`<= 12%` range) on volume `>= 1.2x` 20d avg (fastest 2W takeoff `+0.73%` and lowest intraday `>15%` trap rate of any entry at **`10.6%`**). Abort Stage 2 if price breaks `< MA20`.
4. **Overextension (`> +20%` above MA50)**: Strongest 3–6M leaders (`+7.1%` / `+11.7%` excess), **BUT** carry a **`19.5%–22.4%`** chance of a sharp `>10%–15%` shakeout. Never chase full size into simultaneous peer weakness + `> +20%` MA50 stretch + `1W > +8%`; wait for a 3–5 day pause or scale in (`1/3–1/2` size).

---

## 5. Risk Controls That Actually Work

1. **Individual Trailing Stop (`-12%` from entry peak) is King**:
   - Slashes 5-year MaxDD on the 50/50 stock dual-engine from `-41.6%` to `-17.1% / -20.9%`, cuts 2022 bear loss to `-12.1%` (beating SPY `-18.2%`), and on ETFs cuts MaxDD to `-31.6%` (beating SPY `-33.7%`).
   - For high-volatility stocks (`60d vol > 50%`, e.g., `TLN` at `65%`), **reduce position size** and use a slightly wider stop (`~ -15%` or key MA break) so normal noise does not whipsaw you out.
   - Avoid `close < MA50 for 3 days` as a hard stop — causes excessive whipsaw and drags CAGR.
2. **Be Careful With Hard `SPY < MA200 -> 0% Equity` Switches**:
   - Going 0% equity on `SPY < MA200` lost `~5.5%/yr` in 2015–2026 due to V-bottom rebounds (2020, 2023, 2026).
   - If macro defense is desired, use **Half-Defensive (keep 30% equity)** AND **trend-filter safe havens** (only buy `TLT` or `GLD` if its own `60d return > 0`, otherwise hold Cash — avoiding the 2022 bond crash).
3. **Portfolio Sizing Mindset**: Keep diversified broad-index exposure as the core; treat active momentum/rotation sleeves as a sized satellite with fixed rules (no mid-stream rule tweaking).

---

## 6. Standard Checklist When User Asks About Any Stock / Group

1. Check latest complete close (`SPY` volume sanity check) + note intraday bar separately if shown on user's dashboard.
2. Check **Liquidity**: Price, 20d avg dollar volume (`$M/day`), 20d avg share volume (`k shares/day`).
3. Classify into **4 Buckets**: 真強勢 / 強勢拉回 / 右側急飆站回年線 / 年線下死貓跳.
4. X-Ray the **Group**: How many members `> MA200`? Any single small-cap distortion? Any true correlated peers (`corr >= 0.7`) hitting 5-day lows?
5. Check **Short-Term Stretch & Volatility**: `% vs MA20`, `% vs MA50`, 60d annualized volatility → recommend full vs phased entry and stop width.
6. If fundamental context is needed, query `tencent-ima` MCP (`ima_search_reports` first — uses 0 download quota; respect daily `ima_download_pdf` limits).
