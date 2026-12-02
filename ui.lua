function show_ui()
    show_top_bar()
    show_pc_bar()
    if lvl.hint then show_hint() end
    if player.state == "success" then show_level_end() end
end

function round_rect(x, y, w, h, r, col)
    -- core interior
    rectfill(x + r, y, x + w - 1 - r, y + h - 1, col)
    rectfill(x, y + r, x + w - 1, y + h - 1 - r, col)

    -- 1px corner pixels for a rounder curve when r >= 2
    if r >= 2 then
        local x2 = x + w - 1
        local y2 = y + h - 1
        pset(x + 1, y + 1, col)
        pset(x2 - 1, y + 1, col)
        pset(x + 1, y2 - 1, col)
        pset(x2 - 1, y2 - 1, col)
    end
end

-- if the level has a hint show in the bottom portion of the level, but above the hud
function show_hint()
    local lines = split(lvl.hint,"\n",false)
    local off = 5
    local x = 14
    local y = 80
    local w = 100
    local h = off*2 + #lines * 6
    round_rect(x,y,w,h,2,11)
    round_rect(x+1,y+1,w-2,h-2,2,5)
    round_rect(x+2,y+2,w-3,h-3,2,3)

    for i=1, #lines do
        print(lines[i], 64 - (#lines[i] *2), y + off + (i-1)*7, 7)
    end
end

function show_top_bar()
    local cx = 48
    if #cells >= 10 then cx = 46 end
    print("level "..lvl.idx,6,5,11)
    print("cells:"..#cells,cx,5,11)
    print("moves:"..moves,90,5,11)
end

function show_pc_bar()
    local pc = get_percentage()
    round_rect(13,115,102,10,2,3)
    round_rect(14,116,100,8,2,0)
    round_rect(15,117,99,7,2,1)
    round_rect(14,116,pc,8,2,11)
    print(pc.."%", 64 - (#tostr(pc)*2), 118, 7)
end

function get_percentage()
    return flr(#cells / lvl.total * 100)
end

function show_level_end()
    print("success", 40, 40, 7)
end

function show_game_end()
    print("completed", 40, 40, 7)
end