if (empuje_tiempo > 0) {
    empuje_tiempo -= 1;
    image_angle = sin(current_time / 22) * 2.5;
    image_yscale = 1 - abs(sin(current_time / 22)) * 0.035;
} else {
    image_angle = lerp(image_angle, 0, 0.35);
    image_yscale = lerp(image_yscale, 1, 0.35);
    tiempo_polvo = 0;
}

empuje_retraso_x = max(0, empuje_retraso_x - 1);
empuje_retraso_y = max(0, empuje_retraso_y - 1);
moviendo = empuje_tiempo > 0;

for (var _i = array_length(particulas_polvo) - 1; _i >= 0; _i--) {
    var _particula = particulas_polvo[_i];
    _particula.x += _particula.vx;
    _particula.y += _particula.vy;
    _particula.vy -= 0.01;
    _particula.vida -= 1;

    if (_particula.vida <= 0) {
        array_delete(particulas_polvo, _i, 1);
    } else {
        particulas_polvo[_i] = _particula;
    }
}
