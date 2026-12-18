class AddFbToContacts < ActiveRecord::Migration[8.1]
  def change
    add_column :contacts, :fb, :string
  end
end
