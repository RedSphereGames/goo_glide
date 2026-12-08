function update_title()
    if btnp(2) then 
        title_idx = mid(1, title_idx-1,#title_ele)
    elseif btnp(3) then 
        title_idx = mid(1, title_idx+1,#title_ele)
    end

    if btn(4) then
        if title_idx == 1 then
            loadlevel(unlocked_lvl)
            _upd = update_game
            _drw = draw_game
        elseif title_idx == 2 then
            -- select screen
            best_stars = best_stars or {}
            for i = 1, #levels do
                best_stars[i] = dget(i)
            end
            _upd = update_select
            _drw = draw_select
        elseif title_idx == 3 then
            extcmd('shutdown')
        end
    end
end

function draw_title()
    cls(0)
    draw_starfield()
    spr(65,40,6,7,1)
    spr(80,32,14,8,3)
    spr(72,32,38,8,4)
    draw_title_menu()
end

function draw_title_menu() 
    rectfill(35,76,91,110,0)
    local starty = 68
    for i=1,#title_ele do
        if title_idx == i then 
            print("▶ "..title_ele[i].." ◀", 56 - (#title_ele[i] *2),starty+(i*11),11)
        else
            print(title_ele[i], 64 - (#title_ele[i] *2),starty+(i*11),7)
        end
    end
end

function init_title_menu()
    run_menu()
end

function run_menu()
    title_idx = 1
    title_ele = {
        unlocked_lvl > 1 and "continue" or "new game",
        "select level",
        "quit"
    }
end