function _init()
    cls(0)
    timer = 0
    cartdata("goo_glide_v2")
    unlocked_lvl = dget(0)
    if unlocked_lvl < 1 then
        unlocked_lvl = 1
        dset(0, 1)
    end
    
    init_title_menu()
    init_starfield()
    init_levels()
    
    best_stars = best_stars or {}
    for i = 1, #levels do
        best_stars[i] = dget(i)
    end

    sel_idx = sel_idx or 1
    
    init_shake()
    loadlevel(unlocked_lvl)
    _upd = update_select
    _drw = draw_select
    
end

function _update60()
    timer += 1
    _upd()
end

function _draw()
    _drw()
end