class CreateChatRooms < ActiveRecord::Migration[8.0]
  def change
    create_table :chat_rooms do |t|
      t.string :message_of_the_day

      t.timestamps
    end
  end
end
