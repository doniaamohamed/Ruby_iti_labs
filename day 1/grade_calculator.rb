puts "How many scores?"
num_of_scores = gets.to_i
scores = []
for i in 1..num_of_scores do
    puts "Enter score #{i}:"
    score =gets.to_f
    if score < 0 || score > 100
        puts "  Error: Score must be between 0 and 100. Please enter again:"
        score = gets.to_f
    end
    scores.push(score)     
end
avg=scores.sum / num_of_scores
puts "Average : #{avg}"
score = avg.to_i
case score
when 90..100
  puts "Grade: A"
when 80..89
  puts "Grade: B"
when 70..79
  puts "Grade: C"
when 60..69 
    puts "Grade: D"
else
  puts "Grade: F"
end
puts "Highest score: #{scores.max.to_i}"
puts "Lowest score: #{scores.min.to_i}"
