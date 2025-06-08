class ChatMessagesController < ApplicationController
  before_action :set_chat_room, only: %i[ new create ]

  def new
    @chat_message = @chat_room.chat_messages.new
    @chat_message.user = Current.user
  end

  def create
    @chat_message = @chat_room.chat_messages.new(chat_message_params)
    @chat_message.user = Current.user

    respond_to do |format|
      if @chat_message.save
        format.html { redirect_to @chat_room, notice: "Message was successfully created." }
        format.json { render :show, status: :created, location: @chat_message }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @chat_message.errors, status: :unprocessable_entity }
      end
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
