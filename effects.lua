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

function draw_starfield()
    for star in all(starfield) do
        local offset = flr((timer+star.startspr)/(star.spd) % #starfield_sprts) + 1 
        spr(starfield_sprts[offset],star.x, star.y)
    end
end