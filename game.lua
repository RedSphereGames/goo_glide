function update_game()
    if btnp(4) or btnp(5) then
        _upd = update_completed
        _drw = draw_completed
    end
end

function draw_game()
    cls(3)
    print("game screen",30,30,7)
end