class CreateChampionPredictions < ActiveRecord::Migration[8.1]
  def change
    create_table :champion_predictions do |t|
      t.references :prediction_set, null: false, foreign_key: true, index: { unique: true }
      t.references :team, null: false, foreign_key: true

      t.timestamps
    end
  end
end
