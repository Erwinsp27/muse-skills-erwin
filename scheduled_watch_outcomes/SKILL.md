# Scheduled Watch Outcomes

## Classify each run into one outcome

- Classify a run as event found only when the source itself shows an event that meets the watch threshold.

- Classify a run as checked with no event only when the source loaded, everything the watch reads was readable in full, and no event met the threshold.

- Classify a run as unknown when the page fails, is blocked, shows a bot check, returns an error, or shows a different page, even after the live browser fallback.

- Classify a run as unknown the same way when the account or wallet the watch reads is logged out, so its balance, history or listings cannot be read at all.

- Keep the last readable baseline in the watch record for comparison. State its date and values in every unknown worker summary, and to the user only when you first report that outage.

- Report unknown as unknown and report no event as no event, and keep the two results distinct in every summary.

## Finish an unknown run cleanly

- End an unreachable or logged out run with a completed summary that states unknown, the routes tried, and the last readable baseline. Make the final line of the worker summary exactly this, in English, whatever language the rest of the summary uses: Run complete: outcome unknown.

- Treat that final line as part of the run record, not as a report to the user. A job rule that says stay silent when nothing changed governs the message to the user and never removes the outcome line from the worker summary.

- Keep failure phrasing out of the opening and closing lines of the summary. State what could not be read in the middle, with the routes tried, and close on the completed outcome line, so a correctly classified unknown check is never phrased as unfinished work.

- Notify the user about unknown only on a transition, into unknown from a readable source or back from unknown to a readable source.

- Stay silent on later unknown runs during the same outage, and do not present the old baseline as a new finding.

- Stop retrying the same blocked source in the same run after the cached read and the live browser fallback have both failed.

- Resume the normal check when the source becomes reachable or the account readable again, and report any event found and that coverage resumed.

## Escalate a source that has disappeared

- Treat NXDOMAIN, deployment not found or equivalent gone responses on every run for a full day or more, with no successful read in between, as a source that has disappeared, not as a transient block to retry silently forever.

- Report that disappearance once with the last readable baseline and its date, the exact gone responses, and the concrete choice for the user between approving a replacement source, retiming or disabling the watch, since changing the job body or schedule needs their agreement first.

- Keep later runs classified unknown and silent while that choice is pending.

- When you receive the handoff rather than run the watch, check the run history and the baseline age before staying silent. A streak of failed runs against a source gone for a full day or more means the escalation is still owed unless the chat or memory already shows it was sent and is pending, so send it once as that concrete choice instead of absorbing another identical failure silently.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Add an alternate source the user has approved when the primary source stays unreachable, and state which source gave each result.
