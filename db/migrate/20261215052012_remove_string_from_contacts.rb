class RemoveStringFromContacts < ActiveRecord::Migration[8.1]
  def change
    remove_column :contacts, :string, :string
  end
end
