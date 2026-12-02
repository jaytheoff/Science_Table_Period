
local title = {}

local lg = love.graphics
local font
local target_scene

local mouseWasDown = false

local lanthanides = {
    {"La", 57, "Lanthane"},
    {"Ce", 58, "Cerium"},
    {"Pr", 59, "Praseodyme"},
    {"Nd", 60, "Neodyme"},
    {"Pm", 61, "Promethium"},
    {"Sm", 62, "Samarium"},
    {"Eu", 63, "Europium"},
    {"Gd", 64, "Gadolinium"},
    {"Tb", 65, "Terbium"},
    {"Dy", 66, "Dysprosium"},
    {"Ho", 67, "Holmium"},
    {"Er", 68, "Erbium"},
    {"Tm", 69, "Thulium"},
    {"Yb", 70, "Ytterbium"},
    {"Lu", 71, "Lutecium"}
}

title.enter = function()

    font = lg.newFont("assets/Qdbettercomicsansbold-511d8.ttf", 25)
    lg.setFont(font)

    target_scene = require("src.menu")

    mouseWasDown = love.mouse.isDown(1)

end

-- ======================================
-- DETECTION DES CLICS SUR LES ELEMENTS
-- ======================================

function title:update(dt)

    local mouseDown = love.mouse.isDown(1)

    -- Detecter seulement le debut du clic
    if mouseDown and not mouseWasDown then

        local mx = love.mouse.getX()
        local my = love.mouse.getY()

        for i, el in ipairs(lanthanides) do

            local col = (i - 1) % 5
            local row = math.floor((i - 1) / 5)

            local x = 188 + col * 132
            local y = 190 + row * 115

            -- Verifier si la souris est sur une carte
            if mx >= x and mx <= x + 120
            and my >= y and my <= y + 100 then

                -- Choisir le bon element
                target_scene.setSelectedIndex(i)

                -- Ouvrir sa fiche
                GamestateManager:setState(target_scene)

                print("ELEMENT SELECTED: " .. el[3])

                break

            end

        end

    end

    mouseWasDown = mouseDown

end

-- ======================================
-- AFFICHAGE DE L'ECRAN D'ACCUEIL
-- ======================================

title.draw = function()

    lg.clear(25 / 255, 24 / 255, 41 / 255)

    -- Bande du haut
    lg.setColor(14 / 255, 14 / 255, 28 / 255, 1)
    lg.rectangle("fill", 0, 0, 1024, 50)

    -- Titre
    lg.setColor(1, 1, 1, 1)
    lg.setFont(lg.newFont(45))
    lg.printf(
        "Le tableau périodique - Les Lanthanides",
        0, 90, 1024, "center"
    )

    -- Noms des createurs
    lg.setFont(lg.newFont(18))
    lg.print("Par: Jean Junior, Farhan Et Raul", 15, 15)

    -- ==================================
    -- LES 15 CARTES
    -- ==================================

    for i, el in ipairs(lanthanides) do

        local col = (i - 1) % 5
        local row = math.floor((i - 1) / 5)

        local x = 188 + col * 132
        local y = 190 + row * 115

        -- Fond de la carte
        lg.setColor(35 / 255, 34 / 255, 65 / 255, 1)
        lg.rectangle("fill", x, y, 120, 100, 8, 8)

        -- Bordure
        lg.setColor(130 / 255, 115 / 255, 210 / 255, 1)
        lg.setLineWidth(2)
        lg.rectangle("line", x, y, 120, 100, 8, 8)

        -- Numero atomique
        lg.setColor(200 / 255, 200 / 255, 220 / 255, 1)
        lg.setFont(lg.newFont(13))
        lg.print(tostring(el[2]), x + 8, y + 6)

        -- Symbole
        lg.setColor(1, 1, 1, 1)
        lg.setFont(lg.newFont(32))
        lg.printf(el[1], x, y + 20, 120, "center")

        -- Nom
        lg.setFont(lg.newFont(12))
        lg.printf(el[3], x + 3, y + 73, 114, "center")

    end

    -- Instruction en bas
    lg.setColor(1, 1, 1, 1)
    lg.setFont(lg.newFont(22))
    lg.printf(
        "Clique sur un element pour decouvrir ses proprietes !",
        0, 645, 1024, "center"
    )

end

return title
