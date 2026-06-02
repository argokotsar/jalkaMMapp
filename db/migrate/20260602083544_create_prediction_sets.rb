class CreatePredictionSets < ActiveRecord::Migration[8.1]
  def change
    create_table :prediction_sets do |t|
      t.references :user, null: false, foreign_key: true
      t.references :league, null: false, foreign_key: true

      t.timestamps
    end

    add_index :prediction_sets, [ :user_id, :league_id ], unique: true
  end
end
