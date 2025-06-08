class ChatMessagesController < ApplicationController
  before_action :set_chat_room, only: %i[ new create ]

  def new
    @chat_message = @chat_room.chat_messages.new
    @chat_message.user = Current.user
  end

  def create
    @chat_message = @chat_room.chat_messages.new(chat_message_params)
    @chat_message.user = Current.user
    @chat_message.save

    respond_to do |format|
      format.html { redirect_to @chat_room, notice: "Message sent successfully." }
      format.turbo_stream { render turbo_stream: turbo_stream.append("messages", @chat_message) }
    end
  end

  private
    def set_chat_room
      @chat_room = ChatRoom.find(params[:chat_room_id])
    end

    def chat_message_params
      params.require(:chat_message).permit(:content)
    end
end
