class Category < ApplicationRecord
  has_many :meetings

  validates :name, presence: true, uniqueness: true
end
