# Command-line demo for ARA 5623 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5623"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5623.summary(lang)
puts Ara5623.privacy_note(lang)
puts
puts "== Ideas =="
Ara5623::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5623.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5623.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5623.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5623::Task.new("venue", true), Ara5623::Task.new("cake")]
guests = [Ara5623::Guest.new("Ana", 1, true), Ara5623::Guest.new("Bob", 1)]
moments = [Ara5623::Moment.new("19:00", "arrival"), Ara5623::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5623.tasks_done(tasks)}/#{tasks.size} (#{Ara5623.progress(Ara5623.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5623.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5623.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5623.budget_share(195.5, guests.size)}"
puts Ara5623.retrospective(moments, lang)
puts Ara5623.welcome("Allyson", lang)
