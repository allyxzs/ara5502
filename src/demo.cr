# Command-line demo for ARA 5502 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5502"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5502.summary(lang)
puts Ara5502.privacy_note(lang)
puts
puts "== Ideas =="
Ara5502::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5502.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5502.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5502.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5502::Task.new("venue", true), Ara5502::Task.new("cake")]
guests = [Ara5502::Guest.new("Ana", 1, true), Ara5502::Guest.new("Bob", 1)]
moments = [Ara5502::Moment.new("19:00", "arrival"), Ara5502::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5502.tasks_done(tasks)}/#{tasks.size} (#{Ara5502.progress(Ara5502.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5502.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5502.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5502.budget_share(195.5, guests.size)}"
puts Ara5502.retrospective(moments, lang)
puts Ara5502.welcome("Allyson", lang)
