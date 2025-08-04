event_inherited()

distancia_minima = 400
vel_max = 4
vida = 1
shake = 20
ped_min = 5
ped_max = 10

tempo_mudar_movimento = game_get_speed(gamespeed_fps) * random_range(1, 5)

//metodo seguir player
seguir_player = function()
{
    if(object_exists(obj_player))
    {
        var _seguir = point_distance(x, y, obj_player.x, obj_player.y)
        
        if(_seguir < distancia_minima)
        {
            // pengando a direçao do player
            var _dir = point_direction(x, y, obj_player.x, obj_player.y)
            direction = _dir
            speed = 3
        }
        
    }
}