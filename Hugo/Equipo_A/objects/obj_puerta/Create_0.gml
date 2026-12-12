image_speed = 0;
image_index = 0;
abriendo = false;
puerta_abierta = false;
depth = -y;

if (!variable_global_exists("room1_visitada")) global.room1_visitada = false;
if (!variable_global_exists("room_test_visitada")) global.room_test_visitada = false;
if (!variable_global_exists("room1_forma")) global.room1_forma = obj_player;
if (!variable_global_exists("room_test_forma")) global.room_test_forma = obj_player;
if (!variable_global_exists("bloquear_transicion_puerta")) global.bloquear_transicion_puerta = false;

if (room == Room1) global.room1_visitada = true;
else if (room == RoomTest) global.room_test_visitada = true;
