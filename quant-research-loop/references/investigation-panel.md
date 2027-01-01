# Attribution Investigation Panel (歸因調查小組) Reference

Convene this panel after EVERY completed research loop (whether `PASS`, `OBSERVE`, or `FAIL`). The Panel's job is NOT to cheerlead a high Sharpe or shrug at a failure — it is to **autopsy the exact mechanism** and hand the coordinator either a surgical Loop N+1 hypothesis or a permanently closed graveyard entry.

---

## 1. Panel Roles (Run Cross-Model or Independent Subagent)

To eliminate confirmation bias, **do NOT let the same worker that coded the backtest grade its own work** when a strategy reaches `OBSERVE` or `PASS`. Assign:
1. **Forensic Execution & Leakage Auditor**: Opens the actual Python script to verify timestamps, lag alignment, fills (`next open` vs `same close`), stop gap-through fills, fee/slippage realism, survivorship/merger-arb distortions, and whether `n_variants` matches `trials.csv`.
2. **P&L Decomposition & Failure-Mode Analyst**: Dissects the trade/day dump across every required attribution slice (Section 2 below) to find *where* money was made and *exactly how* losers died.
3. **Placebo & Fragility Skeptic**: Checks `Ex-Top-10`, Placebo empirical `p-value`, parameter-neighbor cliffs, phase/seed luck, and whether volatility/cash compression is masquerading as alpha.
4. **Opportunity Synthesizer (Loop N+1 Architect)**: Converts the verified failure modes or partial pockets of edge into 1–3 clean, non-overfitted, falsifiable Loop N+1 experiments — OR writes the formal **Dead-End Epitaph** so future loops never waste quota repeating the family.

---

## 2. Mandatory Attribution Slices (By Strategy Type)

### A. Intraday / Opening-Extreme / Futures Day-Trade
1. **Year & Half-Year Stability**: Train vs OOS, plus calendar-year breakdown (check if 1 high-vol year carried 90% of gains).
2. **Direction Split**: Long vs Short separately (WR%, Exp, Payoff, PF, Total Pts).
3. **Opening Range (OR) Width Quintiles (Q1 narrowest -> Q5 widest)**: Crucial for asymmetric `1R` stop strategies — check if Q4–Q5 wide ranges destroy payoff or if Q1–Q2 narrow ranges get stop-swept.
4. **Gap Size & Overnight Regime Buckets**: Large Gap Down / Small Gap Down / Flat / Small Gap Up / Large Gap Up; Trend regime (`Close > MA20`) vs Chop/Bear (`Close < MA20`).
5. **Stop-Sweep Forensics (Whipsaw Rate)**:
   - `% of stopped-out trades that closed profitable by EOD` (measures false stop-outs).
   - **Time-of-Stop-Out histogram** (e.g., `09:00–09:15` spot-open sweep vs `09:15–09:45` vs `10:00+`).
6. **Exit Timing / MFE-MAE Efficiency**: Compare `MFE` (max favorable excursion) vs realized close exit — are big intraday gains giving back before EOD, or is holding to close the entire payoff engine?
7. **Concentration Check**: `Ex-Top-10 Days` Total Pts & Sharpe, plus Top-5 Winners & Top-5 Losers with exact dates.

### B. US Daily / Swing / Cross-Sectional Factor Strategies
1. **Horizon Consistency**: `1Y / 3Y / 5Y / Full (12Y)` CAGR, Sharpe, MDD, Calmar — expose 1-year recency traps!
2. **IS vs OOS & All-Phase Check**: For staggered/rebalanced portfolios, verify unseen phases match even phases (zero phase-selection bias).
3. **Component Ablation (3-Way Attribution)**: Isolate (a) Cash/Exposure effect, (b) Rebalance cadence/staggering effect, and (c) Signal alpha (`spread Sharpe` & `PSR`).
4. **Exposure & Liquidity/Volatility Hygiene**: Avg holdings, turnover, max single-group weight, and check bottom-ATR / top-rank holdings for merger-arb cash-buyout traps (`ATR20/Close < 0.6%`).
5. **Post-Exit & Missed-Trade Autopsy**: For any new filter or exit rule, measure `+20d / +40d` forward return of the *blocked* or *early-exited* stocks vs kept stocks!
6. **Tail & Placebo Audit**: `Ex-Top-10` trades/stocks, DSR (accounting for cumulative trials), and 100x–200x matched-AR(1) / random-partner / random-timing Placebo `p-value`.

---

## 3. Standard Investigation Panel Output Format

Every Panel report must fit this crisp structure:

```markdown
### 歸因調查小組結論 — Loop <N> (<Trial IDs>)
1. **稽核與數據健康度 (BLOCKER / OK)**: <exact script/line evidence>
2. **獲利來源拆解**: <broad vs concentrated, Ex-Top-10, regime/direction split>
3. **核心虧損根因 (Failure Modes)**:
   - 根因 1: <quantified %, e.g., 68% of stops occurred in 09:00-09:15 and 41% later closed positive>
   - 根因 2: <quantified %, e.g., Q5 wide-OR days accounted for -62% of total losses>
4. **已證偽死路 (Permanently Closed)**: <what NOT to test again>
5. **下一輪高勝算切入點 (Loop N+1 Hypotheses)**:
   - 假說 A (Track A): <exact structural fix + why it solves Root Cause 1 + pre-reg pass gate>
   - 假說 B (Track B): <orthogonal new mechanism + pre-reg pass gate>
```
