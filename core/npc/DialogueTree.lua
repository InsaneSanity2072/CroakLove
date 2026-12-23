local M = {}

M.npc1 = {
	startDi = {
		lines = {
			{speaker = "player", text = "Сколько с меня?"},
			{speaker = "npc", text = "67 центов"},
			{speaker = "player", text = "А за бензин?"},
			{speaker = "npc", text = "Вас там поди тоже дождями залило"},
			{speaker = "player", text = "Там, по твоему, это где?"},
			{speaker = "npc", text = "Ну, судя по номерам, так вы из Далоса"},
		},
		choices = {
			{text = "Да, все так же, льет не прекращая", next = "friendly"},
			{text = "Я из России", next = "confused"},
			{text = "А твое какое дело, дружок?", next = "angry"}
		}
	},
	friendly = {
		lines = {
				{speaker = "npc", text = "Ну удачи вам тогда справится"}
		}
	},
	confused = {
		lines = {
			{speaker = "npc", text = "А машина?"}
		}
	},
	angry = {
		lines = {
			{speaker = "npc", text = "Да яж просто спросил"}
		},
	},
}
M.npc2 = {
	startDi = {
		lines = {
			{speaker = "npc", text = "я однажды торт"},
			{speaker = "player", text = "=добра и позитива="}
		}
	}
}
return M