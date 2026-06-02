admin = User.find_or_create_by!(email: "admin@example.com") do |user|
  user.name = "Admin"
  user.admin = true
end

league = League.find_or_create_by!(name: "Sõprade MM 2026") do |record|
  record.lock_at = Time.zone.parse("2026-06-11 19:00")
end
league.memberships.find_or_create_by!(user: admin) { |membership| membership.role = "admin" }
PredictionSet.find_or_create_by!(user: admin, league:)

League::GROUPS.each do |group|
  4.times do |index|
    slot = index + 1
    Team.find_or_create_by!(code: "#{group}#{slot}") do |team|
      team.name = "Group #{group} Team #{slot}"
      team.group_label = group
    end
  end
end

match_number = 1
base_time = Time.zone.parse("2026-06-11 19:00")

League::GROUPS.each_with_index do |group, group_index|
  teams = Team.by_group(group).to_a
  pairings = [ [ 0, 1 ], [ 2, 3 ], [ 0, 2 ], [ 1, 3 ], [ 0, 3 ], [ 1, 2 ] ]

  pairings.each_with_index do |(home_index, away_index), index|
    Match.find_or_create_by!(fifa_number: match_number) do |match|
      match.stage = "group"
      match.group_label = group
      match.kickoff_at = base_time + (group_index * 6 + index).days
      match.venue = "TBD"
      match.home_team = teams[home_index]
      match.away_team = teams[away_index]
      match.home_slot = "#{group}#{home_index + 1}"
      match.away_slot = "#{group}#{away_index + 1}"
    end
    match_number += 1
  end
end

{
  "r32" => 16,
  "r16" => 8,
  "quarterfinal" => 4,
  "semifinal" => 2,
  "third_place" => 1,
  "final" => 1
}.each do |stage, count|
  count.times do |index|
    Match.find_or_create_by!(fifa_number: match_number) do |match|
      match.stage = stage
      match.kickoff_at = base_time + (match_number - 1).days
      match.venue = "TBD"
      match.home_slot = "#{stage.upcase} #{index + 1} home"
      match.away_slot = "#{stage.upcase} #{index + 1} away"
    end
    match_number += 1
  end
end
