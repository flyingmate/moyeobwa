class Attendance < ApplicationRecord
  belongs_to :user
  belongs_to :meeting

  validates :user_id, uniqueness: { scope: :meeting_id }
  validates :status, inclusion: { in: %w[pending approved rejected] }
end
