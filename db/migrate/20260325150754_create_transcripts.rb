class CreateTranscripts < ActiveRecord::Migration[8.0]
  def change
    create_table :transcripts do |t|
      t.text :body
      t.references :interview, null: false, foreign_key: true

      t.timestamps
    end
  end
end
