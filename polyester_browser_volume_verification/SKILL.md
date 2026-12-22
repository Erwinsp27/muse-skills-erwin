# Verify a Polyester Browser Volume Grind

## Keep your own fill ledger

- Count each filled order yourself and add its notional to a running total for the run.

- Record the round trip count, the fill count, and the running fill total after each chunk of trades.

- Treat the dashboard badge as a lagging snapshot of its own total and never as the current fill total or as the rolling volume that decides the next tier.

- Re-read the badge only between chunks and record the badge total beside your own total so the lag stays visible.

- Stop a run at its fill cap even when the badge still shows a lower total.

## Quote tier progress from the rolling volume

- Read the rolling volume figure that actually decides the next VIP tier before you quote progress or start a grind, and never present the dashboard badge total as that figure, because the badge can show millions while the rolling volume is far lower.

- Compute the remaining rolling volume to the tier and what the current equity can still generate at the observed burn rate before you remove an equity brake or promise the tier is reachable.

- Say plainly before spending equity when the remaining volume cannot be reached from the equity left, and let the user choose whether to burn anyway with that number in front of them.

- Stop and recompute the same way mid grind when a fresh rolling volume reading contradicts the progress quoted earlier, and correct the earlier figure openly in the same report.

## Verify each fill in Order History

- Open Order History after each chunk and match every toast or dashboard fill claim to a created order there.

- Treat a fill toast with no matching order as unfilled and halt the run before you place any replacement order.

- Record the position left by a phantom fill and verify the closing trade in Order History before you resume grinding.

- Reconcile the daily claim against the transaction list and report any quantity difference instead of smoothing it over.

- Report equity from the account view at chunk boundaries and stop when equity reaches the floor for the run.

## Serialize the browser work

- Run the grind and the daily claim in sequence and never start the claim while the grind browser holds the site.

- Wait for the grind browser to release the site before you retry a claim that the site lock blocked.

- Work the claim and the trades yourself in the live browser session and ask the user only for a wallet QR scan when the session is logged out.

- Check the site status before you start a chunk and stop the run when maintenance is scheduled before the chunk can finish.

- Keep each run in bounded chunks and re-read the badge, the position, and equity between chunks before you continue.

## Prove the daily routine will run again

- Check the active schedules with `cron.list` before you say the daily claim or grind will run tomorrow or on any later day, because a signed in session alone does not start the next run.

- Say the routine is manual only when no active schedule covers it, and offer the schedule as one clear choice instead of implying the routine continues by itself.

- Report a logged out session or a missing schedule the same day you find it, with the one phone tap that unblocks it, instead of leaving the stall for the user to notice.

- Verify the schedule body still matches the pattern the user last approved before you rely on it, and surface any mismatch as a proposed change for the user to approve.

## Available connectors

- [Polyester](~/workspace/custom-connectors/custom.polyester/CONNECTOR.md) for public market reads and for the documented limits on API trading and the daily claim.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Use a fresh WalletConnect QR scan when the session has expired and verify the live session and wallet address before any trade.

- Pause the grind when the badge, the ledger, and Order History disagree and resolve the disagreement before you place another order.
