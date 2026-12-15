class CreateContactCommonDates < ActiveRecord::Migration[8.1]
  def change
    create_table :contact_common_dates do |t|
      t.references :contact, null: false, foreign_key: true
      t.references :common_date, null: false, foreign_key: true

      t.timestamps
    end
  end
end
