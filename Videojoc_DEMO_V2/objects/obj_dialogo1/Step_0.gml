// Cerrar el cuadro de texto únicamente al pulsar Enter o la barra espaciadora
if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)|| keyboard_check_pressed(ord("E"))) {
    instance_destroy();
}