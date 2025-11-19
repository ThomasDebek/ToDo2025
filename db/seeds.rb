require "faker"

puts "Seeding 20 todos..."

Todo.destroy_all

5.times do
  Todo.create!(
    title: Faker::Lorem.sentence(word_count: 3),
    description: Faker::Lorem.paragraph(sentence_count: 3),
    done: [true, false].sample
  )
end

puts "Done!"