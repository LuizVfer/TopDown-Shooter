event_inherited()

vida = 10
vel_max = 3
ped_min = 5
ped_max = 10
ped_min = 10
ped_max = 15
ped_vel_min = 20
ped_vel_max = 30
dar_dano = true



shake = 30

tempo_mudar_movimento = game_get_speed(gamespeed_fps) * random_range(5, 12)

tempo_botar_ovo = game_get_speed(gamespeed_fps) * 5
timer_botar_ovo = tempo_botar_ovo

botar_ovo = function()
{
    timer_botar_ovo --
    if(timer_botar_ovo <= 0)
    {
        instance_create_layer(x, y, "Inimigos", obj_inimigo_ovo)
        timer_botar_ovo = tempo_botar_ovo
    }
}