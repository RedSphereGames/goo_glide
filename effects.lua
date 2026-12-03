function init_starfield()
    starfield_sprts = {15,31,47,63,47,31}
    starfield = {}
    for i=1,30 do
        local starf = {
            x = flr(rnd(128)),
            y = flr(rnd(128)),
            spd = rnd(20)+10,
            startspr = flr(rnd(#starfield_sprts))+1
        }
        add(starfield,starf)
    end
end

function init_shake()
    shake = 0
end

function draw_starfield()
    for star in all(starfield) do
        local offset = flr((timer+star.startspr)/(star.spd) % #starfield_sprts) + 1 
        spr(starfield_sprts[offset],star.x, star.y)
    end
end

function shake_camera()
    if shake > 0 then
        camera(rnd(1) -0.5, rnd(1) -0.5)
        shake -= 1
    else
        camera(0,0)
    end
end


function create_splash()
    for i = 1, 10 do
        local ang = atan2(-player.dx, -player.dy) + (rnd(0.4) - 0.2)
        local spd = 0.6 + rnd(1.4)
        add(splats, {
            x = player.x + 4 + player.dx * 4,
            y = player.y + 4 + player.dy * 4,
            dx = cos(ang) * spd,
            dy = sin(ang) * spd,
            life = 8 + flr(rnd(8)),
            col = 11
        })
    end
end

function update_splats()
    for p in all(splats) do
        p.x += p.dx
        p.y += p.dy
        p.dx *= 0.95
        p.dy *= 0.95
        p.dy = p.dy * 0.95 + 0.12
        p.life -= 1
        if p.life <= 0 then
            del(splats, p)
        end
    end
end

function draw_splats()
    for p in all(splats) do
        local r = p.life > 4 and 1 or 0
        if r > 0 then
            circfill(p.x, p.y, r, p.col)
        else
            pset(p.x, p.y, p.col)
        end
    end
end