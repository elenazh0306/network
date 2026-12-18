class AddMeansOfContactToContacts < ActiveRecord::Migration[8.1]
  def change
    add_column :contacts, :means_of_contact, :string
  end
end
