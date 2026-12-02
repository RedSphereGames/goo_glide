function update_game()
    update_player()
end

function draw_game()
    cls(0)
    shake_camera()
    draw_level()
    draw_cells()
    draw_player()
    camera(0,0)
    show_hint()
    show_ui()
end