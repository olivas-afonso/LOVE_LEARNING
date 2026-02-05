function love.load()
    --Define world parameters
    x_grav = 0
    y_grav = 100

    --Define window parameters
    x_window = 800
    y_window = 800


    world = love.physics.newWorld(x_grav, y_grav, 0)
    circle1 = {}
    circle1.body = love.physics.newBody(world, 200, 200, "dynamic")
    circle1.shape = love.physics.newCircleShape(50)
    circle1.fixture = love.physics.newFixture(circle1.body, circle1.shape, 1)
    circle1.fixture:setRestitution(0.9)

    ground = {}
    ground.x_size = 200
    ground.y_size = 800
    ground.body = love.physics.newBody(world, x_window/2, y_window - ground.y_size/2, "static")
    ground.shape = love.physics.newRectangleShape(ground.x_size, ground.y_size)
    ground.fixture = love.physics.newFixture(ground.body, ground.shape)



    love.window.setMode(x_window, y_window)
end

function love.update(dt)
    world:update(dt)
end

function love.draw()
    love.graphics.circle("fill", circle1.body:getX(), circle1.body:getY(), 50)
    love.graphics.rectangle("fill", 0, 600, ground.y_size, ground.x_size, 20, 20)
end

