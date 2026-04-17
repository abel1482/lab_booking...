require_relative 'user'
require_relative 'resource'
require_relative 'booking'

# Create users
user1 = User.new(id: 1, name: "Abel", role: "student")
user2 = User.new(id: 2, name: "John", role: "assistant")

# Create resources
res1 = Resource.new(id: 1, name: "Microscope", category: "lab")
res2 = Resource.new(id: 2, name: "Laptop", category: "tech")

# Create booking
booking1 = Booking.new(user: user1, resource: res1)
puts "Booking created: #{booking1.status}"

# Try duplicate booking (should fail)
begin
  booking2 = Booking.new(user: user2, resource: res1)
rescue => e
  puts "Error: #{e.message}"
end

# Cancel booking
booking1.cancel
puts "Booking cancelled"

# Try again (should work now)
booking3 = Booking.new(user: user2, resource: res1)
puts "New booking created after cancel"