# Reconnect a WalletConnect Session by QR Scan

## Expect the session to expire

- Treat an expired WalletConnect session as the normal starting point for a task that runs on another day.

- Refresh the QR code at the start of each reconnect attempt and ask the user to scan the fresh code.

- Give the user one concrete action at a time while reconnecting and name the exact tap that failed when one fails.

## Check the QR before you send it

- Before you send any QR code or pairing link, name the wallet and the service it belongs to and check that both match the task the user just asked for, because a QR for the wrong wallet cannot connect the service they need.

- When the QR code is shown on the same phone that holds the wallet app, do not send the QR code on its own. Send the direct phone browser route or deep link in the same message, because a phone cannot scan a code shown on its own screen.

- When neither the QR code nor the pairing link text can be read or copied from the site, stop trying to extract it and report the exact blocker. Ask the user to open the site directly in the phone browser or take over the browser, because repeated extraction attempts waste the short pairing window.

- Tell the user the route is QR scan only until you have read the pairing link text yourself and can copy it, because promising a text link before you know it can be read wastes the short pairing window.

- Check the maintenance window and any claim deadline before you start extracting a pairing link and hand the user the direct phone browser route first when a closing window makes extraction a delay.

- Never disconnect a live connected session to chase a pairing link or a fresh QR code, because disconnecting loses a working session for a link you may not be able to read.

## Reach an actual QR code before asking for approval

- Treat a waiting spinner with no QR code on the page as no scan route yet, and do not tell the user to approve a wallet prompt until the user confirms that prompt is on their phone.

- Continue the same browser task once to reach the QR dialog or the copy pairing link control when the first view is only a spinner, because the QR dialog can appear behind or after that waiting view.

- Send the captured QR image itself in the message that asks for the scan, with the expiry warning, and never promise the image in a message that does not carry it. Add the direct phone browser route in that same message when the wallet app sits on the phone reading the chat.

- Hand the user the direct phone browser route and stop extracting when one continued attempt still shows no QR code and no pairing link.

## Scan from inside the wallet app

- Ask the user to open the wallet app itself and scan the QR code with the scan function inside that app.

- Tell the user not to tap a wallet name in the wallet list on the site because tapping a name and then cancelling it produces a Connection failed error.

- Wait for the site to show a live connected session before moving on to the task itself.

## Use the pairing link when scanning fails

- Offer the copy pairing link option when the QR scan does not work and ask the user to open that link in the wallet app.

- Refresh the QR code once and retry the scan from inside the wallet app before trying a different route.

- Stop after the pairing link also fails and report the exact step that failed instead of repeating the same attempt.

## Verify the connection before acting

- Verify the live session and the connected wallet address from the live connection before any trade or signed action.

- Check the result of each action in its order or transaction history rather than from a dashboard balance alone.

- Disconnect and reconnect again when the connected wallet is not the wallet the task needs.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Reconnect from the phone where the wallet app is already logged in when the browser session keeps expiring.

- Start the daily task only after the live session and wallet are verified so a trade is never attempted on a dead session.
