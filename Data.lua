local MM = _G.MacroMaker

MM.commandCategories = {
    {
        name = "Display",
        entries = {
            { token = "#showtooltip", label = "Spell tooltip", hint = "Select this command, then click a spell.", spellPicker = true },
            { token = "#show", label = "Spell icon", hint = "Select this command, then click a spell.", spellPicker = true },
        },
    },
    {
        name = "Spells & Items",
        entries = {
            { token = "/cast", label = "Cast spell", conditions = true, spellPicker = true, hint = "Select this command, then click a spell." },
            { token = "/castsequence", label = "Cast sequence", placeholder = "reset=target/10 Spell 1, Spell 2", conditions = true },
            { token = "/castrandom", label = "Random spell", placeholder = "Spell 1, Spell 2", conditions = true },
            { token = "/use", label = "Use item", placeholder = "Item name or slot", conditions = true },
            { token = "/userandom", label = "Random item", placeholder = "Item 1, Item 2", conditions = true },
            { token = "/equip", label = "Equip item", placeholder = "Item name", conditions = true },
            { token = "/equipslot", label = "Equip in slot", placeholder = "Slot Item name", conditions = true },
            { token = "/equipset", label = "Equipment set", placeholder = "Set name", conditions = true },
        },
    },
    {
        name = "Combat & Status",
        entries = {
            { token = "/cast", label = "Check and switch stance", builder = "stance", spellPicker = true, hint = "Detects the stance number from the spell selected next." },
            { token = "/startattack", label = "Start auto attack", conditions = true },
            { token = "/stopattack", label = "Stop auto attack", conditions = true },
            { token = "/stopcasting", label = "Stop casting", conditions = true },
            { token = "/stopmacro", label = "Stop macro here", conditions = true },
            { token = "/cancelaura", label = "Cancel aura", conditions = true, spellPicker = true, hint = "Select this command, then click the aura spell." },
            { token = "/cancelform", label = "Cancel form", conditions = true },
            { token = "/dismount", label = "Dismount", conditions = true },
        },
    },
    {
        name = "Target & Focus",
        entries = {
            { token = "/assist", label = "Assist target", placeholder = "Unit name", conditions = true },
            { token = "/target", label = "Select target", placeholder = "Name", conditions = true },
            { token = "/targetexact", label = "Target exact name", placeholder = "Exact name", conditions = true },
            { token = "/targetenemy", label = "Next enemy", conditions = true },
            { token = "/targetfriend", label = "Next friendly unit", conditions = true },
            { token = "/targetenemyplayer", label = "Next enemy player", conditions = true },
            { token = "/targetfriendplayer", label = "Next friendly player", conditions = true },
            { token = "/targetlasttarget", label = "Last target", conditions = true },
            { token = "/targetlastenemy", label = "Last enemy", conditions = true },
            { token = "/targetlastfriend", label = "Last friendly unit", conditions = true },
            { token = "/targetparty", label = "Next party target", conditions = true },
            { token = "/targetraid", label = "Next raid target", conditions = true },
            { token = "/focus", label = "Set focus", conditions = true },
            { token = "/clearfocus", label = "Clear focus", conditions = true },
            { token = "/cleartarget", label = "Clear target", conditions = true },
        },
    },
    {
        name = "Pet",
        entries = {
            { token = "/petattack", label = "Pet attack", conditions = true },
            { token = "/petfollow", label = "Pet follow", conditions = true },
            { token = "/petstay", label = "Pet stay", conditions = true },
            { token = "/petpassive", label = "Pet passive", conditions = true },
            { token = "/petdefensive", label = "Pet defensive", conditions = true },
            { token = "/petaggressive", label = "Pet aggressive", conditions = true },
            { token = "/petautocaston", label = "Enable autocast", placeholder = "Pet ability", conditions = true },
            { token = "/petautocastoff", label = "Disable autocast", placeholder = "Pet ability", conditions = true },
        },
    },
    {
        name = "Action Bars & UI",
        entries = {
            { token = "/click", label = "Click button", placeholder = "FrameName", conditions = true },
            { token = "/changeactionbar", label = "Change action bar", placeholder = "1-6", conditions = true },
            { token = "/swapactionbar", label = "Swap action bars", placeholder = "1 2", conditions = true },
            { token = "/usetalents", label = "Talent specialization", placeholder = "1 or 2", conditions = true },
        },
    },
    {
        name = "Chat & Advanced",
        entries = {
            { token = "/s", label = "Say", placeholder = "Message" },
            { token = "/y", label = "Yell", placeholder = "Message" },
            { token = "/w", label = "Whisper", placeholder = "Name Message" },
            { token = "/p", label = "Party", placeholder = "Message" },
            { token = "/raid", label = "Raid", placeholder = "Message" },
            { token = "/rw", label = "Raid warning", placeholder = "Message" },
            { token = "/g", label = "Guild", placeholder = "Message" },
            { token = "/emote", label = "Emote", placeholder = "Text" },
            { token = "/run", label = "Run Lua", placeholder = "Lua code (does not bypass restrictions)" },
            { token = "/console", label = "Console command", placeholder = "CVar Value" },
            { token = "/custom", label = "Custom slash command", placeholder = "/command arguments", raw = true },
        },
    },
}

MM.targets = {
    { token = "@mouseover", label = "Mouseover" },
    { token = "@target", label = "Target" },
    { token = "@focus", label = "Focus" },
    { token = "@player", label = "Player" },
    { token = "@pet", label = "Pet" },
    { token = "@targettarget", label = "Target of target" },
    { token = "@party1", label = "Party member 1" },
    { token = "@raid1", label = "Raid member 1" },
    { token = "@arena1", label = "Arena opponent 1" },
    { token = "@cursor", label = "Cursor position (Ascension)" },
}

MM.conditions = {
    { token = "help", label = "friendly" }, { token = "harm", label = "hostile" },
    { token = "exists", label = "exists" }, { token = "dead", label = "dead" },
    { token = "nodead", label = "alive" }, { token = "combat", label = "in combat" },
    { token = "nocombat", label = "out of combat" }, { token = "mod:shift", label = "Shift" },
    { token = "mod:ctrl", label = "Ctrl" }, { token = "mod:alt", label = "Alt" },
    { token = "nomod", label = "no modifier" }, { token = "stealth", label = "stealthed" },
    { token = "mounted", label = "mounted" }, { token = "flying", label = "flying" },
    { token = "flyable", label = "flyable" }, { token = "swimming", label = "swimming" },
    { token = "indoors", label = "indoors" }, { token = "outdoors", label = "outdoors" },
    { token = "group", label = "in group" }, { token = "nogroup", label = "not grouped" },
    { token = "party", label = "party" }, { token = "raid", label = "raid" },
    { token = "pet", label = "pet active" }, { token = "stance:1", label = "in form/stance 1" },
    { token = "nostance:1", label = "not in form/stance 1" },
    { token = "spec:1", label = "specialization 1" }, { token = "spec:2", label = "specialization 2" },
    { token = "channeling", label = "channeling" }, { token = "vehicleui", label = "vehicle UI" },
}

MM.templates = {
    { name = "Switch stance + ability", body = "#showtooltip\n/cast [stance:1] ABILITY; STANCE" },
    { name = "Show current stance ID", body = "/run print(\"Macro stance:\", GetShapeshiftForm(true) or 0)" },
    { name = "Mouseover heal", body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] SPELL" },
    { name = "Focus interrupt", body = "#showtooltip\n/cast [@focus,harm,nodead][] SPELL" },
    { name = "Modifier: Focus / Target", body = "#showtooltip\n/cast [mod:shift,@focus,harm,nodead][] SPELL" },
    { name = "Ground spell at cursor", body = "#showtooltip\n/cast [@cursor] SPELL" },
    { name = "Cast sequence", body = "#showtooltip\n/castsequence reset=target/10 SPELL 1, SPELL 2" },
    { name = "Attack + ability", body = "#showtooltip\n/startattack\n/cast ABILITY" },
    { name = "Trinkets + Cooldown", body = "#showtooltip\n/use 13\n/use 14\n/cast COOLDOWN" },
    { name = "Heal/Damage", body = "#showtooltip\n/cast [help,nodead] HEAL; [harm,nodead] DAMAGE" },
}
