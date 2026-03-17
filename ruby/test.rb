# count = gets.chars.map(&:to_i).reduce(&:+)
# print(count)

# _n = gets.to_i
# nums = gets.chomp.split(" ").map(&:to_i)
# count = 0
#
# while nums.all? { |num| num.even? } do
#   nums.map! { |num| num / 2}
#   count += 1
# end
#
# puts count

# (0..a).each do |i|
#   (0..b).each do |j|
#     (0..c).each do |k|
#       total = 500 * i + 100 * j + 50 * k
#       if total == x
#         result += 1
#       end
#     end
#   end
# end
#
# puts result

# n, a, b = gets.split(' ').map(&:to_i)
#
# (0..n).each do |num|
#   tmp_num = num.to_s.chars.map(&:to_i).sum
#   if tmp_num >= a && tmp_num <= b
#     sum = sum + num
#   end
# end
#
# puts sum

# a = gets.split(' ').map(&:to_i)
# a.sort!.reverse!
#
# a.each do |num|
#   if count % 2 == 0
#     alice = alice + num
#   else
#     bob = bob + num
#   end
#
#   count = count + 1
# end
#

n, yen = gets.split(' ').map(&:to_i)

(0..n).each do |x|
  (0..(n - x)).each do |y|
    z = n - x - y
    if (x * 10_000 + y * 5_000 + z * 1_000) == yen
      result = "#{x} #{y} #{z}"
      break
    end
  end

end

s = gets.chomp.reverse
words = %w[dream dreamer erase eraser].map(&:reverse)

while true
  matched = false
  words.each do |w|
    if s.start_with?(w)
      s = s[w.length..]
      matched = true
      break
    end
  end
  break unless matched
end

puts s.empty? ? "YES" : "NO"
