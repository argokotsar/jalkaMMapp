class CreateGroupPredictions < ActiveRecord::Migration[8.1]
  def change
    create_table :group_predictions do |t|
      t.references :prediction_set, null: false, foreign_key: true
      t.string :group_label, null: false
      t.jsonb :positions, null: false, default: []
      t.boolean :third_place_qualifier, null: false, default: false

      t.timestamps
    end

    add_index :group_predictions, [ :prediction_set_id, :group_label ], unique: true
  end
end
