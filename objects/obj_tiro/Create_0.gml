image_xscale = 2
image_yscale = image_xscale;

timer_destruir = game_get_speed(gamespeed_fps) * 6

dano = 1

shake = 3




//voltando o tiro ao tamanho normal
efeito_tamanho = function()
{
    image_xscale = lerp(image_xscale, 1, .08)
    image_yscale = image_xscale
}

destruir_tiro = function()
{
    timer_destruir --
    
    if(timer_destruir <= 0)
    {
        instance_destroy()
    }
}


efeito_tiro  = function ()
{
    //me desenhando
    draw_self();
    
    //mudando o blendmode
    gpu_set_blendmode(bm_add)
    //desenhando o sprite do efeito
    draw_sprite_ext(spr_tiro_efeito, 0, x, y, image_xscale * 1.1, image_yscale * 1.1, image_angle, c_red, 0.7)
    
    gpu_set_blendmode(bm_normal)
}

//colidindo com inimigo
colide_inimigo = function()
{    
    var _inimigo = instance_place(x, y, obj_inimigo_modelo)
    
    //se eu colidi com o inimigo
    if(_inimigo)
    {
        _inimigo.levar_dano(dano)
        
        //me destruindo
        instance_destroy()
        
        //criando o impacto
        instance_create_layer(x, y, "Tiro", obj_tiro_impacto)
        
        //fazendo a tela tremer
        //checar se o valor que eu passar é maior q o valor atual 
        if (global.shake < shake) global.shake = shake
    } 
}

