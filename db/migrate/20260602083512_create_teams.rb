class CreateTeams < ActiveRecord::Migration[8.1]
  def change
    create_table :teams do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.string :group_label, null: false

      t.timestamps
    end

    add_index :teams, :code, unique: true
    add_index :teams, [ :group_label, :name ]
  end
end
