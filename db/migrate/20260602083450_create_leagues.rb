class CreateLeagues < ActiveRecord::Migration[8.1]
  def change
    create_table :leagues do |t|
      t.string :name, null: false
      t.string :invite_token, null: false
      t.datetime :lock_at

      t.timestamps
    end

    add_index :leagues, :invite_token, unique: true
  end
end
