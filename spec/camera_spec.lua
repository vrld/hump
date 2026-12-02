local Camera = require 'camera'

describe('hump.camera', function()
  it('passes only the locked-axis displacement to the smoother', function()
    local cam = Camera(30, 40)
    cam:lockX(45, function(dx, dy)
      assert.are.same({15, 0}, {dx, dy})
      return dx, dy
    end)
    cam:lockY(35, function(dx, dy)
      assert.are.same({0, -5}, {dx, dy})
      return dx, dy
    end)
    assert.are.same({45, 35}, {cam:position()})
  end)
end)
