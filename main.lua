function love.load(args)
    gridX = 30
    gridY = 20
    cellSize = 20
    timer = 0
    directionQueue = {'right'}
    canMove = true
    snakeHead = love.graphics.newImage("thyluth.png")

    snake = {{
        x = 3,
        y = 1
    }, {
        x = 2,
        y = 1
    }, {
        x = 1,
        y = 1
    }}

    snakeFoodPosition = {
        x = math.random(1, gridX),
        y = math.random(1, gridY)
    }
end

function love.update(dt)
    timer = timer + dt
    if timer >= 0.15 then
        timer = 0

        if #directionQueue > 1 then
            table.remove(directionQueue, 1)
        end

        nextXPosition = snake[1].x
        nextYPosition = snake[1].y

        if directionQueue[1] == 'right' then
            nextXPosition = snake[1].x + 1
            if nextXPosition > gridX then
                canMove = false
            end
        elseif directionQueue[1] == 'left' then
            nextXPosition = snake[1].x - 1
            if nextXPosition < 1 then
                canMove = false
            end
        elseif directionQueue[1] == 'up' then
            nextYPosition = snake[1].y - 1
            if nextYPosition < 1 then
                canMove = false
            end
        elseif directionQueue[1] == 'down' then
            nextYPosition = snake[1].y + 1
            if nextYPosition > gridY then
                canMove = false
            end
        end

        for snakeIndex, snakePart in ipairs(snake) do
            if snakeIndex ~= #snake and nextXPosition == snakePart.x and nextYPosition == snakePart.y then
                canMove = false
            end
        end

        if canMove then
            table.insert(snake, 1, {
                x = nextXPosition,
                y = nextYPosition
            })

            if snakeFoodPosition.x == snake[1].x and snakeFoodPosition.y == snake[1].y then
                snakeFoodPosition = {
                    x = math.random(1, gridX),
                    y = math.random(1, gridY)
                }
            else
                table.remove(snake)
            end
        end
    end
end

function love.keypressed(key)
    if key == 'right' and directionQueue[#directionQueue] ~= 'right' and directionQueue[#directionQueue] ~= 'left' then
        table.insert(directionQueue, 'right')

    elseif key == 'left' and directionQueue[#directionQueue] ~= 'left' and directionQueue[#directionQueue] ~= 'right' then
        table.insert(directionQueue, 'left')

    elseif key == 'up' and directionQueue[#directionQueue] ~= 'up' and directionQueue[#directionQueue] ~= 'down' then
        table.insert(directionQueue, 'up')

    elseif key == 'down' and directionQueue[#directionQueue] ~= 'down' and directionQueue[#directionQueue] ~= 'up' then
        table.insert(directionQueue, 'down')
    end
end

function love.draw()
    if canMove then
        love.graphics.setLineWidth(10)
        love.graphics.setColor(.945, .471, .631)
        love.graphics.rectangle('line', 0, 0, gridX * cellSize, gridY * cellSize)

        for snakeIndex, snakePart in ipairs(snake) do
            if snakeIndex == 1 then
                love.graphics.setColor(1, 1, 1)
                love.graphics.draw(snakeHead, (snakePart.x - 1) * cellSize, (snakePart.y - 1) * cellSize)
            else
                love.graphics.setColor(.851, .824, .769)
                love.graphics.rectangle('fill', (snakePart.x - 1) * cellSize, (snakePart.y - 1) * cellSize, cellSize,
                    cellSize)
            end
        end

        love.graphics.setColor(1, .06, .33)
        love.graphics.rectangle('fill', (snakeFoodPosition.x - 1) * cellSize, (snakeFoodPosition.y - 1) * cellSize,
            cellSize, cellSize)
    else
        love.graphics.setLineWidth(10)
        love.graphics.setColor(.945, .471, .631)
        love.graphics.print("You Lose!", 200, 200)
    end
end

function love.mousepressed(x, y, button, istouch, presses)
    if button == 1 then
        love.load()
    end
end
