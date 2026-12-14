// Si entramos en contacto con el muro, volvemos a la posición segura anterior
var _dx = x - xprevious;
var _dy = y - yprevious;

// Volver al punto seguro previo
x = xprevious;
y = yprevious;

// Intentar avanzar solo en X si no hay colisión
if (_dx != 0 && !place_meeting(x + _dx, y, Prestatges_O)) {
    x += _dx;
}

// Intentar avanzar solo en Y si no hay colisión
if (_dy != 0 && !place_meeting(x, y + _dy, Prestatges_O)) {
    y += _dy;
}
