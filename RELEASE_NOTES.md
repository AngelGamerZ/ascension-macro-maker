# Macro Maker v0.4.0

## Highlights

- Automatically match the MacroMaker interface to the World of Warcraft client language.
- Use the complete interface in German on `deDE` clients or in English on `enUS` and `enGB` clients.
- Fall back safely to English on every unsupported or unavailable locale.
- Build macros through a guided, click-based workflow or edit the macro text directly.
- Browse and search learned abilities using live Ascension spellbook categories.
- Keep separate searches for Functions, Abilities, and Templates.
- Select a spell-dependent function first, then apply it to the next chosen ability.
- Detect stance numbers automatically for stance-switching macro blocks.
- Open Macro Maker from Ascension's Escape menu.
- Drag saved macros directly onto action bars.
- Automatically use the first selected ability as the macro name when the name is empty.
- Keep generated macro commands and conditionals consistent across both languages.
- Insert localized ability names directly from the active client's spellbook.

## Installation

1. Download `MacroMaker-0.4.0.zip`.
2. Extract the `MacroMaker` folder into `Interface/AddOns/`.
3. Restart the client or reload the UI.
4. Open Macro Maker from the Escape menu or with `/macromaker`.

## Compatibility

Macro Maker is designed for Ascension WoW on the World of Warcraft 3.3.5a client. Custom Ascension forms work only when the client exposes them as stances. WoW's protected-action and combat-lockdown rules still apply.

The addon selects German only when the client reports `deDE`. English is used for `enUS`, `enGB`, unsupported locales, and clients that do not report a locale. Reload the UI or restart the client after changing its language.

This release has passed static Lua syntax, localization consistency, and package-structure checks. In-client validation with both German and English Ascension clients is still recommended before relying on it for critical macros.
