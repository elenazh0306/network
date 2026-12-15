class CreateContacts < ActiveRecord::Migration[8.1]
  def change
    create_table :contacts do |t|
      t.string :name
      t.string :company
      t.string :job_position
      t.string :string
      t.text :comments

      t.timestamps
    end
  end
end
