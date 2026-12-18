class Contact < ApplicationRecord
  has_many :special_dates, dependent: :destroy

  has_many :contact_interests, dependent: :destroy
  has_many :interests, through: :contact_interests

  has_many :contact_common_dates, dependent: :destroy
  has_many :common_dates, through: :contact_common_dates

  validates :name, presence: true
end
