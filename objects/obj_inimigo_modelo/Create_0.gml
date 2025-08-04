
//variaveis comuns
vida = 1
shake = 1
vel_max = 1
ped_min = 1
ped_max = 2
dano = 1
dar_dano = false
ped_vel_min = 10
ped_vel_max = 20


tempo_mudar_movimento = game_get_speed(gamespeed_fps) * random(8)
timer_movimento = tempo_mudar_movimento


//comportamentos 
// nao sair da tela
//metodo definir movimento incial 
define_movimento = function ()
{
    //direçao aleatoria
    direction = irandom(359)
    speed = random(vel_max)
    
    image_angle = direction
}

//metodo mudar movimento
mudar_movimento = function()
{
    timer_movimento --
    
    if(timer_movimento <= 0)
    {
        define_movimento()
        timer_movimento = tempo_mudar_movimento
    }
    
}

//metodo ficar na room
ficar_room = function()
{
    image_angle = direction
    //impedindo q ele saia room
    if (x - sprite_width / 2 < 0 || x + sprite_width / 2 > room_width)
    {
        hspeed *= -1
    }
    
    if (y - sprite_height / 2 < 0 || y + sprite_height /2 > room_width)
    {
        vspeed *= -1
    }
}

//metodo tomar de tomar dano do tiro
levar_dano = function(_dano)
{
    //garantindo que se a pessoa nao passar valor para o dano ele vai vale 1
    if(_dano == undefined)
    {
        _dano = 1
    }
    
    vida -= _dano
    
    if(vida <= 0)
    {
        instance_destroy()
        
        // me explodindo
        explodir()
        
        if (global.shake < shake) global.shake = shake
    }
}

explodir = function ()
{
    var _rastro = instance_create_layer(x, y, "Tiro", obj_inimigo_vestigio)
    
    _rastro.image_angle = irandom(359)
    
    //criando um numero de pedaçoes aleatorios
    var _qtd = irandom_range(ped_min, ped_max)
    
    //criando os pedaços
    repeat(_qtd)
    {
        var _pedaco = instance_create_layer(x, y, "Tiro", obj_inimigo_pedaco)
        
        _pedaco.speed = random_range(ped_vel_min, ped_vel_max)
        _pedaco.direction = irandom(359)
        _pedaco.image_angle = _pedaco.direction
        
        //informando se o meu pedaço deve ou nao colidir
        _pedaco.dar_dano = dar_dano
    }    

}


define_movimento()