class HomeController < ApplicationController
  allow_unauthenticated_access

  def index
    @recent_meetings = Meeting.includes(:category, :attendances).order(created_at: :desc).limit(3)
    @categories = Category.left_joins(:meetings).group(:id).select("categories.*, COUNT(meetings.id) AS meetings_count")
  end
end
