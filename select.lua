function update_select()
    if btnp(4) or btnp(5) then
        _upd = update_game
        _drw = draw_game
    end
end

function draw_select()
    cls(3)
    print("select screen",30,30,7)
end