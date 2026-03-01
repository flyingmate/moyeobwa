class AttendancesController < ApplicationController
  def create
    @meeting = Meeting.find(params[:meeting_id])
    @attendance = @meeting.attendances.create(user: Current.user)

    broadcast_attendances
    redirect_to @meeting
  end

  def destroy
    @meeting = Meeting.find(params[:meeting_id])
    attendance = @meeting.attendances.find_by(user: Current.user)

    if attendance
      attendance.destroy
      Turbo::StreamsChannel.broadcast_remove_to(@meeting, target: dom_id(attendance))
      broadcast_count
    end

    redirect_to @meeting
  end

  private

  def broadcast_attendances
    Turbo::StreamsChannel.broadcast_append_to(
      @meeting,
      target: "attendances_#{@meeting.id}",
      partial: "attendances/attendance",
      locals: { attendance: @attendance }
    )
    broadcast_count
  end

  def broadcast_count
    Turbo::StreamsChannel.broadcast_update_to(
      @meeting,
      target: "attendance_count_#{@meeting.id}",
      html: @meeting.attendances.count.to_s
    )
  end
end
