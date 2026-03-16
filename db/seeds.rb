# Clear existing data
Task.destroy_all
List.destroy_all
Board.destroy_all
User.destroy_all

# Create a user
user = User.create!(
  email: "andrea@test.com",
  password: "password123"
)

# Create a board
board = Board.create!(
  title: "Birthday Party",
  user: user
)

# Create lists
not_started = List.create!(title: "Not Started", position: 1, board: board)
doing_now   = List.create!(title: "Doing Now",   position: 2, board: board)
finished    = List.create!(title: "Finished",    position: 3, board: board)

# Create tasks
Task.create!(title: "Book a venue",     position: 1, completed: false, list: not_started)
Task.create!(title: "Order a cake",     position: 2, completed: false, list: not_started)
Task.create!(title: "Make guest list",  position: 1, completed: false, list: doing_now)
Task.create!(title: "Pick a date",      position: 1, completed: true,  list: finished)

puts "Seed data created!"
