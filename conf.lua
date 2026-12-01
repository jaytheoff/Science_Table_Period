-- How did you get here?, whoever decompiled this game, PLEASE STOP :(

love.conf = function(t)
    
    -- Setup LOVE verison
    t.version = "11.5"                  -- The LÖVE version this game was made for (string)
    t.console = true                 -- makes a black screen thing where i can track variables

    -- Window Settings
    t.window.display = 1                -- Index of the monitor to show the window in (number)
    
    t.window.x = 500               -- The x-coordinate of the window's position in the specified display (number)
    t.window.y = 120                  -- The y-coordinate of the window's position in the specified display (number)

    t.window.width = 1024
    t.window.height = 768
    t.window.minwidth = 1024     -- Minimum window width if the window is resizable (number)
    t.window.minheight = 768           -- Minimum window height if the window is resizable (number)

    t.window.fullscreen = false         -- Enable fullscreen (boolean)
    t.window.fullscreentype = "desktop" -- Choose between "desktop" fullscreen or "exclusive" fullscreen mode (string)                  

    t.window.title = "Lanthanides - Science Project"
    t.window.icon = "assets/imgs/Elements/Lanthanium_.png"
    t.window.borderless = false        
    t.window.resizable = false        


    -- Graphics Stuff
    t.window.vsync = 1 -- Gets rid of screen tearing
    t.window.stencil = 8
    t.window.highdpi = false
    t.window.usedpiscale = true         -- Enable automatic DPI scaling when highdpi is set to true as well (boolean)
    

    -- Activates random modules for LOVE2D
    t.modules.audio = true              -- Enable the audio module (boolean)
    t.modules.data = true               -- Enable the data module (boolean)
    t.modules.event = true              -- Enable the event module (boolean)
    t.modules.font = true               -- Enable the font module (boolean)
    t.modules.graphics = true           -- Enable the graphics module (boolean)
    t.modules.image = true              -- Enable the image module (boolean)
    t.modules.joystick = true           -- Enable the joystick module (boolean)
    t.modules.keyboard = true           -- Enable the keyboard module (boolean)
    t.modules.math = true               -- Enable the math module (boolean)
    t.modules.mouse = true              -- Enable the mouse module (boolean)
    t.modules.physics = true            -- Enable the physics module (boolean)
    t.modules.sound = true              -- Enable the sound module (boolean)
    t.modules.system = true             -- Enable the system module (boolean)
    t.modules.thread = true             -- Enable the thread module (boolean)
    t.modules.timer = true              -- Enable the timer module (boolean), Disabling it will result 0 delta time in love.update
    t.modules.touch = true              -- Enable the touch module (boolean)
    t.modules.video = true              -- Enable the video module (boolean)
    t.modules.window = true             -- Enable the window module (boolean)

end