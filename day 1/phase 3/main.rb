require_relative 'event'
require_relative 'handlers'
require_relative 'event_router'

router = EventRouter.new
stats = StatsHandler.new
router.register(ConsoleHandler.new)
router.register(FileHandler.new("D:/iti/ruby labs/day 1/phase 3/phase3.txt"))
router.register(stats)

at_exit { stats.display_stats } 

EVENT_TYPES = {
  "1" => "work",
  "2" => "study",
  "3" => "exercise",
  "4" => "meal"
}

while true
  puts "\n=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"
  print "\nChoose an option: "
  
  choice = gets.chomp
  break if choice == "5"

  type = EVENT_TYPES[choice]
  if type.nil?
    puts "Invalid option!"
    next
  end

  print "Description: "
  description = gets.chomp

  print "Duration (minutes): "
  duration = gets.to_i

  event = Event.new(type, description, duration)
  router.dispatch(event)
  puts "Event logged."
end