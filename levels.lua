
function init_levels()
    levels = {}
    splats = {}
    cells = {}
    moves = 0
    poptimer = 0
    splattimer = 0
    levels = {
        { idx = 1, par=4, total=18, hint="fill the maze with goo\nto beat the level" },
        { idx = 2, par=10, total=26, hint="press 🅾️ to\nrestart a level" },
        { idx = 3, par=8, total=33, hint="press ❎ to return\nto main menu" },
        { idx = 4, par=9, total=60 },
        { idx = 5, par=9, total=30 },
    }
    popup = {
        t = 0,
        yt = 30,
        y = 128,
        target_y = 32,
        delay = 30,
        stars = 0,
        viewstars = {0,0,0},
        shown = 0
    }
end


function draw_level()
    map(lvl.celx,lvl.cely,0,16,16,12)
end

function get_spawn(cx, cy)
  for ty = cy, cy + 11 do
    for tx = cx, cx + 15 do
      if fget(mget(tx, ty), 1) then
        return tx - cx, ty - cy
      end
    end
  end
  return 1, 1
end

function loadlevel(idx)
    popup.shown = 0
    lvl = levels[idx]
    lvl.idx = idx
    lvl.celx = ((idx - 1) % 8) * 16
    lvl.cely = flr((idx - 1) / 8) * 12

    local sx, sy = get_spawn(lvl.celx, lvl.cely)
    lvl.spawnx = sx
    lvl.spawny = sy

    player.x = lvl.spawnx * 8
    player.y = 16 + (lvl.spawny * 8)
    player.dx, player.dy = 0, 0
    player.waittime = 10
    player.state = "waiting"
    cells = {}
    moves = 0
end

function reset_level()
    cells = {}
    moves = 0
    player.x = lvl.spawnx * 8
    player.y = 16 + (lvl.spawny * 8)
    player.dx = 0
    player.dy = 0
    player.state = "waiting"
    player.waiting = 0
end

function get_stars(moves, par)
  if par <= 0 then return 0 end
  if moves <= par then return 3 end
  if moves <= flr(par * 1.35) then return 2 end
  return 1
end

function save_level()
  local next = lvl.idx+1
  if next > #levels then next = #levels end -- stops the game saving a level beyond whats been created
  dset(0, next) -- save next unlocked level

  -- check current level stars and only save over if new star rating is bigger than the old one
  local old_stars = dget(lvl.idx)
  local new_stars = get_stars(moves,lvl.par)
  if new_stars > old_stars then
    dset(lvl.idx, new_stars)
  end
end

function wipe_save()
    for i=0,63 do
        dset(i,0)
    end
    unlocked_lvl=1
end