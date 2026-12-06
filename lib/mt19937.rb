module MT19937
  W = 32 # ワードサイズ
  N = 624
  M = 397
  A = 0x9908b0df

  module_function

  def temper(y)
    y = y ^ (y >> 11)
    y = y ^ ((y << 7) & 0x9d2c5680)
    y = y ^ ((y << 15) & 0xefc60000)
    y = y ^ (y >> 18)
  end

  def untemper(z)
    z = unshift_right_xor(z, 18)
    z = unshift_left_xor(z, 15, 0xefc60000)
    z = unshift_left_xor(z, 7, 0x9d2c5680)
    z = unshift_right_xor(z, 11)
  end

  def twist(state)
    N.times do |i|
      y = (state[i] & 0x80000000) | (state[(i + 1) % N] & 0x7fffffff)
      x = (y >> 1) ^ state[(i + M) % N]
      x ^= A if y.odd?
      state[i] = x
    end

    state
  end

  def unshift_right_xor(z, shift)
    r = 0

    W.ceildiv(shift).times do
      r = z ^ (r >> shift)
    end

    r
  end

  def unshift_left_xor(z, shift, mask)
    r = 0

    W.ceildiv(shift).times do
      r = (z ^ ((r << shift) & mask))
    end

    r
  end
end
