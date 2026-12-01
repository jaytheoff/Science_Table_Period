local br_viewer = {}

local lg = love.graphics
local font


local element = {
    numero_atomique = 57
}

local br_img_cerium
local symbl_img_cerium

local br_img_lathane
local symbl_img_lathane


br_viewer.enter = function()
    font = lg.newFont("assets/Qdbettercomicsansbold-511d8.ttf",55)
    lg.setFont(font)

    -- Images


    br_img_cerium = lg.newImage("assets/imgs/Brf_Cerium.png")
    symbl_img_cerium = lg.newImage("assets/imgs/Elements/Cerium_.png")

    br_img_lathane = lg.newImage("assets/imgs/Brf_Lanthane.png")
    symbl_img_lathane = lg.newImage("assets/imgs/Elements/Lanthanium_.png")


    print("MASTER DEBUG: INITATING SCENE! -> BR_RUTHERFORD VIEWER SCENE ")
end

br_viewer.update = function()
    element.protons = element.numero_atomique
end

br_viewer.draw = function()
    lg.clear(0,0,0)

    lg.setColor(1,1,1,1)

    if element.numero_atomique == 57 then
        lg.draw(br_img_lathane, 285, 170, 0, 0.8, 0.8)
        lg.draw(symbl_img_lathane, 30, 35, 0, 0.5, 0.5)
    elseif element.numero_atomique == 58 then
        lg.draw(br_img_cerium, 285, 170, 0, 0.8, 0.8)
        lg.draw(symbl_img_cerium, 30, 35, 0, 0.5, 0.5)
    end
end

return br_viewer