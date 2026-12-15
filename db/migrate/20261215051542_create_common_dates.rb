class CreateCommonDates < ActiveRecord::Migration[8.1]
  def change
    create_table :common_dates do |t|
      t.string :name
      t.date :date

      t.timestamps
    end
  end
end
