class CreateScoreEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :score_entries do |t|
      t.references :prediction_set, null: false, foreign_key: true
      t.string :category, null: false
      t.integer :points, null: false, default: 0
      t.jsonb :details, null: false, default: {}

      t.timestamps
    end

    add_index :score_entries, [ :prediction_set_id, :category ]
  end
end
