//perdendo velocidade
speed  *= .9

//desaparecer
image_alpha -= 0.005

//me destruindo ao sumir totalmente
if(image_alpha <= 0) instance_destroy();
    
colidindo()