#include "colors.inc"
#include "textures.inc"
#include "stones.inc"
#include "glass.inc"

camera {  //  Camera StdCam
  location  <47.400, -47.300, 18.400>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <13.300, -6.600, 11.400>
}

// *******  L I G H T S *******
light_source {   <12.600, -9.000, 49.500> White
}


// ********  TEXTURES  *******
//


// ********  REFERENCED OBJECTS  *******

#include "bar2.i99"

// ********  OBJECTS  *******

//
// Include file contains 'Vaso1'
//
#declare Vaso1 = object {
  Vaso1_Raw
  texture {
    Glass4
  }
  scale <0.5, 0.5, 0.9>
  translate  <-0.1, 0.0, -3.4>
}
//
// Include file contains 'Vaso2'
//
#declare Vaso2 = object {
  Vaso2_Raw
  texture {
    Water3
  }
  scale <0.4, 0.4, 0.5>
  translate  <-0.1, 0.0, -4.6>
}
//
// Include file contains 'Vaso3'
//
#declare Vaso3 = object {
  Vaso3_Raw
  texture {
    Water4
  }
  scale <0.4, 0.4, 0.1>
  translate  <-0.1, 0.0, -4.1>
}
#declare Vaso_entero = union {
  object { Vaso1 }
  object { Vaso2 }
  object { Vaso3 }
  scale 0.5
  rotate <0.0, 25.0, 0.0>
  translate  <-71.200001, 62.700001, 7.4>
}
// Include contains 'pared_baja'

#declare pared_baja = object {
  pared_baja_Raw
  texture {
    Pared_del_bar
  }
  scale <57.0, 57.0, 7.0>
  translate  <0.2, 21.0, -7.1>
}
#declare Pared_y_suelo = union {
  box { // Local
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Parte_blanca_de_pared
    }
    hollow
    scale <55.0, 55.0, 30.0>
    rotate 0.0*x
    translate  <-0.4, 20.5, 22.7>
  }
  object { pared_baja }
  box { // suelo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      ajedrez
    }
    scale <57.0, 57.0, 0.1>
    translate  <-0.2, 20.7, -7.3>
  }
  scale <2.0, 2.0, 1.0>
}
// Include contains 'Barra'

#declare Barra = object {
  Barra_Raw
  texture {
    T_Grnt10
  }
  finish {
    diffuse 0.900
    ambient 0.850
    phong 1.000
    phong_size 70.000
    specular 0.550
    roughness 0.0300
    reflection 0.15
  }
  scale <5.0, 9.0, 9.0>
  translate  <-28.8, 29.9, -7.1>
}
// Include contains 'Barra1'

#declare Barra1 = object {
  Barra1_Raw
  texture {
    T_Grnt15
  }
  finish {
    diffuse 0.900
    ambient 0.850
    phong 1.000
    phong_size 70.000
    specular 0.550
    roughness 0.0300
    reflection 0.15
  }
  scale <6.0, 10.0, 3.0>
  translate  <-28.5, 32.2, 0.7>
}
// Include contains 'Barra2'

#declare Barra2 = object {
  Barra2_Raw
  texture {
    T_Grnt15
  }
  finish {
    diffuse 0.900
    ambient 0.850
    phong 1.000
    phong_size 70.000
    specular 0.550
    roughness 0.0300
    reflection 0.15
  }
  scale <6.0, 10.0, 1.0>
  translate  <-28.4, 32.2, -7.1>
}
//
// Include file contains 'Soporte_cerve1'
//
#declare Soporte_cerve1 = object {
  Soporte_cerve1_Raw
  texture {
    Negro
  }
  scale <0.5, 0.5, 1.0>
  translate  <-70.400001, 62.800001, 8.1>
}
//
// Include file contains 'Soporte_cerve2'
//
#declare Soporte_cerve2 = object {
  Soporte_cerve2_Raw
  texture {
      pigment { color Grey }
      finish { Metal }
  }
  scale <0.2, 0.2, 0.5>
  rotate 20.0*y
  translate  <-71.100001, 62.800001, 8.5>
}
//
// Include file contains 'Soporte_cerve3'
//
#declare Soporte_cerve3 = object {
  Soporte_cerve3_Raw
  texture {
      pigment { color Grey }
      finish { Metal }
  }
  scale <0.3, 0.5, 0.5>
  rotate -90.0*y
  translate  <-71.500001, 62.800001, 7.1>
}
//
// Include file contains 'Soporte_cerveza'
//
#declare Soporte_cerveza = object {
  Soporte_cerveza_Raw
  texture {
    White_Marble2
  }
  translate  <-70.400001, 62.800001, 4.2>
}
#declare echa_cerveza = union {
  cylinder { // hacia_arriba3
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.1, 0.1, 1.0>
    rotate 15.0*y
    translate  <-71.800001, 62.800001, 5.9>
  }
  cylinder { // hacia_arriba2
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.1, 0.1, 1.0>
    rotate 20.0*y
    translate  <-71.600001, 62.800001, 7.1>
  }
  object { Soporte_cerve1 }
  cylinder { // hacia_arriba1
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.3, 0.3, 0.5>
    rotate -90.0*y
    translate  <-70.700001, 62.800001, 7.1>
  }
  object { Soporte_cerve2 }
  object { Soporte_cerve3 }
  cylinder { // hacia_arriba
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 3.0>
    translate  <-70.400001, 62.800001, 4.8>
  }
  object { Soporte_cerveza }
  scale <0.5, 0.5, 1.0>
  translate  <2.55, -0.4, 0.0>
}
#declare barra_entera = union {
  object { Barra }
  object { Barra1 }
  object { Barra2 }
  object { echa_cerveza }
  scale <2.0, 2.0, 1.0>
  translate  <-5.1, 0.8, 0.0>
}
// Include contains 'Sujeta_estant1'

#declare Sujeta_estant1 = object {
  Sujeta_estant1_Raw
  texture {
      pigment { color Grey }
      finish { Metal }
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}
// Include contains 'Sujeta_estante'

#declare Sujeta_estante = object {
  Sujeta_estante_Raw
  texture {
      pigment { color Grey }
      finish { Metal }
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_entero = union {
  object { Sujeta_estant1 }
  object { Sujeta_estante }
  box { // Estante
    <-1, -1, -1>, <1, 1, 1>
    texture {
      T_Green_Glass
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  translate  <-61.600001, 21.4, -0.1>
}
// Include contains 'Libro12'

#declare Libro12 = object {
  Libro12_Raw
  texture {
    DMFWood7
  }
  scale <0.2, 1.875, 2.0>
  rotate <-90.0, 0.0, -140.0>
  translate  <0.9, 2.0, -3.6>
}
// Include contains 'Libro21'

#declare Libro21 = object {
  Libro21_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 35.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro13'

#declare Libro13 = object {
  Libro13_Raw
  texture {
    DMFWood7
  }
  scale <0.2, 1.875, 2.0>
  rotate <-90.0, 0.0, 20.0>
  translate  <2.568841, 0.657641, -3.6>
}
// Include contains 'Libro33'

#declare Libro33 = object {
  Libro33_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 20.0>
  translate  <2.32736, 0.592936, -3.6>
}
#declare Libro = union {
  object { Libro12 }
  object { Libro21 }
  cylinder { // Encuadernacion
    <0,0,1>, <0,0,0>, 1
    texture {
      DMFWood7
    }
    scale <0.2, 0.2, 3.83>
    rotate <180.0, 0.000001, 0.0>
    translate  <2.4, 0.5, -1.7>
  }
  object { Libro13 }
  object { Libro33 }
  box { // pone_menu
    <-1, -1, -1>, <1, 1, 1>
    texture {
      letras_menu
      scale 2.0
      rotate 90.0*x
  translate <-0.900000, 1.700000, -1.000000>
    }
    scale <0.8, 0.01, 0.5>
    rotate <0.0, 0.0, -70.0>
    translate  <2.23327, 1.633679, -2.5>
  }
  scale 0.8
  rotate -75.0*z
  translate  <-0.6, 20.4, 6.7>
}
//
// Include file contains 'Botella1'
//
#declare Botella1 = object {
  Botella1_Raw
  texture {
    Glass4
  }
  translate  <-209.700003, 46.700001, 32.5>
}
//
// Include file contains 'Agua1'
//
#declare Agua1 = object {
  Agua1_Raw
  texture {
    Water1
  }
  scale 0.98
  translate  <0.0, -0.096177, -3.991355>
}
#declare Botella_enter1 = union {
  object { Botella1 }
  object { Agua1 }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <-2.5, 27.2, 5.7>
}
//
// Include file contains 'Plato'
//
#declare Plato = object {
  Plato_Raw
  texture {
    White_Marble2
  }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <-4.4, 23.6, 2.8>
}
//
// Include file contains 'Plato1'
//
#declare Plato1 = object {
  Plato1_Raw
  texture {
    White_Marble2
  }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <-4.4, 30.7, 2.8>
}
//
// Include file contains 'Botella6'
//
#declare Botella6 = object {
  Botella6_Raw
  texture {
    Glass4
  }
  scale <0.8, 0.8, 1.1>
  translate  <0.0, 22.9, -3.8>
}
//
// Include file contains 'Botella7'
//
#declare Botella7 = object {
  Botella7_Raw
  texture {
    Dyc
  }
  scale <0.75, 0.75, 1.1>
  translate  <0.0, 22.9, -3.8>
}
#declare Botella_dyc2 = union {
  object { Botella6 }
  object { Botella7 }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <-108.900002, 77.300001, 23.9>
}
//
// Include file contains 'Botella4'
//
#declare Botella4 = object {
  Botella4_Raw
  texture {
    Glass4
  }
  scale <0.8, 0.8, 1.1>
  translate  <0.0, 22.9, -3.8>
}
//
// Include file contains 'Botella5'
//
#declare Botella5 = object {
  Botella5_Raw
  texture {
    Dyc
  }
  scale <0.75, 0.75, 1.1>
  translate  <0.0, 22.9, -3.8>
}
#declare Botella_dyc1 = union {
  object { Botella4 }
  object { Botella5 }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <-108.900002, 72.800001, 23.9>
}
// Include contains 'Sujeta_estant2'

#declare Sujeta_estant2 = object {
  Sujeta_estant2_Raw
  texture {
      pigment { color Grey }
      finish { Metal }
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}
// Include contains 'Sujeta_estant3'

#declare Sujeta_estant3 = object {
  Sujeta_estant3_Raw
  texture {
      pigment { color Grey }
      finish { Metal }
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter1 = union {
  object { Sujeta_estant2 }
  object { Sujeta_estant3 }
  box { // Estante1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      T_Green_Glass
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  translate  <-61.600001, -17.4, 0.2>
}
// Include contains 'Barra3'

#declare Barra3 = object {
  Barra3_Raw
  texture {
    T_Grnt10
  }
  finish {
    diffuse 0.900
    ambient 0.850
    phong 1.000
    phong_size 70.000
    specular 0.550
    roughness 0.0300
    reflection 0.15
  }
  scale <5.0, 9.0, 9.0>
  translate  <-28.8, 29.9, -7.1>
}
// Include contains 'Barra4'

#declare Barra4 = object {
  Barra4_Raw
  texture {
    T_Grnt15
  }
  finish {
    diffuse 0.900
    ambient 0.850
    phong 1.000
    phong_size 70.000
    specular 0.550
    roughness 0.0300
    reflection 0.15
  }
  scale <6.0, 10.0, 3.0>
  translate  <-28.5, 32.2, 0.7>
}
// Include contains 'Barra5'

#declare Barra5 = object {
  Barra5_Raw
  texture {
    T_Grnt15
  }
  finish {
    diffuse 0.900
    ambient 0.850
    phong 1.000
    phong_size 70.000
    specular 0.550
    roughness 0.0300
    reflection 0.15
  }
  scale <6.0, 10.0, 1.0>
  translate  <-28.4, 32.2, -7.1>
}
#declare barra_entera1 = union {
  object { Barra3 }
  object { Barra4 }
  object { Barra5 }
  scale 2.0
  translate  <-5.1, 0.1, 44.300001>
}
#declare estante_vasos = union {
  box { // estante_v
    <-1, -1, -1>, <1, 1, 1>
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <4.5, 30.0, 0.3>
    rotate -90.0*y
    translate  <-107.500002, 97.600001, -2.5>
  }
  box { // estante_v1
    <-1, -1, -1>, <1, 1, 1>
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.3, 5.0, 4.5>
    rotate -90.0*z
    translate  <-103.500002, 68.200001, -2.6>
  }
  box { // estante_v5
    <-1, -1, -1>, <1, 1, 1>
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.500002, 97.900001, 1.6>
  }
  box { // estante_v4
    <-1, -1, -1>, <1, 1, 1>
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.500002, 97.900001, -3.0>
  }
  box { // estante_v3
    <-1, -1, -1>, <1, 1, 1>
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.500002, 97.900001, -6.7>
  }
  box { // estante_v2
    <-1, -1, -1>, <1, 1, 1>
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.3, 5.0, 4.5>
    rotate -90.0*z
    translate  <-103.500002, 127.700002, -2.6>
  }
}
#declare silla_entera3 = union {
  cylinder { // Lado27
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado28
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado29
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado30
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado31
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado32
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado33
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado34
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado35
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado3
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-13.4, -10.2, 1.1>
}
#declare silla_entera2 = union {
  cylinder { // Lado18
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado19
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado20
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado21
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado22
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado23
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado24
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado25
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado26
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado2
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <9.2, 58.300001, 1.3>
}
#declare Pata_entera3 = union {
  cylinder { // Pata8
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata9
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -34.680001, -5.14>
}
#declare Pata_entera2 = union {
  cylinder { // Pata6
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata7
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -5.880001, -5.14>
}
#declare Pata_entera1 = union {
  cylinder { // Pata4
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata5
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.44, -5.880001, -5.14>
}
#declare Pata_entera = union {
  cylinder { // Pata3
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.04, -34.880001, -5.14>
}
#declare Mesa = union {
  object { Pata_entera3 }
  object { Pata_entera2 }
  object { Pata_entera1 }
  object { Pata_entera }
  box { // Posador1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Blanco
    }
    scale <14.0, 14.0, 0.8>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  box { // Posador
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <16.0, 16.0, 0.6>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  scale <0.5, 0.5, 0.8>
  translate  <-7.1, 17.5, 8.6>
}
#declare mesa_y_sillas = union {
  object { silla_entera3 }
  object { silla_entera2 }
  object { Mesa }
}
#declare silla_entera4 = union {
  cylinder { // Lado36
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado37
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado38
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado39
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado40
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado41
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado42
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado43
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado44
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado4
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-13.4, -10.2, 1.1>
}
#declare silla_entera5 = union {
  cylinder { // Lado45
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado46
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado47
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado48
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado49
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado50
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado51
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado52
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado53
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado5
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <9.2, 58.300001, 1.3>
}
#declare Pata_entera4 = union {
  cylinder { // Pata10
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata11
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -34.680001, -5.14>
}
#declare Pata_entera5 = union {
  cylinder { // Pata12
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata13
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -5.880001, -5.14>
}
#declare Pata_entera6 = union {
  cylinder { // Pata14
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata15
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.44, -5.880001, -5.14>
}
#declare Pata_entera7 = union {
  cylinder { // Pata16
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata1
    <0,0,1>, <0,0,0>, 1
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.04, -34.880001, -5.14>
}
#declare Mesa1 = union {
  object { Pata_entera4 }
  object { Pata_entera5 }
  object { Pata_entera6 }
  object { Pata_entera7 }
  box { // Posador2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Blanco
    }
    scale <14.0, 14.0, 0.8>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  box { // Posador3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <16.0, 16.0, 0.6>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  scale <0.5, 0.5, 0.8>
  translate  <-7.1, 17.5, 8.6>
}
#declare mesa_y_sillas1 = union {
  object { silla_entera4 }
  object { silla_entera5 }
  object { Mesa1 }
  translate  <2.0, 52.200001, 0.0>
}
#declare silla_barra2 = union {
  cylinder { // Lado64
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado65
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado66
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado67
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado68
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.1, 2.1, 0.5>
    translate  <9.5, 22.1, 1.7>
  }
  torus { // ultimo_lado8
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.6>
  }
  scale <0.8, 0.8, 0.9>
  rotate 180.0*z
  translate  <-36.600001, 115.000002, -0.9>
}
#declare silla_barra1 = union {
  cylinder { // Lado56
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado57
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado60
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado61
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado63
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.1, 2.1, 0.5>
    translate  <9.5, 22.1, 1.7>
  }
  torus { // ultimo_lado7
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.6>
  }
  scale <0.8, 0.8, 0.9>
  rotate 180.0*z
  translate  <-36.500001, 81.500001, -0.9>
}
#declare silla_barra = union {
  cylinder { // Lado54
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado55
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado58
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado59
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado62
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.1, 2.1, 0.5>
    translate  <9.5, 22.1, 1.7>
  }
  torus { // ultimo_lado6
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.6>
  }
  scale <0.8, 0.8, 0.9>
  rotate 180.0*z
  translate  <-36.900001, 46.000001, -0.9>
}
//
// Include file contains 'Botella2'
//
#declare Botella2 = object {
  Botella2_Raw
  texture {
    Glass4
  }
  scale <0.4, 0.4, 0.55>
  rotate <0.0, 0.0, 0.0>
  translate  <-108.900002, 79.950001, 22.0>
}
#declare Marco = merge {
  box { // box0_3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rosewood1
    }
    scale <0.130872, 0.089068, 1.909368>
    translate  <0.926436, -0.113278, 2.145823>
  }
  box { // box1_4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rosewood1
    }
    scale <0.130872, 0.089068, 1.909368>
    translate  <-1.132136, -0.113278, 2.112295>
  }
  box { // box2_5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rosewood1
    }
    scale <0.097344, 0.089068, 1.160176>
    rotate 270.0*y
    translate  <-0.105681, -0.113278, 3.971683>
  }
  cylinder { // cylinde0_6
    <0,0,1>, <0,0,0>, 1
    texture {
      Rosewood1
    }
    scale <0.078057, 0.090375, 3.809365>
    rotate <180.0, 0.0, 180.0>
    translate  <0.893735, -0.046338, 4.052297>
  }
  cylinder { // cylinde1_7
    <0,0,1>, <0,0,0>, 1
    texture {
      Rosewood1
    }
    scale <0.078057, 0.090375, 3.842894>
    rotate <180.0, 0.0, 180.0>
    translate  <-1.127896, -0.046338, 4.045794>
  }
  cylinder { // cylinde2_8
    <0,0,1>, <0,0,0>, 1
    texture {
      Rosewood1
    }
    scale <0.078057, 0.064287, 1.941283>
    rotate 90.0*y
    translate  <-1.138162, -0.052359, 3.967546>
  }
}
#declare Hacia_maneta = union {
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.310902, 0.000000, 0.016914>, <-1.000000, -1.000000, 0.000000>, <1.000000, -1.000000, 0.000000>, <2.310902, 0.000000, -0.000375>,
      <-1.314571, 0.000000, 2.069905>, <-1.000000, -1.000000, 2.000000>, <1.000000, -1.000000, 2.000000>, <1.489333, 0.000000, 1.965048>,
      <-1.000000, 0.000000, 4.000000>, <-1.000000, -1.000000, 4.000000>, <1.000000, -1.000000, 4.000000>, <1.000000, 0.000000, 4.000000>,
      <-1.000000, 0.000000, 6.000000>, <-1.000000, -1.000000, 6.000000>, <1.022251, -0.989458, 6.000000>, <1.011125, 0.005271, 6.000000>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <2.310902, 0.000000, -0.000375>, <3.621803, 1.000000, -0.000749>, <-3.621803, 1.000000, 0.033828>, <-2.310902, 0.000000, 0.016914>,
      <1.489333, 0.000000, 1.965048>, <1.978667, 1.000000, 1.930095>, <-1.629143, 1.000000, 2.139810>, <-1.314571, 0.000000, 2.069905>,
      <1.000000, 0.000000, 4.000000>, <1.000000, 1.000000, 4.000000>, <-1.000000, 1.000000, 4.000000>, <-1.000000, 0.000000, 4.000000>,
      <1.011125, 0.005271, 6.000000>, <1.000000, 1.000000, 6.000000>, <-1.000000, 1.000000, 6.000000>, <-1.000000, 0.000000, 6.000000>
    }
  }
  texture {
    Gold_Metal2
  }
  scale <0.007855, 0.029093, 0.008296>
  rotate -90.0*x
  translate  <-0.814315, 0.006912, 1.93101>
}
// Include contains 'Maneta'

#declare Maneta = object {
  Maneta_Raw
  texture {
    Gold_Metal2
  }
  scale <0.215335, 0.3, 0.031397>
  rotate 90.0*x
  translate  <-0.690997, 0.111809, 1.713293>
}
#declare Para_abrir = union {
  box { // Para_clavar
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Gold_Metal1
    }
    scale <0.098793, 0.011275, 0.250114>
    translate  <-0.812879, 0.0, 1.923152>
  }
  box { // Antes_de_maneta
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Gold_Metal2
    }
    scale <0.057845, 0.011275, 0.184597>
    translate  <-0.812879, 0.0, 1.923152>
  }
  object { Hacia_maneta }
  cylinder { // Hacia_maneta2
    <0,0,1>, <0,0,0>, 1
    texture {
      Gold_Metal2
    }
    scale <0.007354, 0.021543, 0.029242>
    rotate -90.0*x
    translate  <-0.814291, 0.053377, 1.931197>
  }
  object { Maneta }
  sphere { // Tornillo_clavar
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.892426, 0.010749, 2.151605>
  }
  sphere { // Tornillo_clavar2
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.733641, 0.010749, 2.153541>
  }
  sphere { // Tornillo_clavar4
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.892426, 0.010749, 1.694613>
  }
  sphere { // Tornillo_clavar3
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.729768, 0.010749, 1.688804>
  }
}
#declare Puerta = union {
  box { // Tabla_de_puerta
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rosewood1
    }
    scale <0.895969, 0.097488, 1.832252>
    translate  <-0.104031, -0.109858, 2.052347>
  }
  object { Para_abrir }
}
#declare Puerta_entera = union {
  object { Marco }
  object { Puerta }
  box { // letrero_wc_c
    <-1, -1, -1>, <1, 1, 1>
    texture {
      cartel_wc_c
      scale 2.0
      rotate -90.0*y
  translate <0.000000, -1.000000, -1.000000>
    }
    scale <0.075, 0.25, 0.25>
    rotate <0.0, 0.0, -90.0>
    translate  <-0.075, 0.025, 3.1>
  }
  scale 4.0
  rotate 90.0*z
  translate  <34.300001, 56.500001, -7.8>
}
#declare Marco1 = merge {
  box { // box0_4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rosewood1
    }
    scale <0.130872, 0.089068, 1.909368>
    translate  <0.926436, -0.113278, 2.145823>
  }
  box { // box1_5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rosewood1
    }
    scale <0.130872, 0.089068, 1.909368>
    translate  <-1.132136, -0.113278, 2.112295>
  }
  box { // box2_6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rosewood1
    }
    scale <0.097344, 0.089068, 1.160176>
    rotate 270.0*y
    translate  <-0.105681, -0.113278, 3.971683>
  }
  cylinder { // cylinde0_7
    <0,0,1>, <0,0,0>, 1
    texture {
      Rosewood1
    }
    scale <0.078057, 0.090375, 3.809365>
    rotate <180.0, 0.0, 180.0>
    translate  <0.893735, -0.046338, 4.052297>
  }
  cylinder { // cylinde1_8
    <0,0,1>, <0,0,0>, 1
    texture {
      Rosewood1
    }
    scale <0.078057, 0.090375, 3.842894>
    rotate <180.0, 0.0, 180.0>
    translate  <-1.127896, -0.046338, 4.045794>
  }
  cylinder { // cylinde2_9
    <0,0,1>, <0,0,0>, 1
    texture {
      Rosewood1
    }
    scale <0.078057, 0.064287, 1.941283>
    rotate 90.0*y
    translate  <-1.138162, -0.052359, 3.967546>
  }
}
#declare Hacia_maneta1 = union {
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.310902, 0.000000, 0.016914>, <-1.000000, -1.000000, 0.000000>, <1.000000, -1.000000, 0.000000>, <2.310902, 0.000000, -0.000375>,
      <-1.314571, 0.000000, 2.069905>, <-1.000000, -1.000000, 2.000000>, <1.000000, -1.000000, 2.000000>, <1.489333, 0.000000, 1.965048>,
      <-1.000000, 0.000000, 4.000000>, <-1.000000, -1.000000, 4.000000>, <1.000000, -1.000000, 4.000000>, <1.000000, 0.000000, 4.000000>,
      <-1.000000, 0.000000, 6.000000>, <-1.000000, -1.000000, 6.000000>, <1.022251, -0.989458, 6.000000>, <1.011125, 0.005271, 6.000000>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <2.310902, 0.000000, -0.000375>, <3.621803, 1.000000, -0.000749>, <-3.621803, 1.000000, 0.033828>, <-2.310902, 0.000000, 0.016914>,
      <1.489333, 0.000000, 1.965048>, <1.978667, 1.000000, 1.930095>, <-1.629143, 1.000000, 2.139810>, <-1.314571, 0.000000, 2.069905>,
      <1.000000, 0.000000, 4.000000>, <1.000000, 1.000000, 4.000000>, <-1.000000, 1.000000, 4.000000>, <-1.000000, 0.000000, 4.000000>,
      <1.011125, 0.005271, 6.000000>, <1.000000, 1.000000, 6.000000>, <-1.000000, 1.000000, 6.000000>, <-1.000000, 0.000000, 6.000000>
    }
  }
  texture {
    Gold_Metal2
  }
  scale <0.007855, 0.029093, 0.008296>
  rotate -90.0*x
  translate  <-0.814315, 0.006912, 1.93101>
}
// Include contains 'Maneta1'

#declare Maneta1 = object {
  Maneta1_Raw
  texture {
    Gold_Metal2
  }
  scale <0.215335, 0.3, 0.031397>
  rotate 90.0*x
  translate  <-0.690997, 0.111809, 1.713293>
}
#declare Para_abrir1 = union {
  box { // Para_clavar1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Gold_Metal1
    }
    scale <0.098793, 0.011275, 0.250114>
    translate  <-0.812879, 0.0, 1.923152>
  }
  box { // Antes_de_mane1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Gold_Metal2
    }
    scale <0.057845, 0.011275, 0.184597>
    translate  <-0.812879, 0.0, 1.923152>
  }
  object { Hacia_maneta1 }
  cylinder { // Hacia_maneta3
    <0,0,1>, <0,0,0>, 1
    texture {
      Gold_Metal2
    }
    scale <0.007354, 0.021543, 0.029242>
    rotate -90.0*x
    translate  <-0.814291, 0.053377, 1.931197>
  }
  object { Maneta1 }
  sphere { // Tornillo_clav1
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.892426, 0.010749, 2.151605>
  }
  sphere { // Tornillo_clav3
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.733641, 0.010749, 2.153541>
  }
  sphere { // Tornillo_clav5
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.892426, 0.010749, 1.694613>
  }
  sphere { // Tornillo_clav4
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.729768, 0.010749, 1.688804>
  }
}
#declare Puerta1 = union {
  box { // Tabla_de_puer1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rosewood1
    }
    scale <0.895969, 0.097488, 1.832252>
    translate  <-0.104031, -0.109858, 2.052347>
  }
  object { Para_abrir1 }
}
#declare Puerta_entera1 = union {
  object { Marco1 }
  object { Puerta1 }
  box { // letrero_wc_s
    <-1, -1, -1>, <1, 1, 1>
    texture {
      cartel_wc_s
      scale 2.0
      rotate -90.0*y
  translate <0.000000, -1.000000, -1.000000>
    }
    scale <0.075, 0.25, 0.25>
    rotate <0.0, 0.0, -90.0>
    translate  <-0.1, -0.025, 3.1>
  }
  scale 4.0
  rotate 90.0*z
  translate  <34.000001, 23.7, -7.8>
}
#declare lavabos = union {
  object { Puerta_entera }
  object { Puerta_entera1 }
  box { // wcs
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Parte_blanca_de_pared
    }
    scale <40.0, 40.0, 30.0>
    translate  <74.900001, 39.900001, 23.2>
  }
  translate  <-0.1, 7.3, 0.0>
}
#declare cuadro_pepsi = union {
  box { // ventana1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFLightOak1
    }
    scale <0.05, 5.9, 5.9>
    rotate -90.0*z
    translate  <-14.5, 150.700002, 20.3>
  }
  box { // ventana
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Foto_pepsi
      scale 2.0
      rotate -90.0*y
  translate <-0.900000, -1.000000, -1.000000>
    }
    no_shadow
    scale <0.05, 5.0, 5.0>
    rotate <90.0, 0.0, 90.0>
    translate  <-14.5, 150.600002, 20.1>
  }
  translate  -35.0*x
}
#declare cuadro_recla = union {
  box { // ventana2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFLightOak1
    }
    scale <0.05, 5.9, 5.9>
    rotate -90.0*z
    translate  <-14.5, 150.700002, 20.3>
  }
  box { // ventana3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      reclamaciones
      scale 2.0
      rotate <165.000015, -90.0, 0.0>
  translate <0.000000, 1.000000, -1.000000>
    }
    scale <0.05, 5.0, 5.0>
    rotate -90.0*z
    translate  <-14.5, 150.700002, 20.3>
  }
  rotate <-90.0, -90.0, 0.0>
  translate  <40.900001, 155.100002, 33.2>
}
union { // Todo
  object { Vaso_entero }
  object { Pared_y_suelo }
  object { barra_entera }
  object { Estante_entero }
  object { Libro }
  object { Botella_enter1 }
  object { Plato }
  object { Plato1 }
  object { Botella_dyc2 }
  object { Botella_dyc1 }
  object { Estante_enter1 }
  object { barra_entera1 }
  object { estante_vasos }
  box { // Frigo
    <-1, -1, -1>, <1, 1, 1>
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <5.0, 8.0, 5.0>
    translate  <-102.600002, 60.000001, -2.3>
  }
  object { mesa_y_sillas }
  object { mesa_y_sillas1 }
  object { silla_barra2 }
  object { silla_barra1 }
  object { silla_barra }
  box { // espejo
    <-1, -1, -1>, <1, 1, 1>
    texture {
         pigment { White }
         finish { Mirror }
    }
    scale <14.0, 44.0, 0.3>
    rotate -90.0*y
    translate  <-109.700002, 64.600001, 17.1>
  }
  box { // espejo1
    <-1, -1, -1>, <1, 1, 1>
    texture {
        pigment { color Grey }
        finish { Metal }
    }
    scale <15.0, 45.0, 0.3>
    rotate -90.0*y
    translate  <-109.700002, 64.600001, 17.1>
  }
  object { Botella2 }
  box { // Techo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Pared_del_bar
    }
    scale <114.0, 114.0, 0.1>
    translate  <0.4, 42.300001, 52.000001>
  }
  object { lavabos }
  object { cuadro_pepsi }
  object { cuadro_recla }
}
