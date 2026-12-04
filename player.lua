player = {
    x = 64,
    y = 64,
    dx = 0,
    dy = 0,
    spd = 4,
    state = "idle",
    spr = 1,
    waittime = 10
}

function draw_player()
    spr(player.spr,player.x,player.y)
end

function update_player()

    
    
    if player.state == "waiting" then -- on level load
        player.dx, player.dy = 0, 0
        addcell()
        player.waittime -= 1
        if player.waittime <= 0 then
            if btn() == 0 then
                player.waittime = 10
                player.state = "idle"
            end
        end


    elseif player.state == "idle" then -- waiting for input

        -- level reset button
        if btnp(4) then
            reset_level()
        end

        -- return to main title screen
        if btnp(5) then
            unlocked_lvl = dget(0)
            run_menu()
            reset_level()
            _upd = update_title
            _drw = draw_title
            return
        end

        if shake <= 0 then
            player.spr = 1
        end

        -- player input, sets dx and dy then transitions to moving
        player.dx, player.dy = 0, 0
        if btnp(0) then player.dx = -1 
        elseif btnp(1) then player.dx = 1 
        elseif btnp(2) then player.dy = -1 
        elseif btnp(3) then player.dy = 1 end
        if player.dx != 0 or player.dy != 0 then
            player.state = "moving"
            return
        end

        -- cehck to see if we've covered all the empty spaces with goo
        -- and go to success state for end of level popup and to save level data
        if #cells == lvl.total then
            save_level()
            
            player.state = "success"
            popup = {
                t = 0,
                y = 90,
                target_y = 32,
                stars = get_stars(moves,lvl.par),
                delay = 30,
                viewstars = {0,0,0},
                shown = 1
            }
            return
        end



    elseif player.state == "moving" then -- player is moving
        

        -- change sprite based on movement direction
        if player.dx != 0 then
            player.spr = 2
        elseif player.dy != 0 then
            player.spr = 3
        end

        -- collision checks
        if player.x % 8 == 0 and player.y % 8 == 0 then
        
            -- get curent position with map offset
            local ty = (player.y - 16) / 8
            local tx = player.x / 8

            -- get reference to the current tile (for move trackign and goo painting)
            local curr_tile = mget(lvl.celx + tx, lvl.cely + ty) 

            -- get the next tile coordinates based on movement direction
            local next_tx = tx + player.dx
            local next_ty = ty + player.dy

            -- get the next tile reference
            local tile = mget(lvl.celx + next_tx, lvl.cely + next_ty)
            
            -- check tile to see if is a wall (flag 0)
            if fget(tile, 0) then
                -- add tiem to shake_camera
                shake = 2
                sfx(flr(rnd(3)))
                create_splash()

                -- change sprites to wall hit sprites
                if player.dx == 1 then player.spr = 17 end
                if player.dx == -1 then player.spr = 16 end
                if player.dy == 1 then player.spr = 19 end
                if player.dy == -1 then player.spr = 18 end
                addcell()
                moves += 1
                player.state="idle"
                return
            end
            addcell()
        end
        player.x += player.dx * player.spd
        player.y += player.dy * player.spd
        

    elseif player.state == "success" then -- level is completed
        player.dx, player.dy = 0, 0
        player.spr = 1
        local nextlevel = lvl.idx+1
        if btn(4) then 
            if nextlevel <= #levels then
                loadlevel(nextlevel)
            else
                loadlevel(1)
                _upd = update_completed
                _drw = draw_completed
            end
        end
        -- return to main title screen
        if btnp(5) then
            unlocked_lvl = dget(0)
            music_on = false
            reset_level()
            _upd = update_title
            _drw = draw_title
            run_menu()
            return
        end
    end
    

end

function addcell() 
    local mycell = {x=player.x, y=player.y, spr=20}
    for cell in all(cells) do
        if cell.x == mycell.x and cell.y == mycell.y then
            return
        end
    end
    add(cells, mycell)
end

function draw_cells()
    for c in all(cells) do
        spr(c.spr,c.x,c.y)
    end
end