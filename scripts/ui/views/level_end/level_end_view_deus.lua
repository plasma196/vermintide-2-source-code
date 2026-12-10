LevelEndViewDeus = class(LevelEndViewDeus, LevelEndView)

function LevelEndViewDeus:start()
	LevelEndViewDeus.super.start(self)
	self._start_music_event = self.game_won and "Play_won_music_morris" or "Play_lost_music_morris"
	self._stop_music_event = self.game_won and "Stop_won_music_morris" or "Stop_lost_music_morris"
end


function LevelEndViewDeus:_setup_pages_victory(rewards)
	local end_of_level_rewards = rewards.end_of_level_rewards
	local chest = end_of_level_rewards.chest
	local index_by_state_name
	if chest then
		index_by_state_name = {
			
			EndViewStateParading = 1,
			EndViewStateSummaryDeus = 2,
			EndViewStateChest = 3,
			EndViewStateScore = 4,
			






		}
	else
		index_by_state_name = {
			
			EndViewStateParading = 1,
			EndViewStateSummaryDeus = 2,
			EndViewStateScore = 3,
			




		}
	end
	return index_by_state_name
end

function LevelEndViewDeus:_setup_pages_defeat(rewards)
	local end_of_level_rewards = rewards.end_of_level_rewards
	local chest = end_of_level_rewards.chest
	local index_by_state_name
	if chest then
		index_by_state_name = {
			EndViewStateSummaryDeus = 1,
			EndViewStateChest = 2,
			EndViewStateScore = 3,
		}
	else
		index_by_state_name = {
			EndViewStateSummaryDeus = 1,
			EndViewStateScore = 2,
		}
	end
	return index_by_state_name
end
