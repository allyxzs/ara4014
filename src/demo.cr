# Command-line demo for ARA 4014 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4014"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4014.summary(lang)
puts Ara4014.privacy_note(lang)
puts
puts "== Ideas =="
Ara4014::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4014.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4014.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4014.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4014::Task.new("venue", true), Ara4014::Task.new("cake")]
guests = [Ara4014::Guest.new("Ana", 1, true), Ara4014::Guest.new("Bob", 1)]
moments = [Ara4014::Moment.new("19:00", "arrival"), Ara4014::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4014.tasks_done(tasks)}/#{tasks.size} (#{Ara4014.progress(Ara4014.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4014.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4014.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4014.budget_share(195.5, guests.size)}"
puts Ara4014.retrospective(moments, lang)
puts Ara4014.welcome("Allyson", lang)
