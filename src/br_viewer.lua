local br_viewer = {}

local lg = love.graphics
local titleFont
local bodyFont

local currentElement = 1
local elements = {
       {
       name = "Lanthane",
        symbol = "La",
        number = 57,
        shells = {2, 8, 18, 18, 9, 2},
        image = "assets/imgs/Elements/Lanthanium_.png"
    },
    {
        name = "Cerium",
        symbol = "Ce",
        number = 58,
        shells = {2, 8, 18, 19, 9, 2},
        image = "assets/imgs/Elements/Cerium_.png"
    },
    {
        name = "Praseodyme",
        symbol = "Pr",
        number = 59,
        shells = {2, 8, 18, 21, 8, 2},
        image = "assets/imgs/Elements/Praseodyme_.png"
    },
    {
        name = "Neodyme",
        symbol = "Nd",
        number = 60,
        shells = {2, 8, 18, 22, 8, 2},
        image = "assets/imgs/Elements/Neodyme_.png"
    },
    {
        name = "Promethium",
        symbol = "Pm",
        number = 61,
        shells = {2, 8, 18, 23, 8, 2},
        image = "assets/imgs/Elements/Promethium_.png"
    },
    {
        name = "Samarium",
        symbol = "Sm",
        number = 62,
        shells = {2, 8, 18, 24, 8, 2},
        image = "assets/imgs/Elements/Samarium_.png"
    },
    {
        name = "Europium",
        symbol = "Eu",
        number = 63,
        shells = {2, 8, 18, 25, 8, 2}
    },
    {
        name = "Gadolinium",
        symbol = "Gd",
        number = 64,
        shells = {2, 8, 18, 25, 9, 2},
        image = "assets/imgs/Elements/Gadolinium_.png"
    },
    {
        name = "Terbium",
        symbol = "Tb",
        number = 65,
        shells = {2, 8, 18, 27, 8, 2},
        image = "assets/imgs/Elements/Terbium_.png"
    },
    {
        name = "Dysprosium",
        symbol = "Dy",
        number = 66,
        shells = {2, 8, 18, 28, 8, 2},
        image = "assets/imgs/Elements/Dysprosium_.png"
    },
    {
        name = "Holmium",
        symbol = "Ho",
        number = 67,
        shells = {2, 8, 18, 29, 8, 2},
        image = "assets/imgs/Elements/Holmium_.png"
    },
    {
        name = "Erbium",
        symbol = "Er",
        number = 68,
        shells = {2, 8, 18, 30, 8, 2},
        image = "assets/imgs/Elements/Erbium_.png"
    },
    {
        name = "Thulium",
        symbol = "Tm",
        number = 69,
        shells = {2, 8, 18, 31, 8, 2},
        image = "assets/imgs/Elements/Thulium_.png"
    },
    {
        name = "Ytterbium",
        symbol = "Yb",
        number = 70,
        shells = {2, 8, 18, 32, 8, 2},
        image = "assets/imgs/Elements/Ytterbium_.png"
    },
    {
        name = "Lutecium",
        symbol = "Lu",
        number = 71,
        shells = {2, 8, 18, 32, 9, 2},
        image = "assets/imgs/Elements/Lutetium_.png"
    }
}


br_viewer.enter = function()
    titleFont = lg.newFont("assets/Qdbettercomicsansbold-511d8.ttf", 38)
    bodyFont = lg.newFont("assets/LiberationSerif-Regular.ttf", 24)

for _, element in ipairs(elements) do
    if element.image then
    local success, result = pcall(lg.newImage, element.image)

    if success then
        element.imageObject = result
    else
        print("Image introuvable : " .. element.image)
    end
end
end
        print("BR VIEWER INITIALIZED")
end


-- Changer d'élément avec les flèches
br_viewer.keypressed = function(key)

if key == "right" then
    currentElement = currentElement + 1

    if currentElement > #elements then
        currentElement = 1
end

elseif key == "left" then
    currentElement = currentElement - 1

 if currentElement < 1 then
            currentElement = #elements
        end

elseif key == "escape" then
    GamestateManager:setState(require("src.menu")) 
end
end

-- Dessiner le modèle de Bohr-Rutherford
local function drawBohr(element)

local centerX= 720
local centerY= 390

-- Dessiner les couches électroniques
for shell = 1, #element.shells do

    local radius = 35 + shell * 27

    lg.setColor(0.4, 0.7, 1, 1)
    lg.circle("line", centerX, centerY, radius)

    local electrons = element.shells[shell]

    -- Dessiner les électrons
    for i = 1, electrons do

        local angle = (2 * math.pi * i / electrons)

        local x = centerX + math.cos(angle) * radius
        local y = centerY + math.sin(angle) * radius

        lg.setColor(0.2, 0.8, 1, 1)
        lg.circle("fill", x, y, 5)
end
end

-- Noyau
lg.setColor(0.9, 0.3, 0.3, 1)
lg.circle("fill", centerX, centerY, 28)

lg.setColor(1, 1, 1, 1)
lg.printf(element.symbol, centerX - 25, centerY - 12, 50, "center")
end

-- Afficher l"écran 
br_viewer.draw = function()

local element = elements[currentElement]

lg.clear(25/255, 24/255, 41/255)

-- Titre
lg.setFont(titleFont)
lg.setColor(1, 1, 1, 1)
lg.printf("Modele de Bohr-Rutherford", 0, 25, 1024, "center")

-- Nom et informations
 lg.setFont(bodyFont)
 lg.print("Element : " .. element.name, 40, 180)
 lg.print("Symbole : " .. element.symbol, 40, 230)
lg.print("Numero atomique : " .. element.number, 40, 280)
lg.print("Protons : " .. element.number, 40, 330)
 lg.print("Electrons : " .. element.number, 40, 380)

-- Image de l'élément
if element.imageObject then
    lg.setColor(1, 1, 1, 1)

    local image = element.imageObject
    local scale = math.min(130 / image:getWidth(), 130 / image:getHeight())

    lg.draw (image, 70, 430, 0, scale, scale)
end

-- Dessiner l'atome
drawBohr(element)

--Nombre d'électrons par couche
lg.setColor(1, 1, 1, 1)
lg.print("Electrons par couche :", 600, 600)

local shellText = table.concat(element.shells," - ")
lg.print(shellText, 600, 635)

--Navigation
lg.setFont(bodyFont)
lg.print("<Fleche gauche : precedent", 35, 700)
lg.print("Fleche droite: suivant >", 650, 700)
lg.print("ESC : Retour au menu", 380, 740)

lg.setColor(1, 1, 1, 1)
end


return br_viewer



return br_viewer
