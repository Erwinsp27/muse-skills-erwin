# Enhance People Photos Without Changing Faces

## Start with the original pixels

- Treat a request to baguskan, enhance, polish or sharpen a photo of people, especially with words like tanpa mengubah bentuk asli, jangan ubah wajah or jangan di edit, as a pixel preserving edit by default.

- Edit the original pixels with code through `muse.exec`, adjusting brightness, white balance, contrast, saturation, mild denoise and mild sharpening, and keep the original file untouched beside the result.

- Do not use a generative image edit for that first version, because it redraws faces even when the prompt says to keep them unchanged.

- State the tradeoff plainly before or with delivery when the source is blurry, since detail the camera never recorded cannot be sharpened back without inventing it, so the likeness true version stays softer than an AI redraw.

## Check the result before delivery

- Open the original and the result with `muse.read` and compare every face in the frame, not only the person the user named, plus pose, clothing and background shape.

- Check brightness against the original in the same look, and remake a result that came out darker, washed out, hazy or pale faced before sending it, aiming for the balanced middle rather than swinging between extremes.

- Check that the improvement is visible at phone size against the original and against the last version you delivered, in light, colour and detail together rather than contrast alone. Strengthen a result that looks nearly the same before sending it, or say plainly that the classic edit has reached its limit and name the choice that remains, so the user never has to report that nothing changed.

- Give your own honest verdict when the user asks whether it looks good, and name the specific defect you can see instead of asking them to spot it first.

- Say exactly which adjustments you made when you deliver the classic version.

## Use generative face work only as a warned attempt

- Switch to a generative edit only when the user explicitly asks for a face replacement, a sharper AI version or a new scene after hearing that AI redraws every face in the frame and invents detail, so likeness is not guaranteed even with a clear reference photo.

- Treat that explicit AI request as permission for that one photo only, not as a standing preference for later photos. When a new photo arrives with preserve wording such as tanpa mengubah bentuk aslinya and no fresh AI request, start again with the classic pixel edit even if the user chose a flagship style AI version for an earlier photo of themselves, because the current request wording overrides the earlier choice.

- Deliver a classic version you made for this photo and have not sent yet, first or clearly labelled beside any generative attempt the user asked for, instead of sending only the generative image while merely mentioning that the classic version also exists.

- Never claim a generative result is the real person, is the original face, keeps the original shape unchanged, or was not edited, and never announce it as already replaced or fixed, since only the user can judge whether it looks like their family.

- Present each generative result as one attempt for their verdict, and check the eyes and every other person in the frame before sending, because an edit aimed at one face quietly changes the others.

- Compare a requested flagship phone camera style attempt against the version the user just rejected before sending it, and do not claim it is sharper, cleaner or properly edited until that visible difference is there to see. When it still looks much the same, remake it or say so honestly instead of announcing a quality the image does not show.

- Stop after two likeness corrections on the same face and offer the classic version or a clear choice to keep trying, instead of looping through more reference photos and variants unasked.

- Refuse to promise that one named person stays unedited inside a whole image generative edit, and use the classic edit or a masked pixel composite for that request, or say plainly that the generative route cannot guarantee it.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ask for the least compressed original when only a forwarded or screenshot copy is available, since classic enhancement can only work with the detail that copy still holds.

- Send the classic version and one warned generative attempt side by side only when the user wants to compare sharpness against likeness, and label which is which.
