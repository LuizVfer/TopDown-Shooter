draw_text(20, 20, "Vida " + string(global.vida))
draw_text(20, 40, "Level " + string(global.level))

//apontando para o inimigo grande mais proximo do player
//SE o inimigo grande existe e SE o player existe
if(instance_exists(obj_inimigo_grande) && instance_exists(obj_player))
{
    //procurando o inimigo grande mais proximo da layer
    // rodando o codigo de dentro do player
    with(obj_player)
    {
        var _inimigo_prox =  instance_nearest(x, y, obj_inimigo_grande)
        //apontando para o inimigo 
        var _dir = point_direction(x, y, _inimigo_prox.x, _inimigo_prox.y)
        
        //peggando a largura da view
        var _width = camera_get_view_width(view_camera[0]);
        
        //desenhando a seta
        draw_sprite_ext(spr_seta, 0, _width / 2, 100, 0.6, 0.6, _dir, c_white, 1)
    }
   
}