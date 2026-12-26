# Command-line demo for ARA 4344 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4344"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4344.summary(lang)
puts Ara4344.privacy_note(lang)
puts
puts "== Ideas =="
Ara4344::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4344.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4344.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4344.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4344::Task.new("venue", true), Ara4344::Task.new("cake")]
guests = [Ara4344::Guest.new("Ana", 1, true), Ara4344::Guest.new("Bob", 1)]
moments = [Ara4344::Moment.new("19:00", "arrival"), Ara4344::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4344.tasks_done(tasks)}/#{tasks.size} (#{Ara4344.progress(Ara4344.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4344.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4344.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4344.budget_share(195.5, guests.size)}"
puts Ara4344.retrospective(moments, lang)
puts Ara4344.welcome("Allyson", lang)
