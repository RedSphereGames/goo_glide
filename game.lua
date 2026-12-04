function update_game()
    update_player()
    update_splats()
    update_level_end()
end

function draw_game()
    cls(0)
    shake_camera()
    draw_level()
    draw_cells()
    draw_splats()
    draw_player()
    camera(0,0)
    show_hint()
    show_ui()
    show_level_end()
end