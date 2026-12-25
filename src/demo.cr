# Command-line demo for ARA 4117 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4117"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4117.summary(lang)
puts Ara4117.privacy_note(lang)
puts
puts "== Ideas =="
Ara4117::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4117.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4117.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4117.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4117::Task.new("venue", true), Ara4117::Task.new("cake")]
guests = [Ara4117::Guest.new("Ana", 1, true), Ara4117::Guest.new("Bob", 1)]
moments = [Ara4117::Moment.new("19:00", "arrival"), Ara4117::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4117.tasks_done(tasks)}/#{tasks.size} (#{Ara4117.progress(Ara4117.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4117.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4117.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4117.budget_share(195.5, guests.size)}"
puts Ara4117.retrospective(moments, lang)
puts Ara4117.welcome("Allyson", lang)
