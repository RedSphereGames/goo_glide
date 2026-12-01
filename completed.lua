function update_completed()
    if btnp(4) or btnp(5) then
        _upd = update_title
        _drw = draw_title
    end
end

function draw_completed()
    cls(3)
    print("completed screen",30,30,7)
end