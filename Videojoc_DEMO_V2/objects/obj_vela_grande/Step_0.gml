if (apagada) {
    image_index = 4;
    image_speed = 0;
    numero_aparicion = min(numero_aparicion + 1, 12);
    numero_tiempo += 1;
} else if (image_index >= 4) {
    image_index = 0;
}

for (var _i = array_length(particulas_extincion) - 1; _i >= 0; _i--) {
    var _particula = particulas_extincion[_i];
    _particula.x += _particula.vx;
    _particula.y += _particula.vy;
    _particula.vy += 0.025;
    _particula.vida -= 1;

    if (_particula.vida <= 0) {
        array_delete(particulas_extincion, _i, 1);
    } else {
        particulas_extincion[_i] = _particula;
    }
}
