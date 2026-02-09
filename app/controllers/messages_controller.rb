class MessagesController < ApplicationController
  def index
    @messages = Message.order(created_at: :asc)
    @message = Message.new
  end

  def create
    @message = Message.new(message_params)

    if @message.save
      ActionCable.server.broadcast(
        "chat",
        {
          content: @message.content,
          time: @message.created_at.strftime("%H:%M:%S")
        }
      )
      
      redirect_to root_path
    else
      @messages = Message.order(created_at: :asc)
      render :index, status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
