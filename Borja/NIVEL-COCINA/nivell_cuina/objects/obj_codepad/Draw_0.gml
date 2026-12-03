draw_self();

var s = image_xscale;
var ph = (pant_y2 - pant_y1) * s;
var cxp = x + (pant_x1 + pant_x2) / 2 * s;
var cyp = y + (pant_y1 + pant_y2) / 2 * s;

// display digital de 7 segmentos
var dh = ph * 0.40;
var dw = dh * 0.52;
var q = dw * 0.16;
var gap = dw * 0.45;
var total = lung_max * dw + (lung_max - 1) * gap;
var x0 = cxp - total / 2;
var y0 = cyp - dh / 2 + ph * 0.10;
var col_lit = make_colour_rgb(150, 225, 255);
var col_off = make_colour_rgb(40, 60, 70);
var i, j, ch;
for (i = 0; i < lung_max; i++) {
    ch = (i < string_length(intro)) ? string_char_at(intro, i + 1) : "-";
    var dx = x0 + i * (dw + gap);
    var segs;
    switch (ch) {
        case "0": segs = [1,1,1,1,1,1,0]; break;
        case "1": segs = [0,1,1,0,0,0,0]; break;
        case "2": segs = [1,1,0,1,1,0,1]; break;
        case "3": segs = [1,1,1,1,0,0,1]; break;
        case "4": segs = [0,1,1,0,0,1,1]; break;
        case "5": segs = [1,0,1,1,0,1,1]; break;
        case "6": segs = [1,0,1,1,1,1,1]; break;
        case "7": segs = [1,1,1,0,0,0,0]; break;
        case "8": segs = [1,1,1,1,1,1,1]; break;
        case "9": segs = [1,1,1,1,0,1,1]; break;
        case "-": segs = [0,0,0,0,0,0,1]; break;
        default:  segs = [0,0,0,0,0,0,0]; break;
    }
    // ordre segments: a(top) b(dalt-dreta) c(dbux-dreta) d(bottom) e(dbux-esq) f(dalt-esq) g(mitja)
    var sx, sy, sw, sh;
    for (j = 0; j < 7; j++) {
        draw_set_colour((segs[j] == 1) ? col_lit : col_off);
        switch (j) {
            case 0: sx = dx + q; sy = y0; sw = dw - 2*q; sh = q; break;
            case 1: sx = dx + dw - q; sy = y0 + q; sw = q; sh = dh/2 - 1.5*q; break;
            case 2: sx = dx + dw - q; sy = y0 + dh/2 + q/2; sw = q; sh = dh/2 - 1.5*q; break;
            case 3: sx = dx + q; sy = y0 + dh - q; sw = dw - 2*q; sh = q; break;
            case 4: sx = dx; sy = y0 + dh/2 + q/2; sw = q; sh = dh/2 - 1.5*q; break;
            case 5: sx = dx; sy = y0 + q; sw = q; sh = dh/2 - 1.5*q; break;
            default: sx = dx + q; sy = y0 + dh/2 - q/2; sw = dw - 2*q; sh = q; break;
        }
        draw_rectangle(sx, sy, sx + sw, sy + sh, false);
    }
}

if (resultat != "") {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_colour(resultat_col);
    draw_text_transformed(cxp, y + (pant_y2 - 6) * s, resultat, ph * 0.17 / 11, ph * 0.17 / 11, 0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

if (tecla_flash >= 0) {
    var rx1, rx2, ry1, ry2, idx;
    var ky = [0, ky1, ky2, ky3, ky4, ky5];
    if (tecla_flash <= 9) {
        idx = tecla_flash - 1;
        rx1 = kx1 + (idx mod 3) * (kx2 - kx1);
        rx2 = rx1 + (kx2 - kx1);
        ry1 = ky[idx div 3 + 1];
        ry2 = ky[idx div 3 + 2];
    }
    else if (tecla_flash == 10) {
        rx1 = kx1; rx2 = kx2; ry1 = ky4; ry2 = ky5;
    }
    else if (tecla_flash == 12) {
        rx1 = kx2; rx2 = kx3; ry1 = ky4; ry2 = ky5;
    }
    else {
        rx1 = kx3; rx2 = kx4; ry1 = ky4; ry2 = ky5;
    }
    draw_set_alpha(0.45);
    draw_set_colour(c_white);
    draw_rectangle(x + rx1 * s, y + ry1 * s, x + rx2 * s, y + ry2 * s, false);
    draw_set_alpha(1);
}
