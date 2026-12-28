# Command-line demo for ARA 5827 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5827"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5827.summary(lang)
puts Ara5827::FUNC[lang]
puts Ara5827.privacy_note(lang)
puts
puts "== Ideas =="
Ara5827::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5827.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5827.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5827.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5827.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5827.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5827.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5827.bortle_label(4, lang)}"
tasks = [Ara5827::Task.new("targets", true), Ara5827::Task.new("gear")]
records = [Ara5827::Record.new("Orion", 1, true), Ara5827::Record.new("Crux", 1)]
moments = [Ara5827::Moment.new("21:00", "start"), Ara5827::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5827.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5827.checked_count(records)}/#{records.size}"
puts Ara5827.retrospective(moments, lang)
