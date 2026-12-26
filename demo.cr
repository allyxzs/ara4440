# Command-line demo for ARA 4440 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4440"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4440.summary(lang)
puts Ara4440.privacy_note(lang)
puts
puts "== Ideas =="
Ara4440::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4440.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4440.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4440.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4440::Task.new("venue", true), Ara4440::Task.new("cake")]
guests = [Ara4440::Guest.new("Ana", 1, true), Ara4440::Guest.new("Bob", 1)]
moments = [Ara4440::Moment.new("19:00", "arrival"), Ara4440::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4440.tasks_done(tasks)}/#{tasks.size} (#{Ara4440.progress(Ara4440.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4440.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4440.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4440.budget_share(195.5, guests.size)}"
puts Ara4440.retrospective(moments, lang)
puts Ara4440.welcome("Allyson", lang)
