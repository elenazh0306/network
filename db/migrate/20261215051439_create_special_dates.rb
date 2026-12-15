class CreateSpecialDates < ActiveRecord::Migration[8.1]
  def change
    create_table :special_dates do |t|
      t.string :name
      t.date :date
      t.references :contact, null: false, foreign_key: true

      t.timestamps
    end
  end
end
