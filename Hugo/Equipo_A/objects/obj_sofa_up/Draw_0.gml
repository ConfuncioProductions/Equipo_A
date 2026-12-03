draw_self();

for (var _i = 0; _i < array_length(particulas_polvo); _i++) {
    var _particula = particulas_polvo[_i];
    draw_set_alpha(0.85 * (_particula.vida / _particula.vida_max));
    draw_set_color(make_color_rgb(125, 112, 92));
    var _px = round(_particula.x);
    var _py = round(_particula.y);
    draw_rectangle(_px, _py, _px + 1, _py + 1, false);
}

draw_set_alpha(1);
draw_set_color(c_white);
