class AddLinkedinToContacts < ActiveRecord::Migration[8.1]
  def change
    add_column :contacts, :linkedin, :string
  end
end
