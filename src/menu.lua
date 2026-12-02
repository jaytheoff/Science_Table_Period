local menu = {}

local lg = love.graphics
local font

local logo_img

menu.enter = function()
    print("MASTER DEBUG: INITATING SCENE! -> MENU SCREEN ")

    font = lg.newFont("assets/LiberationSerif-Bold.ttf",25)
    lg.setFont(font)
end

menu.update = function()

end

menu.draw = function()
    lg.clear(25 / 255, 24 / 255, 41 / 255)

    lg.setColor(14 / 255 , 14 / 255, 28 / 255,1)
    lg.rectangle("fill", 0, 0, 400, 768)

    lg.setColor(1,1,1,1)
    lg.print("MENU", 50, 384)

    lg.print("C'est quoi la famailie de lathanides?", 200, 384)
end

return menu