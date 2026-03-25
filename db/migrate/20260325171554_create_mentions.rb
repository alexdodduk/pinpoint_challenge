class CreateMentions < ActiveRecord::Migration[8.0]
  def change
    create_table :mentions do |t|
      t.references :skill, null: false, foreign_key: true
      t.references :transcript, null: false, foreign_key: true
      t.string :sentiment
      t.text :excerpt
      t.text :reasoning

      t.timestamps
    end
  end
end
