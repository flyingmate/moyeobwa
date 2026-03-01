class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :meetings, dependent: :destroy
  has_many :attendances, dependent: :destroy
  has_many :attended_meetings, through: :attendances, source: :meeting
  has_many :likes, dependent: :destroy
  has_many :liked_meetings, through: :likes, source: :meeting
  has_many :messages, dependent: :destroy
  has_many :comments, dependent: :destroy

  has_one_attached :avatar

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
