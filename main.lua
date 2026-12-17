function love.load()
    love.window.setTitle("Protótipo Guitar Hero em Lua")
    love.window.setMode(600, 700)

    lanes = {
        { key = "a", x = 150, color = {0.2, 0.8, 0.2}, pressed = false }, -- Verde
        { key = "s", x = 250, color = {0.9, 0.2, 0.2}, pressed = false }, -- Vermelho
        { key = "j", x = 350, color = {0.9, 0.9, 0.2}, pressed = false }, -- Amarelo
        { key = "k", x = 450, color = {0.2, 0.5, 0.9}, pressed = false }  -- Azul
    }

    hitLineY = 580     
    hitWindow = 45     
    noteSpeed = 350     
    
    notes = {}          
    spawnTimer = 0
    spawnInterval = 0.5 

    score = 0
    combo = 0
    feedback = ""
    feedbackTimer = 0
end

function love.update(dt)
    spawnTimer = spawnTimer + dt
    if spawnTimer >= spawnInterval then
        spawnTimer = 0
        local randomLane = math.random(1, #lanes)
        table.insert(notes, {
            lane = randomLane,
            y = -20,
            hit = false
        })
    end

    for i = #notes, 1, -1 do
        local note = notes[i]
        note.y = note.y + noteSpeed * dt

        if note.y > hitLineY + hitWindow then
            combo = 0
            showFeedback("ERROU!")
            table.remove(notes, i)
        end
    end

    if feedbackTimer > 0 then
        feedbackTimer = feedbackTimer - dt
        if feedbackTimer <= 0 then feedback = "" end
    end
end

function love.keypressed(key)
    for laneIndex, lane in ipairs(lanes) do
        if key == lane.key then
            lane.pressed = true
            checkHit(laneIndex)
        end
    end
end

function love.keyreleased(key)
    for _, lane in ipairs(lanes) do
        if key == lane.key then
            lane.pressed = false
        end
    end
end

function checkHit(laneIndex)
    for i, note in ipairs(notes) do
        if note.lane == laneIndex then
            local distance = math.abs(note.y - hitLineY)
            if distance <= hitWindow then
                combo = combo + 1
                score = score + (100 * math.max(1, math.floor(combo / 5)))
                showFeedback("ACERTOU!")
                table.remove(notes, i)
                return
            end
        end
    end

    combo = 0
    showFeedback("FORA DE TEMPO!")
end

function showFeedback(text)
    feedback = text
    feedbackTimer = 0.5
end

function love.draw()
    for _, lane in ipairs(lanes) do
        love.graphics.setColor(0.3, 0.3, 0.3)
        love.graphics.line(lane.x, 0, lane.x, 700)

        if lane.pressed then
            love.graphics.setColor(lane.color)
            love.graphics.circle("fill", lane.x, hitLineY, 32)
        else
            love.graphics.setColor(lane.color)
            love.graphics.circle("line", lane.x, hitLineY, 30)
        end

        love.graphics.setColor(1, 1, 1)
        love.graphics.print(string.upper(lane.key), lane.x - 5, hitLineY + 45)
    end

    for _, note in ipairs(notes) do
        local lane = lanes[note.lane]
        love.graphics.setColor(lane.color)
        love.graphics.circle("fill", lane.x, note.y, 24)
        love.graphics.setColor(1, 1, 1)
        love.graphics.circle("fill", lane.x, note.y, 10)
    end

    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Pontos: " .. score, 20, 20)
    love.graphics.print("Combo: " .. combo .. "x", 20, 40)
    love.graphics.print(feedback, 260, 100)
end
