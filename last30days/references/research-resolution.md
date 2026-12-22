# Research resolution detail (for research-runbook.md)

Open from `research-runbook.md` Step 0.5/0.55 when resolving an entity-shaped topic: X handles, ticker/company/jobs board, GitHub user or repo, first-party positioning, or per-entity comparison targeting. The runbook Step 0.5 list decides which flags apply; this file holds the lookup procedure and examples.

## Section A: Resolve X Handles (only when X is active and the topic could have X accounts)

If `ACTIVE_SOURCES_LIST` contains `x` and TOPIC looks like it could have its own X/Twitter account - **people, creators, brands, products, tools, companies, communities** (e.g., "Dor Brothers", "Seedance"), do WebSearches to find handles in three categories. If X is not active, skip this section without prompting.

**Restrict X searches with the tool's domain filter, not `site:x.com` (often ignored).** Use the domain parameter (Claude Code WebSearch: `allowed_domains: ["x.com", "twitter.com"]`); without one, keep only x.com / twitter.com URLs. No x.com URLs means the search failed: rephrase and retry.

**The engine checks this step:** a hosted run whose plan searches `x` for an entity-shaped topic exits 2 without `--x-handle` or `--no-x-handle="{reason}"`. Use the latter only after both lookups below come up empty.

**1. Primary handle** (the entity itself):
- **Company, product, or service:** pass `--official-site={domain}`. Live runs read the site's X and GitHub links. For a past cutoff, pass the accounts used then.
- **Otherwise, or when the site links no X account:**
```
WebSearch("{TOPIC} on X", allowed_domains: ["x.com", "twitter.com"])
```

**2. Company/organization handle OR founder/creator handle** -- This mapping is bidirectional:
- If the topic is a **PERSON**, resolve their company's X handle. A CEO's story is inseparable from their company's story.
- If the topic is a **PRODUCT or COMPANY**, resolve the founder/creator's personal X handle. The creator's personal account often has the most candid, high-signal content.
```
WebSearch("{TOPIC} company CEO", allowed_domains: ["x.com", "twitter.com"])
```
OR for products:
```
WebSearch("{FOUNDER_NAME} {TOPIC} founder", allowed_domains: ["x.com", "twitter.com"])
```
Get the founder's name from news first. Handles often omit the name (TypeSafe's Diogo Almeida is @CompleteSkeptic), so take it from evidence: an `x.com/{handle}/status/...` result titled "{Name} on X", or a "{Name} (@handle)" mention.
Examples: Sam Altman -> @OpenAI, Dario Amodei -> @AnthropicAI, OpenClaw -> @steipete (Peter Steinberger), Paperclip -> @dotta, Claude Code -> @alexalbert__.

**3. 1-2 related handles** -- People/entities closely associated with the topic (spouse, collaborator, band member), PLUS 1-2 prominent commentator/media handles that regularly cover this topic:
```
WebSearch("{RELATED_PERSON_OR_ENTITY} on X", allowed_domains: ["x.com", "twitter.com"])
```
Commentators: music accounts (@PopBase) for an artist, tech media (@TechCrunch) for a CEO, category reviewers for a product.

Take handles from `x.com/{handle}` profile URLs, "{Name} (@handle)" mentions, and "Follow @handle" lines. Skip fan, parody, and news accounts: prefer a verified account, one the official site links, and consistent naming (@thedorbrothers, not @DorBrosFan).

Pass handles without @: `--x-handle={handle}` and `--x-related={h1},{h2},{company},{commentators}`. Examples: Kanye West is `--x-handle=kanyewest --x-related=travisscott,PopBase,HotFreestyle`; Sam Altman is `--x-handle=sama --x-related=OpenAI,TechCrunch`. Related handles get weight 0.3 so they do not crowd out the primary entity.

**Note about @grok:** @grok is xAI's AI on X. Cite it as "per Grok's AI analysis of [topic]", never as an independent human commentator.

**Skip this step if:**
- TOPIC is clearly a generic concept, not an entity (e.g., "best rap songs 2026", "how to use Docker", "AI ethics debate")
- TOPIC already contains @ (user provided the handle directly)
- Using `--quick` depth
- Neither the official site nor an X-restricted search found a first-party account (pass `--no-x-handle="{reason}"`)

Store: `RESOLVED_HANDLE = {handle or empty}`, `RESOLVED_RELATED = {comma-separated handles or empty}`

## Section B: Resolve the Stock Ticker

When the topic is a company, a person who leads one, or a product or subsidiary of a listed company, find the company's ticker in the pre-engine isolated web search dispatch and pass `--ticker="SYMBOL:Company"` (Waymo: `--ticker="GOOGL:Alphabet"`), folding the question into a planned search. Pass it only when sources agree the company is listed and trading: not a filed-but-unlisted ticker or one unconfirmed site. A person leading two gets both (`--ticker="TSLA:Tesla,SPCX:SpaceX"`). When unsure or not listed, pass nothing.

For a person who leads or founded a company, or a product of one, pass `--company="Name:site"`, the site being its homepage (Palmer Luckey: `--company="Anduril:anduril.com"`). It can confirm a `--linkedin-candidate`, so never take it from that profile. When a search shows its job-board URL on Greenhouse, Ashby, Lever, Workable, SmartRecruiters or Workday, pass `--jobs-board={URL}`; when unsure, pass nothing.

## Step 0.5b: Resolve GitHub Username (if topic is a person) — MANDATORY FOR PERSON TOPICS

**MANDATORY when the topic is a person (developer, creator, CEO, founder, engineer, researcher) and WebSearch is available.** Resolve GitHub independently of the X handle (a peer of Step 0.5). Without `--github-user={handle}`, GitHub search is a keyword match across all of GitHub (typically 5-10 thin unrelated items) instead of person mode scoped to `user:{handle}` (commits, PRs, releases, top-starred repos, READMEs).

```
WebSearch("{TOPIC} github profile", allowed_domains: ["github.com"])
```

Take the username from a `github.com/{username}` URL whose bio or pinned repos match the person (common names return several profiles), and pass `--github-user={username}` without @. Example: Peter Steinberger is `steipete`.

**Skip this step if:**
- TOPIC is clearly NOT a person (products, concepts, events)
- TOPIC already has `--github-user` specified by the user
- Using `--quick` depth
- WebSearch shows no GitHub profile for this person (report "no GitHub handle found for this person" and proceed without `--github-user` rather than fabricating one)

Store: `RESOLVED_GITHUB_USER = {username or empty}`

## Step 0.5c: Resolve GitHub Repos (if topic is a product/project)

If TOPIC looks like a product, tool, or open source project (not a person), resolve its GitHub repo for project-mode search:

```
WebSearch("{TOPIC} github repo", allowed_domains: ["github.com"])
```

Take `owner/repo` from `github.com/{owner}/{repo}` URLs and pass `--github-repo={owner/repo}`; for "X vs Y" pass both (`--github-repo=openclaw/openclaw,paperclipai/paperclip`). Project mode fetches live stars, READMEs, releases, and top issues.

**Skip this step if:**
- TOPIC is a person (use `--github-user` instead)
- TOPIC has no GitHub presence (not a software project)
- WebSearch shows no GitHub repo for this topic

Store: `RESOLVED_GITHUB_REPOS = {comma-separated owner/repo or empty}`

## Step 0.55 positioning, examples, comparison resolution

**6. First-party positioning** - **MANDATORY when WebSearch is available, for company / product / service topics.** If the topic (or, in a vs-run, an entity) is a company, product, or service with a public presence, fetch its CURRENT stated positioning, never from memory: positioning goes stale, and a stale claim produces a false gap. Use first-party sources: the homepage tagline, docs, pricing, or a "compare/why-us" page. Fold this into the per-entity passes above where you can (add `official site` to a query); otherwise run one focused search per entity (`{TOPIC} official site`, `{TOPIC} pricing`). Store the one-line value prop and any explicit claims ("zero-config", "fastest", "open source") as `RESOLVED_POSITIONING`. Use it to ground `What it is` descriptions in today's pitch, to reject off-brand name matches, and for the synthesis pitch-vs-pulse beat. Skip it (and omit `RESOLVED_POSITIONING`) for people, events, abstract concepts, and ownerless topics: the test is an identifiable first party with a fetchable pitch. People NEVER pass, not even founders or creators whose companies would: MrBeast the company qualifies, Jimmy Donaldson the person does not, and a person-vs-person run gets no positioning research. Bitcoin has no authoritative first party; a foundation or fan site does not count.

**Concrete examples:**

| Topic | WebSearches needed | Reddit subs | TikTok hashtags | TikTok creators | IG creators | YT queries |
|---|---|---|---|---|---|---|
| **Kanye West** | 2 (subreddit + BULLY news) | `Kanye,WestSubEver,hiphopheads,Music` | `kanyewest,ye,bully` | (inferred: `kanyewest`) | (inferred: `kanyewest`) | `kanye west bully review,kanye west bully reaction` |
| **Sam Altman vs Dario** | 2 (subreddit + AI CEO news) | `artificial,MachineLearning,OpenAI,ClaudeAI` | `samaltman,openai,anthropic` | (skip - CEOs don't TikTok) | (skip - CEOs don't Reel) | `sam altman interview 2026,dario amodei interview 2026` |
| **Tella** (SaaS) | 2 (subreddit + Tella news) | `SaaS,Entrepreneur,screenrecording,productivity` | `tella,tellaapp,screenrecording` | (skip - no known creator) | (inferred: `tella.tv`) | `tella screen recorder review,tella tutorial` |

**For comparison queries ("X vs Y" or "X vs Y vs Z") - MANDATORY per-entity resolution:**

For each entity in the comparison, resolve the four core lookup types (plus Trustpilot when it can run). For a 3-way comparison that is up to 12 core lookups. Batch them into 3-4 WebSearch calls by combining entities per query - do NOT fire one search per entity per type (that produces 12 searches and burns 90 seconds).

Per-entity lookup types to resolve:

1. **Project X handle** - the project's official or primary X/Twitter account
2. **Project GitHub repo** - `owner/repo` format (e.g., `openai/openai-python`)
3. **Founder/maintainer X handle** - the person or team behind the project
4. **Relevant subreddits** - project-specific subreddits (e.g., `r/openclaw`) AND general-category subreddits (e.g., `r/LocalLLaMA`)
5. **Trustpilot domain** (company/brand/service, and only when `trustpilot_can_run`) - the entity's Trustpilot review-page domain per Step 0.5d; peers carry it as `trustpilot_domain` in their `--competitors-plan` entry, the main topic via the outer `--trustpilot-domain` flag (either pin auto-activates Trustpilot for the run)

Example batching for "OpenClaw vs Hermes vs Paperclip":

```
WebSearch("OpenClaw Hermes Paperclip github repos AI coding agent")
WebSearch("OpenClaw Hermes Paperclip founders twitter X handles")
WebSearch("OpenClaw Hermes Paperclip reddit subreddits community")
```

Three searches for 12 lookups. After resolving, display every lookup per entity in the Resolved block before running the engine:

```
Resolved (comparison):
- OpenClaw: X @openclawai | GitHub openclaw/openclaw | Founder @steipete | Reddit r/openclaw, r/AI_Agents
- Hermes: X @hermesagent | GitHub nousresearch/hermes | Founder @NousResearch | Reddit r/hermesagent, r/LocalLLaMA
- Paperclip: X @paperclipai | GitHub dotta/paperclip | Founder @dotta | Reddit r/OpenClawInstall
```

The visible Resolved block (per-entity, every type each) is the observable check that Step 0.55 happened for this comparison. One that lists only 3 project handles, with no founders or GitHub repos, is a Step 0.55 regression. This must stay canonical.
