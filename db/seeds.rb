# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


require 'faker'

admin = Member.create!(
  name: 'Admin User',
  email: 'admin@example.com',
  admin: true
)

3.times do
  Group.create!(
    name: Faker::Company.name,
    description: Faker::Lorem.sentence
  )
end

[
  'Leadership',
  'Networking',
  'Entrepreneurship',
  'Career Growth',
  'Confidence',
  'Public Speaking'
].each do |topic_name|
  Topic.create!(name: topic_name)
end

20.times do
  member = Member.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email
  )

  GroupMembership.create!(
    member: member,
    group: Group.all.sample
  )
end

MatchCycle.create!(
  starts_at: Time.current,
  ends_at: 2.weeks.from_now,
  status: 'active'
)
