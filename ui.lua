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


function update_level_end()
    if player.state=="success" then
        popup.t += 1
        local diff = popup.target_y - popup.y
        if abs(diff) > 0.25 then
            popup.y += diff * 0.15
        else
            popup.y = popup.target_y
        end

        for i=1, 3 do
            if popup.t == i*30 + 30 then
                popup.viewstars[i] = 1
                if popup.stars >= i then
                    sfx(i+2)
                end
            end
        end
    end
end

function show_level_end()
    if player.state=="success" then
        local leveltext = "level "..tostr(lvl.idx).." complete"
        local buttontext1 = "press 🅾️ to continue"
        local buttontext2 = "press ❎ for main menu"

        rrectfill(12,popup.y-2,104,68,2,11)
        rrectfill(14,popup.y,100,64,2,1)
        print(leveltext, 64-(#leveltext*2), popup.y+8,7)
        spr(32,32,popup.y+20,2,2)
        spr(32,56,popup.y+20,2,2)
        spr(32,80,popup.y+20,2,2)

        for i=1,3 do
            if popup.stars >= i and popup.viewstars[i] == 1 then
                spr(34,(24*i)+8, popup.y+20,2,2)
            end
        end

        if popup.t >= 140 then
            print(buttontext1, 64-(#buttontext1*2), popup.y+44,7)
            print(buttontext2, 64-(#buttontext2*2), popup.y+52,7)
        end
    end

end

function show_game_end()
    print("completed", 40, 40, 7)

end




