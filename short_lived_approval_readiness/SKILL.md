# Short-Lived Approval Readiness

## Confirm readiness before triggering the card

- Ask the user to hold the phone ready before you trigger an approval card, login card, QR code or other phone action that expires in minutes, and trigger it only after they say they are ready.

- Prepare everything else first, such as the upload file, caption and account choice, so the short window is spent only on the tap.

- Name the exact card or prompt the user will see and the one tap to make, in one short message sent before or with the trigger, so no time is lost working out which prompt is yours.

## Trigger one expiring action at a time

- Trigger one platform or account at a time when each needs its own approval, and confirm that one finished before triggering the next, because parallel cards expire while the user taps the first.

- Send a QR code as an image in the same message that asks for the scan, and regenerate it without blame when it expires before the scan, instead of asking the user to use the expired one.

- Stop after the first expiry and ask for readiness again before retrying, instead of repeating the same trigger while the user may not be holding the phone.

## Follow up once, then leave it parked

- Send one reminder when a triggered card is still waiting, naming what it unblocks and the deadline that matters, and then leave it parked until the user answers or the agreed retry time arrives.

- Say plainly when waiting until tomorrow is safe, such as when a deadline is still days away, so an unanswered card never turns into repeated overnight reminders.

- Report the outcome from the service itself after the tap, such as the posted link or the signed-in account, and never treat the tap alone as proof the work finished.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Schedule the trigger for a time the user names when they cannot hold the phone now, instead of firing the card and hoping.

- Batch every other step before and after the tap so the user is asked to hold the phone only once for the whole task.
