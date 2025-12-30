#include "colors.inc"
#include "skies.inc"
#include "mecha.inc"

#declare sky_vect = z

#declare T = clock
#declare SCurve = (T*T) * (3-(2*T))


#declare cam_loc = <-787.900, -1461.950, -51.150>
#declare lookat = <-80.350, 22.100, -290.000>

#declare light_loc = <(262.900 - (1000 * SCurve)) , -195.900, (69.550 - (35 * SCurve)) >

camera {  //  Camera StdCam
  location  cam_loc
  direction <0.0,     0.0,  1.9067>
  sky       sky_vect
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   lookat
}

#declare flare_type = "50MM"

#include "lnsflare.inc"

light_source { light_loc White }

light_source { <(262.900 - (1000 * SCurve)) , -195.900, (69.550 - (35 * SCurve)) >
               color rgb < 0.8, 0.8, 0.3 > }

sky_sphere { S_Cloud5 rotate -90*x rotate 180*clock*z }

#declare Cabeza = object {
  #include "mecha.in2"
  texture {
    Rojo
  }
  scale <25.0, 15.0, 20.0>
  rotate 90.0*x
  translate  <0.05, 38.0, 79.05>
}

#declare Visera = object {
  #include "mecha.in2"
  texture {
    Cristal_visera
  }
  scale <23.0, 10.0, 15.0>
  rotate 90.0*x
  translate  <0.05, 30.35, 79.0>
}

#declare Disparo_alto = object {
  #include "mecha.in3"
  texture {
    Rojo
  }
  scale <7.0, 10.0, 10.0>
  rotate <0.0, 0.0, 0.0>
  translate  <-0.4, 41.850001, 99.200001>
}
#declare Disparos_alto = union {
  object { Disparo_alto }
  sphere { // Dispara2
    <0,0,0>,1
    texture {
      Verde
    }
    scale <5.0, 3.0, 2.0>
    translate  <-0.4, 28.15, 104.6>
  }
}

#declare Disparo_lado = object {
  #include "mecha.in3"
  texture {
    Rojo
  }
  scale <7.0, 7.0, 15.0>
  rotate <0.0, 0.0, 0.0>
  translate  <33.0, -12.55, 116.700002>
}
#declare Disparos_lado = union {
  object { Disparo_lado }
  sphere { // Dispara
    <0,0,0>,1
    texture {
      Amarillo
    }
    scale <5.0, 3.0, 3.0>
    rotate <0.0, 0.0, 0.0>
    translate  <33.0, -22.25, 124.9>
  }
  rotate 70.0*y
  translate  <-87.850001, 51.600001, 72.950001>
}

#declare Disparo_lado1 = object {
  #include "mecha.in3"
  texture {
    Rojo
  }
  scale <7.0, 7.0, 15.0>
  rotate <0.0, 0.0, 0.0>
  translate  <33.0, -12.55, 116.700002>
}
#declare Disparos_lado1 = union {
  object { Disparo_lado1 }
  sphere { // Dispara1
    <0,0,0>,1
    texture {
      Amarillo
    }
    scale <5.0, 3.0, 3.0>
    rotate <0.0, 0.0, 0.0>
    translate  <33.0, -22.25, 124.9>
  }
  rotate -70.0*y
  translate  <65.650001, 52.150001, 10.7>
}
#declare Cabeza_entera = union {
  object { Cabeza }
  object { Visera }
  object { Disparos_alto }
  object { Disparos_lado }
  object { Disparos_lado1 }
}

#declare Tronco = object {
  #include "mecha.in6"
  texture {
    Rojo
  }
  scale <30.0, 20.0, 30.0>
  translate  <0.0, 72.700001, -9.3>
}
#declare Cuello_entero = union {
  cylinder { // Cuello
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <10.0, 10.0, 40.0>
    translate  <0.0, 68.250001, 22.7>
  }
  torus { // Anilla_cuello
    1.5, 0.5  rotate -x*90
    texture {
      Cromado_oscuro
    }
    scale <10.0, 10.0, 3.0>
    rotate 15.0*x
    translate  <0.0, 67.75, 60.8>
  }
  torus { // Anilla_cuello1
    1.5, 0.5  rotate -x*90
    texture {
      Cromado_oscuro
    }
    scale <10.0, 10.0, 3.0>
    translate  <0.0, 69.300001, 22.8>
  }
}
#declare Antecanyon = prism {
  conic_sweep
  linear_spline
  0.0,1.0
  5  // control points
  <-0.019908, -2.00051>,
  <1.0, 0.027735>,
  <-0.007317, 1.993704>,
  <-1.0, -0.00051>,
  <-0.019908, -2.00051>
  rotate <90,0,90>
  scale <30.0, 30.0, 500.0>
  translate  <250.0, 0.0, -417.0>
}
#declare Arma = difference {
  object { Antecanyon }
  box { // cortador
    <-1, -1, -1>, <1, 1, 1>
    scale 100.0
    translate  <250.300004, 0.0, -410.200006>
  }
  texture {
    Cromado_arma
  }
  translate  <-107.25, 68.0, -170.2>
}
#declare Arma_y_canyon = union {
  object { Arma }
  cylinder { // canyon
    <0,0,1>, <0,0,0>, 1 open
    texture {
      Cromado
    }
    scale <10.0, 10.0, 20.0>
    translate  <142.850002, 68.000001, -500.400007>
  }
}
#declare Brazo_entero = union {
  sphere { // Articulacion
    <0,0,0>,1
    texture {
      Negro
    }
    scale 10.0
    translate  <69.15, 68.4, 0.6>
  }
  cylinder { // AnteHombro
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <7.0, 7.0, 50.0>
    rotate 45.0*y
    translate  <72.6, 68.45, 4.25>
  }
  superellipsoid { // Hombro
    <1.0, 1.0>
    texture {
      Blanco
    }
    scale 30.0
    rotate 40.0*y
    translate  <126.15, 68.45, 60.0>
  }
  sphere { // Articulacion1
    <0,0,0>,1
    texture {
      Negro
    }
    scale 10.0
    rotate -35.0*y
    translate  <141.9, 68.4, 35.7>
  }
  cylinder { // Antebrazo
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <7.0, 7.0, 50.0>
    translate  <142.2, 67.8, -20.25>
  }
  sphere { // Articulacion2
    <0,0,0>,1
    texture {
      Negro
    }
    scale 10.0
    translate  <142.2, 67.95, -25.25>
  }
  cylinder { // Brazo
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <7.0, 7.0, 50.0>
    translate  <142.2, 67.8, -80.25>
  }
  sphere { // Articulacion3
    <0,0,0>,1
    texture {
      Negro
    }
    scale 10.0
    translate  <142.2, 67.95, -85.25>
  }
  object { Arma_y_canyon }
}
#declare Antecanyon1 = prism {
  conic_sweep
  linear_spline
  0.0,1.0
  5  // control points
  <-0.019908, -2.00051>,
  <1.0, 0.027735>,
  <-0.007317, 1.993704>,
  <-1.0, -0.00051>,
  <-0.019908, -2.00051>
  rotate <90,0,90>
  scale <30.0, 30.0, 500.0>
  translate  <250.0, 0.0, -417.0>
}
#declare Arma1 = difference {
  object { Antecanyon1 }
  box { // cortador1
    <-1, -1, -1>, <1, 1, 1>
    scale 100.0
    translate  <250.300004, 0.0, -410.200006>
  }
  texture {
    Cromado_arma
  }
  translate  <-107.25, 68.0, -170.2>
}
#declare Arma_y_canyon1 = union {
  object { Arma1 }
  cylinder { // canyon1
    <0,0,1>, <0,0,0>, 1 open
    texture {
      Cromado
    }
    scale <10.0, 10.0, 20.0>
    translate  <142.850002, 68.000001, -500.400007>
  }
}
#declare Brazo_entero1 = union {
  sphere { // Articulacion4
    <0,0,0>,1
    texture {
      Negro
    }
    scale 10.0
    translate  <69.15, 68.4, 0.6>
  }
  cylinder { // AnteHombro1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <7.0, 7.0, 50.0>
    rotate 45.0*y
    translate  <72.6, 68.45, 4.25>
  }
  superellipsoid { // Hombro1
    <1.0, 1.0>
    texture {
      Blanco
    }
    scale 30.0
    rotate 40.0*y
    translate  <126.15, 68.45, 60.0>
  }
  sphere { // Articulacion5
    <0,0,0>,1
    texture {
      Negro
    }
    scale 10.0
    rotate -35.0*y
    translate  <141.9, 68.4, 35.7>
  }
  cylinder { // Antebrazo1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <7.0, 7.0, 50.0>
    translate  <142.2, 67.8, -20.25>
  }
  sphere { // Articulacion6
    <0,0,0>,1
    texture {
      Negro
    }
    scale 10.0
    translate  <142.2, 67.95, -25.25>
  }
  cylinder { // Brazo1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <7.0, 7.0, 50.0>
    translate  <142.2, 67.8, -80.25>
  }
  sphere { // Articulacion7
    <0,0,0>,1
    texture {
      Negro
    }
    scale 10.0
    translate  <142.2, 67.95, -85.25>
  }
  object { Arma_y_canyon1 }
  rotate -180.0*z
  translate  135.0*y
}
#declare Cuerpo = union {
  object { Tronco }
  superellipsoid { // Turbina
    <1.0, 0.1>
    texture {
      Rojo
    }
    scale <20.0, 20.0, 50.0>
    translate  <-20.6, 112.5, -27.75>
  }
  superellipsoid { // Turbina1
    <1.0, 0.1>
    texture {
      Rojo
    }
    scale <20.0, 20.0, 50.0>
    translate  <20.6, 112.5, -27.75>
  }
  object { Cuello_entero }
  object { Brazo_entero }
  object { Brazo_entero1 }
}

#declare Pierna = object {
  #include "mecha.in7"
  texture {
    Rojo
  }
  scale <20.0, 40.0, 50.0>
  rotate 90.0*x
  translate  <-15.0, 97.65, -376.05>
}

#declare Espinilla = object {
  #include "mecha.in8"
  texture {
    Rojo
  }
  scale <20.0, 40.0, 50.0>
  rotate <-90.0, 0.0, 180.0>
  translate  <-54.800001, 97.650001, -607.750009>
}
#declare Pie = object {
  #include "mecha.i14"
  texture {
    Rojo
  }
  scale <20.0, 20.0, 30.0>
  translate  <0.0, 62.9, -732.95>
}

#declare Pie1 = object {
  #include "mecha.i12"
  texture {
    Negro
  }
  scale <20.0, 20.0, 10.5>
  translate  <0.0, 75.750001, -732.450011>
}

#declare Pie_entero = union {
  object { Pie }
  object { Pie1 }
  translate  <-35.150001, 8.3, 0.6>
}
#declare Pierna_entera = union {
  torus { // Anilla_cadera1
    1.5, 0.5  rotate -x*90
    texture {
      Cromado_oscuro
    }
    scale <13.0, 13.0, 10.0>
    translate  <-34.100001, 72.850001, -218.200003>
  }
  cylinder { // Antepierna
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <15.0, 15.0, 60.0>
    translate  <-35.55, 73.9, -281.3>
  }
  object { Pierna }
  sphere { // Articulacion9
    <0,0,0>,1
    texture {
      Negro
    }
    scale <20.0, 20.0, 15.0>
    translate  <-35.6, 74.55, -288.6>
  }
  sphere { // Articulacion10
    <0,0,0>,1
    texture {
      Negro
    }
    scale <10.0, 30.0, 30.0>
    rotate 0.0*x
    translate  <-34.750001, 73.500001, -493.350007>
  }
  object { Espinilla }
  cylinder { // Hacia_pie
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <10.0, 10.0, 18.0>
    translate  <-34.650001, 71.200001, -705.500011>
  }
  object { Pie_entero }
  translate  -10.0*x
}

#declare Pierna1 = object {
  #include "mecha.in7"
  texture {
    Rojo
  }
  scale <20.0, 40.0, 50.0>
  rotate 90.0*x
  translate  <-15.0, 97.65, -376.05>
}

#declare Espinilla1 = object {
  #include "mecha.in8"
  texture {
    Rojo
  }
  scale <20.0, 40.0, 50.0>
  rotate <-90.0, 0.0, 180.0>
  translate  <-54.800001, 97.650001, -607.750009>
}
#declare Pie2 = object {
  #include "mecha.i14"
  texture {
    Rojo
  }
  scale <20.0, 20.0, 30.0>
  translate  <0.0, 62.9, -732.95>
}

#declare Pie3 = object {
  #include "mecha.i12"
  texture {
    Negro
  }
  scale <20.0, 20.0, 10.5>
  translate  <0.0, 75.750001, -732.450011>
}

#declare Pie_entero1 = union {
  object { Pie2 }
  object { Pie3 }
  translate  <-35.150001, 8.3, 0.6>
}
#declare Pierna_entera1 = union {
  torus { // Anilla_cadera2
    1.5, 0.5  rotate -x*90
    texture {
      Cromado_oscuro
    }
    scale <13.0, 13.0, 10.0>
    translate  <-34.100001, 72.850001, -218.200003>
  }
  cylinder { // Antepierna1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <15.0, 15.0, 60.0>
    translate  <-35.55, 73.9, -281.3>
  }
  object { Pierna1 }
  sphere { // Articulacion11
    <0,0,0>,1
    texture {
      Negro
    }
    scale <20.0, 20.0, 15.0>
    translate  <-35.6, 74.55, -288.6>
  }
  sphere { // Articulacion12
    <0,0,0>,1
    texture {
      Negro
    }
    scale <10.0, 30.0, 30.0>
    rotate 0.0*x
    translate  <-34.750001, 73.500001, -493.350007>
  }
  object { Espinilla1 }
  cylinder { // Hacia_pie1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <10.0, 10.0, 18.0>
    translate  <-34.650001, 71.200001, -705.500011>
  }
  object { Pie_entero1 }
  translate  80.0*x
}
#declare Cadera_entera = union {
  torus { // Anilla_cadera
    1.5, 0.5  rotate -x*90
    texture {
      Cromado_oscuro
    }
    scale 10.0
    translate  <0.0, 72.85, -155.5>
  }
  torus { // Anilla_cintura
    1.5, 0.5  rotate -x*90
    texture {
      Cromado_oscuro
    }
    scale 10.0
    translate  <0.0, 72.85, -102.95>
  }
  superellipsoid { // Cadera
    <0.1, 0.1>
    texture {
      Rojo
    }
    scale <70.0, 30.0, 30.0>
    translate  <0.0, 74.4, -186.0>
  }
  cylinder { // Cintura
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <15.0, 15.0, 50.0>
    translate  <0.4, 73.25, -152.95>
  }
  object { Pierna_entera }
  object { Pierna_entera1 }
}
#declare Misil24 = union {
  cylinder { // Cuerpo_misil24
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil24
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -72.2>
}
#declare Misil13 = union {
  cylinder { // Cuerpo_misil13
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil13
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -52.2>
}
#declare Misil14 = union {
  cylinder { // Cuerpo_misil14
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil14
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -52.2>
}
#declare Misil15 = union {
  cylinder { // Cuerpo_misil15
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil15
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -62.2>
}
#declare Misil16 = union {
  cylinder { // Cuerpo_misil16
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil16
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -62.2>
}
#declare Misil17 = union {
  cylinder { // Cuerpo_misil17
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil17
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -62.2>
}
#declare Misil18 = union {
  cylinder { // Cuerpo_misil18
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil18
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -62.2>
}
#declare Misil19 = union {
  cylinder { // Cuerpo_misil19
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil19
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -62.2>
}
#declare Misil20 = union {
  cylinder { // Cuerpo_misil20
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil20
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -72.2>
}
#declare Misil21 = union {
  cylinder { // Cuerpo_misil21
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil21
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -72.2>
}
#declare Misil22 = union {
  cylinder { // Cuerpo_misil22
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil22
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -72.2>
}
#declare Misil23 = union {
  cylinder { // Cuerpo_misil23
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil23
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -72.2>
}
#declare Misil8 = union {
  cylinder { // Cuerpo_misil8
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil8
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -42.2>
}
#declare Misil9 = union {
  cylinder { // Cuerpo_misil9
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil9
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -42.2>
}
#declare Misil10 = union {
  cylinder { // Cuerpo_misil10
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil10
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -52.2>
}
#declare Misil11 = union {
  cylinder { // Cuerpo_misil11
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil11
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -52.2>
}
#declare Misil12 = union {
  cylinder { // Cuerpo_misil12
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil12
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -52.2>
}
#declare Misil4 = union {
  cylinder { // Cuerpo_misil4
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil4
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -32.2>
}
#declare Misil5 = union {
  cylinder { // Cuerpo_misil5
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil5
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -42.2>
}
#declare Misil6 = union {
  cylinder { // Cuerpo_misil6
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil6
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -42.2>
}
#declare Misil7 = union {
  cylinder { // Cuerpo_misil7
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil7
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -42.2>
}
#declare Misil = union {
  cylinder { // Cuerpo_misil
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -32.2>
}
#declare Misil1 = union {
  cylinder { // Cuerpo_misil1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil1
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -32.2>
}
#declare Misil2 = union {
  cylinder { // Cuerpo_misil2
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil2
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -32.2>
}
#declare Misil3 = union {
  cylinder { // Cuerpo_misil3
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil3
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -32.2>
}
#declare Misiles = union {
  object { Misil24 }
  object { Misil13 }
  object { Misil14 }
  object { Misil15 }
  object { Misil16 }
  object { Misil17 }
  object { Misil18 }
  object { Misil19 }
  object { Misil20 }
  object { Misil21 }
  object { Misil22 }
  object { Misil23 }
  object { Misil8 }
  object { Misil9 }
  object { Misil10 }
  object { Misil11 }
  object { Misil12 }
  object { Misil4 }
  object { Misil5 }
  object { Misil6 }
  object { Misil7 }
  object { Misil }
  object { Misil1 }
  object { Misil2 }
  object { Misil3 }
}
#declare Misil25 = union {
  cylinder { // Cuerpo_misil25
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil25
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -72.2>
}
#declare Misil26 = union {
  cylinder { // Cuerpo_misil26
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil26
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -52.2>
}
#declare Misil27 = union {
  cylinder { // Cuerpo_misil27
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil27
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -52.2>
}
#declare Misil28 = union {
  cylinder { // Cuerpo_misil28
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil28
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -62.2>
}
#declare Misil29 = union {
  cylinder { // Cuerpo_misil29
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil29
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -62.2>
}
#declare Misil30 = union {
  cylinder { // Cuerpo_misil30
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil30
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -62.2>
}
#declare Misil31 = union {
  cylinder { // Cuerpo_misil31
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil31
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -62.2>
}
#declare Misil32 = union {
  cylinder { // Cuerpo_misil32
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil32
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -62.2>
}
#declare Misil33 = union {
  cylinder { // Cuerpo_misil33
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil33
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -72.2>
}
#declare Misil34 = union {
  cylinder { // Cuerpo_misil34
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil34
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -72.2>
}
#declare Misil35 = union {
  cylinder { // Cuerpo_misil35
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil35
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -72.2>
}
#declare Misil36 = union {
  cylinder { // Cuerpo_misil36
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil36
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -72.2>
}
#declare Misil37 = union {
  cylinder { // Cuerpo_misil37
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil37
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -42.2>
}
#declare Misil38 = union {
  cylinder { // Cuerpo_misil38
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil38
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -42.2>
}
#declare Misil39 = union {
  cylinder { // Cuerpo_misil39
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil39
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -52.2>
}
#declare Misil40 = union {
  cylinder { // Cuerpo_misil40
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil40
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -52.2>
}
#declare Misil41 = union {
  cylinder { // Cuerpo_misil41
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil41
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -52.2>
}
#declare Misil42 = union {
  cylinder { // Cuerpo_misil42
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil42
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -32.2>
}
#declare Misil43 = union {
  cylinder { // Cuerpo_misil43
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil43
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -42.2>
}
#declare Misil44 = union {
  cylinder { // Cuerpo_misil44
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil44
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -42.2>
}
#declare Misil45 = union {
  cylinder { // Cuerpo_misil45
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil45
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -42.2>
}
#declare Misil46 = union {
  cylinder { // Cuerpo_misil46
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil46
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -32.2>
}
#declare Misil47 = union {
  cylinder { // Cuerpo_misil47
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil47
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -32.2>
}
#declare Misil48 = union {
  cylinder { // Cuerpo_misil48
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil48
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -32.2>
}
#declare Misil49 = union {
  cylinder { // Cuerpo_misil49
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil49
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -32.2>
}
#declare Misiles1 = union {
  object { Misil25 }
  object { Misil26 }
  object { Misil27 }
  object { Misil28 }
  object { Misil29 }
  object { Misil30 }
  object { Misil31 }
  object { Misil32 }
  object { Misil33 }
  object { Misil34 }
  object { Misil35 }
  object { Misil36 }
  object { Misil37 }
  object { Misil38 }
  object { Misil39 }
  object { Misil40 }
  object { Misil41 }
  object { Misil42 }
  object { Misil43 }
  object { Misil44 }
  object { Misil45 }
  object { Misil46 }
  object { Misil47 }
  object { Misil48 }
  object { Misil49 }
  rotate 180.0*z
  translate  <252.0, -270.0, 0.0>
}
#declare Lanzamisiles = union {
  superellipsoid { // Lanzar
    <0.1, 0.1>
    texture {
      Rojo
    }
    scale <30.0, 70.0, 30.0>
    translate  <124.500002, -134.050002, 181.500003>
  }
  box { // Placa_negra
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <25.0, 1.0, 25.0>
    translate  <125.25, -63.8, 181.65>
  }
  box { // Placa_negra1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <25.0, 1.0, 25.0>
    translate  <125.25, -204.0, 181.05>
  }
  object { Misiles }
  object { Misiles1 }
  scale 0.7
  translate  <-22.65, 0.0, -251.500004>
}
#declare Lanzamisil_all = union {
  torus { // Articula_lanzar
    1.5, 0.5  rotate -x*90
    texture {
      Cromado_oscuro
    }
    scale <5.0, 5.0, 3.0>
    translate  <57.55, -95.0, -103.45>
  }
  cylinder { // Agarra_lanzar
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <5.0, 5.0, 35.0>
    rotate -15.0*y
    translate  <60.6, -95.0, -105.55>
  }
  object { Lanzamisiles }
  translate  <-11.5, 165.0, -2.5>
}
#declare Misil50 = union {
  cylinder { // Cuerpo_misil50
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil50
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -72.2>
}
#declare Misil51 = union {
  cylinder { // Cuerpo_misil51
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil51
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -52.2>
}
#declare Misil52 = union {
  cylinder { // Cuerpo_misil52
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil52
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -52.2>
}
#declare Misil53 = union {
  cylinder { // Cuerpo_misil53
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil53
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -62.2>
}
#declare Misil54 = union {
  cylinder { // Cuerpo_misil54
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil54
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -62.2>
}
#declare Misil55 = union {
  cylinder { // Cuerpo_misil55
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil55
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -62.2>
}
#declare Misil56 = union {
  cylinder { // Cuerpo_misil56
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil56
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -62.2>
}
#declare Misil57 = union {
  cylinder { // Cuerpo_misil57
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil57
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -62.2>
}
#declare Misil58 = union {
  cylinder { // Cuerpo_misil58
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil58
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -72.2>
}
#declare Misil59 = union {
  cylinder { // Cuerpo_misil59
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil59
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -72.2>
}
#declare Misil60 = union {
  cylinder { // Cuerpo_misil60
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil60
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -72.2>
}
#declare Misil61 = union {
  cylinder { // Cuerpo_misil61
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil61
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -72.2>
}
#declare Misil62 = union {
  cylinder { // Cuerpo_misil62
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil62
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -42.2>
}
#declare Misil63 = union {
  cylinder { // Cuerpo_misil63
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil63
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -42.2>
}
#declare Misil64 = union {
  cylinder { // Cuerpo_misil64
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil64
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -52.2>
}
#declare Misil65 = union {
  cylinder { // Cuerpo_misil65
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil65
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -52.2>
}
#declare Misil66 = union {
  cylinder { // Cuerpo_misil66
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil66
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -52.2>
}
#declare Misil67 = union {
  cylinder { // Cuerpo_misil67
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil67
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -32.2>
}
#declare Misil68 = union {
  cylinder { // Cuerpo_misil68
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil68
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -42.2>
}
#declare Misil69 = union {
  cylinder { // Cuerpo_misil69
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil69
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -42.2>
}
#declare Misil70 = union {
  cylinder { // Cuerpo_misil70
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil70
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -42.2>
}
#declare Misil71 = union {
  cylinder { // Cuerpo_misil71
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil71
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -32.2>
}
#declare Misil72 = union {
  cylinder { // Cuerpo_misil72
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil72
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -32.2>
}
#declare Misil73 = union {
  cylinder { // Cuerpo_misil73
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil73
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -32.2>
}
#declare Misil74 = union {
  cylinder { // Cuerpo_misil74
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil74
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -32.2>
}
#declare Misiles2 = union {
  object { Misil50 }
  object { Misil51 }
  object { Misil52 }
  object { Misil53 }
  object { Misil54 }
  object { Misil55 }
  object { Misil56 }
  object { Misil57 }
  object { Misil58 }
  object { Misil59 }
  object { Misil60 }
  object { Misil61 }
  object { Misil62 }
  object { Misil63 }
  object { Misil64 }
  object { Misil65 }
  object { Misil66 }
  object { Misil67 }
  object { Misil68 }
  object { Misil69 }
  object { Misil70 }
  object { Misil71 }
  object { Misil72 }
  object { Misil73 }
  object { Misil74 }
}
#declare Misil75 = union {
  cylinder { // Cuerpo_misil75
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil75
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -72.2>
}
#declare Misil76 = union {
  cylinder { // Cuerpo_misil76
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil76
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -52.2>
}
#declare Misil77 = union {
  cylinder { // Cuerpo_misil77
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil77
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -52.2>
}
#declare Misil78 = union {
  cylinder { // Cuerpo_misil78
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil78
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -62.2>
}
#declare Misil79 = union {
  cylinder { // Cuerpo_misil79
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil79
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -62.2>
}
#declare Misil80 = union {
  cylinder { // Cuerpo_misil80
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil80
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -62.2>
}
#declare Misil81 = union {
  cylinder { // Cuerpo_misil81
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil81
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -62.2>
}
#declare Misil82 = union {
  cylinder { // Cuerpo_misil82
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil82
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -62.2>
}
#declare Misil83 = union {
  cylinder { // Cuerpo_misil83
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil83
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -72.2>
}
#declare Misil84 = union {
  cylinder { // Cuerpo_misil84
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil84
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -72.2>
}
#declare Misil85 = union {
  cylinder { // Cuerpo_misil85
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil85
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -72.2>
}
#declare Misil86 = union {
  cylinder { // Cuerpo_misil86
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil86
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -72.2>
}
#declare Misil87 = union {
  cylinder { // Cuerpo_misil87
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil87
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -42.2>
}
#declare Misil88 = union {
  cylinder { // Cuerpo_misil88
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil88
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -42.2>
}
#declare Misil89 = union {
  cylinder { // Cuerpo_misil89
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil89
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -52.2>
}
#declare Misil90 = union {
  cylinder { // Cuerpo_misil90
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil90
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -52.2>
}
#declare Misil91 = union {
  cylinder { // Cuerpo_misil91
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil91
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -52.2>
}
#declare Misil92 = union {
  cylinder { // Cuerpo_misil92
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil92
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -32.2>
}
#declare Misil93 = union {
  cylinder { // Cuerpo_misil93
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil93
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <146.0, -6.2, -42.2>
}
#declare Misil94 = union {
  cylinder { // Cuerpo_misil94
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil94
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -42.2>
}
#declare Misil95 = union {
  cylinder { // Cuerpo_misil95
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil95
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -42.2>
}
#declare Misil96 = union {
  cylinder { // Cuerpo_misil96
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil96
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <106.0, -6.2, -32.2>
}
#declare Misil97 = union {
  cylinder { // Cuerpo_misil97
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil97
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <116.0, -6.2, -32.2>
}
#declare Misil98 = union {
  cylinder { // Cuerpo_misil98
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil98
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <126.0, -6.2, -32.2>
}
#declare Misil99 = union {
  cylinder { // Cuerpo_misil99
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <3.0, 3.0, 20.0>
    rotate 90.0*x
    translate  <0.0, -49.5, 232.35>
  }
  cone { // Cabeza_misil99
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Rojo
    }
    scale <3.0, 3.0, 4.0>
    rotate 90.0*x
    translate  <0.0, -45.550001, 232.350003>
  }
  translate  <136.0, -6.2, -32.2>
}
#declare Misiles3 = union {
  object { Misil75 }
  object { Misil76 }
  object { Misil77 }
  object { Misil78 }
  object { Misil79 }
  object { Misil80 }
  object { Misil81 }
  object { Misil82 }
  object { Misil83 }
  object { Misil84 }
  object { Misil85 }
  object { Misil86 }
  object { Misil87 }
  object { Misil88 }
  object { Misil89 }
  object { Misil90 }
  object { Misil91 }
  object { Misil92 }
  object { Misil93 }
  object { Misil94 }
  object { Misil95 }
  object { Misil96 }
  object { Misil97 }
  object { Misil98 }
  object { Misil99 }
  rotate 180.0*z
  translate  <252.0, -270.0, 0.0>
}
#declare Lanzamisiles1 = union {
  superellipsoid { // Lanzar1
    <0.1, 0.1>
    texture {
      Rojo
    }
    scale <30.0, 70.0, 30.0>
    translate  <124.500002, -134.050002, 181.500003>
  }
  box { // Placa_negra2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <25.0, 1.0, 25.0>
    translate  <125.25, -63.8, 181.65>
  }
  box { // Placa_negra3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <25.0, 1.0, 25.0>
    translate  <125.25, -204.0, 181.05>
  }
  object { Misiles2 }
  object { Misiles3 }
  scale 0.7
  translate  <-22.65, 0.0, -251.500004>
}
#declare Lanzamisil_al1 = union {
  torus { // Articula_lanz1
    1.5, 0.5  rotate -x*90
    texture {
      Cromado_oscuro
    }
    scale <5.0, 5.0, 3.0>
    translate  <57.55, -95.0, -103.45>
  }
  cylinder { // Agarra_lanzar1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cromado
    }
    scale <5.0, 5.0, 35.0>
    rotate -15.0*y
    translate  <60.6, -95.0, -105.55>
  }
  object { Lanzamisiles1 }
  rotate 180.0*z
  translate  <10.5, -24.0, -2.5>
}
union { // Mecha_entero
  object { Cabeza_entera }
  object { Cuerpo }
  object { Cadera_entera }
  object { Lanzamisil_all }
  object { Lanzamisil_al1 }
  rotate 360*clock*z
}


box { // Mar
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Agua_clara
  }
  scale <10000.0, 5000.0, 500.0>
  translate  <11320.250169, 4500.0, -1300.700019>
}

object {
  #include "mecha.i11"
  texture {
    Arena
  }
  scale <1500.0, 500.0, 10000.0>
  rotate <90.0, 0.0, -180.0>
  translate  <-244.1, -500.0, -1234.65>
}
