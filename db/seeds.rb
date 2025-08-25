# Clear existing data
Comment.destroy_all
Post.destroy_all
User.destroy_all

puts "Creating users..."

# Create users
users = [
  {
    first_name: "Alice",
    last_name: "Johnson", 
    street: "Oak Street",
    number: 123,
    city: "San Francisco",
    postcode: 94102,
    country: "USA"
  },
  {
    first_name: "Bob",
    last_name: "Smith",
    street: "Pine Avenue", 
    number: 456,
    city: "New York",
    postcode: 10001,
    country: "USA"
  },
  {
    first_name: "Carol",
    last_name: "Williams",
    street: "Elm Drive",
    number: 789,
    city: "Chicago",
    postcode: 60601,
    country: "USA"
  },
  {
    first_name: "David",
    last_name: "Brown",
    street: "Maple Lane",
    number: 321,
    city: "Los Angeles", 
    postcode: 90210,
    country: "USA"
  }
]

created_users = users.map do |user_attrs|
  user = User.create!(user_attrs)
  puts "Created user: #{user.full_name}"
  user
end

puts "\nCreating posts..."

# Create posts for each user
posts_data = [
  {
    title: "Getting Started with Rails",
    body: "Rails is an amazing web framework that makes building web applications fast and enjoyable. In this post, I'll share my journey learning Rails and some tips for beginners."
  },
  {
    title: "GraphQL vs REST: My Experience", 
    body: "After working with both GraphQL and REST APIs, I wanted to share my thoughts on when to use each approach. GraphQL offers flexibility but comes with its own challenges."
  },
  {
    title: "Building a Blog with Rails and GraphQL",
    body: "This post walks through the process of building a modern blog application using Rails as the backend and GraphQL for the API layer."
  },
  {
    title: "Database Design Best Practices",
    body: "Good database design is crucial for application performance. Here are some patterns I've learned that have helped me build more maintainable applications."
  },
  {
    title: "Ruby Tips and Tricks",
    body: "Ruby is such an expressive language! Here are some of my favorite Ruby idioms and techniques that make code more readable and maintainable."
  },
  {
    title: "Debugging Rails Applications",
    body: "Debugging can be challenging, but with the right tools and techniques, you can quickly identify and fix issues in your Rails applications."
  }
]

created_posts = []
created_users.each_with_index do |user, index|
  # Each user gets 1-2 posts
  user_posts = posts_data.sample(rand(1..2))
  
  user_posts.each do |post_data|
    post = user.posts.create!(post_data)
    created_posts << post
    puts "Created post: '#{post.title}' by #{user.full_name}"
  end
end

puts "\nCreating comments..."

# Create comments
comment_texts = [
  "Great post! Really helpful information.",
  "Thanks for sharing this. I learned a lot.",
  "Interesting perspective. I hadn't thought of it that way.",
  "Could you elaborate more on this topic?",
  "This is exactly what I was looking for!",
  "I had a similar experience. Thanks for writing about it.",
  "Do you have any recommendations for further reading?",
  "Well written and easy to understand.",
  "I disagree with some points, but overall good content.",
  "Looking forward to more posts like this!"
]

created_posts.each do |post|
  # Each post gets 2-4 comments from random users
  num_comments = rand(2..4)
  
  num_comments.times do
    commenter = created_users.sample
    comment_text = comment_texts.sample
    
    comment = post.comments.create!(
      user: commenter,
      body: comment_text
    )
    
    puts "Created comment by #{commenter.full_name} on '#{post.title}'"
  end
end

puts "\n✅ Seed data created successfully!"
puts "Summary:"
puts "- #{User.count} users"
puts "- #{Post.count} posts" 
puts "- #{Comment.count} comments"