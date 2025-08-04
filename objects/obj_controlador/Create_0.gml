randomize()

global.level = 1
global.vida = 3
reinicia_timer = game_get_speed(gamespeed_fps)

//inicia a room
inicia_room = function()
{
    //alterando as dimensones da room
    var _width = irandom_range (2000, 5000)
    var _height = irandom_range (2000, 5000)
    room_width = _width
    room_height = _height
    
    //alterando a minha layer
    //escolhendo o background
    var _bg = choose(spr_bg, spr_bg2, spr_bg3)
    var _lay_id = layer_get_id("Background")
    var _lay_bg = layer_background_get_id(_lay_id)
    layer_background_sprite(_lay_bg, _bg)
    
    //criando o screenshake
    instance_create_layer(0, 0, layer, obj_screenshake)
    //criando o player
    var _x = irandom_range(0 + 100, room_width - 100)
    var _y = irandom_range(0 + 100 , room_height - 100)
    if(!instance_exists(obj_player))
    {
        instance_create_layer(_x, _y, "Player", obj_player)
    }
    
    gerar_inimigos()
}

gerar_inimigos = function()
{
    //defindo uma quandotidade de inimgios
    var _qtd = irandom_range(3,5) * global.level
    
    repeat(_qtd)
    {
        //escolhendo uma posicao aleatoria para os inimigos
        var _x = irandom_range(100, room_width - 100)
        var _y = irandom_range(100, room_height - 100)
        
        //instanciando o inimigos
        var _inimigo =instance_create_layer(_x, _y, "Inimigos", obj_inimigo_grande)
        //checando a distancia para o player
        if(instance_exists(obj_player))
        {
            //pegando a distancia do inimigo para o player
            var _dist = point_distance(_inimigo.x, _inimigo.y, obj_player.x, obj_player.y)
            
            //se a distancia for mtt curta eu mato o inimigo
            if(_dist < 100)
            {
                //destruindo o inimigo sem executar o destroy dele
                instance_destroy(_inimigo, false)
                
            }
        }
        
        
    }
     
}

passa_level = function()
{
    //checando quantos inimigos grandes existem
    var _qtd_inimigos = instance_number(obj_inimigo_grande)
    
    //reiniciando o jogo
    if( _qtd_inimigos <= 0)
    {
        //so reinicio quando o timer zerar
        reinicia_timer --
        if(reinicia_timer <= 0)
        {
            room_restart()
            //aumentando o level
            global.level ++
            reinicia_timer = game_get_speed(gamespeed_fps)
        }
    }
    
}


