//se eu devo ou nao dar dano nos inimigos
dar_dano = false

//colisao com o inimigo
colidindo = function()
{
    if (dar_dano)
    {
        //checando se eu colidi com o inimigo
        var _inimigo = instance_place(x, y, obj_inimigo_modelo)
        if (_inimigo)
        {
            //Executando com se eu colidi com o inimigo
            _inimigo.levar_dano()
            
            //destruindo o pedaço
            instance_destroy()
        }
    }
}