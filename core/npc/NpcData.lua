local tree = require "core.npc.DialogueTree"
return {
	[hash("npc1")] = {
		name = "Purple Frog",
		portrait = "dialogFrogPurple",
		dialog  = tree.npc1
	},
	[hash("npc2")] = {
		name = "Green Frog"",
		portrait = "dialogFrogGreen",
		dialog = tree.npc2
	}
}