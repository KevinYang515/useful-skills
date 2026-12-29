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

## 0. Mandatory Communication, Investor Profile & Data Hygiene Rules

1. **Investor Profile — 100% Pure Individual US Stocks (純做美股個股)**:
   - The user does **NOT** allocate to broad-market index ETFs (`SPY`/`QQQ`) or sector ETFs — focus recommendations strictly on **individual US stocks**. Keep `SPY`/`QQQ` and the 56-ETF pool strictly as **bias-free analytical benchmarks** to reality-check survivorship bias, NOT as portfolio allocation advice.
   - Because there is no broad-index core, drawdown protection MUST come from **stock-level controls**: 50/50 Dual Engine (`#12` Leaders + `Pullback E`), **max 2 stocks per group**, **individual `-12%` trailing stop** (auto-raises cash in bear markets), and **smaller sizing (`1/2–2/3x`) + `-15%` stop on high-vol (`60d vol >= 60%`) stocks**.
2. **Plain Traditional Chinese (白話優先)**: Explain all findings to the user in plain, everyday Traditional Chinese. Avoid raw quant jargon (`Sharpe`, `IR`, `MDD`, `CAGR`, `OOS`, `T+1`) without immediate plain-language translation (e.g., 風險報酬比、過去半年穩贏大盤、最慘從高點跌多少、平均每年報酬、隔天收盤買進).
3. **Market Reaction First, Research Reports Second**: Never label a Wall Street Top Pick (from `tencent-ima` or sell-side reports) as "market buying it" until checking its exact price position (`1M`, `3M`, `6M`, `% vs MA50`, `% vs MA200`, `% off 52wH`, 20d avg dollar volume).
4. **Python Environment & Data Cutoff**:
   - Always run pandas/parquet quant scripts with `E:\stock\venv_us\Scripts\python.exe` (or `E:\stock\venv\Scripts\python.exe` when `numba` is needed).
   - Always check the last row of `SPY` volume in `E:\stock\data\us_daily\` before backtesting — drop any incomplete intraday bar (e.g., `2026-12-28` had only ~10M SPY volume vs normal).
   - `E:\stock\us_rotation_site\groups.yaml` stores group members under `stocks: {ticker: name}` (not `tickers`).
5. **Anti-Bias Backtest Discipline**:
   - Use **T+1 close (or T+1 open)** execution (never T+0 close fill on T+0 close signal).
   - Apply **volume-tiered slippage** (`<$5M: 0.8%`, `$5–20M: 0.4%`, `$20–50M: 0.2%`, `$50–200M: 0.1%`, `>$200M: 0.05%` one-way) in addition to fixed-cost checks.
   - Always report **1Y / 3Y / 5Y / Full** horizons side-by-side AND explicitly remind the user that the 676-stock pool carries **survivorship bias**.

---

## 1. Liquidity Gate (必設成交量門檻)

- **Standard Filter**: `Close >= $5` **AND** `20d avg dollar volume >= $20M–$50M` (`$20M` = best return/risk sweet spot; `$50M–$100M` for larger capital).
- **Also Check Share Volume**: Flag stocks with `20d avg share volume < 200k shares/day` (e.g., high-priced thin names like `UI` at `$842` can show `$58M` dollar volume on only `78k` shares/day).
- **Why**: Sub-`$5M` stocks have **11x higher** frequency of single-day `-20%+` gap crashes (which trailing stops cannot prevent) and `82%` annualized volatility.
- **Do NOT Over-Restrict**: Capping at `>= $500M/day` (mega-caps only) cuts out emerging mid/large-cap leaders and underperforms SPY (`+12.2%` vs `+13.1%`).

---

## 2. Core Selection Rules (個股 vs ETF 週期相反！)

- **Moving Averages Alone Fail**: Simply buying `Close > MA20 > MA50 > MA200` underperforms SPY on both ETFs (`+4.9%`) and stocks (`+12.4%`). Moving averages are a **safety helmet** (avoid broken downtrends), NOT a return engine.
- **For Individual Stocks (三模型驗證升級版：中期動能 + 資金湧入加速 + 量縮健康拉回)**:
  - **Engine A — 強勢主角 (`#12` 升級版 `GC3`)**: `Close > MA200`, ranked by **`Rank(3M_sk1w) + Rank(120d Active IR) + 0.5*Rank(DV20/DV120)`** (skip last 1W to avoid 1-week reversal + add 20d/120d dollar-volume inflow acceleration). Verified across 10 rebalance phases & Codex next-day-open stop audit (`+26.5%–27.0%` stopped vs old `#12` `+23.2%–23.7%`, 80%–100% phase win; no-stop `+40.2%` vs `+34.9%`). *Audit Discipline*: Freeze parameters and track alongside original `B0` in 2027 true OOS; apply a conservative 40%–50% real-world haircut (~15%–19%/yr planning expectation).
  - **Satellite Vanguard — 新題材先鋒 (`P4`, 不看 6M)**: `Close > MA200` + **strict strong group (`grp > MA200 & >=50% > MA200`)**, ranked by **`Rank(2M_sk1w) + Rank(60d Active IR) + 0.5*Rank(DV20/DV120)`**. Catches fresh 1–2M themes 2–3 months earlier (`+22.4%` 10-phase median, 3Y `+41.3%`), **strictly as a 20%–30% satellite sleeve** (2022 bear `-25.5%`, too volatile for 100% core).
  - **Engine B — 強勢健康拉回 (`Pullback E1` 量縮升級版)**: `Close > MA200`, `6M > +15%`, `1M in [-12%, 0%]`, ranked by **`Rank(120d Active IR) + 0.5*Rank(-Vol5/Vol20)`** (adds 5-day volume dry-up preference; boosts 10-phase median from `+16.2% / Sh 0.80` to **`+17.7% / Sh 0.87`**). Combining `50% Core + 50% Pullback E1` delivers the highest 10-phase risk-adjusted score (**Sharpe `1.07`**, MDD `-30.9%`, 2026 H2 `-16.1%`).
  - **Group Health Check & FULL Multi-Group Cap (MANDATORY)**:
    - Buying `#12` leaders whose **own group is `< MA200` (lone wolves) LOSES MONEY over 12 years (`-3.2%` CAGR, `-60.3%` MDD, `-20.4%` in 2026)!**
    - **Full Overlap Cap**: Count **ALL** groups a multi-group stock belongs to (not just its first group!) when enforcing `max 2 stocks per group` — fixes 110/1,507 hidden concentration breaches caught by Codex.
- **Breakout Confirmation ("突破價格高點 vs 突破大量區")**:
  - **Pure Volume Zone (`VOLZONE 2x/3x` / `VP60`) beats pure Price High (`NH20`)** over 20–60d (`+0.45%–0.71%` vs `+0.21%`).
  - **Classic Fakeout to Avoid**: Breaking `NH20` while still trapped **below `VP60`** loses `-0.35%` over 10d (44.7% win).
  - **True Breakout Formula**: `> MA200` + **`NH20 + VP60/VOLZONE 2x` double confirmation** + **day volume `>= 1.5x`** + **strong group (`>=50% >MA200`)** + **strong close (`CLV >= 0.75`, no long upper wick)** → `+1.12%` 20d / `+2.94%` 60d (`t=+4.6`). Do NOT use ordinary volume-zone breakouts on stocks still below/near MA200 (negative 60d excess).
- **Verified Rejections — Do NOT Port These Into US Stock Selection**:
  - **Taiwan `L2` (`NH20 + VP60 + MA180 + Max-Vol-Bar Low Exit`)**: Fails on US stocks (`+5.7%–6.6%` CAGR, 30% win) due to US algo stop-sweeps.
  - **VCP Volatility Contraction**, **MA60 Consolidation Breakout**, **Standalone Pocket Pivot**, and **RS-New-High Before Price-New-High**: All negative or zero excess in US 12-year tests (and VCP fails 10-phase check).
  - **Adding `Near 52W High`, `FIP Smoothness`, or `Anti-Lottery` to `#12` Ranking**: Unlike Taiwan (`dist_high_250d`), forcing near-52W-high or low-vol smoothness into US `#12` kicks out high-energy leaders and slashes CAGR (`+24% -> +7%–16%`). "Pretty/tight charts near highs" actually underperform in US equities (`t=-3.6 to -7.4`).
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
     - **Two-Stage Entry (Consolidation + Volume Breakout) & Gap / Intraday Execution Timing**:
       - *Stage 1 (Half size in tight consolidation)*: Buy half when `1W in [-5%, +2%]` holding `> MA20` (captures overnight gap drift `+2.26%` and highest 3M excess `+4.47%`, 52.8% win). Best window: **10:00–10:30 ET** or **15:30–15:50 ET** via limit order.
       - *Stage 2 (Add second half on breakout — split by gap size!)*:
         - **Mild Breakout (`open gap <= +2%`, 83.3% of cases)**: Next 1–5d often pulls back (`-0.21%` to `-0.33%` excess, ~30% fade next day). Do NOT chase next-day open; buy **T0 late session (15:30–15:50 ET)** once volume `>= 1.2x` confirms breakout, or wait for next-day 10:00–10:30 ET dip.
         - **Large / Earnings Gap Breakout (`open gap > +5%` / `> +10%`, 5% / 2% of cases)**: Positive PEAD drift starts **immediately** across 1d (`+0.22%`/`+0.80%`), 3d (`+0.57%`/`+1.15%`), 5d (`+0.58%`/`+1.00%`), 10d (`+1.43%`/`+1.92%`), and 3M (`+6.4%`/`+9.7%`). Enter after the **first 30 minutes (10:00 ET)** once price holds the opening 30-min low (avoiding `09:30–09:45 ET` wide-spread chaos).
       - **Taiwan Local Time Reference (DST Reminder — US exchange always opens 09:30 ET / closes 16:00 ET)**:
         - *Summer Time (2nd Sun Mar – 1st Sun Nov)*: Open `21:30`, Avoid `21:30–21:45`, 30-min mark **`22:00`**, Late session **`03:30–03:50`**.
         - *Winter Time (1st Sun Nov – 2nd Sun Mar, e.g. Dec)*: Open `22:30`, Avoid `22:30–22:45`, 30-min mark **`23:00`**, Late session **`04:30–04:50`**.
4. **Short-Horizon 3–10d Dip Buying & Group-First Rotation (短線 3/5/10 天密碼)**:
   - **Group-First Works for 3–20d Swings**: Unlike individual stocks (which reverse over 1–5d), groups do NOT reverse; **Hot Group 5D Pullback** (`grp 1M > +10%, 5d in [-5%, -1%]`) beats SPY `+0.79%` (5d) / `+2.14%` (20d, 56% win). Inside Top-5 hot 20D groups, buy **1M-strong / 5D-paused stocks (`S_Pull`, 4.4x better than bottom-up)** or **5D laggards (`S_Lag_5D`)**, NOT the 5D top flyer.
   - **Volume-Direction Divergence on Pullbacks**:
     - **1–3d Ultra-Short Bounce**: **Panic High-Vol Flush (`vol >= 1.5x`)** rebounds fastest (`T0 close +0.65%` 3d / `+0.84%` 5d in strong groups); buy late session, NOT next-day gap-up.
     - **20–60d Swing Wave**: **Volume Dry-Up Pullback (`vol < 0.75x`)** dominates (`+6.85%` 60d in strong groups, `t=+5.8`, significant in BOTH 2015–19 IS and 2020–26 OOS!).
   - **`SPY 5d < 0` Golden Environment Filter**: Strong-trend dips (`MA20急殺` / `連三黑` / `爆量洗盤`) score **`+1.17%` (5d, 54.4% win)** when `SPY 5d < 0` (market-wide washout) vs only **`+0.22%` (49.2% win)** when `SPY 5d >= 0` (stock falling alone — check for earnings/guidance/dilution bad news first!). **NEVER average down** (Codex audit: `15%–16%` chance of dropping another `>=10%` within 5 days!).
5. **Overextension (`> +20% / +35%` above MA50) & High-Vol Half-Sizing**:
   - In 2026 H2 attribution, entries with **`d50 > +40%`** had a **`100%` stop-out rate**, and **`vol60 > 80%`** had an **`80.7%` stop-out rate**. Do NOT hard-ban `d50` (hurts bull-market multi-baggers), instead **cut position size in half (`5%` vs `10%`) whenever `vol60 >= 60%`** (keep `-15%` stop) — Codex verified this slashes `GC3` MaxDD from `-37.6%` to **`-27.4%`** (beating SPY `-33.7%`!).
   - Also beware **`DV20/DV120` blow-off traps**: High dollar volume cannot distinguish accumulation from high-volume distribution tops or earnings spikes — never ignore stops (`LUNR` gapped `-46.2%` off peak on next-day open!).

---

## 5. Risk Controls That Actually Work

1. **Individual Trailing Stop (`-12%` from entry peak) is King**:
   - Slashes 5-year MaxDD on the 50/50 stock dual-engine from `-41.6%` to `-17.1% / -20.9%`, cuts 2022 bear loss to `-12.1%` (beating SPY `-18.2%`), and on ETFs cuts MaxDD to `-31.6%` (beating SPY `-33.7%`).
   - For high-volatility stocks (`60d vol > 50%`, e.g., `TLN` at `65%`), **reduce position size** and use a slightly wider stop (`~ -15%` or key MA break) so normal noise does not whipsaw you out.
   - Avoid `close < MA50 for 3 days` as a hard stop — causes excessive whipsaw and drags CAGR.
2. **Be Careful With Hard `SPY < MA200 -> 0% Equity` Switches**:
   - Going 0% equity on `SPY < MA200` lost `~5.5%/yr` in 2015–2026 due to V-bottom rebounds (2020, 2023, 2026).
   - If macro defense is desired, use **Half-Defensive (keep 30% equity)** AND **trend-filter safe havens** (only buy `TLT` or `GLD` if its own `60d return > 0`, otherwise hold Cash — avoiding the 2022 bond crash).
3. **Pure-Stock Sizing Mindset**: Keep 8–12 stocks across 50% Offensive Leaders + 50% Healthy Pullbacks, **max 2 stocks per group**, fixed rules with no mid-stream tweaking, and let `-12%/-15%` stops naturally raise cash when trends break.

---

## 6. Standard Checklist When User Asks About Any Stock / Group

1. Check latest complete close (`SPY` volume sanity check) + note intraday bar separately if shown on user's dashboard.
2. Check **Liquidity**: Price, 20d avg dollar volume (`$M/day`), 20d avg share volume (`k shares/day`).
3. Classify into **4 Buckets**: 真強勢 / 強勢拉回 / 右側急飆站回年線 / 年線下死貓跳.
4. X-Ray the **Group**: How many members `> MA200`? Any single small-cap distortion? Any true correlated peers (`corr >= 0.7`) hitting 5-day lows?
5. Check **Short-Term Stretch & Volatility**: `% vs MA20`, `% vs MA50`, 60d annualized volatility → recommend full vs phased entry and stop width.
6. If fundamental context is needed, query `tencent-ima` MCP (`ima_search_reports` first — uses 0 download quota; respect daily `ima_download_pdf` limits).
