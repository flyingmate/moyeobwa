class MessagesController < ApplicationController
  def create
    @meeting = Meeting.find(params[:meeting_id])
    @message = @meeting.messages.new(message_params)
    @message.user = Current.user

    if @message.save
      MeetingChatChannel.broadcast_to(@meeting, {
        id: @message.id,
        content: @message.content,
        email: @message.user.email_address,
        initial: @message.user.email_address[0].upcase,
        has_avatar: @message.user.avatar.attached?,
        avatar_url: @message.user.avatar.attached? ? Rails.application.routes.url_helpers.rails_blob_path(@message.user.avatar.variant(resize_to_fill: [100, 100]), only_path: true) : nil,
        created_at: l(@message.created_at, format: :short)
      })
      head :no_content
    else
      head :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
