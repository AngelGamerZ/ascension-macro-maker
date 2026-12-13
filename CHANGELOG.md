# Changelog

All notable changes to MacroMaker are documented here.

## 0.4.2 - 2026-12-13

- Place the MacroMaker button in an available row inside the classic Escape menu without resizing it or moving other buttons.
- If no row fits, use /mmaker or /macromaker. Native Ascension menu registration is unchanged.

## 0.4.1 - 2026-12-13

- Fixed the classic Escape menu fallback so MacroMaker never resizes the shared menu. The button sits alongside Return to Game instead.
- Kept the native Ascension Escape menu integration unchanged.

## 0.4.0 — 2026-07-20

- Added automatic language selection based on the World of Warcraft client locale.
- Added complete German (`deDE`) localization for the interface, command catalog, templates, tooltips, dialogs, and status messages.
- Kept English as the default language for `enUS`, `enGB`, and every unsupported or unavailable locale.
- Added localized German addon notes to the TOC metadata.
- Kept macro commands, conditionals, and dynamically read spell names compatible with the active client.
- Fixed the remaining mixed-language macro save confirmation.

## 0.3.0 — 2026-07-19

- Translated the complete in-game interface, command catalog, templates, tooltips, validation messages, and addon metadata into English.
- Rewrote the README as public GitHub documentation with installation, usage, compatibility, packaging, limitations, references, and a manual test checklist.
- Converted the full release history to English.
- Prepared an English GitHub release package and release notes.

## 0.2.2 — 2026-07-19

- Added independent search text for the Functions, Abilities, and Templates tabs.
- Preserved each tab's most recent search when switching between tabs.
- Made the first selected ability automatically fill an empty macro-name field.
- Made automatic names truncate safely at the 16-character limit without splitting UTF-8 characters.
- Updated name validation to count UTF-8 characters correctly.

## 0.2.1 — 2026-07-19

- Replaced the Escape-menu integration with Ascension's native `EscapeMenu:AddButton` API.
- Registered MacroMaker in the AddOns section alongside ElvUI and MoveAnything.
- Added registration attempts during UI initialization and again at `PLAYER_LOGIN`.
- Retained the classic Blizzard Game Menu integration as a fallback for unmodified 3.3.5a clients.

## 0.2.0 — 2026-07-19

- Added a two-step workflow that combines a spell-aware command with the next selected ability.
- Changed ability clicks so they generate a default `/cast` only when no command is pending.
- Added the new workflow to Cast, Show Tooltip, Show Icon, Cancel Aura, and Stance Change commands.
- Added automatic stance-number detection using the client's stance bar, matching spell ID, name, and icon.
- Added a visible status indicator for the currently pending command.

## 0.1.4 — 2026-07-19

- Moved the MacroMaker entry to the bottom of the Escape menu.
- Accounted for existing custom buttons such as ElvUI and MoveAnything when positioning the entry.
- Added a second layout check after the Escape menu is fully shown.
- Removed the earlier placement directly below Macros to avoid conflicts with Ascension's menu.

## 0.1.3 — 2026-07-19

- Added a dedicated `[nostance:N]` stance-check and stance-change builder.
- Added a template for changing stance before using an ability.
- Updated the Escape-menu layout code to recognize Ascension's additional AddOns button.
- Dynamically repositioned buttons inserted directly below Macros.

## 0.1.2 — 2026-07-19

- Added a MacroMaker button directly below Macros in the classic Escape menu.
- Adjusted following buttons and the menu height automatically.
- Added drag-and-drop from the saved-macro list to action bars.
- Added drag guidance and combat-lockdown handling.

## 0.1.1 — 2026-07-19

- Fixed macro creation on Ascension by passing the numeric 3.3.5a macro-icon index expected by `CreateMacro`.
- Resolved the default icon through the legacy macro-icon API.
- Improved handling of the returned macro index after creation or renaming.

## 0.1.0 — 2026-07-19

- Published the first Ascension WoW 3.3.5a version.
- Added macro management, a command browser, a dynamic spellbook, search, conditionals, and templates.
- Added the direct text editor with 511-byte and 255-byte validation modes.
- Added combat-lockdown save queuing and client-truncation detection.
