class CreateKnockoutPredictions < ActiveRecord::Migration[8.1]
  def change
    create_table :knockout_predictions do |t|
      t.references :prediction_set, null: false, foreign_key: true
      t.references :match, null: false, foreign_key: true
      t.references :winner, null: false, foreign_key: { to_table: :teams }
      t.string :win_method

      t.timestamps
    end

    add_index :knockout_predictions, [ :prediction_set_id, :match_id ], unique: true
  end
end
