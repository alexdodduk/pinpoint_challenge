class CreateSkills < ActiveRecord::Migration[8.0]
  def change
    create_table :skills do |t|
      t.text :description
      t.references :role, null: false, foreign_key: true

      t.timestamps
    end
  end
end
