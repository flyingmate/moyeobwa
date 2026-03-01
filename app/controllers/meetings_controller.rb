class MeetingsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]

  def index
    @categories = Category.all
    @meetings = Meeting.includes(:category, :attendances).order(date: :asc)
    @meetings = @meetings.where(category_id: params[:category_id]) if params[:category_id].present?
    @meetings = @meetings.where("title LIKE ? OR description LIKE ?", "%#{params[:q]}%", "%#{params[:q]}%") if params[:q].present?
  end

  def show
    @meeting = Meeting.find(params[:id])
  end

  def new
    @meeting = Meeting.new
  end

  def create
    @meeting = Current.user.meetings.new(meeting_params)

    if @meeting.save
      redirect_to @meeting
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @meeting = Current.user.meetings.find(params[:id])
  end

  def update
    @meeting = Current.user.meetings.find(params[:id])

    if @meeting.update(meeting_params)
      redirect_to @meeting
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @meeting = Current.user.meetings.find(params[:id])
    @meeting.destroy
    redirect_to meetings_path
  end

  private

  def meeting_params
    params.require(:meeting).permit(:title, :description, :date, :location, :max_participants, :category_id, :image)
  end
end
