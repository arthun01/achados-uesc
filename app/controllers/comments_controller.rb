class CommentsController < ApplicationController
  allow_unauthenticated_access
  rate_limit to: 5, within: 1.minute, by: -> { session[:commenter_token] }, only: :create

  def create
    @publication = Publication.find(params[:publication_id])
    @comment = @publication.comments.build(comment_params)
    @comment.session_hash = Digest::SHA256.hexdigest(session[:commenter_token].to_s)

    if @comment.save
      render turbo_stream: ""
    else
      head :unprocessable_entity
    end
  end

  def destroy
    @publication = Publication.find(params[:publication_id])
    @comment = @publication.comments.find(params[:id])

    expected_hash = Digest::SHA256.hexdigest(session[:commenter_token].to_s)

    if @comment.session_hash == expected_hash
      @comment.destroy
      render turbo_stream: ""
    else
      head :forbidden
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
