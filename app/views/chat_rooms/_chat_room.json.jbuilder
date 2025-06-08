json.extract! chat_room, :id, :message_of_the_day, :created_at, :updated_at
json.url chat_room_url(chat_room, format: :json)
