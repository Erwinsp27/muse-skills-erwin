# First-run setup and source repair

Read when either root setup or repair gate applies. For first-run setup, follow Step 0 below. After onboarding, resume the original requested route, including discovery; do not replace it with ordinary topic research.

**Repair entry (including when `SETUP_COMPLETE=true`):** For a requested repair or a doctor's host-specific prescription, open `setup-manual-repair.md` (see Detail Files) and go directly to the applicable Manual Setup Guide subsection. Skip Step 0, its welcome, offers, source-tier prompts, and topic picker. The Manual Setup Guide's completion tail applies only to onboarding: during repair, do not write `SETUP_COMPLETE=true`, and do not start research unless it was requested. Return to the original request after the authorized repair or repair guidance.

Carry out only the authorized repair. Reading this guide or a doctor prescription does not authorize installs, browser launches, cookie reads, or configuration writes. Browser access requires explicit browser-cookie consent. Existing authorization still applies; a refusal, skip, or no answer is not consent. On a `LAST30DAYS_HOST=grok-bot` host, use only **X on a Grok Bot (repair)** in `setup-manual-repair.md` for X; never read a browser session or use the Linux / Mac mini repair. Preserve the MacBook exception, human login handoff, and block/challenge/rate-limit stop rules in the applicable subsection.

## Step 0: First-Run Setup Wizard

**CRITICAL: ALWAYS execute Step 0 BEFORE Step 1 (topic research in the research runbook), even when the user provided a topic.** If the user typed `/last30days Mercer Island`, preserve that topic while handling the first-run choice. The wizard may ask for browser-cookie consent, but declining or skipping X must never stop the requested research.

**RESEARCH CONTINUATION OVERRIDE (dominates every optional onboarding step below):** When the invocation already includes a topic and the user declines X/browser-cookie access inside Auto setup, run the cookie-free setup path, then immediately research that topic with the sources that are available. When the user chooses Skip for now, mark setup complete and immediately research without running setup. In either case, skip the ScrapeCreators offer, source-tier prompt, treg offer, retry prompt, and first-topic picker until after the useful research response. Do not ask another X question in the same run. After the findings, report X once as an optional omitted source without an unlock pitch, **then RESUME the deferred onboarding in the SAME run: present the Step 4 ScrapeCreators offer, Step 5 source opt-in if a key gets saved, then the Step 5b treg offer** (all in `setup-scrapecreators-treg.md`). Deferred is not dropped — `SETUP_COMPLETE=true` is already written, so a later invocation skips Step 0 entirely and this run is the only chance to make the offer. The first-topic picker stays skipped (a topic was already supplied), and the resume never re-asks X/browser-cookie consent. Browser-cookie reads still require explicit consent; a skip or no answer is never consent.

**You are the conversational driver.** The Python setup script does only mechanical work (cookie reads, tool installs, the GitHub device-auth flow) - it CANNOT prompt the user, because it runs as a non-interactive subprocess. So consent happens HERE, in chat: you ask, the user answers, and you gate each subprocess call on the answer. Do NOT just run `setup` and report the result.

**First-run detection (silent, no commands, no output to user):**
- If `SETUP_COMPLETE=true` is available from process env, project config (`.claude/last30days.env`), global config (`~/.config/last30days/.env`), or the setup check reports configured credentials, skip Step 0 entirely and return to the root dispatch for the original request (for topic research, the research runbook's Parse User Intent). Do NOT announce that setup is complete. The user does not need a status message on every run.
- Do NOT treat the absence of `~/.config/last30days/.env` alone as a first run. Credentials may live in process env, project config, macOS Keychain (`last30days-<KEY>`), pass(1), or host-provided auth.
- Detect first-run from key presence and setup status, not by dumping files. Do not print `.env` contents or credential values.
- `--preflight` is an opt-in inspector (what this run would read or write, ignored project config). Do not run it as a required first-run step.
- If no setup marker or credential source is present, this is a first run.

**Modal requirement:** preserve the guided welcome → Auto/Manual/Skip → cookie consent → Reddit session (X yes or skip) → ScrapeCreators offer → source opt-in → treg offer → first-topic picker flow. Do not replace the modal flow with silent setup or prose-only onboarding.

**Platform split - run exactly ONE branch:**
- **If you HAVE WebSearch and AskUserQuestion (Claude Code):** run the **Claude Code Modal Flow** below.
- **If you do NOT (OpenClaw, Codex, Cursor, Gemini CLI, raw CLI):** run the **Non-Modal Prose Flow** below. It does the same work conversationally, without modals. Cursor stays in this flow.
- **If you are running as a Grok Bot** (the GROK BOT HOST RULE in the root SKILL.md): open `setup-grok-bot.md` and run the **Grok Bot Prose Flow** there. The bot's own X tools come first, any backup key is written only through the engine, and no browser session is read.

## Shared setup mechanics (modal and prose)

**Recorded consent first.** Before asking about cookies, run `"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" --resolve-browser-consent` with the same environment and working directory you will use for setup. If the command succeeds and stdout is exactly `granted`, run `"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" setup --use-recorded-browser-consent` in the same environment and working directory. If setup succeeds and does not print `not-granted`, skip the cookie question and take the root Reddit session offer route. Otherwise ask the cookie question.

**Cookie question.** Modal question below; in prose, ask the same consent starting `May I read your browser cookies for X/Twitter and other logged-in sources now and on later research runs?`, keep the platform/selection/Keychain/stop sentences, and end `(yes / no)` instead of `Include X?` (wait for the answer): "Auto setup installs the free CLIs either way - yt-dlp (YouTube), Digg, arXiv, Techmeme, News RSS, and Yahoo Finance. May I read your browser's x.com cookies for X/Twitter and other logged-in sources now and on later research runs? On macOS I check Chrome and other Chromium browsers first, then Firefox and Safari. On Windows and Linux I use Firefox, with Windows Firefox as a fallback under WSL. Your existing browser selection takes precedence. Setup remembers successful browser names, never cookie values. macOS Keychain may prompt again on later runs; choose Always Allow if you want continuing OS access. You can stop native, CDP, and sidecar reads by setting BROWSER_CONSENT=false or FROM_BROWSER=off in your active configuration. Include X?"

- **Yes** (modal: "Yes - X cookies + all CLIs" - "Read x.com cookies for X/Twitter search AND install yt-dlp (YouTube), Digg, arXiv, Techmeme, News RSS, and Yahoo Finance."): run `"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" setup --allow-browser-cookies`. The engine saves `BROWSER_CONSENT=true`; do not append a duplicate marker. Then take the root Reddit session offer route and ask its one question (prose: as its own step, a separate yes/no).
- **Skip X / no** (modal: "Skip X - just the CLIs" - "No cookie reads. Still installs yt-dlp (YouTube), Digg, arXiv, Techmeme, News RSS, and Yahoo Finance."): run `FROM_BROWSER=off "${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" setup`. Skips all cookie reads; still installs the CLIs and writes `SETUP_COMPLETE`. The engine saves `BROWSER_CONSENT=false`, so the refusal also applies on future runs (native, CDP, and sidecar reads stay off). Then take the root Reddit session offer route. If the invocation already includes a topic, research it now (`--no-browser-cookies` if Reddit got a no), then resume the deferred onboarding in the same run after the findings (ScrapeCreators offer, source opt-in if a key is saved, then treg offer); the first-topic picker stays skipped because the topic was supplied, and the resume does not re-ask cookie consent.
- **xAI API key instead (modal only):** "xAI API key for X instead" - "Use an api.x.ai key for X search (no cookie read), plus install yt-dlp (YouTube), Digg, arXiv, Techmeme, News RSS, and Yahoo Finance." Ask them to paste it, write `XAI_API_KEY` to `.env`, then run `FROM_BROWSER=off "${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" setup`.

**Grok CLI is an opt-in backup.** Do not check for or offer it during setup. If the user mentions a Grok account, tell them they can pin `LAST30DAYS_X_BACKEND=grok` in `.env` after `grok login`. Do not call it free; it needs a Grok plan.

The consented `setup --allow-browser-cookies` run extracts cookies using the platform order explained in the prompt. Unless `FROM_BROWSER` is already configured, setup saves the browsers that supplied complete cookies as a comma-separated `FROM_BROWSER` list, including Chromium browsers. It normalizes Windows Firefox's `firefox-wsl` source label to `firefox`. It never saves cookie values. Later research reads those browser sessions again; macOS Keychain may prompt again. `BROWSER_CONSENT=false` or `FROM_BROWSER=off` disables native, CDP, and sidecar reads. A later consented setup replaces a saved refusal, but an explicit `FROM_BROWSER=off` still blocks reads until changed. `AGENTCOOKIE=off` disables only the sidecar; `on` cannot override refusal.

Setup also best-effort installs yt-dlp (YouTube), the free keyless Digg CLI (`digg-pp-cli` via `@mvanhorn/printing-press-library install digg --cli-only`; activates only when on the **agent subprocess PATH**, typically `$HOME/.local/bin`; reports honestly if off-PATH; recommend-only if `npx` is unavailable), plus the free keyless arXiv, Techmeme, News RSS, and Yahoo Finance CLIs. A Digg CLI too old for the engine is upgraded, or setup prints the upgrade command. Show what was found and installed, including whether each CLI landed on PATH (active) or off-PATH (not yet active).

**Extras-host X login (Linux / Mac mini / Darwin agentcookie sink, MacBook SKIPS, and `LAST30DAYS_HOST=grok-bot` skips).** After consented setup, use `box_chrome_login.py` and follow the live CDP steps in **X on Linux / Mac mini (repair)** in `setup-manual-repair.md`. Hand sign-in to the user. Set `BROWSER_CDP_URL=http://127.0.0.1:18800` when Chrome uses port 18800. Retry setup with the same consent flag. Stop the retry if recorded setup prints `not-granted`. A waiting topic does not defer this step.

**macOS browser-data permission remediation.** After consented `setup`, if stderr says `X cookie access was permission denied`, name the browser; if it says `Permission denied reading Cookies.binarycookies`, name Safari. Advise: `Check System Settings > Privacy & Security permissions for your terminal or agent app. Full Disk Access may help, but may not unlock another app's data. You can supply AUTH_TOKEN and CT0 manually or use XAI_API_KEY.` Offer ONE retry only when no research topic is waiting; otherwise continue with available sources.

## Claude Code Modal Flow

**Follow these steps IN ORDER unless the Research Continuation Override routes a waiting topic directly to research.** The normal sequence is: (1) welcome (built into the setup modal) → (2) setup modal → (3) run setup if chosen → (4) ScrapeCreators offer modal → (5) source opt-in modal → (5b) treg offer modal → (6) first-topic picker. Start at step 1.

**Step 1 - Welcome.** The welcome pitch lives INSIDE the Step 2 setup modal's question text, the only always-visible surface. Do NOT run a separate `--welcome` command in this modal flow; go straight to Step 2.

**Step 2 - Welcome + setup choice (one modal).** Call AskUserQuestion with EXACTLY this question and these options. Reproduce the question verbatim, including the welcome pitch on the first lines:

Question:
"Welcome to /last30days! I research any topic across Reddit, X, YouTube, TikTok, Digg, arXiv, Techmeme, HN, Polymarket & more - pulling what people actually said in the last 30 days.

How would you like to set up?"

Options:
- "Auto setup (~30s)" - description: "Scan browser cookies for X + install yt-dlp (YouTube), Digg, arXiv, Techmeme, News RSS, Yahoo Finance. Reddit/HN/Polymarket/GitHub/Web work out of the box. Add TikTok + Instagram after via ScrapeCreators (10k free calls)."
- "Manual setup" - description: "Show me each source and credential to configure by hand."
- "Skip for now" - description: "Just the free no-setup sources: Reddit (with comments), HN, Polymarket, GitHub, Web."

**Step 3 - Run setup based on the choice.**

**If the user picks Skip for now:** write `SETUP_COMPLETE=true` and `BROWSER_CONSENT=false` to `~/.config/last30days/.env` (preserve other keys, replace an existing consent marker, and create the file with mode `0600` if absent) so the wizard does NOT re-fire on every subsequent run and later runs keep browser reads disabled. Do not run any `setup` command - the always-on sources (Reddit, HN, Polymarket, GitHub, Web) need no setup. If the invocation already includes a topic, research it immediately, then resume Step 4 (and Step 5 if a key is saved) in the same run after the findings, then Step 5b; Step 6 stays skipped because the topic was supplied. Otherwise continue to Step 6, then resume Step 4, Step 5 (if a key is saved) and Step 5b after that first report.

**If the user picks Auto setup:** follow **Shared setup mechanics** above (recorded consent, then the cookie question with its three modal options).

**If the user picks Manual setup:** open `setup-manual-repair.md` and follow the Manual Setup Guide there instead of the Auto branch (the guide writes `SETUP_COMPLETE=true` itself), then run Step 5b and continue to Step 6.

**Steps 4, 5, 5b - ScrapeCreators offer, source opt-in, treg offer.** Open `setup-scrapecreators-treg.md` and run them there (modal forms): Step 4 on every first run unless the Override deferred it, Step 5 only if a ScrapeCreators key was saved, Step 5b after Step 4/5 whatever the ScrapeCreators answer.

**Step 6: First-topic picker.** Once `SETUP_COMPLETE=true` is written, **call AskUserQuestion:**
Question: "What do you want to research first?"
Options:
- "Claude Code vs Codex" - tech comparison
- "Sam Altman" - person in the news
- "Warriors Basketball" - sports
- "AI Legal Prompting Techniques" - niche/professional
- "Type my own topic"

If the user picks an example, run research with it. If "Type my own", ask what they want. **If the user already supplied a topic with the command (e.g. `/last30days Mercer Island`), SKIP this picker and use their topic directly.**

**END OF FIRST-RUN WIZARD.** Everything in the Modal Flow ONLY runs on first run. If `SETUP_COMPLETE=true` exists, skip ALL of it - no welcome, no modals, no topic picker - and go straight to research (Parse User Intent).

## Non-Modal Prose Flow

For hosts without interactive modal prompts (OpenClaw, Codex, Cursor, Gemini CLI, raw CLI). Same work, done conversationally. Run in order; wait where it says to wait.

**1. Welcome.** Run `"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" --welcome` and show its stdout to the user VERBATIM (do not summarize or reformat). The welcome is engine-owned so it renders the same everywhere.

**2. Cookie consent (ask BEFORE reading anything).** Follow **Shared setup mechanics** above: recorded-consent check first; if it does not settle consent, ask the cookie question in its prose form and **wait for the answer**, then run the yes or no path there (including the separate Reddit session offer, the extras-host X login after a consented setup, and, when a topic is waiting and X was declined, researching now and resuming the deferred offers after the findings without re-asking cookie consent).

**3. Browser-data permission remediation (macOS only).** As in Shared setup mechanics.

**4, 4b, 4c. ScrapeCreators offer, source tier, treg offer.** Open `setup-scrapecreators-treg.md` and run them there (prose forms): step 4 on every first run (consent before browser launch), step 4b after saving a key, step 4c after step 4 or 4b whatever the ScrapeCreators answer.

**5. Complete.** Once `SETUP_COMPLETE=true` is written, proceed to research. Setup stdout is what this run installed, not the runtime source list; the engine diagnostic is authoritative. On Codex desktop, Cursor, Gemini CLI, and raw folder-mode hosts, `.claude/last30days.env` is ignored unless `LAST30DAYS_TRUST_PROJECT_CONFIG=1` is set from the process environment or global config; report a project file as active only when the engine names it as the config source.

## Detail Files

- `references/setup-scrapecreators-treg.md` — ScrapeCreators offer (terms, modal/prose questions, GitHub device-code signup and every status outcome, web/key/skip options), source opt-in tiers and `INCLUDE_SOURCES` lines, and the treg offer (disclosure text, GitHub sign-in and key storage, skip rule, existing-key disclosure question). Open with `muse.read` before modal Steps 4/5/5b or prose steps 4/4b/4c, including a deferred resume after research.
- `references/setup-grok-bot.md` — Grok Bot Prose Flow: host-signal persistence, welcome, built-in/plugin X tools and the `last30days-x-posts/1` envelope, backup-key storage through the engine, skip marker, free-CLI setup, and completion. Open with `muse.read` when the platform split routes to a Grok Bot host.
- `references/setup-manual-repair.md` — Manual Setup Guide and source repair: per-source credentials and options (X incl. Grok Bot and Linux/Mac mini repair, Reddit, YouTube, Digg, GitHub, ScrapeCreators bonus, other optional sources) and the never-overwrite-`.env` rules. Open with `muse.read` for Manual setup, hand configuration, or any repair/doctor prescription.
