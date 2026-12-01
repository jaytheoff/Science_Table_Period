local title = {}

local lg = love.graphics
local font
local title_font

local element_img
local element_img_y = 200
local target_scene

local start_btn = {
  x = 250,
  y = 600,
  w = 500,
  h = 132,
  highlighted = false,
  bbox = {
    x1 = 0,
    x2 = 500,
    y1 = 0,
    y2 = 132
  }
}
local time = 0

-- get bbox for an object
function getBbox(obj)
  return {
    x1 = obj.x + obj.bbox.x1,
    x2 = obj.x + obj.bbox.x1 + obj.bbox.x2,
    y1 = obj.y + obj.bbox.y1,
    y2 = obj.y + obj.bbox.y1 + obj.bbox.y2,
    w = obj.bbox.x2 - obj.bbox.x1,
    h = obj.bbox.y2 - obj.bbox.y1
  }
end
-- check if point is in a bbox bounding
function inBounds(px, py, bbox)
  return px >= bbox.x1 and px <= bbox.x2 and py >= bbox.y1 and py <= bbox.y2
end

title.enter = function()
    font = lg.newFont("assets/Qdbettercomicsansbold-511d8.ttf",25)
    lg.setFont(font)

    element_img = lg.newImage("assets/imgs/Elements/Lanthanium_.png")
    logo_img = lg.newImage("assets/imgs/Title.png")

    target_scene = require('src.menu')

    print("MASTER DEBUG: INITATING SCENE! -> TITLE SCREEN ")
end

function title:update(dt)
    time = time + dt

    start_btn.highlighted = inBounds(love.mouse.getX(), love.mouse.getY(), getBbox(start_btn))
    if start_btn.highlighted and love.mouse.isDown(1) then
        print("MASTER DEBUG: TITLE -> START BUTTON PRESSED!") 
        GamestateManager:setState(target_scene)
    end
    
    element_img_y = 200 + math.sin(time * 5) * 20
end

title.draw = function()

    lg.clear(25 / 255, 24 / 255, 41 / 255)

    lg.setColor(1,1,1,1)
    lg.draw(element_img, 332, element_img_y)

    lg.setColor(14 / 255 , 14 / 255, 28 / 255,1)
    lg.rectangle("fill", 0, 0, 1024, 50)
    lg.rectangle("fill", 0, 600, 1024, 120)
  drawOutLinedTitle("Le tableau périodique - Les Lanthanides", 90)

    lg.setColor(1,1,1,1)
    lg.draw(logo_img, 150, 50, 0, 1.2, 1.2)
    lg.print("Par: Jean Junior, Farhan Et Raul", 15, 15)

    if start_btn.highlighted then
        lg.setColor(50 / 255, 70 / 255, 1, 1)
    else
        lg.setColor(1, 1, 1, 1)
    end
    lg.print("Click/Cliquez !", 430, 650)

    -- Hitbox Area for clicking
        --lg.setLineWidth(6)
        --lg.rectangle('line', start_btn.x, start_btn.y, start_btn.w, start_btn.h)
end




    
return title
