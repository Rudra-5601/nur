class CreateUnames < ActiveRecord::Migration[8.1]
  def change
    create_table :unames do |t|
      t.string :name
      t.string :content
      t.boolean :type
      t.text :comments

      t.timestamps
    end
  end
end
