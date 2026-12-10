

local daily_quests = {
	name = "achv_menu_daily_category_title",
	quest_type = "daily",
	type = "quest",
	entries = {},
	max_entry_amount = 3,
}

local weekly_quests = {
	name = "achv_menu_weekly_category_title",
	quest_type = "weekly",
	type = "quest",
	entries = {},
	max_entry_amount = 7,
}

local event_quests = {
	name = "achv_menu_event_category_title",
	quest_type = "event",
	entries = {},
	type = "quest",
	max_entry_amount = 1,
}

local quests = {
	name = "achv_menu_quests_category_title",
	type = "quest",
	categories = {
		daily_quests,
		weekly_quests,
		event_quests,
	},
}

return quests
