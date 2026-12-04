function update_select()
    if btnp(0) then
        sel_idx -= 1
        if sel_idx < 1 then sel_idx = 1 end
    end
    if btnp(1) then
        sel_idx += 1
        if sel_idx > unlocked_lvl then sel_idx = unlocked_lvl end
    end
    if btnp(2) then
        sel_idx -= 8
        if sel_idx < 1 then sel_idx += 8 end
    end
    if btnp(3) then
        sel_idx += 8
        if sel_idx > unlocked_lvl then sel_idx -= 8 end
    end
    if btnp(4) then
        loadlevel(sel_idx)
        _upd = update_game
        _drw = draw_game
    end
    if btnp(5) then
        _upd = update_title
        _drw = draw_title
    end
end

function draw_select()
    cls(1)

    local title = "select level";
    local start_x, start_y = 6, 18
    local rows, cols = 5,8
    local w, h = 11,11
    local rad = 0
    local bg = 11
    local selcol = 8
    local tcol = 0
    local offset_x = w + 4
    local offset_y = h + 4

    -- title
    print("select level", 40, 6, 7)
    
    -- loop trhough levels, only make active unlocked levels
    for i=0, rows-1 do
        local ypos = i*offset_y+start_y
        
        for j=0,cols-1 do
            local index = (j+1)+(8*i)
            local xpos = j*offset_x+start_x

            if index > unlocked_lvl then
                bg = 5
                tcol = 6
            end

            rrectfill(xpos,ypos,w,h,rad,bg)
            print(index,xpos+6 - (#tostr(index)*2),ypos+3,tcol)

            if index == sel_idx then
                rrect(xpos-1,ypos-1,w+2,h+2,rad,selcol)
            end
        end
    end

    -- add in info bar for par score and star rating
    local my_y = 100
    line(start_x, my_y-5, start_x+115, my_y-5, 2)
    local par = levels[sel_idx].par
    local par_text = par > 0 and par or "-"
    local stars = best_stars[sel_idx]
    print("par:"..par_text, start_x, my_y, 7)
    print("stars", 70,my_y,7)
    if stars > 0 then spr(4,94,my_y-2) else spr(64,94,my_y-2) end
    if stars > 1 then spr(4,104,my_y-2)  else spr(64,104,my_y-2) end
    if stars > 2 then spr(4,114,my_y-2)  else spr(64,114,my_y-2) end
    line(start_x, my_y+9, start_x+115, my_y+9, 2)

    

    print("🅾️ to start, ❎ for main menu", start_x, 116, 3)
    
end