class Contact < ApplicationRecord
  has_many :special_dates, dependent: :destroy

  has_many :contact_interests, dependent: :destroy
  has_many :interests, throught: :contact_interests

  has_many :contact_common_dates, dependent: :destroy
  has_many :common_dates, throught: :contact_common_dates
end
