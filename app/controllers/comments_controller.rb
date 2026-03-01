class CommentsController < ApplicationController
  def create
    @meeting = Meeting.find(params[:meeting_id])
    @comment = @meeting.comments.new(comment_params)
    @comment.user = Current.user

    if @comment.save
      Turbo::StreamsChannel.broadcast_append_to(
        @meeting,
        target: "comments_#{@meeting.id}",
        partial: "comments/comment",
        locals: { comment: @comment }
      )
      redirect_to @meeting
    else
      redirect_to @meeting, alert: "댓글을 입력해주세요."
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
