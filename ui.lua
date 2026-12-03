function show_ui()
    show_top_bar()
    show_pc_bar()
    show_hint()
    if player.state == "success" then show_level_end() end
end


-- if the level has a hint show in the bottom portion of the level, but above the hud
function show_hint()
        if lvl.hint then
        local lines = split(lvl.hint,"\n",false)
        local off = 5
        local x = 14
        local y = 80
        local w = 100
        local h = off*2 + #lines * 6
        rrectfill(x,y,w,h,1,11)
        rrectfill(x+1,y+1,w-2,h-2,1,5)
        rrectfill(x+2,y+2,w-3,h-3,1,3)

        for i=1, #lines do
            print(lines[i], 64 - (#lines[i] *2), y + off + (i-1)*7, 7)
        end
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
    rrectfill(13,115,102,10,1,3)
    rrectfill(14,116,100,8,1,0)
    rrectfill(15,117,99,7,1,1)
    rrectfill(14,116,pc,8,1,11)
    print(pc.."%", 64 - (#tostr(pc)*2), 118, 7)
end

function get_percentage()
    return flr(#cells / lvl.total * 100)
end

function show_level_end()
    save_level()
    local text = "success: "..tostr(get_stars(moves,lvl.par)).." stars won"
    print(text, 64 - (#text*2), 40, 7)
end

function show_game_end()
    print("completed", 40, 40, 7)
end

