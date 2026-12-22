# Verify each Nodiens daily task by its own checkmark

## Announce the sign-in prompt before you trigger it

- Send the warning message about the Google two-step prompt before you start the browser step that triggers it.

- Name the prompt type in the warning, such as a Yes plus number prompt on the phone, and wait for the user to say they are ready before you trigger it.

- Claim a warning only when you sent it in an earlier message in the same run, and check the sent message before you claim it.

- Tell the user at once when a prompt appears without a warning you sent, and do not describe the prompt as announced.

## Stop when a scheduled run cannot see the sign-in number

- Stop the scheduled run at once when the Google two-step number is not visible to that run and tell the user the run cannot see the number.

- Never guess the number and never describe a number you did not see in that run.

- Ask the user to stop the scheduled run and retry the check as a manual run, and announce the prompt before the manual run triggers it.

- Report the scheduled run as not finished for the sign-in step and name the manual retry as the route that can surface the number.

## Name the exact login failure mode

- Report a Google login that fails with invalid_request or with no saved login as a login failure and never as a two-step prompt.

- State the exact error text you saw and state that no task was attempted when the failure happens before any task.

- Never describe a number prompt when none appeared and never claim a warning was sent for a prompt that never appeared.

- Name a run that reaches no prompt as blocked at login and keep it distinct from a run blocked at a two-step number.

## Stop after a verification block and verify a takeover login

- Stop retrying in the same run after a verification block or a Cloudflare block appears and report the block text exactly as shown.

- Ask the user to log in through a browser takeover when login or a block stops the run and name the takeover as the next route.

- Re-read the same browser window for the logged-in name and points before you work any task after a takeover login.

- Treat a working window that still shows Log In as a login that did not stick and ask the user to log in again in that window before you work any task.

- Credit the takeover login plainly in the report when it unblocks the run.

## Work each task until its own checkmark appears

- Open Daily Actions in `browser.browse` and read the checkmark state for each task separately before you act on it.

- Work one task at a time, then re-read that same task and confirm its own checkmark before you move to the next task.

- Read the task instructions on the page before you act, and follow the action the page asks for rather than assuming a refresh or a points change finished it.

- Try a task again from the browser with a different route when its checkmark stays absent, up to three attempts in total, then stop retrying that task in the same run.

## Retry a feed task by a different route

- Change the route on each retry of a feed task instead of repeating the same steps.

- Try a route such as moving from FOR YOU to RECENT, scrolling to the bottom, using LOAD MORE, then opening a post detail when the social feed stays unchecked.

- Stop after three attempts in total on one task and report the task as not done with the routes you tried.

## Report from checkmarks, never from points or rank

- Report each Daily Actions task by name with whether its own checkmark was present at the final re-read.

- Treat a points increase or a rank improvement as background only, and never use either one as proof that a task finished.

- Name every unchecked task in the report, state the attempts you made on it, and leave its result as not done.

- State the checkmark state you saw for the social feed task and the news feed task separately, because those two stayed unchecked in the browser while other tasks checked.

- Do not report the daily check-in as counted unless every task shows its own checkmark at the final re-read.

## Hand an unchecked task to the phone with one clear step

- Give the user one task at a time with the exact action on the phone that the page asks for, and ask for a screenshot showing the checkmark.

- Accept the task as done only when the screenshot or a fresh browser re-read shows its own checkmark.

- Do not ask the user to redo a task that already shows its own checkmark.

## Never click a poll option to inspect it

- Read the poll conditions, the closing time and the stake rules from the text around the poll without clicking any option.

- Treat a click on a poll option as a stake at once, because the click records the stake with no amount dialog and no confirmation step.

- Click an option only after the user has chosen the option and the stake amount and the poll conditions are clear, and state the amount and the option in the message before the click.

- Report a stake only from the recorded stake shown after the click and name the option, the amount and the closing time, and never report an inspection click as a check that found nothing.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ask the user to complete the feed tasks from the phone when the browser leaves them unchecked, since the phone session checked all five tasks on 1 Dec.

- Ask for a screenshot of Daily Actions when the browser view is unclear, and read the checkmarks from the screenshot.

- Run the check when the user can answer a sign-in prompt promptly, so a timed prompt does not expire before it is tapped.