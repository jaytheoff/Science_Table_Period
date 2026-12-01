local menu = {}

local lg = love.graphics

local font
local title_font
local small_font
local big_font

local selectedIndex = 1
local mouseWasDown = false

-- ==========================================
-- LES 15 LANTHANIDES
-- ==========================================

local elements = {
    {
        z = 57,
        s = "La",
        n = "Lanthane",
        m = "138.905",
        shells = {2, 8, 18, 18, 9, 2},
        desc = "Un metal mou et brillant qui reagit vite avec l'air. On l'utilise dans les batteries de voitures hybrides et les lentilles de cameras."
    },
    {
        z = 58,
        s = "Ce",
        n = "Cerium",
        m = "140.116",
        shells = {2, 8, 18, 19, 9, 2},
        desc = "Le lanthanide le plus courant sur Terre. Il fait des etincelles quand on le frotte, ce qui est parfait pour les pierres a briquet."
    },
    {
        z = 59,
        s = "Pr",
        n = "Praseodyme",
        m = "140.908",
        shells = {2, 8, 18, 21, 8, 2},
        desc = "Un metal argente qui devient vert a l'air. Il sert a teinter les lunettes de protection des soudeurs."
    },
    {
        z = 60,
        s = "Nd",
        n = "Neodyme",
        m = "144.242",
        shells = {2, 8, 18, 22, 8, 2},
        desc = "Le roi des aimants ! Il permet de fabriquer les aimants les plus puissants au monde (ecouteurs, moteurs electriques)."
    },
    {
        z = 61,
        s = "Pm",
        n = "Promethium",
        m = "145",
        shells = {2, 8, 18, 23, 8, 2},
        desc = "Le seul lanthanide radioactif et introuvable dans la nature. Il sert dans de minuscules piles pour l'espace."
    },
    {
        z = 62,
        s = "Sm",
        n = "Samarium",
        m = "150.360",
        shells = {2, 8, 18, 24, 8, 2},
        desc = "Un metal qui sert aussi a faire des aimants tres puissants, capables de resister a une chaleur extreme."
    },
    {
        z = 63,
        s = "Eu",
        n = "Europium",
        m = "151.964",
        shells = {2, 8, 18, 25, 8, 2},
        desc = "Le metal le plus reactif de la famille. Il produit la couleur rouge des ecrans de television et des telephones."
    },
    {
        z = 64,
        s = "Gd",
        n = "Gadolinium",
        m = "157.250",
        shells = {2, 8, 18, 25, 9, 2},
        desc = "Un metal tres magnetique. Les medecins l'utilisent pour rendre les images d'IRM plus claires."
    },
    {
        z = 65,
        s = "Tb",
        n = "Terbium",
        m = "158.925",
        shells = {2, 8, 18, 27, 8, 2},
        desc = "Un metal assez mou pour etre coupe au couteau. Il produit la lumiere verte dans les ecrans et les ampoules."
    },
    {
        z = 66,
        s = "Dy",
        n = "Dysprosium",
        m = "162.500",
        shells = {2, 8, 18, 28, 8, 2},
        desc = "Un metal brillant qu'on ajoute aux aimants au neodyme pour les empecher de fondre ou de perdre leur force dans les eoliennes."
    },
    {
        z = 67,
        s = "Ho",
        n = "Holmium",
        m = "164.930",
        shells = {2, 8, 18, 29, 8, 2},
        desc = "Le metal ayant la plus forte puissance magnetique naturelle. Il est utilise dans les lasers pour operer les yeux."
    },
    {
        z = 68,
        s = "Er",
        n = "Erbium",
        m = "167.259",
        shells = {2, 8, 18, 30, 8, 2},
        desc = "Un metal argente essentiel pour Internet : il aide a transporter les signaux lumineux dans les cables de fibre optique."
    },
    {
        z = 69,
        s = "Tm",
        n = "Thulium",
        m = "168.934",
        shells = {2, 8, 18, 31, 8, 2},
        desc = "Le lanthanide naturel le plus rare. Il sert dans des appareils a rayons X portables."
    },
    {
        z = 70,
        s = "Yb",
        n = "Ytterbium",
        m = "173.045",
        shells = {2, 8, 18, 32, 8, 2},
        desc = "Un metal mou utilise pour fabriquer les horloges atomiques les plus precises du monde."
    },
    {
        z = 71,
        s = "Lu",
        n = "Lutecium",
        m = "174.967",
        shells = {2, 8, 18, 32, 9, 2},
        desc = "Le dernier de la liste. C'est le metal le plus dur, le plus lourd et le plus cher de toute la famille."
    }
}

-- ==========================================
-- SELECTION D'UN ELEMENT
-- ==========================================

menu.setSelectedIndex = function(index)
    if index >= 1 and index <= #elements then
        selectedIndex = index
    end
end

-- ==========================================
-- INITIALISATION
-- ==========================================

menu.enter = function()

    print("MASTER DEBUG: ELEMENT DETAILS")

    font = lg.newFont("assets/LiberationSerif-Bold.ttf", 17)
    title_font = lg.newFont("assets/LiberationSerif-Bold.ttf", 27)
    small_font = lg.newFont("assets/LiberationSerif-Bold.ttf", 13)
    big_font = lg.newFont("assets/LiberationSerif-Bold.ttf", 35)

    lg.setFont(font)

    -- Evite de compter le clic qui vient de changer de page
    mouseWasDown = love.mouse.isDown(1)

end

-- ==========================================
-- DESSIN DU MODELE DE BOHR-RUTHERFORD
-- ==========================================

local function drawBohrRutherford(el, centerX, centerY)

    local radii = {22, 36, 50, 64, 78, 92}

    -- Dessiner les couches electroniques
    lg.setLineWidth(2)
    lg.setColor(130 / 255, 115 / 255, 210 / 255, 1)

    for i, electrons in ipairs(el.shells) do
        lg.circle("line", centerX, centerY, radii[i])
    end

    -- Dessiner les electrons
    for i, electrons in ipairs(el.shells) do

        local radius = radii[i]

        for j = 1, electrons do

            local angle = (j - 1) * (2 * math.pi / electrons)

            local x = centerX + math.cos(angle) * radius
            local y = centerY + math.sin(angle) * radius

            lg.setColor(100 / 255, 190 / 255, 1, 1)
            lg.circle("fill", x, y, 4)

        end
    end

    -- Dessiner le noyau
    lg.setColor(220 / 255, 80 / 255, 100 / 255, 1)
    lg.circle("fill", centerX, centerY, 18)

    -- Numero atomique dans le noyau
    lg.setColor(1, 1, 1, 1)
    lg.setFont(small_font)
    lg.printf(tostring(el.z), centerX - 15, centerY - 7, 30, "center")

end

-- ==========================================
-- DETECTION DES CLICS
-- ==========================================

menu.update = function(dt)

    local mouseDown = love.mouse.isDown(1)

    if mouseDown and not mouseWasDown then

        local mx = love.mouse.getX()
        local my = love.mouse.getY()

        -- Bouton retour
        if mx >= 820 and mx <= 1005
        and my >= 720 and my <= 755 then

            local titleScene = require("src.title")
            GamestateManager:setState(titleScene)

        else

            -- Cartes des elements
            for i, el in ipairs(elements) do

                local col = (i - 1) % 3
                local row = math.floor((i - 1) / 3)

                local x = 12 + col * 125
                local y = 115 + row * 112

                if mx >= x and mx <= x + 117
                and my >= y and my <= y + 102 then

                    selectedIndex = i

                    print("ELEMENT SELECTED: " .. el.n)

                    break
                end
            end
        end
    end

    mouseWasDown = mouseDown

end

-- ==========================================
-- AFFICHAGE DE L'APPLICATION
-- ==========================================

menu.draw = function()

    lg.clear(25 / 255, 24 / 255, 41 / 255)

    -- ======================================
    -- MENU GAUCHE
    -- ======================================

    lg.setColor(14 / 255, 14 / 255, 28 / 255, 1)
    lg.rectangle("fill", 0, 0, 400, 768)

    lg.setColor(1, 1, 1, 1)
    lg.setFont(title_font)
    lg.print("LES 15 LANTHANIDES", 15, 25)

    lg.setFont(small_font)
    lg.print("Clique sur un element :", 15, 75)

    -- ======================================
    -- CARTES DES 15 ELEMENTS
    -- ======================================

    for i, el in ipairs(elements) do

        local col = (i - 1) % 3
        local row = math.floor((i - 1) / 3)

        local x = 12 + col * 125
        local y = 115 + row * 112

        -- Couleur de selection
        if i == selectedIndex then
            lg.setColor(65 / 255, 55 / 255, 115 / 255, 1)
        else
            lg.setColor(30 / 255, 29 / 255, 53 / 255, 1)
        end

        lg.rectangle("fill", x, y, 117, 102, 8, 8)

        -- Bordure
        if i == selectedIndex then
            lg.setColor(180 / 255, 165 / 255, 255 / 255, 1)
            lg.setLineWidth(3)
            lg.rectangle("line", x, y, 117, 102, 8, 8)
        end

        -- Numero atomique
        lg.setColor(1, 1, 1, 1)
        lg.setFont(small_font)
        lg.print(tostring(el.z), x + 8, y + 7)

        -- Symbole chimique
        lg.setFont(title_font)
        lg.print(el.s, x + 8, y + 25)

        -- Nom
        lg.setFont(small_font)
        lg.printf(el.n, x + 5, y + 75, 107, "center")

    end

    -- ======================================
    -- FICHE DE L'ELEMENT SELECTIONNE
    -- ======================================

    local el = elements[selectedIndex]

    -- Nom de l'element
    lg.setColor(1, 1, 1, 1)
    lg.setFont(big_font)
    lg.print(el.n .. " (" .. el.s .. ")", 430, 25)

    -- Informations generales
    lg.setColor(160 / 255, 145 / 255, 230 / 255, 1)
    lg.setFont(font)
    lg.print("NUMERO ATOMIQUE : " .. el.z, 430, 85)
    lg.print("MASSE ATOMIQUE : " .. el.m .. " u", 430, 120)

    -- ======================================
    -- DESCRIPTION
    -- ======================================

    lg.setColor(1, 1, 1, 1)
    lg.setFont(title_font)
    lg.print("Description", 430, 175)

    lg.setFont(font)
    lg.printf(el.desc, 430, 220, 550, "left")

    -- ======================================
    -- MODELE DE BOHR-RUTHERFORD
    -- ======================================

    lg.setColor(160 / 255, 145 / 255, 230 / 255, 1)
    lg.setFont(title_font)
    lg.print("Modele de Bohr-Rutherford", 430, 365)

    drawBohrRutherford(el, 665, 535)

    -- ======================================
    -- INFORMATIONS SUR LES PARTICULES
    -- ======================================

    local neutrons = math.floor(tonumber(el.m) + 0.5) - el.z

    lg.setColor(1, 1, 1, 1)
    lg.setFont(font)

    lg.print("Protons : " .. el.z, 810, 455)
    lg.print("Neutrons : " .. neutrons, 810, 490)
    lg.print("Electrons : " .. el.z, 810, 525)

    -- Repartition electronique
    lg.setColor(160 / 255, 145 / 255, 230 / 255, 1)
    lg.print("Couches :", 810, 575)

    lg.setColor(1, 1, 1, 1)
    lg.setFont(small_font)
    lg.printf(table.concat(el.shells, " - "), 810, 605, 190, "left")

    -- ======================================
    -- BAS DE PAGE
    -- ======================================

    lg.setColor(14 / 255, 14 / 255, 28 / 255, 1)
    lg.rectangle("fill", 400, 710, 624, 58)

    lg.setColor(1, 1, 1, 1)
    lg.setFont(small_font)

    lg.print(
        "Element " .. selectedIndex .. " sur 15",
        430,
        733
    )

    -- Bouton retour
    lg.setColor(130 / 255, 115 / 255, 210 / 255, 1)
    lg.rectangle("fill", 820, 720, 185, 35, 7, 7)

    lg.setColor(1, 1, 1, 1)
    lg.printf("Retour a l'accueil", 820, 730, 185, "center")

end

return menu
