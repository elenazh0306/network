class AddPlaceOfBirthToContacts < ActiveRecord::Migration[8.1]
  def change
    add_column :contacts, :place_of_birth, :string
  end
end
