class AddPlaceOfLivingToContacts < ActiveRecord::Migration[8.1]
  def change
    add_column :contacts, :place_of_living, :string
  end
end
