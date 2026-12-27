# Command-line demo for ARA 5474 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5474"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5474.summary(lang)
puts Ara5474.privacy_note(lang)
puts
puts "== Ideas =="
Ara5474::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5474.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5474.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5474.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5474::Task.new("venue", true), Ara5474::Task.new("cake")]
guests = [Ara5474::Guest.new("Ana", 1, true), Ara5474::Guest.new("Bob", 1)]
moments = [Ara5474::Moment.new("19:00", "arrival"), Ara5474::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5474.tasks_done(tasks)}/#{tasks.size} (#{Ara5474.progress(Ara5474.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5474.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5474.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5474.budget_share(195.5, guests.size)}"
puts Ara5474.retrospective(moments, lang)
puts Ara5474.welcome("Allyson", lang)
