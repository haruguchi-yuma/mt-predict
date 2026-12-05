require_relative 'lib/mt19937'
SEED = 1234

prng = Random.new(SEED)
outputs = Array.new(624) { prng.rand(2**32) }

state = outputs.map { MT19937.untemper(it) }

p state.size
