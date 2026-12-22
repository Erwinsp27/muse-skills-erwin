# Research plan, execution and supplement detail (for research-runbook.md)

Open from `research-runbook.md` for the full query-plan example and source/omit lists, combined stdin envelopes, engine-output item formats, supplement query templates, pass-through options, and the saved-appendix format example. The runbook holds the mandatory rules; this file holds the shapes to copy.

## Query plan shape and source rules (Step 0.75)

```json
{
  "intent": "breaking_news",
  "freshness_mode": "strict_recent",
  "cluster_mode": "story",
  "subqueries": [
    {
      "label": "primary",
      "search_query": "kanye west",
      "ranking_query": "What notable events involving Kanye West happened in the last 30 days?",
      "sources": ["reddit", "x", "hackernews", "youtube", "tiktok", "instagram"],
      "weight": 1.0
    },
    {
      "label": "album",
      "search_query": "kanye west bully album",
      "ranking_query": "How was Kanye West's BULLY album received?",
      "sources": ["youtube", "reddit", "tiktok", "instagram"],
      "weight": 0.8
    },
    {
      "label": "reactions",
      "search_query": "kanye west bully review reaction",
      "ranking_query": "What are the reviews and reactions to Kanye West's BULLY?",
      "sources": ["youtube", "tiktok", "reddit"],
      "weight": 0.6
    }
  ]
}
```

**Field detail the runbook rules rely on:**
- To skip digg, arxiv, techmeme, news_rss, bluesky, truthsocial, stocktwits, linkedin, dripstack, trendshift, devto, v2ex, juejin, bilibili, douyin, weibo, zhihu, fxmacrodata, telegram, trustpilot or podcasts, omit it throughout and set top-level `"omit_sources": ["arxiv"]`.
- For collision-prone people, set `"person_identity_anchors"` to bare verified org names (`["Digg"]`); for an org whose first word also names others, its full name (`["Pace Capital"]`; never a descriptor like `Stripe payments`). Evidence must name one. Only the X subject is exempt.
- For Polymarket, set `"polymarket_hints": {"kind": "team", "aliases": ["San Francisco 49ers"], "related": [{"name": "...", "relation": "player"}]}` when you know the subject. `kind`: team, company, person, product, or other; `team` keeps its title odds even when low. `aliases` name the same subject (Formula 1 → "F1", Claude Code → "Claude"). `related`: people or products tied to it right now (`relation` player, person, or product), e.g. the Warriors' stars and current rookie; they count only when leading a race. Unsure who? Check your Step 0.55 WebSearch. At most 5 each.
- Disambiguation examples: `"kevin rose digg founder"` (not bare, collides with Kevin Warsh / Leon Rose / Kevin Hart), `"lan xuezhao basis set ventures"` (not "Lanzhou" food, cdrama edits), `"trevin chow compound engineering"` (not Trevin Wax / Trevin Brown), `"tella screen recording"` (Loom/Tella-style common-word collisions). The `ranking_query` carries the same anchor. Globally unambiguous names (Kanye West, Nvidia, Peter Steinberger/OpenClaw) need none.

**Available sources (include every active one in the primary subquery):** use `ACTIVE_SOURCES_LIST`, normally reddit, x, youtube, podcasts, tiktok, instagram, hackernews and polymarket. Omit inactive sources. Optional sources include bluesky, truthsocial, threads and pinterest. Grounding requires a Brave/Exa/Serper key, Digg requires `digg-pp-cli` on PATH. For explicit FXMacroData requests add `fxmacrodata` to `--search` (keyless USD, otherwise `FXMACRODATA_API_KEY`). Add `v2ex` for Chinese developer discussion and `juejin` (掘金) for articles. On explicit request include `bilibili` (哔哩哔哩), `douyin` (抖音), `weibo` (微博), or `zhihu` (知乎) in the full `--search` list. `amazon` and `meta_ads` go in `--search`, not the plan (Step 0.5e / 0.5f)

## Combined stdin envelope and output items (Step 1)

When 2b or 2c finds URLs, send one JSON object containing the plan and evidence. Include each used source's matching flag and field. Serialize each value as JSON. Choose a quoted delimiter absent from the data. Omit unused flags and fields together. With one stdin flag, send its bare JSON as above.

```bash
"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" "$RESEARCH_TOPIC" --emit=compact --save-dir="${LAST30DAYS_MEMORY_DIR}" --save-suffix=v3 --plan - --reddit-threads - --shortform-urls - <<'INPUT_EOF'
{
  "plan": {QUERY_PLAN_JSON_FROM_STEP_0.75},
  "reddit_threads": {"schema":"last30days-reddit-threads/1","topic":"{TOPIC}","threads":[{"url":"{THREAD_URL}"}]},
  "shortform_urls": {"schema":"last30days-shortform-urls/1","topic":"{TOPIC}","urls":[{"url":"{POST_URL}"}]}
}
INPUT_EOF
```

**YouTube items in the output look like:** `**{video_id}** (score:N) {channel_name} [N views, N likes]`, then a title, URL, **transcript highlights** (pre-extracted quotable excerpts), and an optional full transcript in a collapsible section. **Quote the highlights directly.** Top comments (default-on once a ScrapeCreators key is set; suppress via `EXCLUDE_SOURCES=youtube_comments`) show how viewers reacted: quote them too, with their like counts. Attribute transcript quotes to the channel, comment quotes to the commenter, and count both in your synthesis and stats block.

**TikTok items in the output look like:** `**{TK_id}** (score:N) @{creator} [N views, N likes]` followed by a caption, URL, hashtags, and optional caption snippet. Count them and include them in your synthesis and stats block.

**Instagram Reels items in the output look like:** `**{IG_id}** (score:N) @{creator} (date) [N views, N likes]` followed by caption text, URL, and optional transcript. Count them and include them in your synthesis and stats block. Instagram provides unique creator/influencer perspective - weight it alongside TikTok.

---

## Supplement templates and pass-through options (Step 2)

Choose search queries based on QUERY_TYPE:

**If RECOMMENDATIONS** ("best X", "top X", "what X should I use"):
- Search for: `best {TOPIC} recommendations`
- Search for: `{TOPIC} list examples`
- Search for: `most popular {TOPIC}`
- Goal: Find SPECIFIC NAMES of things, not generic advice

**If NEWS** ("what's happening with X", "X news"):
- Search for: `{TOPIC} news`
- Search for: `{TOPIC} announcement update`
- Goal: Find current events and recent developments

**If PROMPTING** ("X prompts", "prompting for X"):
- Search for: `{TOPIC} prompts examples`
- Search for: `{TOPIC} techniques tips`
- Goal: Find prompting techniques and examples to create copy-paste prompts

**If GENERAL** (default):
- Search for: `{TOPIC}`
- Search for: `{TOPIC} discussion`
- Goal: Find what people are actually saying

**Options** (passed through from user's command):
- `--days=N` → Look back N days instead of 30 (e.g., `--days=7` for weekly roundup). `--lookback-days=N` is the same flag under its explicit name
- `--as-of=YYYY-MM-DD` → End date for the lookback window; `--days` counts back from this date instead of today
- `--quick` → Faster, fewer sources (8-12 each)
- (default) → Balanced (20-30 each)
- `--deep` → Comprehensive (50-70 Reddit, 40-60 X)
- `--register={default,exec,dev,creator,eli5}` → Apply a named audience template to the standard single-topic brief. Pass the flag through to the engine; do not treat its value as topic text. Registers do not apply to JSON, discover, drill, library, or comparison output.
- `--max-results=N`, `--max-per-source=N`, `--max-source-fetches=N` → Raise the ranked-pool, per-stream, and per-source fetch caps on high-volume topics where the defaults under-cover (see issue #716)
- `--verify-freshness` / `--no-verify-freshness` → Re-check source-grounded claims after research / explicitly disable that check
- `--synthesis-file=PATH` → Markdown synthesis to embed in `--emit=html` output (HTML-as-deliverable flow)
- `--publish-password=PASS` → Shared password for `--publish-html` / `--publish`; prefer `LAST30DAYS_PUBLISH_PASSWORD` in the environment so the secret never appears in process lists
- `--debug` → Enable HTTP debug logging (troubleshooting only)
- `--store` → Persist ranked findings to the SQLite research store
- `--polymarket-keywords="kw1,kw2"` → Disambiguate Polymarket for ambiguous single-token topics ("Warriors" → `nba,gsw,golden-state`)

## Saved appendix format example (Step 2.5)

**Format example (canonical; match this shape):**

```
## WebSearch Supplemental Results

- **Flowtivity** (https://example.com/openclaw-vs-paperclip) — Side-by-side OpenClaw vs Paperclip framework comparison; concludes Paperclip solves coordination, OpenClaw solves execution.
- **Rahul Goyal** (https://example.org/hermes-review) — Honest three-way review: start with Hermes for simplicity, OpenClaw for tinkering, Paperclip only if running multiple agents.
- **Eigent** (https://example.net/openclaw-vs-hermes) — Feature-by-feature OpenClaw vs Hermes for founders; Hermes wins on self-improving skills, OpenClaw on ecosystem breadth.
```

Each bullet: `- **{Publisher}** ({url}) — {1-2 sentence excerpt of what you found}`. Publisher is the site name or author; url is the article's verbatim URL, so later readers and runs can link it. Keep each bullet on one line with no sub-bullets.
