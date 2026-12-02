local description_scene = {}

local logo_img
local sticker_img

local lg = love.graphics
local font

local return_btn = {
  x = 250,
  y = 600,
  w = 200,
  h = 80,
  highlighted = false,
  bbox = {
    x1 = 0,
    x2 = 200,
    y1 = 0,
    y2 = 80
  }
}

description_scene.enter = function()
    print("MASTER DEBUG: INITATING SCENE! -> DESCRIPTION SCREEN ")

    -- font
    font = lg.newFont("assets/Qdbettercomicsansbold-511d8.ttf",30)
    lg.setFont(font)
    
    -- images
    logo_img = lg.newImage("assets/imgs/Titles/Description.png")
    sticker_img = lg.newImage("assets/imgs/Elements/Promethium_.png")

end

description_scene.update = function(dt)

end

description_scene.draw = function()

    lg.clear(25 / 255, 24 / 255, 41 / 255)

    lg.setColor(14 / 255 , 14 / 255, 28 / 255,1)
    lg.rectangle("fill", 0, 0, 1024, 120)
    lg.rectangle("fill", 0, 650, 1024, 120)
    
    lg.setColor(1,1,1,1)

    lg.print("C'est quoi la famailie de lathanides?", 20, 200)
    lg.print("Les lanthanides sont 15 elements chimiques du tableau periodique.",20,300)
    lg.print("Ce sont des metaux brillants, souvent utilises dans les telephones,", 20,350)
    lg.print("les ecrans et les aimants.",20,405)
    
    lg.draw(logo_img, 20, 50)
    lg.draw(sticker_img, 705, 500, 25, 0.6, 0.6 )
end

return description_scene