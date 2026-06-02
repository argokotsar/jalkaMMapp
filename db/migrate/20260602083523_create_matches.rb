class CreateMatches < ActiveRecord::Migration[8.1]
  def change
    create_table :matches do |t|
      t.integer :fifa_number, null: false
      t.string :stage, null: false
      t.string :group_label
      t.datetime :kickoff_at
      t.string :venue
      t.string :home_slot
      t.string :away_slot
      t.references :home_team, null: true, foreign_key: { to_table: :teams }
      t.references :away_team, null: true, foreign_key: { to_table: :teams }

      t.timestamps
    end

    add_index :matches, :fifa_number, unique: true
    add_index :matches, [ :stage, :kickoff_at ]
  end
end
