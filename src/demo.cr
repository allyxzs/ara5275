# Command-line demo for ARA 5275 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5275"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5275.summary(lang)
puts Ara5275.privacy_note(lang)
puts
puts "== Ideas =="
Ara5275::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5275.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5275.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5275.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5275::Task.new("venue", true), Ara5275::Task.new("cake")]
guests = [Ara5275::Guest.new("Ana", 1, true), Ara5275::Guest.new("Bob", 1)]
moments = [Ara5275::Moment.new("19:00", "arrival"), Ara5275::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5275.tasks_done(tasks)}/#{tasks.size} (#{Ara5275.progress(Ara5275.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5275.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5275.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5275.budget_share(195.5, guests.size)}"
puts Ara5275.retrospective(moments, lang)
puts Ara5275.welcome("Allyson", lang)
