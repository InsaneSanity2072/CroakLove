local tree = require "core.npc.DialogueTree"
return {
	[hash("npc1")] = {
		name = "npc1",
		portrait = "npc1_dialog",
		dialog  = tree.npc1
	},
	[hash("npc2")] = {
		name = "npc2",
		portrait = "npc2_dialog",
		dialog = tree.npc2
	}
}