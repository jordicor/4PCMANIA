#include "colors.inc"
#include "stones.inc"

camera {  //  Camera camara
  location  <-4.100, 8.900, -6.400>
  direction <0.0,     0.0,  2.4880>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <1.500, 1.200, -3.900>
}

// *******  L I G H T S *******
light_source {   <-23.700, 23.110, 21.400> White * 5
}


// ********  TEXTURES  *******
//

#include "libro3.inc"



// ********  REFERENCED OBJECTS  *******



// ********  OBJECTS  *******

box { // pone_direccion
  <-1, -1, -1>, <1, 1, 1>
  texture {
    cartel_direccion
    scale 2.0
    rotate <90.0, 0.0, -180.0>
  translate <1.000000, 1.000000, -0.900000>
  }
  scale <0.8, 0.01, 0.3>
  rotate <0.0, 0.0, 5.0>
  translate  <1.8, 0.48, -5.0>
}


box { // pone_bar_jesus
  <-1, -1, -1>, <1, 1, 1>
  texture {
    cartel_bar_jesus
    scale 2.0
    rotate <90.0, 0.0, -180.0>
  translate <0.900000, 1.100000, -1.000000>
  }
  no_shadow
  scale <0.8, 0.01, 0.5>
  rotate <0.0, 0.0, 5.0>
  translate  <1.8, 0.48, -2.5>
}


box { // fondo
  <-1, -1, -1>, <1, 1, 1>
  texture {
    T_Grnt15
  scale 0.5
  }
  finish {
    diffuse 0.900
    ambient 0.850
    phong 1.000
    phong_size 70.000
    specular 0.950
    roughness 0.0300
  }
  scale <30.0, 1.0, 10.0>
  translate  <2.0, -3.2, -4.8>
}




// Include contains 'Libro12'
#include "libro3.in1"

#declare Libro12 = object {
  Libro12_Raw
  texture {
    DMFWood7
  }
  scale <0.2, 1.875, 2.0>
  rotate <-90.0, 0.0, -140.0>
  translate  <0.9, 2.0, -3.6>
}
// Include contains 'Libro19'
#include "libro3.in2"

#declare Libro19 = object {
  Libro19_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 40.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro20'
#include "libro3.in3"

#declare Libro20 = object {
  Libro20_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 45.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro21'
#include "libro3.in4"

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
#include "libro3.in5"

#declare Libro13 = object {
  Libro13_Raw
  texture {
    DMFWood7
  }
  scale <0.2, 1.875, 2.0>
  rotate <-90.0, 0.0, 20.0>
  translate  <2.568841, 0.657641, -3.6>
}
// Include contains 'Libro34'
#include "libro3.in6"

#declare Libro34 = object {
  Libro34_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 25.0>
  translate  <2.32736, 0.592936, -3.6>
}
// Include contains 'Libro27'
#include "libro3.in7"

#declare Libro27 = object {
  Libro27_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 30.0>
  translate  <2.32736, 0.592936, -3.6>
}
// Include contains 'Libro33'
#include "libro3.in8"

#declare Libro33 = object {
  Libro33_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 20.0>
  translate  <2.32736, 0.592936, -3.6>
}
// Include contains 'Libro35'
#include "libro3.in9"

#declare Libro35 = object {
  Libro35_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 35.0>
  translate  <2.32736, 0.592936, -3.6>
}
// Include contains 'Libro36'
#include "libro3.i10"

#declare Libro36 = object {
  Libro36_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 27.0>
  translate  <2.32736, 0.592936, -3.6>
}
// Include contains 'Libro37'
#include "libro3.i11"

#declare Libro37 = object {
  Libro37_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 22.0>
  translate  <2.32736, 0.592936, -3.6>
}
union { // Libro
  object { Libro12 }
  object { Libro19 }
  object { Libro20 }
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
  object { Libro34 }
  object { Libro27 }
  object { Libro33 }
  object { Libro35 }
  object { Libro36 }
  object { Libro37 }
  rotate 75.0*z
  translate  <2.7, -2.1, 0.0>
}


