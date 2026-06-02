class GroupStandings
  Row = Data.define(:team, :played, :points, :goal_difference, :goals_for)

  def initialize(group_label)
    @group_label = group_label
  end

  def rows
    table.values.sort_by { |row| [ -row.points, -row.goal_difference, -row.goals_for, row.team.name ] }
  end

  def qualifiers
    rows.first(2)
  end

  def third_place
    rows[2]
  end

  private
    attr_reader :group_label

    def table
      teams.index_with { |team| Row.new(team:, played: 0, points: 0, goal_difference: 0, goals_for: 0) }.tap do |table|
        matches.each do |match|
          result = match.result
          next unless result&.final? && match.home_team && match.away_team

          apply_result table, match.home_team, result.home_score, result.away_score
          apply_result table, match.away_team, result.away_score, result.home_score
        end
      end
    end

    def apply_result(table, team, goals_for, goals_against)
      row = table[team]
      points = goals_for > goals_against ? 3 : goals_for == goals_against ? 1 : 0

      table[team] = Row.new(
        team:,
        played: row.played + 1,
        points: row.points + points,
        goal_difference: row.goal_difference + goals_for - goals_against,
        goals_for: row.goals_for + goals_for
      )
    end

    def teams
      Team.by_group(group_label)
    end

    def matches
      Match.group_stage.where(group_label:).includes(:result, :home_team, :away_team)
    end
end
