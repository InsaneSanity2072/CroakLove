local M = {}

M.npc1 = {
	startDi = {
		lines = {
			{speaker = "npc", text = "Hi there!"},
			{speaker = "npc", text = "My name is Green Frog."},
			{speaker = "npc", text = "The weather is nice, isn't it?"},
		},
		choices = {
			{text = "Yeah, it sure is!", next = "friendly"},
			{text = "I don't know...", next = "confused"},
			{text = "Can we talk about something else?", next = "angry"}
		}
	},
	friendly = {
		lines = {
				{speaker = "npc", text = "Let's have a walk!"}
		}
	},
	confused = {
		lines = {
			{speaker = "npc", text = "Oh, well, maybe not then."}
		}
	},
	angry = {
		lines = {
			{speaker = "npc", text = "...yeah, sure, but not now."}
		},
	},
}
M.npc2 = {
	startDi = {
		lines = {
			{speaker = "npc", text = "Hi there!"},
			{speaker = "player", text = "Hi!"}
		}
	}
}
return M