class CreateRoles < ActiveRecord::Migration[8.0]
  def change
    create_table :roles do |t|
      t.string :name
      t.string :location
      t.string :department

      t.timestamps
    end
  end
end
