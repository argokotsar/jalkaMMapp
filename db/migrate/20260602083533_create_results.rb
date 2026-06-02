class CreateResults < ActiveRecord::Migration[8.1]
  def change
    create_table :results do |t|
      t.references :match, null: false, foreign_key: true, index: { unique: true }
      t.integer :home_score
      t.integer :away_score
      t.references :winner, null: true, foreign_key: { to_table: :teams }
      t.string :win_method, null: false, default: "regular_time"
      t.boolean :final, null: false, default: false
      t.string :source, null: false, default: "manual"

      t.timestamps
    end
  end
end
