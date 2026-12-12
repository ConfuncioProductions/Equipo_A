var cx = (mouse_x - x) / image_xscale;
var cy = (mouse_y - y) / image_yscale;
if (flash_t > 0) {
    flash_t--;
    if (flash_t == 0) tecla_flash = -1;
}
if (resultat_t > 0) {
    resultat_t--;
    if (resultat_t == 0) resultat = "";
}

if (mouse_check_button_pressed(mb_left)) {
    if (point_in_rectangle(cx, cy, kx1, ky1, kx4, ky5)) {
        var col = 0;
        if (cx < kx2) col = 1;
        else if (cx < kx3) col = 2;
        else col = 3;
        var fila = 0;
        if (cy < ky2) fila = 1;
        else if (cy < ky3) fila = 2;
        else if (cy < ky4) fila = 3;
        else fila = 4;

        if (fila <= 3) {
            var idx = (fila - 1) * 3 + col;   // 1..9
            if (string_length(intro) < lung_max) {
                intro = intro + string(idx);
                tecla_flash = idx;
                flash_t = 6;
                resultat = "";
            }
        }
        else {
            if (col == 2) {                    // el 0
                if (string_length(intro) < lung_max) {
                    intro = intro + "0";
                    tecla_flash = 12;
                    flash_t = 6;
                    resultat = "";
                }
            }
            else if (col == 1) {               // BORRAR
                intro = string_copy(intro, 1, max(0, string_length(intro) - 1));
                tecla_flash = 10;
                flash_t = 6;
                resultat = "";
            }
            else if (col == 3) {               // OK
                tecla_flash = 11;
                flash_t = 6;
                if (intro == code_correcte) {
                    obert = true;
                    resultat = "ACCES CONCEDIT";
                    resultat_col = c_lime;
                }
                else {
                    resultat = "CODI INCORRECTE";
                    resultat_col = c_red;
                    intro = "";
                }
                resultat_t = room_speed * 2;
            }
        }
    }
}

if (obert) {
    global.code_ok = true;
    guardar_partida();
    room_goto(Biblioteca);
}
