---
name: quant-research-loop
description: >-
  Multi-model iterative quantitative research, backtesting, forensic attribution investigation panel, and next-loop discovery engine. Use whenever the user asks to continuously discover/explore new trading strategies or alpha factors, run multi-model parallel teamwork (Antigravity + Codex CLI + Claude Code CLI), convene an attribution investigation panel (歸因調查小組) after backtest results to diagnose root causes and spawn the next hypothesis loop, or balance 5-hour/weekly quotas across models during iterative quant sprints.
---

# Quant Research Loop (多模型並行挖掘 × 歸因調查小組 × 迭代探索引擎)

A closed-loop, institutional-grade quantitative discovery workflow. Every round follows **6 non-negotiable stages** so no backtest dies as an unexplained table, no proven dead-end is re-tested, and every failure or partial win produces a sharper next-loop hypothesis.

> **Core Philosophy**: *Explore widely across orthogonal ideas -> Pre-register before coding -> Fan out in parallel across models with zero file collision -> Convene an Attribution Investigation Panel on EVERY result (`PASS`, `OBSERVE`, or `FAIL`) -> Distill forensic root causes into Loop N+1 -> Sync registry, playbook, and master artifact.*

---

## Stage 1: Quota Check & Multi-Model Dispatch Plan

Before dispatching a parallel batch, run [check_quotas.ps1](./scripts/check_quotas.ps1) to inspect 5-hour and weekly headroom across **Antigravity (`agy`)**, **Codex CLI (`codex.cmd`)**, and **Claude Code CLI (`claude.cmd`)**.

### Routing Rules
- **Heavy numerical sweeps / long-history backtests / grid robustness**: Route to whichever of **Codex CLI** or **Claude Code CLI** has higher remaining 5h + weekly headroom.
- **Data-forensics / multi-source local scripts / orchestration & attribution synthesis**: Route to **AGY `self` subagent** (or coordinator).
- **Hard Concurrency Rules (Windows PowerShell 5.1)**:
  - **At most ONE `codex.cmd` process at a time** (avoid concurrent Codex sandboxes).
  - **Non-interactive CLI invocation (CRITICAL: always pipe stdin EOF on Windows!)**:
    - Codex: `Get-Content <prompt_file> -Raw | codex.cmd exec --dangerously-bypass-approvals-and-sandbox -` (NEVER omit piped stdin, or `codex.cmd` hangs waiting for EOF!)
    - Claude: `"" | claude.cmd -p "Read and execute ALL instructions in <prompt_file>." --dangerously-skip-permissions`
  - **Zero-overlap ownership**: Every parallel worker writes ONLY to its own dedicated research script (`<repo>/research/loop<N><track>_<slug>.py`) and dedicated scratch report (`<scratch>/loop<N><track>_<trial_id>_out.txt`). Workers NEVER edit `trials.csv`, `SKILL.md`, or live/paper trading scripts.
  - **Quota conservation**: If any model's 5h remaining < 20% or weekly remaining < 15%, shift heavy tracks to other models and report the quota board transparently.
  - **Hardware Resource & Concurrency Guardrail (CPU/RAM Scheduler — Tuned for 4C/8T 24GB Host)**:
    - Before launching ANY batch, check live CPU load, free RAM, and active `python.exe` count (**Hard Gate: Free RAM >= 6.0 GB before launching a new heavy wave!**).
    - **Hard Cap on Concurrent Heavy Backtest Workers**: Run **at most 2 heavy numerical backtest workers simultaneously** (e.g., 1 Codex + 1 Claude, OR 1 Codex + 1 AGY; NEVER 4–6 heavy NumPy jobs at once on a 4-core/8-thread/24GB machine!).
    - **Hard Cap on Child Multiprocessing**: Inside EVERY worker prompt, explicitly instruct **`max_workers <= 2`** (never `os.cpu_count()`!) AND pin single-thread BLAS (`OPENBLAS_NUM_THREADS=1`, `OMP_NUM_THREADS=1`, `MKL_NUM_THREADS=1`) so total active Python processes stay `<= 6` and RAM stays `< 16 GB` (eliminating thrashing & paging — actually faster wall-clock time!).
    - When running multi-loop unattended RSI sprints, schedule strictly in **clean sequential waves of 2 workers** (Wave 1 finishes & frees RAM -> Lightweight Panel audits -> Wave 2 launches).

---

## Stage 2: Hypothesis Design & Pre-Registration (BEFORE Coding)

1. **Check the graveyard first**: Read `E:\stock\research_registry\trials.csv` (and domain playbooks like `us-rotation-playbook`) to confirm the proposed family has NOT already been falsified. Never re-run a closed dead-end without a structurally new mechanism.
2. **Design 2–3 orthogonal tracks per loop** (different mechanisms, timeframes, or asset classes — e.g., Track A: microstructure order-flow; Track B: cross-sectional residual/portfolio structure; Track C: regime/universe hygiene) rather than 10 micro-tweaks of one parameter.
3. **Append `PENDING` rows to `E:\stock\research_registry\trials.csv` BEFORE launching workers**, locking in:
   - `trial_id`, `family`, `hypothesis`, `n_variants` (capped, non-overfitted), `split` (strict Train/IS vs Test/OOS, or multi-phase all-day audit), `cost_model` (`1x` realistic + `2x` stress), and **exact Pass/Observe/Fail gates**.
4. **Mandatory RSI Verification v2 Anti-Trap Specs in every worker prompt**:
   - **Zero look-ahead + Bit-Exact Engine Parity + Prefix-Truncation Replay**: Signal at close `T` -> fill at `T+1` open; assert `max |NAV diff| == 0.0` vs baseline engine AND physically truncate price/rank panels at `2020-12-31` and assert bit-identical NAV!
   - **Tri-Lock Anti-Adaptive-Overfit Discipline**:
     1. *Temporal Lockbox*: Select/discover factor thresholds ONLY on IS (`2015–2021` or `2015–2019`); treat `2022–2026` as read-only verification (NEVER tune thresholds to fit `2026H2`!).
     2. *Zero-Tuning Cross-Universe Transfer*: Identical frozen parameters MUST transfer across `Full 682`, `Season100` (`>=252d` + `120d med DV >= $100M`), AND `Strict Pre-2015 Mature 360` (`2014` median DV `>= $50M`, zero Jan-2015 boundary leakage!).
     3. *Real Forward Lockbox*: Live/paper 2027 forward ledger remains untouched/frozen as the ultimate un-cheatable judge.
   - **Mandatory One-at-a-Time Ablation Bridge**: Whenever `>= 2` knobs change from baseline, MUST print the exact isolated marginal `ΔCAGR / ΔSharpe / ΔMDD / ΔCash%` for EACH individual knob (prevents engine bugs or toxic filters from masking a real breakthrough!).
   - **Realistic 2x + 3x Stress Cost & Scalar Exposure-Matched Control**: Compare every filter/exit/risk-control variant against a **Constant-Scalar Cash-Matched Baseline** (`c = avg_invested(new)/avg_invested(base)`, ZERO daily leverage distortion!) and report **Daily Spread Sharpe (`new - matched_base`)**.
   - **Full Core Metrics**: `Trades`, `WR%`, `Exp`, `AvgW/AvgL`, `Payoff`, `PF`, `Sharpe`, `CAGR`, `MDD`, `Calmar`, `Ex-Top-10`, `DSR(N_cum)`, plus `1Y / 3Y / 5Y / Full` windows.
   - **Matched Conditioned Placebo Gate (100x–200x, `p < 0.05`)**:
     - *Stock-ranking factors*: **40-day Block-Persistent Random Rank** (avoids daily-reshuffle churn handicap).
     - *Take-profit / trim rules*: **Winner-Only Matched-Rate Random Trim** (random trims restricted strictly to eligible winning positions!).
     - *Market / breadth / narrowness filters*: **Duration-Matched Block-Shuffled Regime Placebo** (randomly shifts identical-length risk-off windows to other dates to prove genuine crash timing vs cash-drag!).
   - **Mandatory Forensic Attribution Dump**: Every worker MUST output trade-level and bucket-level diagnostics (regime/year, MFE/MAE giveback, cross-sleeve stacking, top winners/losers) so Stage 4 has hard data, not guesswork.
   - **RSI Convergence / Stopping Rule**: Track cumulative `N_cum` in `DSR(N_cum)`. If **2 consecutive orthogonal loops** on the same data modality (e.g. daily OHLCV) fail both cross-universe transfer AND conditioned Placebo (`p < 0.05`), formally declare that modality frontier **SATURATED** and stop milking OHLCV — re-open RSI only when a **genuinely new orthogonal data modality** is added (e.g., earnings/analyst revisions, options IV skew, short interest, insider filings, or 2027 live OOS data).

---

## Stage 3: Parallel Execution & Reactive Collection

1. Launch all tracks in a **single parallel turn** (background commands with `NotificationTimeoutSeconds: 600` + `invoke_subagent` for AGY tracks).
2. Do NOT poll in a loop — let background notifications wake the coordinator when each track finishes.
3. While tracks compute, perform independent housekeeping (e.g., updating docs, checking data hygiene, preparing attribution templates).
4. Once all tracks return, immediately record exact numbers and provisional verdicts (`PASS` / `OBSERVE` / `FAIL`) into `E:\stock\research_registry\trials.csv`.

---

## Stage 4: Mandatory Attribution Investigation Panel (歸因調查小組)

**NEVER stop at a Pass/Fail table.** After every loop completes, read [references/investigation-panel.md](./references/investigation-panel.md) and convene the **Attribution Investigation Panel** (either via an independent `self` subagent or cross-model critique — e.g., let Claude/AGY audit Codex's output and vice versa — to prevent confirmation bias).

The Panel MUST answer **5 forensic questions** with exact evidence from the scratch dumps and scripts:
1. **Audit Integrity (Look-Ahead & Leakage)**: Any hidden future info, survivorship bias, merger-arb low-vol distortion, or phase-selection bias? If yes -> immediate `BLOCKER` (downgrade to `FAIL` or `OBSERVE`).
2. **Where Did P&L Actually Come From?**: Is alpha broad-based across years, regimes, and `Ex-Top-10`, or concentrated in 1 regime / 1 year / 5 lottery trades?
3. **Why Did Losers Lose? (Failure Mode Taxonomy)**: Separate structural failures (wrong direction, whipsaw/stop-sweep, wide-stop 1R explosion, adverse regime, cost drag, post-exit continuation).
4. **Did Risk Compression Masquerade as Alpha?**: Check if Sharpe rose merely from holding more cash, shrinking volatility, or mechanical trimming (must beat matched-exposure / random-timing Placebo).
5. **The Actionable Wedge**: Identify **1–3 exact structural bottlenecks** where a single, clean, falsifiable mechanism could unlock positive expectancy in Loop N+1 — OR formally close the family as a **Proven Dead-End** and document why.

---

## Stage 5: Root-Cause -> Next-Loop Hypothesis Synthesis (Loop N -> N+1)

Translate the Investigation Panel's bottlenecks directly into the next loop:
- **If a track `FAIL`ed with a specific fixable failure mode** (e.g., `65%` of stops were 09:00–09:15 spot-open whipsaws, while post-09:15 entries had `PF 1.45` and narrow-OR Q1–Q2 dominated): spawn a **surgical targeted test** in Loop N+1 with pre-registered OOS + Placebo.
- **If a track `FAIL`ed monotonically across the entire parameter plateau** (e.g., all 24 MA-exit variants underperformed wide Chandelier): **close the family permanently** in the playbook graveyard and pivot to an orthogonal family.
- **If a track `PASS`ed or `OBSERVE`d**: run a **Torture & Fragility Audit** in Loop N+1 (neighboring-parameter plateau check, unseen phase check, 2x/3x cost stress, alternative proxy generalization, matched Placebo) before EVER considering paper/live promotion.
- **Hard Guardrail**: NEVER modify live/paper trading execution scripts (`ib_paper.py`, live broker orders, etc.) without explicit user approval.

---

## Stage 6: Knowledge Persistence, Artifact & User Report

1. **Registry**: Ensure every tested trial in Loop N has final metrics, `n_variants`, and `PASS`/`OBSERVE`/`FAIL` logged in `E:\stock\research_registry\trials.csv`.
2. **Playbook & Skill Mirrors**: Append verified rules & proven dead-ends to the domain playbook (e.g., `us-rotation-playbook/SKILL.md`), sync across all 4 mirrors (`~/.gemini/config/skills/`, `~/.claude/skills/`, `~/.codex/skills/`, `E:\useful-skills\`), and push `E:\useful-skills` to GitHub.
3. **Master Artifact**: Put large comparison tables, attribution breakdowns, and multi-loop summaries into a dedicated markdown Artifact; keep the chat response concise in **plain Traditional Chinese** (zero unexplained quant jargon), leading with:
   - Verdict summary + full core metrics
   - Top 3 Investigation Panel root-cause findings
   - Proposed Loop N+1 tracks + live 5h/weekly quota status across `AGY / Codex / Claude`
   - Research disclaimer (research & backtest analysis only, not investment advice).

---

## Companion Skills (Interoperability)
- **`strategy-council`**: Use for formal pre-production 4-auditor sign-off before promoting any `PASS` strategy to paper/live.
- **`us-rotation-playbook`**: Domain knowledge & graveyard for US pure-stock daily rotation strategies.
- **`futures-backtest-optimization` / `quant-factor-ga`**: Specialized rules for MXF futures and walk-forward ML/GA factor mining.
