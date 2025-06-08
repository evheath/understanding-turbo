u1 = User.create!(email_address: 'user1@gmail.com', password: 'password')
u2 = User.create!(email_address: 'user2@gmail.com', password: 'password')
u3 = User.create!(email_address: 'user3@gmail.com', password: 'password')

room1 = ChatRoom.create!(message_of_the_day: 'General discussion room')

room1.chat_messages.create!(content: 'Welcome to the general discussion room!', user: u1)
room1.chat_messages.create!(content: 'Feel free to share your thoughts.', user: u2)
room1.chat_messages.create!(content: 'Let\'s keep the conversation going!', user: u3)
