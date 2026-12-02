local menu = {}

local lg = love.graphics

local font

local logo_img

menu.enter = function()

    print("MASTER DEBUG: ELEMENT DETAILS")

    font = lg.newFont("assets/LiberationSerif-Bold.ttf", 17)
    title_font = lg.newFont("assets/LiberationSerif-Bold.ttf", 27)
    small_font = lg.newFont("assets/LiberationSerif-Bold.ttf", 13)
    big_font = lg.newFont("assets/LiberationSerif-Bold.ttf", 35)

    lg.setFont(font)
end

menu.update = function()

end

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
