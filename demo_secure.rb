require 'securerandom'
require_relative 'lib/mt19937'

outputs = Array.new(624) { SecureRandom.random_number(2**32) }

state = outputs.map { MT19937.untemper(it) }

MT19937.twist(state)

5.times do |i|
  predicted = MT19937.temper(state[i])
  actual    = SecureRandom.random_number(2**32)
  puts "予測: #{predicted} / 実際: #{actual} #{predicted == actual ? '✅' : '❌'}"
end
