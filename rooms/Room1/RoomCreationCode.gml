//criando o controlador se ele ainda nao exise
if(!instance_exists(obj_controlador))
{
    instance_create_layer(0, 0,"Player", obj_controlador)
}