class LikesController < ApplicationController
  def index
    @meetings = Current.user.liked_meetings.order(created_at: :desc)
  end

  def create
    @meeting = Meeting.find(params[:meeting_id])
    Current.user.likes.find_or_create_by(meeting: @meeting)
    redirect_to @meeting
  end

  def destroy
    @meeting = Meeting.find(params[:meeting_id])
    Current.user.likes.find_by(meeting: @meeting)&.destroy
    redirect_to @meeting
  end
end
