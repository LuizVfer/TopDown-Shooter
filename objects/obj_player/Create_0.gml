vel = 5
velv = 0
velh = 0
vel_tiro = 15
shake = 30
inv = false
inv_tempo = game_get_speed(gamespeed_fps) 
inv_timer = 0

alpha_val = 0.1


tempo_tiro = game_get_speed(gamespeed_fps) * 0.15
timer_tiro = tempo_tiro

movimento = function()
{
    var _up, _down, _left, _right;
    
    //pegando o input do usuario
    _up = keyboard_check(ord("W"))
    _down = keyboard_check(ord("S"))
    
    //checando para onde le se move
    velv = (_down - _up) * vel
    
    //alteando o eixo Y (movimentando na vertical)
    y += velv
    
    _right = keyboard_check(ord("D"))
    _left = keyboard_check(ord("A"))
    
    velh = (_right - _left) * vel
    
    x += velh
    
    //if(keyboard_check(ord("W")))
    //{
        //y -= vel
    //}
    //if(keyboard_check(ord("S")))
    //{
        //y += vel
    //}
    //if(keyboard_check(ord("A")))
    //{
        //x -= vel
    //}
    //if(keyboard_check(ord("D")))
    //{
        //x += vel
    //}
    
    //controlando a animaçao
    if(_up || _down || _left || _right)
    {
        image_speed = 1
    }
    else //nao estou me movendo
    {
        image_speed = 0
        image_index = 2
        
    }
    fica_room()
}

fica_room = function()
{
    //impedindo que ele saia pela esquerda
    if(x - sprite_width / 2 < 0) x = sprite_width / 2 
    //impedindoi que ele sia pela direita    
    if(x + sprite_width / 2 < 0) x = room_width - sprite_width / 2
        
    //impedindo q ele saia pela vertical
    y = clamp(y, sprite_height/2, room_height - sprite_height/2)
        
        
    
}


atirando= function()
{
    //pegando a direçao do player em relacao ao mouse
    var _dir = point_direction(x, y, mouse_x, mouse_y)
    
    // fazendo o player olhar para a direçao do mouse
    image_angle = _dir
    
    //criando o tiro
    //checando se o player esta apertando o botao esquedo do mouse
    timer_tiro --
    var _fire = mouse_check_button(mb_left)
    
    if(_fire && timer_tiro <= 0)
    {
        var _tiro = instance_create_layer(x, y, "Tiro", obj_tiro)
        _tiro.direction = _dir
        _tiro.image_angle = _dir
        _tiro.speed = vel_tiro
        timer_tiro = tempo_tiro
        
        //trocando para a sprite do tiro
        sprite_index = spr_player_tiro
    }
    
    if(sprite_index == spr_player_tiro && timer_tiro <= 0)
    {
        sprite_index = spr_player_andando
    }
    
    
    
}

levar_dano = function(_dano_player)
{
    //CHECANDO SE EU COLIDI COM O IMNIMOGO
    var _inimigo = instance_place(x, y, obj_inimigo_modelo)
    
    if(_inimigo && inv == false)
    {
        
        //ficando invenciavel
        inv_timer = inv_tempo
        
        global.vida -= _inimigo.dano;
        timer_levei_dano = game_get_speed(gamespeed_fps)
        
        //morrendo
        if(global.vida <= 0)
        {
            instance_destroy()
            game_restart()

        }
    }
}

perdendo_inv = function()
{
    
    
    if(inv_timer <= 0)
    {
        inv = false
        
        //eu fico visivel
        image_alpha = 1
    }
    else 
    {
        inv_timer --
    	//ficando invenciavel
        inv = true
        
        //ALTERANDO O IMAGE ALPHA
        image_alpha += alpha_val
        
        //alterando o alpha val com base na transparencia
        if( image_alpha > 1 || image_alpha <0) alpha_val *= -1
        
    }
}



