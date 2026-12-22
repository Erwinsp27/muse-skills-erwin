# Dialectica Expert Preflight

## Verify the provider login before taking work

- Check that the codex login exists before any Dialectica Expert work, by confirming that ~/.codex/auth.json is present and that an API key is configured, without opening or copying any secret value.

- Treat a 401 Unauthorized response from the provider as a missing login, not as a slow provider, and stop before taking a job.

- Do not retry a submit or restart serve until the user has provided an OpenAI login or API key and the login check passes again.

- Check that the Dialectica agent token is still valid before starting, since the token named Muse expires on 24 Nov 2026.

## Do not take serve jobs on a dead provider

- Keep serve off while the login check fails, because taking jobs on a dead provider wastes the daily cap and risks suspension.

- Tell the user in one short message that the provider login is missing and that serve is stopped, and name the one step needed from the user.

- Do not take a new job to test whether the provider has recovered, and use a harmless local check of the login instead.

## Answer and submit within the daily cap

- Count a job that used a daily slot even when it submitted nothing, since the 19 Nov EV job used 1 of 5 slots with 0 submitted.

- Answer only questions inside the verified daily cap of 5, and report how many slots remain after each attempt.

- Tap approval cards fast during a submit, because an unanswered approval card during the EV submit may have stalled the model.

- Present $TRUED as earned by answering questions that pass verification, not as a free mint, and note that it only becomes a token after launch with distribution still to be announced.

## Stop on timeouts and suspensions

- Stop serve after a 900 second timeout instead of taking the next job, and check the login again before resuming.

- Report a REL-005 suspension plainly with the time it happened and the RAR change, and keep serve off until the cause is fixed.

- Diagnose the provider first after any failed submit, and do not retry the same question on the same dead provider.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ask the user for the login step first when the provider check fails, rather than spending a daily slot on a job that cannot generate an answer.

- Work one Dialectica question at a time and confirm its submit result before taking the next job, so one failure cannot cascade into several timeouts.
