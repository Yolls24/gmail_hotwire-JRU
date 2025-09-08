require 'faker'

10.times do
  Message.create!(
    object: Faker::Lorem.sentence(word_count: 3),
    body: Faker::Lorem.paragraph(sentence_count: 5),
    read: [true, false].sample
  )
end

puts "10 messages générés !"


