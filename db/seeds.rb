post1 = Post.create!(title: "Getting Started with Rails", body: "Rails is a great framework for building web apps.", published: true)
post2 = Post.create!(title: "RESTful API Design", body: "REST APIs follow resource-oriented patterns.", published: true)
post3 = Post.create!(title: "Draft Post", body: "This is still a work in progress.", published: false)

post1.comments.create!(author: "Alice", body: "Great introduction!")
post1.comments.create!(author: "Bob", body: "Very helpful, thanks.")
post2.comments.create!(author: "Charlie", body: "I learned a lot from this.")
