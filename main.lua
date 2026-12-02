GamestateManager = require('lib.gamestateManager')
local target_scene

love.load = function()
    target_scene = require('src.title')
    GamestateManager:setState(target_scene)
end

love.update = function(dt)
    GamestateManager:update(dt)
end

love.draw = function()
    GamestateManager:draw()
end

love.keypressed = function(key, scancode, isrepeat)
    GamestateManager:keypressed(key, scancode, isrepeat)
end
