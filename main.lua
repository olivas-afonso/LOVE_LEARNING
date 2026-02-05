function love.load()
    --Define world parameters
    x_grav = 0
    y_grav = 50
    world = love.physics.newWorld(x_grav, y_grav, 0)
    
    --Define window parameters
    x_window = 800
    y_window = 800



    ground = {}
    ground.height = 100
    ground.width = 800
    ground.body = love.physics.newBody(world, x_window/2, y_window - ground.height/2)
    ground.shape = love.physics.newRectangleShape(ground.width, ground.height)
    ground.fixture = love.physics.newFixture(ground.body, ground.shape)
    
    circle1 = {}
    circle1.body = love.physics.newBody(world, 200, 200, "dynamic")
    circle1.shape = love.physics.newCircleShape(50)
    circle1.fixture = love.physics.newFixture(circle1.body, circle1.shape, 1)
    circle1.fixture:setRestitution(0.9)





    love.window.setMode(x_window, y_window)
end

function love.update(dt)
    world:update(dt)
end

function love.draw()
    --love.graphics.rectangle("fill", 0, 700, ground.y_size, ground.x_size, 20, 20) 
    love.graphics.circle("fill", circle1.body:getX(), circle1.body:getY(), 50)
    love.graphics.polygon("fill", ground.body:getWorldPoints(ground.shape:getPoints()))
   
end
