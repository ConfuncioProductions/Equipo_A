function hay_guardado() {
    return file_exists("savegame.json");
}

function guardar_partida() {
    var _pl = noone;
    if (instance_exists(obj_player_humano)) _pl = instance_find(obj_player_humano, 0);
    else if (instance_exists(obj_player)) _pl = instance_find(obj_player, 0);
    else if (instance_exists(obj_player2)) _pl = instance_find(obj_player2, 0);
    else if (instance_exists(Tester)) _pl = instance_find(Tester, 0);
    else if (instance_exists(Fantasma)) _pl = instance_find(Fantasma, 0);

    var _x = _pl != noone ? _pl.x : -1;
    var _y = _pl != noone ? _pl.y : -1;
    var _forma = variable_global_exists("forma_activa") ? object_get_name(global.forma_activa) : "obj_player";

    var _d = {
        sala: room_get_name(room),
        x: _x,
        y: _y,
        forma: _forma,
        llave: variable_global_exists("tiene_llave") ? global.tiene_llave : false,
        inventario: variable_global_exists("inventario") ? global.inventario : [],
        code_ok: variable_global_exists("code_ok") ? global.code_ok : false,
        pistas: variable_global_exists("pistas_fantasma") ? global.pistas_fantasma : [],
        velas_apag: variable_global_exists("velas_apagadas_por_fantasma") ? global.velas_apagadas_por_fantasma : false,
        r1vis: variable_global_exists("room1_visitada") ? global.room1_visitada : false,
        rcvis: variable_global_exists("room_cocina_visitada") ? global.room_cocina_visitada : false,
        intro: variable_global_exists("intro_fantasma_visto") ? global.intro_fantasma_visto : false,
        sofa_up: [0, 0],
        sofa_down: [0, 0],
        sofa_ver: [0, 0],
        velas_p: [],
        velas_g: []
    };
    if (instance_exists(obj_sofa_up)) _d.sofa_up = [obj_sofa_up.x, obj_sofa_up.y];
    if (instance_exists(obj_sofa_down)) _d.sofa_down = [obj_sofa_down.x, obj_sofa_down.y];
    if (instance_exists(obj_sofa_ver)) _d.sofa_ver = [obj_sofa_ver.x, obj_sofa_ver.y];
    var _n = instance_number(obj_vela_pequena);
    for (var _i = 0; _i < _n; _i++) {
        var _v = instance_find(obj_vela_pequena, _i);
        _d.velas_p[array_length(_d.velas_p)] = _v.apagada;
    }
    var _n2 = instance_number(obj_vela_grande);
    for (var _j = 0; _j < _n2; _j++) {
        var _w = instance_find(obj_vela_grande, _j);
        _d.velas_g[array_length(_d.velas_g)] = _w.apagada;
    }

    global.estado_guardado_mem = _d;

    var _json = json_stringify(_d);
    if (file_exists("savegame.json")) file_delete("savegame.json");
    var _f = file_text_open_write("savegame.json");
    file_text_write_string(_f, _json);
    file_text_close(_f);
    msg = "guardado OK (" + string(string_length(_json)) + " chars)";
    msg_t = 300;
}

function iniciar_carga() {
    if (variable_global_exists("pedir_carga")) global.pedir_carga = false;
    msg = "carga: paso 0";
    msg_t = 600;
    paso_t = 0;
    carga_estado = 0;
}

function paso_carga() {
    if (paso_t > 0) {
        paso_t--;
        return;
    }
    if (carga_estado == 0) {
        _txt = "";
        if (variable_global_exists("estado_guardado_mem") && is_struct(global.estado_guardado_mem)) {
            _d = global.estado_guardado_mem;
            msg = "carga: desde memoria";
            msg_t = 600;
        } else if (hay_guardado()) {
            var _f = file_text_open_read("savegame.json");
            _txt = file_text_read_string(_f);
            file_text_close(_f);
            _d = json_decode(_txt);
            if (!is_struct(_d)) {
                var _first = json_primer_objeto(_txt);
                if (_first != "") _d = json_decode(_first);
            }
            msg = "carga: fichero " + string(string_length(_txt)) + " chars";
            msg_t = 1200;
        } else {
            msg = "carga: no hay guardado";
            msg_t = 300;
            pausa = false;
            carga_estado = -1;
            return;
        }
        if (!is_struct(_d)) {
            msg = "carga: JSON invalido [" + string_copy(_txt, 1, 60) + "]";
            msg_t = 3600;
            pausa = false;
            carga_estado = -1;
            return;
        }
        _d = normalizar_guardado(_d);
        global.estado_guardado_mem = _d;
        paso_t = 20;
        carga_estado = 1;
    } else if (carga_estado == 1) {
        global.tiene_llave = _d.llave;
        global.code_ok = _d.code_ok;
        global.velas_apagadas_por_fantasma = _d.velas_apag;
        global.room1_visitada = _d.r1vis;
        global.room_cocina_visitada = _d.rcvis;
        global.intro_fantasma_visto = _d.intro;
        msg = "carga: paso 1 flags OK";
        msg_t = 600;
        paso_t = 20;
        carga_estado = 2;
    } else if (carga_estado == 2) {
        global.inventario = _d.inventario;
        global.pistas_fantasma = _d.pistas;
        msg = "carga: paso 2 arrays OK";
        msg_t = 600;
        paso_t = 20;
        carga_estado = 3;
    } else if (carga_estado == 3) {
        if (_d.x >= 0) {
            global.entrada_x = _d.x;
            global.entrada_y = _d.y;
            if (_d.sala == "rm_cocina") {
                global.player_x = _d.x;
                global.player_y = _d.y;
            }
        } else {
            global.entrada_x = -1;
            global.entrada_y = -1;
        }
        msg = "carga: paso 3 pos OK";
        msg_t = 600;
        paso_t = 20;
        carga_estado = 4;
    } else if (carga_estado == 4) {
        var _forma = asset_get_index(_d.forma);
        if (_forma > 0) global.forma_activa = _forma;
        msg = "carga: paso 4 forma=" + _d.forma;
        msg_t = 600;
        paso_t = 20;
        carga_estado = 5;
    } else if (carga_estado == 5) {
        var _sala = asset_get_index(_d.sala);
        if (_sala <= 0) _sala = Room1;
        global.carga_sala_destino = _sala;
        msg = "carga: paso 5 sala=" + _d.sala;
        msg_t = 600;
        paso_t = 20;
        carga_estado = 6;
    } else if (carga_estado == 6) {
        carga_estado = 7;
        msg = "carga: paso 6 saltando sala";
        msg_t = 600;
        paso_t = 5;
    }
}

function aplicar_estado_sala() {
    var _d = global.estado_sala_guardado;
    if (!is_struct(_d)) return;
    if (instance_exists(obj_sofa_up) && is_array(_d.sofa_up)) {
        obj_sofa_up.x = _d.sofa_up[0];
        obj_sofa_up.y = _d.sofa_up[1];
    }
    if (instance_exists(obj_sofa_down) && is_array(_d.sofa_down)) {
        obj_sofa_down.x = _d.sofa_down[0];
        obj_sofa_down.y = _d.sofa_down[1];
    }
    if (instance_exists(obj_sofa_ver) && is_array(_d.sofa_ver)) {
        obj_sofa_ver.x = _d.sofa_ver[0];
        obj_sofa_ver.y = _d.sofa_ver[1];
    }
    var _n = instance_number(obj_vela_pequena);
    var _vp = is_array(_d.velas_p) ? _d.velas_p : [];
    for (var _i = 0; _i < _n && _i < array_length(_vp); _i++) {
        var _v = instance_find(obj_vela_pequena, _i);
        if (_vp[_i]) {
            _v.apagada = true;
            _v.image_index = 4;
            _v.image_speed = 0;
        }
    }
    var _n2 = instance_number(obj_vela_grande);
    var _vg = is_array(_d.velas_g) ? _d.velas_g : [];
    for (var _j = 0; _j < _n2 && _j < array_length(_vg); _j++) {
        var _w = instance_find(obj_vela_grande, _j);
        if (_vg[_j]) {
            _w.apagada = true;
            _w.image_index = 4;
            _w.image_speed = 0;
        }
    }
    global.estado_sala_guardado = noone;
}

function partida_nueva() {
    global.estado_guardado_mem = noone;
    global.tiene_llave = false;
    global.inventario = [];
    global.code_ok = false;
    global.pistas_fantasma = [];
    global.velas_apagadas_por_fantasma = false;
    global.room1_visitada = false;
    global.room_cocina_visitada = false;
    global.intro_fantasma_visto = false;
    global.forma_activa = obj_player;
    global.entrada_x = -1;
    global.entrada_y = -1;
    global.player_x = -1;
    global.player_y = -1;
    room_goto(Room1);
}

function json_primer_objeto(_s) {
    var _len = string_length(_s);
    var _start = -1;
    var _depth = 0;
    var _in_str = false;
    var _esc = false;
    for (var _i = 1; _i <= _len; _i++) {
        var _c = string_char_at(_s, _i);
        if (_start < 0) {
            if (_c == "{") {
                _start = _i;
                _depth = 1;
            }
        } else {
            if (_in_str) {
                if (_esc) _esc = false;
                else if (_c == "\\") _esc = true;
                else if (_c == "\"") _in_str = false;
            } else {
                if (_c == "\"") _in_str = true;
                else if (_c == "{") _depth++;
                else if (_c == "}") {
                    _depth--;
                    if (_depth == 0) return string_copy(_s, _start, _i - _start + 1);
                }
            }
        }
    }
    return "";
}

function normalizar_guardado(_d) {
    var _def = {
        sala: "Room1", x: -1, y: -1, forma: "obj_player",
        llave: false, inventario: [], code_ok: false, pistas: [],
        velas_apag: false, r1vis: false, rcvis: false, intro: false,
        sofa_up: [0, 0], sofa_down: [0, 0], sofa_ver: [0, 0],
        velas_p: [], velas_g: []
    };
    var _nom = variable_struct_get_names(_def);
    for (var _i = 0; _i < array_length(_nom); _i++) {
        if (variable_struct_exists(_d, _nom[_i])) {
            variable_struct_set(_def, _nom[_i], variable_struct_get(_d, _nom[_i]));
        }
    }
    return _def;
}
