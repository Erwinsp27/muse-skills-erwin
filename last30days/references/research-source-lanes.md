# Research source lanes (detail for research-runbook.md)

Open from `research-runbook.md` when diagnosis, the user's request, or the topic selects one of these lanes: local corpus, Perplexity or Deep Research, a web-backend pin, Reddit backend choice, doctor/Grok health, Trustpilot, Amazon buyer signal, or Meta Ads. The runbook's gates decide whether a lane fires; this file holds how it behaves once selected.

## Corpus, Perplexity, web pin, Reddit, doctor, Grok

**Local corpus source:** If the user asks to include their own notes/documents, preserve each supplied directory as a repeatable `--corpus <dir>` engine flag. `LAST30DAYS_CORPUS_DIRS` activates persistent registered directories automatically. Do not WebSearch, upload, quote into a hosted request, or otherwise expose those paths or contents. Corpus retrieval is an offline source lane; its candidates also bypass remote reranker/fun-scoring prompts and use deterministic local scoring. The engine renders matches under the 🔒 **From your files** badge. The normal recency window uses file modification time; add `--corpus-all-time` only when the user explicitly asks to include older files. Corpus evidence is excluded from `--publish-html`, `library feed --publish`, and agent JSON by default. `LAST30DAYS_CORPUS_IN_EXPORT=1` is the explicit agent-JSON privacy opt-in; never enable it on the user's behalf. When a corpus is configured alongside `LAST30DAYS_API_KEY`/`LAST30DAYS_API_BASE`, the engine deliberately bypasses the hosted backend and runs locally.

**Perplexity search type:** pass `--perplexity-search-type fast` (or `web`) only when the user asks for Perplexity Fast Search or a specific Perplexity search type, never on your own or because a key is configured. It changes only direct Perplexity Search API and Agent `web_search` requests, does not enable the Perplexity source (add it only if the user also asked for Perplexity), and needs a direct `PERPLEXITY_API_KEY`; OpenRouter Sonar ignores it.

**Web pin:** Before host search, check `doctor --cached --json` `sources.web.pinned`, passing any explicit `--web-backend`. A pin uses no-host planning; `none` disables web. Do not read credential files.

**Perplexity source:** use only when requested (including Deep Research or paid grounded synthesis) or enabled in `INCLUDE_SOURCES`/`--search`. Prefer `PERPLEXITY_API_KEY`. In direct mode, `agent` (default, deprecated alias `sonar`) forces `web_search`, its only tool, for citations, with bounded steps and local instructions. `search` returns raw rows and `both` combines them. `OPENROUTER_API_KEY` uses one synchronous Sonar call in every mode. Use `LAST30DAYS_PERPLEXITY_AGENT_PRESET` only with a direct key at the user's request. Cap at one whole-topic subquery per command across competitors. Skip thin-source retries.

`--deep-research` requires one normal positional topic. Exclude discovery, drill, cached-only, competitor, and vs modes. Use one paid background `high` preset with a direct key, or synchronous `perplexity/sonar-deep-research` with OpenRouter. A local timeout can leave the remote job running. Report safe model and response metadata. Keep headers and raw tool traces private.

**Reddit backend pin:** Reddit defaults to the free keyless backend. With `SCRAPECREATORS_API_KEY`, ScrapeCreators Reddit **search** backfills when the free path returns **fewer than 5 items** (at most one backfill per distinct query, date window and subreddit set per run, roughly 10 API calls at default depth). To avoid that spend, suggest `LAST30DAYS_REDDIT_SC_MIN_ITEMS=0` (backfill only when the free path returns nothing; any other `<N>` backfills below N). If public Reddit is shallow, bot-gated, or missing nested comments, suggest `LAST30DAYS_REDDIT_BACKEND=scrapecreators` with the key to make ScrapeCreators primary, free path as fallback. Do not set these automatically for normal runs.

**Doctor health check:** When the user asks for a health check ("is X working?", "why is a source missing?", "what's broken?", "did setup work?"), run `"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" doctor` (append `--json` for the machine contract) and relay the audit and fix prescriptions. `doctor` renders a four-state audit (WORKING, TURNED ON - UNVERIFIED, NOT WORKING, COULD BE ON), one line per source, plus CLI health and backup/comment sub-lanes. `doctor --postmortem` reports what broke in the last run; use it right after a run that returned less than expected. `doctor --probe` runs a bounded live test of free and keyless sources (never credit-gated ones); a plain `doctor` auto-probes when there is no fresh run. The cached-doctor standing rule and X-backend announcement are in the runbook.

Repairs follow the repair entry's consent and host restrictions (root gate + `setup-wizard.md`, per the runbook).

**Grok session expiry handling:** The grok CLI backend for X reports `ok`, `expired` (access_token `expires_at` is past), or `missing` (never signed in). When doctor reports grok **degraded** with an expiry timestamp, say "Grok session expired at {timestamp}; will attempt refresh at run time. If refresh fails, run `grok login --device-auth`", never "Grok CLI is not signed in". An expired access_token does not prove the refresh_token is dead; only a run failing with `auth_revoked` or `invalid_grant` needs a re-login. **Host-facing copy:** when `sources.x.run_outcome.state` is `auth-failed` after a prior `ok`, say "X used {fallback} after the Grok session expired — run `grok login --device-auth` to restore first-party X." Do not proactively install or prompt about grok unless the user asks for first-party X search; the cookie and XAI_API_KEY paths need no Grok subscription.

**Grok build compatibility:** X research needs a stable `grok` build at 1.0.46 or newer; the engine audits each new build locally (no credits, no xAI traffic) before staging credentials. `unsupported grok CLI version` means the build is older or not stable: suggest updating grok. `failed the grok tool-boundary audit` means the build exposed forbidden tools: suggest updating grok, removing the `LAST30DAYS_X_BACKEND=grok` pin, or another X backend. `could not complete the grok tool-boundary audit` retries next run. Never bypass the build check or the audit, or retry with unrestricted Grok tools.

## Trustpilot, Amazon, Meta Ads (Steps 0.5d-0.5f)

### Step 0.5d: Resolve Trustpilot Domain (if topic is a company/brand)

**Availability first.** Do this step only when `--diagnose` reports `trustpilot_can_run: true` (a fresh `trustpilot-pp-cli` session or a cached company record; the engine never opens a browser, so otherwise the lane skips). When it is false, skip the step: no lookup, no flag.

When TOPIC is a company, brand, or service and you want Trustpilot review evidence, resolve its review-page domain. Pages are keyed by domain (`www.thriftbooks.com`), not company name — a bare name 404s. Passing `--trustpilot-domain` (or a per-entity `trustpilot_domain` in `--competitors-plan`) activates the opt-in source for that run without `INCLUDE_SOURCES=trustpilot`.

**You usually already have it.** The Step 0.55 positioning pass fetches the official site — capture the bare hostname there. Otherwise one lookup covers it:

```
WebSearch("{TOPIC} official site")
```

Pass to the CLI: `--trustpilot-domain={domain}` (e.g., `--trustpilot-domain=www.thriftbooks.com`)

The flag is used verbatim and bypasses the engine's brand-shape gate, so it also unlocks Trustpilot for multi-word company names ("Stanley Steemer carpet cleaning"). For comparisons, put a per-entity `trustpilot_domain` in each PEER entity's `--competitors-plan` entry; the MAIN topic's domain must ride the outer `--trustpilot-domain` flag (the engine does not read a main-topic entry out of the plan).

**A miss is not fatal.** Without the flag, the engine resolves name to domain itself via the CLI's search **only when Trustpilot is already active** (`INCLUDE_SOURCES=trustpilot` or `--search` includes it); a headless `--auto-resolve` hint is verified but does not activate the source. Resolve the flag when the domain is in hand or the company name is ambiguous (lookalike or same-named companies): an explicit domain is the only way to guarantee the right company *and* turn the source on.

**Skip this step if:** `trustpilot_can_run` is false, TOPIC is a person, event, or abstract concept, or `EXCLUDE_SOURCES=trustpilot` is set.

Store: `RESOLVED_TRUSTPILOT_DOMAIN = {domain or empty}`

---

### Step 0.5e: Decide the Amazon Buyer-Signal Lane (if an Amazon backend is available)

**Availability first.** This lane exists only when `--diagnose` reports a non-null `amazon_backend` (`brightdata`, or `treg` once its disclosure is accepted). Then fire it for product topics, no `INCLUDE_SOURCES` opt-in needed. If null, skip it silently.

**The one question to ask:** *would recent Amazon buyer sentiment materially inform this report?* Not "is this shopping" — the test is whether buyer evidence is real evidence for this topic.

| Topic | Fires? | `--amazon-query` |
|---|---|---|
| "Weber Grills" | Yes — brand topic where review signal is core evidence | `Weber grill` |
| "best bluetooth speaker under $100" | Yes — buying question, the whole point | `bluetooth speaker` |
| "Bentgo Box" | Yes — brand line | `Bentgo lunch box` |
| "Dana Okafor" (`--employer "Okafor Kitchen"`) | Yes: her company's products | `Okafor Kitchen knives` |
| "Sam Ruiz" (his own book) | Yes | `Sam Ruiz prompt engineering book` |
| "Dana Okafor" (nothing on Amazon) | No | — |
| "Kanye West" | No — buyer reviews are noise | — |
| "the 2026 election" | No — nothing to buy | — |

**Two mechanics that matter:**

1. **The keyword is yours to choose and is often not the topic.** Map a brand or buying question to its product line using what Step 0.55 surfaced. A person topic gets Amazon only for a product they make or sell (company line, own brand, book), never their bare name.
2. **Phrase it as brand plus category, never bare brand.** A bare brand keyword lands on Amazon's ad-heavy page 1 and can miss the brand's own bestsellers — a live `Bentgo` search returned 57 competitor ads and missed the flagship, while `Bentgo lunch box` surfaced it. Say `Weber grill`, not `Weber`.

**`--search` is replace-not-add.** Passing `--search` narrows the run to exactly the sources listed, so include the full intended set: `--search reddit,x,youtube,amazon` — never a bare `--search amazon`, which would silently drop every other source.

**Cost and latency:** one paid call for the product search plus one per review pull, about 4 per run. Review sampling adds 30 seconds to 2 minutes at default depth; quick depth pulls none.

Store: `AMAZON_QUERY = {product keyword or empty}` — pass as `--amazon-query="{AMAZON_QUERY}"` and add `amazon` to `--search`.

**Skip this step if:** no backend is available, the topic is a person with no product on Amazon, the topic has no consumer-product dimension, or the user set `EXCLUDE_SOURCES=amazon`.

---

### Step 0.5f: Decide the Meta Ads Lane (if a ScrapeCreators key is set)

**Availability first.** This lane exists only when `SCRAPECREATORS_API_KEY` is configured (`--diagnose` reports `has_scrapecreators`). Without it, skip this step entirely — do not mention it, do not suggest signing up mid-run.

**The one question to ask:** *is there a brand here whose own paid message is evidence?* This lane answers "what is this company paying to say right now" — its live creatives, the products it is pushing, the promo codes it is running, and what its video ads say out loud. It is not a conversation source: nothing here is what people think about the brand, only what the brand is telling them.

| Topic | Fires? | Why |
|---|---|---|
| A consumer-brand topic | Yes — the brand's own campaign is first-party evidence | Paid message next to customer reaction |
| A retailer or membership warehouse | Yes — current promotions and seasonal push | Live offers are the story |
| A direct-to-consumer startup | Yes — positioning shows up in ad copy first | Often the earliest signal of a repositioning |
| A person, an executive, a creator | No — people do not run Ad Library campaigns | Their company might; use the company as the topic |
| An AI tool, a framework, a developer product | No — resolution returns unrelated advertisers | A live check on one such topic returned 1,467 wrong-entity ads |
| A news, politics, or culture topic | No — nothing to resolve | The lane ends unresolved and spends a credit finding that out |

**Three mechanics that matter:**

1. **Resolution can pick the wrong company, and the footer tells you when it did.** The lane resolves the advertiser page by name from an ad search; the 📣 footer line names the page it resolved and says `matched by partial name` when it fell back to the weakest match, so check it. If it is not the brand you meant, re-run with `--meta-ads-page`: `WebSearch("{TOPIC} facebook ad library")`, open the Ad Library result, and take the digits from its `view_all_page_id=` parameter. A `facebook.com/<name>` vanity URL is not a page id; the flag rejects it.
2. **A brand that advertises under product-line names still resolves.** Matching works in both directions, so an umbrella topic finds a product-named page and vice versa. What does not resolve is a brand whose pages share no word with the topic; that is the override's main use.
3. **The window means launched, not running.** Items are creatives that *started* inside the last 30 days. Long-running creatives from before are counted on the footer but never ranked, because "still advertising" is not news and "just launched this" is.

**`--search` is replace-not-add** (see Amazon above): include the full intended set, e.g. `--search reddit,x,youtube,meta_ads`.

**Cost and latency, so you can set expectations:** one or two credits to resolve the advertiser (a second only when the first search finds no name match), up to two more for its creatives, and up to three for video transcripts — at most seven per default-depth run against a 10,000-call free tier. Transcripts add roughly 15 to 45 seconds. Quick depth pulls no transcripts at all, though it still spends the resolve and one page.

Store: `META_ADS_PAGE = {page id or empty}` — add `meta_ads` to `--search`, and pass `--meta-ads-page="{META_ADS_PAGE}"` only when you have a page id.

**Skip this step if:** no ScrapeCreators key is set, the topic has no brand whose advertising is evidence, or the user set `EXCLUDE_SOURCES=meta_ads`.
