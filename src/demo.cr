# Command-line demo for ARA 5383 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5383"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5383.summary(lang)
puts Ara5383.privacy_note(lang)
puts
puts "== Ideas =="
Ara5383::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5383.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5383.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5383.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5383::Task.new("venue", true), Ara5383::Task.new("cake")]
guests = [Ara5383::Guest.new("Ana", 1, true), Ara5383::Guest.new("Bob", 1)]
moments = [Ara5383::Moment.new("19:00", "arrival"), Ara5383::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5383.tasks_done(tasks)}/#{tasks.size} (#{Ara5383.progress(Ara5383.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5383.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5383.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5383.budget_share(195.5, guests.size)}"
puts Ara5383.retrospective(moments, lang)
puts Ara5383.welcome("Allyson", lang)
