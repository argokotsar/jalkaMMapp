class TournamentStandings
  def self.group_winners
    League::GROUPS.filter_map { |group| GroupStandings.new(group).rows.first&.team }
  end

  def self.group_runners_up
    League::GROUPS.filter_map { |group| GroupStandings.new(group).rows.second&.team }
  end

  def self.third_place_qualifiers
    League::GROUPS.filter_map { |group| GroupStandings.new(group).third_place }
      .sort_by { |row| [ -row.points, -row.goal_difference, -row.goals_for, row.team.name ] }
      .first(8)
      .map(&:team)
  end

  def self.group_positions
    League::GROUPS.to_h do |group|
      [ group, GroupStandings.new(group).rows.map(&:team) ]
    end
  end
end
