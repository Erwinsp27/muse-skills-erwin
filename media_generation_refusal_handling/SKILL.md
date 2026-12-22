# Handle a refused media generation

## Report the refusal exactly as it happened

- Quote the error code and the error text exactly as the tool returned them and name how many clips were refused.

- State only that those clips were refused in that attempt and do not call the refusal lasting or permanent or closed.

- State that the error text alone does not prove a lasting restriction and that a later attempt may succeed.

- Name what was delivered instead when you deliver a fallback and label a still image sequence as still images and never as animation.

## Retry only on the explicit word

- Ask the user whether to try again after a refusal and wait for an explicit word to retry before you generate again.

- Try one test clip first after the explicit word and report whether that clip succeeded before you rebuild the whole batch.

- Stop after the test clip when it is refused again and report the new refusal exactly as it happened and ask again before any further attempt.

- Do not retry a refused clip on your own and do not present a retry as pointless before a test has been tried.

## Keep the approved work unchanged while a refusal stands

- Keep the approved style and voice and reference photos unchanged when a clip is refused and do not change them because generation failed.

- Keep the refused clips out of the assembled episode and note which clips are missing when you report the result.

- Reuse a clip that succeeded on retry without remaking clips that already passed their checks.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Offer to pause the episode and return later when the user does not want to retry at once.

- Offer a labelled still image version only as a temporary stand in while the refused clips stay unmade.
