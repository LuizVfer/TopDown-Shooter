global.shake = 0

treme_tela = function()
{
    //movendo a tela com base no valor do shake
    view_xport[0] = random_range(-global.shake, global.shake);
    view_yport[0] = random_range(-global.shake, global.shake);
    
    //se o valor do shake for maior do que 0, eu diminuo ele
    if (global.shake > 0)
    {
        global.shake *= 0.9
        
        //se o valor estiver muito proximo de 0 eu coloco ele em 0
        if(global.shake <= 0.1) global.shake = 0
    }
    
}