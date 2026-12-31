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

## 5. Risk Controls, Structural Exits & Bear-Market Filters (實證升級版)

1. **Exit Rules — Stop Whipsaw vs Bear Protection (10-Phase Next-Day-Open Verified on `GC3`)**:
   - **Never Use Intraday Tight Stops or Tight Taiwan Exits on US Leaders**: Fixed intraday `-12%/-15%` IB `TRAIL` gets whipsawed far worse than daily-close checks (and even daily-close `-12%/-15%` underperformed No-Stop in 10/10 phases on `GC3`, sacrificing `56%` in 2026!). Similarly, `MA20` (`+8.1%`, 10d hold), `POC60` (`+12.6%`), and Taiwan `L2` max-vol-bar low (`+6.7%`, 9.7d hold) fail badly on US momentum stocks; `120d VOLZONE` (`-23.4%` away) & `VAL60` (`-18.5%` away) are too far and hurt 2022 bear (`-16%/-18%`).
   - **Top 3 Verified Daily-Close Exit Rules (Check Close → Execute Next-Day Open + Optional `-25%` IB Server Catastrophic Floor)**:
     - **A. `Chandelier 4.5×ATR20` (Offense King)**: `Close <= ClosePeak - 4.5*ATR20` — adapts automatically to each stock's vibration (calm ~8–9%, volatile ~20–25%). With High-Vol Half-Size + `RankBuffer <= 25`: **12Y `+30.5%`, Sharpe `1.07`, MDD `-34.3%`, Calmar `0.89`, 2022 `-8.4%`, 2026 `+66.8%`** (beats No-Stop on Calmar, MDD & 2022!).
     - **B. `Profit-Protected Trail (X2b)` + `RankBuffer <= 20` (Lowest-MDD Risk-Adjusted King)**: Give `< +15%` gain `-18%` initial breathing room; once `>= +15%` gain, tighten to `-12%`. Beats `-12%/-15%` in **100% (10/10) of phases** across BOTH IS (`100%`) and OOS (`90%`), delivering **Sharpe `1.08–1.10`, MDD `-27.5%`, 2022 `-6.9%`, 20% lower turnover**.
     - **C. `VWAP60` 2-Day Fail-to-Reclaim (Volume-Cost Exit)**: Breaking below 60-day volume-weighted average cost (`-10.4%` median distance, `43%` genuine stop trigger) for **2 consecutive closes** delivers `+24.3%` CAGR, MDD `-31.0%`, 2026 `+63.7%` (far better than `-12%/-15%` at identical stop distance!).
   - **Rank-Buffer Hysteresis (`<= 20–25`)**: Keeping existing holdings on 20-day rebalance as long as they stay inside Top 20–25 slashes turnover ~25%–30% and improves BOTH IS and OOS Sharpe (`1.11 -> 1.16`).
2. **Dynamic Risk-Control & Non-SPY Regime Filters (Round-3 10-Phase Verified — Better Than Single-SPY!)**:
   - **🏆 #1 Universal Risk Control (Zero External ETF Needed) — `Moreira-Muir Volatility-Managed Slot Scaling` (`M11b`, Target `18%–22%` Flat Plateau, NEVER Trimming Kept Winners)**:
     - On each 20-day rebalance, compute your own portfolio's 20-day annualized realized volatility (`port_vol20`) and set `target_slots = round(10 * clip(20% / port_vol20, 0.40, 1.0))` (4–10 slots), **letting kept winners run** (our ablation proved trimming winners back to 5%/10% kills right-tail CAGR `+30.5% -> +23.1%`).
     - **Why it beats EVERY SPY/Macro filter**: July 2026 (`-20.8%`) alone caused almost the entire 2026 H2 drawdown while `SPY`, `SMH`, and `NH60` were all 100% green entering July — **ONLY our own portfolio's realized volatility saw the overheating beforehand (`Top10 Vol60 = 93.6%`)**.
     - **Verified Plateau on `GC3` (`Chandelier 4.5×ATR20`)**: `VT18/20/22` delivers **`+28.3% to +30.1%` CAGR, Sharpe `1.15–1.17`, MDD `-27.5% to -28.8%` (beats SPY `-33.7%`!), Calmar `1.01–1.08` (`9–10/10` Calmar win, `10/10` OOS Sharpe win!), 2020 `+94%–101%`, 2022 `-2.1% to -2.8%`, 2026 H2 `-12.0% to -15.2%`**. Also boosts `P4` Sharpe `1.03 -> 1.10` across BOTH IS and OOS!
   - **Best Multi-Index & Cross-Asset Binary Filters (When Using External ETFs)**:
     - **`SOXX` (費半) `< MA200 & Sloping Down → Half-Size`**: Beats `SPY` filter on EVERY metric (`+30.3%`, Sharpe `1.08`, MDD `-31.6%`, Calmar `0.96`, 2020 `+98.2%`, 2022 `-4.3%`).
     - **`IWM` (`IWM < MA200 & IWM/SPY < MA50`)**: Only binary ETF filter beating baseline Calmar on **BOTH** `GC3` (`0.92`, MDD `-30.5%`, 2022 `-4.0%`) and `P4` (`0.82`, MDD `-31.0%`, 2022 `-18.0%`); fired `2021-11-26` (5.4m before SPY).
     - **`XLY/XLP` (`< MA50 & 3M < -5%`)**: #1 binary filter on `P4` (`+27.3%`, Sharpe `1.06`, Calmar `0.81`, `9/10` win). Combined with `VT18_Slots` (`M12_VT18 + XLY/XLP`) lifts `P4` to **Sharpe `1.16`, MDD `-29.6%`, Calmar `0.88`, 2022 `-15.6%`** (`7/10` IS & `9/10` OOS win).
     - **`XLU/SPY` (`> MA50 & 1M > +5%`)**: Strong `GC3` protector (`Sharpe 1.09`, 2022 `-2.0%`, 26H2 `-15.6%`, `corr=0.14` with SPY filter); do NOT use on `P4` (hurts 2020).
     - **Multi-Index IR Benchmark (`SPY+QQQ+IWM` composite)**: Beats single-`SPY` IR across the board (`+31.1%`, Sharpe `1.10`, 2022 `-6.5%`, 26H2 `-14.5%`).
   - **Verified Filter & Factor Rejections (Round-3 Audit — FREEZE `GC3` PARAMETERS!)**:
     - **Do NOT use**: `NH60/NL60` breadth flip (sells local washout bottoms, `0/10` OOS win, worsens 2022 & 26H2), fixed `Top10 Vol60 > 70%` heat cap (fires 0% in 2015–19 / 100% in 2026 H1 — textbook regime overfit), `RSP/SPY`, or `SPY Vol20 > 22%` (lagging).
     - **Institutional Alpha Exhaustive Audit (108 configs × 10 phases + Claude Round-2 6 orthogonal ideas)**: **0/54** additions beat `GC3` across BOTH IS & OOS on the production engine (`CMF`, `Signed_DVx`, `Intraday60`, `IdioMom`, `ER60`, `TailRatio`, `Skew`, `LowBeta`, `PEAD`, `Down-Day Resilience`, `Pairwise Group Corr`, `Conviction Weighting`, `52W-High Prox`, `5d MR 2nd Sleeve` all failed strict IS+OOS gate; long-only equities remain `~0.64` correlated).
     - **Two Standalone Watchlist Discoveries (Track in 2027 OOS, Do NOT Stack Into `GC3` Yet)**: `Pure Amihud_Improv` (20d/120d price-impact improvement, zero momentum term: `Sharpe 1.19`, MDD `-27.4%`, Calmar `1.09`, 26H2 `-4.2%`, 10/10 OOS win — weaker in 2015–19 IS) and `Pure JT_6m1m` (`+32.4%`, 2022 `+2.2%`, 10/10 IS win — weaker in fast 2026 OOS).
     - **Discipline**: **Freeze `GC3 + Chandelier 4.5×ATR20 + RankBuffer<=25 + HV Half-Size + VolTarget 20% Slots`** for true 2027 forward OOS via `ib_paper.py` (`DUP058909`, port `7497`); apply 40%–50% live-trading haircut to raw backtest CAGRs.
3. **US Day-Trading Reality Check (`Open -> Close`, 775k stock-days)**:
   - Over 12 years, `SPY` gained `+187.1%` overnight vs only `+52.7%` intraday; chasing prior-day spikes + gap-up loses `-0.48%/trade` (42.7% win). Only **two** intraday setups show positive net edge after 10bps cost: (a) **Strong-trend 3-day selloff + gap-down open** (`1M>+10%, 3d<-5%, Gap<-1%`: `+0.43%/day`, 53.6% win), and (b) **Earnings gap `>= +10%` breakout** (`+0.27%/day`, 53.4% win). Swing trading remains vastly superior in effort-adjusted return.
4. **Pure-Stock Sizing Mindset**: Always apply **High-Vol Half-Sizing (`vol60 >= 60% -> 5%` vs normal `10%`)** + **Single-Stock Runaway Cap `15%` (`CAP15`, trim excess ONLY)** + **full multi-group overlap cap (`<= 2` across ALL groups)**; use `ib_paper.py` v2.3 (`--strategy f4 | dual_reb40 | dual_smooth`, `--offline-preview --nlv 230000`) for true 2027 forward OOS Paper Trading verification.
5. **Loops 4–8 Institutional Research Verdict (`U003`–`U026`, >450 Variants in `E:\stock\research_registry\trials.csv`)**:
   - **🏆 Reigning Single-Core (`OBSERVE`, `U004`)**: **`F4` (`GC3 + VT20 + CAP15 + Adj-Close Chandelier 4.5×ATR20 + HV Half + RB<=25`)** — 2× slip + `$0.005/sh`: `12Y +28.3% / Sh 1.18 / MDD -26.5% / Cal 1.00 / 2022 -3.3% / 26H1 +87.9% / 26H2 -7.3% / TO 470% / DSR(350) 89.6%`.
   - **🏆🏆 Newly Passed Pure-Stock Dual-Core Champion (`PASS -> 2027 CANDIDATE`, `U017`)**: **`50% F4 + 50% Amihud_Reb40` (`dual_reb40`, fixed 50/50, 100% pure individual US stocks, zero ETFs)** — passed ALL 4 institutional gates:
     - **2× slip + `$0.005/sh`**: **`12Y +27.4% / Sh 1.29 / MDD -22.3% / Cal 1.18 / TO 462% (lower than F4!) / IS 7/10, OOS 10/10`** (3× slip Sh `1.25` vs F4 `1.16`).
     - **Ex-2020**: `2021–25 +26.9% / Sh 1.17 / MDD -22.3%` (`10/10` beat F4 `+23.4% / 0.96`).
     - **Ex-Top-10 Universe Ban (2×)**: `+18.3% / Sh 0.96 / MDD -22.3%` (`10/10` beat F4 `+17.3% / 0.83`).
     - **100× Random-Diversification Placebo (10 phases + AR1 turnover-matched)**: **`p = 0.0099`** (random 2nd sleeve degrades F4 to `1.04`); **`DSR(350) = 94.4%`**.
     - **Why it works (`U022` Attribution)**: `F4` harvests `41–80d+` trends while `AmiReb40` harvests `21–40d` liquidity bursts (`38.6%` of profit), cutting portfolio vol `-2.9pp` (`23.4% -> 20.5%`) and beating F4 in `8/12` years. **Live execution tip**: 40d rebalance showed a `46pp` single-date phase spread in 2022 (`mean -2.41%` better than F4 `-3.43%`), so splitting the `AmiReb40` sleeve into two 25% tranches staggered 20 days apart eliminates single-date luck with zero new parameters. (Alternative for faster 26H2 protection: `dual_smooth`, 2× `Sh 1.26 / IS 8/10 / PRE 10/10 / 26H2 -3.8%`.)
   - **Permanently Falsified Families (`FAIL` — Do NOT Re-Test!)**:
     - **Pure-stock overnight shorting (`U009`, 20 variants)**: negative selection alpha `-5% to -16%` vs SPY, overnight gap squeezes up to `+201%`.
     - **Macro-sector hard caps & Beta caps (`U011`, `U014`)**: `VT20` already cut 6/30 book Beta to `1.20`; hard macro caps halve bull upside & worsen DnCap.
     - **Profit-ratchet / capped stops (`U007`, `U012`, `U012b`, 9+ variants)**: triggers re-buy tax on parabolic winners (`-21 to -42pp` in 2020); `>= +60%` peak trades have `0%` loss rate.
     - **Dead-money time-stops & weak-entry floors (`U018`, `U019`, 12 variants)**: flat/red holdings at day 10–20 still average `+3.9% to +7.5%` forward return (`41–46%` rally `>= +10%`); cutting sells local bottoms.
     - **Market breadth pause & `SPY 200MA` half-cash / dynamic dual-core switching (`U016`, `U022`, 15 variants)**: fixed `50/50` crushes every dynamic switch; `SPY <= MA200` half-cash destroys `F4` (`Sh 1.18 -> 1.06`, `2020 -40pp`, `2022 -9.5%`) by blocking V-bottoms & 2022 bear-market Energy leaders.
     - **Dynamic single-stock sizing (`U023`, 4 variants)**: `RiskBudget_Cap12` only shrinks cash buffer (`23.6% -> 19.5%`), worsening MDD & 26H2 with `IS 3/10`.
     - **Swing MA alignment/resonance (`U025`, 6 variants)**: `MA20>MA50>MA200` blocks `35%–66%` of early turnaround winners (`-4 to -7pp` CAGR, `0/10` vs `U17`).
     - **3rd pure-stock engines (`U021` Down-Day Alpha, `U026` VCP / UpDnVol / Sortino — 12 variants)**: all lose decisively to `U17_AmiReb40`; holding 15–20% cash on `U17` (earning IBKR interest) dominates any weaker 3rd sleeve.
     - **US large-cap intraday day-trading (`U010` daily Open→Close, `U020` 60m/5m ORB/VWAP/Fade, `U024` 60m/5m MA-Resonance — 22 variants total)**: **0/22 passed 2× cost**; gross edge on 3-year hourly MA resonance is `-0.8 to +1.2bp` (coin flip). Focus 100% on pure-stock swing!
     - **Overnight Loop 9 Discoveries (`U027`–`U030`, 682-stock refreshed panel)**:
       - **`U027` Critical Audit Catch & Upgrade (`PASS`)**: Un-staggered 40d `AmiReb40`'s prior 10 phases `[0..18]` only sampled Half-A (`Sh 1.29/Cal 1.17`) while Half-B `[20..38]` was `Sh 1.20/Cal 1.08` (true `ALL-20` full-cycle = `+26.7%/Sh 1.25/MDD -23.8%/Cal 1.11`). **Staggering `AmiReb40` into two 25% tranches offset by 20d (`50% F4 + 25% AmiA + 25% AmiB`, zero new params, identical `462%` TO)** beats full-cycle `ALL-20` (`+26.8%/Sh 1.25/MDD -23.0%/Cal 1.16`, `10/10` beat F4 incl. Ex-2020 & Ex-Top-10, ~19 stocks) and slashes 2022 phase spread nearly in half (`26.5pp -> 13.8pp`). Independent microstructure cousin **`RangeDV` (`(log(H/L))^2/dv`)** also validated liquidity-compression alpha (`ALL-20` MDD `-22.7%`, positive `2022 +2.2%` in BOTH halves; `F4+RangeDV Staggered` `2× Sh 1.24/MDD -22.3%/2022 +1.1%`, `OBSERVE`). `KyleLambda` (`dv^0.5`, `-7.4pp`) & `AsymLiq` (`Sh 0.64`) failed — proving full `dv^1.0` volume expansion is load-bearing.
       - **`U028` Group Structure & Lead-Lag (`FAIL`, 0/6)**: US equities are winner-take-all (`LeadLag` #2/#3 catchup `+9.1%/Sh 0.58 < SPY`, `Up/Dn 74/74`); `IntraGroup` correlates `0.96` with F4 & collapses Ex-Top-10 (`0.63`).
       - **`U029` Pullback & Turnaround (`FAIL`, 0/3 vs U17)**: `Pullback20` genuinely unlocked low correlation (`0.702`, `0.354` on F4 crash days, Top-10 `19.3%`, `26H2 -2.0%`), but keeping pullback inside the ongoing rebalance eligibility filter evicted rebounding winners (`836%–1456%` TO, `0/10` PRE vs U17). `Turnaround_52W` failed (`Sh 0.75`).
       - **`U030` Blind Walk-Forward LightGBM + SHAP across 36 features (`FAIL`)**: GBDT overfit 2015–19 short-term reversal which flipped sign in 2020–26 (`Val IC -0.027`, `Blind 23–26 IC +0.0235 t=+0.85`, `26H2 -18.9%`), and pairwise SHAP interactions were negligible (`0.0165%` vs `0.201%`) — **confirming daily US OHLCV has no hidden black-box frontier beyond our transparent 2-engine `F4 + Liquidity Compression` architecture!**
     - **Loop 10 User-Chart-Driven & IPO Audits (`U031`–`U035`, 5 parallel tracks incl. Claude Code)**:
       - **`U031` Crash-Exit / Monotonic-Chandelier / Early-IPO Gate (`FAIL`, 0/6)**: Every hindsight fix looked magical on 2026 case studies (`ILMN 10/30 +14%`, `SNDK 9/30 +929%`, `AAOI 6/8 +32%`, `TEAM 11/3 +15%`), yet ALL 6 failed 12Y IS+OOS+ExTop10! Early `AtrLag1`/`Monotonic` exits bounced `+3.9%–+6.2%` over the next 20d (`0/10` ExTop10); `-10%/-15%` crash exits overwhelmingly fired on `+31%–+83%` parabolic winners that snapped back `+5.4%–+10.5%` in 20d (`0/10` U27 IS, `-14pp` 26H1); relaxing `MA200` to `MA100/MA60` let in `LCID/WOLF/NBIS/CRWV/TWLO/ARM` blowups (median IPO ret `-0.2% to -4.0%`, worse MDD/Calmar). **Keep baseline `4.5×ATR20` Chandelier & strict `MA200` untouched!**
       - **`U032` Daily Event-Driven K-Line Breakout Engine (`FAIL`, 0/6 standalone + 0/2 blend)**: `MA20` (`X1`, `+6.1–7.4%`, `TO 1000%`) and `MA50` (`X3`, `+10.3–13.0%`) exits destroyed breakout edge (`< SPY`). Pairing early-pivot volume breakouts (`E2`) with wide monotonic `4.5×ATR` Chandelier (`E2_X2`) proved real selection alpha (`+18.0%/Sh 1.01/MDD -23.3%`, 100× Placebo `p=0.0198`, F4 crash-day corr `0.268`, `2021–25 Sh 1.19`), but failed `ExTop10` (`0.66 < 0.80`) and missed blend IS/OOS (`6/10`) vs `U27_Staggered`.
       - **`U033` & `U035` Fresh IPO Breakout (`FAIL`) & Day-1 IPO Trailing Exit (`FAIL`, V2/V3/V6 `OBSERVE`)**: Local pool holds only `112` surviving IPOs (`~3.3%` of ~3,432 real US IPOs/SPACs — severe survivorship bias). Even inside this 3.3% survivor pool, `U033` base breakouts have negative median return (`-0.4% to -3.6%`) and collapse Ex-Top-5 (`-1.1% to -3.0%`); `U035` Day-2 Open + `-20%` wide trail (`+21.0%`, caught `ANT +70%` & `GEV +154%`, dodged `SPCX -49%` at `-12.2%`) drops to `+0.6%` Ex-Top-10 and fails IS (`t=1.22`). Discretionary hygiene only: avoid chasing Day 1–10 spikes (`SPCX/NTSK/FDXF/HONA`); if manually buying a high-conviction major IPO, use wide `-15%/-20%` trail rather than tight `-10%` or Day-1 low.
       - **`U034` Entry-Only Pullback (`FAIL`) & Staggered `RangeDV` (`OBSERVE`)**: Decoupling entry vs hold fixed `U029`'s turnover (`836% -> 312–394%`) and kept crash-day corr `0.33–0.38`, yet standalone alpha stayed weak (`+14.0–14.6%/Sh 0.77–0.79`, ExTop10 `0.52–0.61`) — permanently closing pullback-as-3rd-engine. `V6` (`40% F4 + 30% AmiStag + 30% RDVStag`) technically edged `U27` (`Sh 1.26 / MDD -22.0% / 2022 -2.2%`, IS `7/10`, OOS `8/10`), but `corr=0.997` with `U27`, `-1.0pp` CAGR, and 25 stocks — **`U27_Staggered_AmiReb40` remains the cleanest live champion!**
     - **Loop 11 Profit-Gated MA20 + Breakout Re-Entry & High-Level Climax 50% Trim (`U036`–`U037`, Claude Code, 0/12 `FAIL`)**:
       - **`U036` on `F4` & `U27_Staggered` (`FAIL`, 0/6)**: Switching to 2-day `< MA20` after `+30%/+50%` profit slashed CAGR `-3.1 to -5.2pp/yr` (Exp `+7.80% -> +5.43%`, PF `2.73 -> 2.14`); breakout re-entry within 20d only fired `22–31%` of the time at `+23–32%` higher buy-back price, losing `-13 to -25pp` vs holding (`t = -4 to -5`). **Shocking Forensic Discovery**: High-level (`>= +25%/+40%`) volume climax (`>= 2x`) black/upper-wick bars are **NOT tops** in US momentum leaders — forward 20d return averaged **`+10% to +23%`** (vs `+5% to +7%` on quiet profitable days!), so 50% climax trimming cut `F4/U27` CAGR `-1.7 to -2.4pp` (`SNDK +486% -> +211%`, `AXTI +475% -> +234%`).
       - **`U037` on `E2_X2` Breakout & Flagship Mega-IPOs (`>= $500M/$1B`) (`FAIL`, 0/6)**: Pure wide Chandelier (`E2_X2` `+18.0%/Sh 1.01/PF 2.40`) beat MA20+ReEntry (`+10.3–16.9%`) and Climax Trim (`+14.8%`, post-trim 20d `+1.85%`); on Flagship Mega-IPOs (`>= $1B`, `n=23`), pure `-15%` trailing stop (`+16.1%/WR 56.5%/Payoff 3.58/PF 4.65`) beat MA10+ReEntry (`+15.4%/PF 4.49`, `GEV +154% -> +108%`) and Climax Trim (`+14.6%/PF 4.29`, `PLTR` surged `+88%` in 20d after trim!). **Only `CAP15` weight-cap trimming works on US winners — never trim or exit winners on chart climax candles or MA20!**
     - **Loop 12 User `WDC` Platform-Breakout Blueprint (`U038`, Claude Code, 0/6 standalone + 0/2 blend `FAIL`)**:
       - Relaxing breakout return to `>= +0.5%` + `vol >= 1.5x sh5` nailed `WDC 25/06/05`, `25/08/26`, `25/09/03`, `25/10/29` & `ILMN 26/05/28` (and isolated `WDC` single-stock sim hit `+915%` on `S4` wide Chandelier vs `+382%` `S3` / `+318%` `S1` / `+177%` `S2`!), **yet failed in the 682-stock 10-slot portfolio (`S4` 12Y `+13.5%/Sh 0.82`, 5Y `+7.8%/0.51`, 3Y `+17.3%/0.93`, 100× Placebo `p=0.099`, OOS `p=0.66`; MA/trim variants `S1–S3` `+4.5%–6.9%/Sh 0.37–0.48`)**. **Root Cause**: Firing `5.5` signals/day (`83%` of days) caused severe **slot crowding** (mediocre breakouts filled `9.3/10` slots and blocked `WDC`), while `-3%` structural stop triggered `34%` of exits and 50% MA trims missed `+2.5–3.5%` 20d continuation. Confirms **cross-sectional top-10 mainstream ranking (`U27_Staggered`: 1Y `+68%/1.91`, 3Y `+46.4%/1.55`, 5Y `+32.2%/1.28`, 12Y `+26.7%/1.25`) decisively dominates FIFO daily breakout slot-filling!**
     - **Loop 13 Uncapped Breakout Filter Funnel (`U039`, Claude) & Unbiased Mega-IPO Audit (`U040`, Codex)**:
       - **`U039` Uncapped Filter Funnel (`PASS` on `F6b_vol60>=40%`; Major `OBSERVE` Breakthrough on `C3` & `U27_70_C3_30`)**: Uncapped `P0` proved pure Chandelier (`Exp +2.75%/PF 1.67/12Y Sh 0.93`) > `-3%` struct+Chan (`+2.27%/0.79`) >> `MA20` (`+0.51%/0.45`). Across 22 filters, calm/tight/near-MA50 breakouts hurt in all 3 periods (`---`), while high-energy (`vol60>=40%`), inflow surge (`DVx>=1.4`), power launch (`dist_MA50>15%`), strict group, and `GC3 Top20%` improved all 3 periods (`+++`). **`F6b` (`vol60>=40%`) PASSED all 3 gates** (`10-slot 2x: 12Y +23.4%/Sh 1.12/ExT10 Sh 0.87/Placebo p=0.010`, `WR 45.7%/Exp +8.83%/PF 2.54`, though 2026 soft `0.75`). Strictly IS-selected **`C3` (`vol60>=40% + d50>15% + GC3 Top20%`)** hit **`WR 50.9%/Exp +13.76%/PF 3.28/TO 200%/Cash 44%`, `3Y +49.9%(1.64)`, `5Y +30.8%(1.25)`, `12Y +23.0%(1.13)`, `ExT10 0.87`, `Placebo p=0.020`** — and **`U27_70_C3_30` beat `U27_Staggered` in `10/10` IS, `10/10` OOS, `10/10` 3Y (`+47.9%/1.65/-17.9%`), `10/10` 5Y (`+32.1%/1.33/-18.2%`), `8/10` 12Y (`+25.8%/1.27/-19.9%` — first `<20%` MDD at 2x!), and `ExT10 0.99 > 0.95`!** *Next Audit Required*: Conditional high-vol (`vol60>=40%`) Placebo & formal 3-engine `U27+C3` preregistration before any live promotion.
       - **`U040` Unbiased Flagship Mega-IPO Audit (`FAIL`, 0/4 — Critical Survivorship-Bias Save!)**: Codex fetched 71 real-world headline IPOs (`SNAP, LYFT, PINS, CPNG, CART, KVUE, BMBL, PTON, DIDIY, WORK, FIG, KLAR, CRCL, CHYM`, etc.) expanding `$1B+` pool from 21 local -> **49 real IPOs** (`$500M+` -> 90). The 28 newly added `$1B+` IPOs LOST **`-3.76%` avg / `-12.35%` med / `WR 28.6%` / `PF 0.66`** (`FIG -32.5%`, `DIDIY -23.4%`, `CHYM -21.1%`, `PDD -19.6%`, `LYFT -18.6%`, `CPNG -17.3%`, `CART -16.9%`, `SNAP -16.7%`, `KLAR -16.7%`). Full 49-IPO `$1B+` `-15%` trail collapsed from curated `+16.1%/PF 4.65` to **`+4.61% / med -7.27% / WR 38.8% / PF 1.54 / t +0.93`** (`IS -0.87%`, `Ex-Top-5 -5.34%`; `+10%/20%` missing-IPO stress drops to `+2.45%/+0.65%`). **DO NOT blindly buy Day-2 Open on `$1B+` headline IPOs — `U035`'s apparent edge was a textbook `groups.yaml` winner-selection mirage!**

---

## 6. Standard Checklist When User Asks About Any Stock / Group

1. Check latest complete close (`SPY` volume sanity check) + note intraday bar separately if shown on user's dashboard.
2. Check **Liquidity**: Price, 20d avg dollar volume (`$M/day`), 20d avg share volume (`k shares/day`).
3. Classify into **4 Buckets**: 真強勢 / 強勢拉回 / 右側急飆站回年線 / 年線下死貓跳.
4. X-Ray the **Group**: How many members `> MA200`? Any single small-cap distortion? Any true correlated peers (`corr >= 0.7`) hitting 5-day lows?
5. Check **Short-Term Stretch & Volatility**: `% vs MA20`, `% vs MA50`, 60d annualized volatility → recommend full vs phased entry and stop width.
6. If fundamental context is needed, query `tencent-ima` MCP (`ima_search_reports` first — uses 0 download quota; respect daily `ima_download_pdf` limits).
