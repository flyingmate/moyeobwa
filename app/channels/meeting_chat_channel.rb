class MeetingChatChannel < ApplicationCable::Channel
  def subscribed
    meeting = Meeting.find(params[:meeting_id])
    stream_for meeting
  end
end
