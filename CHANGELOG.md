# What is new in NovaWeb

The newest version is first. The Beta and the emulator share a version: the Beta is written "1.02", the emulator "1.0.2".

## Beta 1.02 / emulator 1.0.2 (31 December 2026)

**A second screen.** NovaWeb can open a second window for a second monitor. The main window keeps the bars; the second window is a workspace of your own, with its own layouts and its own skin.

- Open it from **Second screen** in the Menu. Choose a starting point: Mix desk, Classic view, Receivers, Meters or a blank workspace.
- Everything in it is live and works. Each change goes through the main window's safety checks and counts on its Verify key.
- One lock for both windows. REC and STOP in the second window work by holding. Questions such as "Turn 48 V on?" appear in the window you tapped.
- It remembers its monitor and reopens at the next start.

**Sound reports follow the Nova's folders.** One report for each folder on the recorder. Change folder on the Nova and NovaWeb shows that folder's report.

- NovaWeb follows the Nova's own take list: takes it did not see recorded are brought in, and a note changed on the Nova changes in the report.
- When NovaWeb cannot be sure a folder is the same shoot as an earlier report (after a card is formatted, for example), it asks "Is this the same shoot?" rather than guess. Nothing is written into an earlier report until you answer.
- Nothing you typed is thrown away: an edit the Nova does not have stays, marked; a take removed on the Nova stays in the report, marked.
- PDF, CSV and file names carry the folder name.

**Adding modules is easier.** The Add list is in two steps: tap a category, then a tile with a small picture. Suggested and Recently added are at the top. Meters and Output meters can show exactly the tracks and outputs you pick.

**REC and STOP are tied to the take.** If the recorder starts or stops by itself while you are holding REC or STOP, NovaWeb does not send the command and tells you, so a STOP meant for one take cannot land on the next.

**Also**
- A locked NovaWeb now says "Controls locked" on the transport tile instead of "REC / STOP are off".
- Save locally (offered when logs cannot upload) includes the note you typed.
- The Windows installer uses one Start menu group, "NovaWeb Beta", and removes older guides when it updates.
- A new overview video (What's New?).
- First experimental Linux build.
- First experimental Mac build (added 1 January 2027): Intel and Apple Silicon. Tested against a simulated port only; not yet tried on a real recorder.

**Known limits**
- After formatting or swapping a card, use a fresh folder name before recording the same scene and take numbers again. NovaWeb may otherwise continue the earlier report.
- Touch on a second monitor has not been tested yet.
- Not in the second window yet: the MP3 recorder, RX-8 modules and the app's full pages.
- Linux: changing settings and REC / STOP have not been tried on a real recorder.
- Mac: nothing has been tried on a real recorder yet.

## Beta 1.01 / emulator 1.0.1 (22 December 2026)

- **Upload Logs** replaces the old log buttons. If the logs cannot upload, NovaWeb says so and offers **Save locally**.
- **The Menu is in sections** and lists only what is not already on your bars: Recorder (the Nova's pages) and NovaWeb (the app's own things), with "On your bars" at the bottom so anything can always be reached.
- **Top & side bar** in the layout editor is now a clear labelled button. Every bar button can be moved, removed or put on the other bar.
- **The Lock key stands out**: a filled key that reads LOCKED, placed above the Menu.
- Feedback is on the side bar again.
- An overview video (What's New?) that tours the app.
- Updating from Beta 1.0 keeps your settings, layouts and logs.

## Beta 1.0 (21 December 2026)

The first version for testers with their own recorders.

- **Starts and connects by itself.** NovaWeb listens on each USB serial port without sending anything, and connects where it hears a Nova.
- **Changes and transport are on.** Record enables, names, routing, inputs, scene and take, notes, and REC / STOP by holding.
- **Quick editing.** Tap as fast as you like: NovaWeb queues the changes and sends them to the Nova at the rate it accepts.
- **Verify.** Some settings the Nova confirms at once. For the rest, press Verify and NovaWeb re-reads the Nova and tells you, change by change, what was confirmed.
- **Unproven settings.** Settings not yet tested on a recorder like yours are not changed until you allow it, with a list of exactly which ones.
- **Read only** with one tap, and one tap back. A problem on the link never ends your session: at worst NovaWeb goes to Read only.
- **Both bars are yours to arrange**, with an Add button for every page, action and system button.
- **Logs and feedback** built in. Sound reports stay on your computer.

## Earlier

Versions 0.1 to 0.7.12 were emulator-only releases (a simulated Nova) and private hardware test builds.
