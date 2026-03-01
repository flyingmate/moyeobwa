class Meeting < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :user, optional: true
  has_many :attendances, dependent: :destroy
  has_many :attendees, through: :attendances, source: :user
  has_many :likes, dependent: :destroy
  has_many :messages, dependent: :destroy
  has_many :comments, dependent: :destroy

  has_one_attached :image

  validates :title, presence: true
  validates :max_participants, numericality: { greater_than_or_equal_to: 1 }, allow_nil: true
end
