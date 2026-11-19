# Demo data. All names are fictional.
Task.destroy_all
User.destroy_all

juno = User.create!(name: "Juno Achterberg", email: "juno@example.com", password: "tide-demo-1")
milo = User.create!(name: "Milo Tarrant", email: "milo@example.com", password: "tide-demo-2")

juno.tasks.create!(title: "Finish the biology lab write-up", due_on: "2026-12-01")
juno.tasks.create!(title: "Practice piano scales", due_on: "2026-12-02")
juno.tasks.create!(title: "Email the robotics club about Saturday", due_on: "2026-12-03", done: true)

milo.tasks.create!(title: "Read chapter 6 for English", due_on: "2026-12-01")
milo.tasks.create!(title: "Plan the science fair poster", due_on: "2026-12-04")

puts "Seeded #{User.count} users and #{Task.count} tasks."
