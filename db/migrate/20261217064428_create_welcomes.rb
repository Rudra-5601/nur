class CreateWelcomes < ActiveRecord::Migration[8.1]
  def change
    create_table :welcomes do |t|
      t.string :Name
      t.string :Last_name
      t.string :Email
      t.string :Number
      t.string :Education
      t.text :Description
      t.date :Date

      t.timestamps
    end
  end
end
