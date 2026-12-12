// Movimiento del fantasma y su interaccion.

// Velocidad (px/frame). Ajustable.
spd = 6;

// Caja de pies: hitbox pequeno en la base del fantasma (evita la mascara
// gigante del sprite y permite llegar pegado a las paredes).
pies_medio_ancho = 24;   // semiancho de la caja
pies_alto = 18;          // alto de la caja

// Paredes de la sala (caja interior transitable). Imagen Habitacion 1536x1024.
// Pared del fondo (banda horizontal superior): su base esta sobre y=330.
pared_izq = 120;
pared_der = 1440;
pared_arriba = 330;
pared_abajo = 900;

// Interaccion.
radio_interaccion = 150;
tecla_interactuar = ord("E");
interactivo = noone;
