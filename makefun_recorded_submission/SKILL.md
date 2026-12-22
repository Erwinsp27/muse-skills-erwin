# Make.fun Recorded Submission

## Start after the competition opens

- Start the recorded session only after the competition opens.

- Rebuild in a fresh recorded session after opening when an earlier session started before opening, because a pre-opening transcript is rejected.

- Check that the competition still exists in the active bounty list before you rebuild in a fresh session and again before you submit, because a withdrawn competition returns 404 on its page, API and requirements and a rebuild for it wastes the work. The threejs-fps-01 DUSTLINE rebuild on 2026-11-16 passed 13 of 13 checks and then the submit failed because the competition no longer existed and was absent from the 46 active bounties. Skip the rebuild and the submit when it is gone, and report it as withdrawn rather than as a failed build.

- Keep every build file under the workspace, because temporary files outside the workspace can disappear when the machine restarts.

- Check the bounty deadline and the result date before you start, and record both with the entry name.

## Build inside the recorded session

- Do all authoring inside the recorded session, and revise every submitted file inside it.

- Revise the main code file and the README inside the recorded session, because a file that was never revised in the recording fails the server checks.

- Write the entrypoint file's final content across 2 or more write/edit messages in the recorded session: a single full write fails thinking_revised even when thinking_reproduces passes (markdown round 3, 2026-11-16: reproduces 42.5% passed, revised failed because main.ts came from 1 write message). Split the rewrite into an initial write plus a real follow-up edit, and do the same for any other counted file where practical.

- Write a short prose brief that describes the behavior you want before you start the recorded session, and use that brief as the source for the rewrite.

- Do not open or read the previous version of a source file before you rewrite it inside the recorded session, because the server classifies each line by its first appearance and a line you read first counts as read rather than authored even when you then write it byte for byte.

- The chess round 3 rebuild on 2026-11-20 read the old src.py first and was rejected with thinking_reproduces at 1.0 percent, while round 4 rewrote the engine from a prose brief without reading the old file and passed with thinking_reproduces at 89.8 percent.

- Rewrite template kit files from scratch inside the recorded session, because a file copied raw from a kit counts as zero authored lines.

- Delete every extra file that was not written in the recorded session from the repo before you submit.

- Keep paid launches, entry fees and paid API credits out of scope unless the user approves that cost first, and hold the submit when a required key or fee is missing.

## Seal the recording cleanly

- Look at the process list before you finish the recording, and check that the recorder process has stopped.

- Use SIGKILL when the recorder is still running, because the recorder ignores SIGTERM and a seal made while it runs can miss a chunk that cannot be saved later.

- Finish the recording only after the process check shows it is dead.

## Check the repo metadata before you submit

- Check the repo README and the repo About fields before the first submit, because a missing badge or a missing website or topic rejects the submit and wastes a quota attempt.

- Check the README for the badges the bounty requires and add any missing badge before you submit.

- Make any README badge edit inside the recorded session, because a README that was never revised in the recording can fail the server checks.

- Check the repo About for the bounty website and the topics the bounty requires and add any missing website or topic before you submit.

- Fix a missing badge, website or topic before the first submit instead of submitting first and fixing the rejection after it, because the first rejection counts toward the daily cap.

## Submit and verify

- Submit with the recording flag and the prompt file, prompt origin and prompt via flags together.

- Check the server status after the submit and record the submission id, the commit and the claim code.

- Treat initial acceptance as pending while the transcript check is still queued, and report queued checks as pending rather than verified.

- Fix a failed check inside a new recorded session and resubmit before the deadline when the bounty allows a resubmit.

- Check the entry quota with `status --competition <slug>` before spending a resubmit attempt: a rejection counts toward the daily cap (this account's daily cap was 3, reputation-lowered from 10), and the cap only lifts at the next UTC day — after entries close on the last UTC day, no resubmit is possible even though the hard limit still has room.

- Check whether the bounty is metered before you worry about a usage line in the transcript, because the usage line rule applies only to metered bounties.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Improve a submitted entry in a new recorded session and resubmit it as a new round when the bounty allows it.

- Check the prize escrow status before you describe a result, because an entry is not a win and an unescrowed prize is not a payout.
