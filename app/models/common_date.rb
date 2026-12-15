class CommonDate < ApplicationRecord
  has_many :contact_common_dates, dependent: :destroy
  has_many :contacts, throught: :contact_common_dates
end
