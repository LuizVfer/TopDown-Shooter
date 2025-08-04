chocar = function ()
{
    // quando a animaçao acabar, eu viro um inimigo
    if(image_index >= image_number - 1)
    {
        //criando o inimigo
        instance_change(obj_inimigo_pequeno, true)
    }
}