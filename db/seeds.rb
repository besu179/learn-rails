   # Delete all existing users
   User.delete_all

   # Create one admin user
   User.create!(
     name: "Example User",
     email: "example@railstutorial.org",
     password: "foobar",
     password_confirmation: "foobar",
     admin: true,
     activated: true,
     activated_at: Time.zone.now
   )

   # Generate a bunch of additional users
   99.times do |n|
     name = Faker::Name.name
     email = "example-#{n + 1}@railstutorial.org"
     password = "password"
     User.create!(
       name: name,
       email: email,
       password: password,
       password_confirmation: password,
       activated: true,
       activated_at: Time.zone.now
     )
   end

   # Assign microposts to the first 6 users
   users = User.order(:created_at).take(6)  # <--- Get this *after* creating all users

   50.times do
     content = Faker::Lorem.sentence(word_count: 5)
     users.each do |user|
       # Verify the user still exists before creating microposts
       if User.exists?(user.id)
         user.microposts.create!(content: content)
       else
         puts "Warning: User with ID #{user.id} not found. Skipping micropost creation."
       end
     end
   end
