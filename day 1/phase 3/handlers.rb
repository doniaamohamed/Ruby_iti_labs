class Handler
  def handle(event)
    raise NotImplementedError, "#{self.class} must implement handle(event)"
  end
end

class ConsoleHandler < Handler
    def handle(event)
       puts "Time: #{event.timestamp}, Type: #{event.type } — #{event.description},Duration: #{event.duration} min"
  end
end

class FileHandler < Handler
  def initialize(file_path)
    @file_path = file_path
  end

  def handle(event)
    File.open(@file_path, 'a') do |file|
      file.puts "Time: #{event.timestamp}, Type: #{event.type}, Duration: #{event.duration}"
    end
  end
end

class StatsHandler < Handler
  def initialize
    @stats = Hash.new { |hash, key| hash[key] = { count: 0, total_duration: 0 } }
  end

  def handle(event)
    @stats[event.type][:count] += 1
    @stats[event.type][:total_duration] += event.duration
  end

  def display_stats
    puts "\n=== Stats ==="
    @stats.each do |type, data|
      puts "#{type.capitalize}: #{data[:count]} sessions, Total Duration: #{data[:total_duration]} min"
    end
  end
end

