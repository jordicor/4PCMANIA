#include "colors.inc"
#include "stars.inc"


camera {  //  Camera StdCam
  location  <-48.000, 142.600, -21.700>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <1.100, 52.600, 3.800>
}

//    Other cameras are commented out.
/*
camera {  //  Camera SpotCam001
  location  <0.000, -0.100, 0.000>
  direction <0.0,     0.0,  1.8665>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 0.000, 0.000>
}

*/

// *******  L U C E S *******
light_source {   <715.400, 627.000, 858.300> White * 2
}


// ********  T E X T U R A S  *******
//

#include "proyecto.inc"



// ********  O B J E T O S  *******

box { // Fondo
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Starfield3
  }
  scale 2000.0
  rotate <-158.829086, -49.495701, 99.360649>
  hollow
}


//
// Include file contains 'Espejos'
//
#include "proyecto.in1"
#declare Espejos = object {
  Espejos_Raw
  texture {
    Para_espejos
  }
  scale <1.358308, 1.325178, 0.125>
  rotate <-6.443195, -7.98493, 39.109982>
  translate  <-0.230937, -0.076, 0.715327>
}
union { // Ovni1
  torus { // Circulo_medio1
    1.5, 0.5  rotate -x*90
    texture {
      Peel1
    }
    scale <2.2, 1.9, 0.6>
    rotate <0.348668, -9.578864, 3.112406>
    translate  <-0.1, -0.1, 0.2>
  }
  sphere { // Centro_de_ovn5
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale <3.6, 3.5, 0.8>
    rotate <-0.536802, -9.976617, 5.065043>
    translate  <-0.1, -0.1, 0.2>
  }
  object { Espejos }
  torus { // Circulo_medio2
    1.5, 0.5  rotate -x*90
    texture {
      Amarillo1
    }
    scale <2.0, 1.6, 0.001>
    rotate <0.348668, -9.578864, 3.112406>
    translate  <-0.1, -0.1, -0.1>
  }
  no_shadow
  scale <50.0, 80.0, 50.0>
  rotate <-5.076733, 9.961559, -0.880447>
  translate  <101.600002, -228.400003, 25.1>
}


//
// Include file contains 'Cara'
//
#include "proyecto.in2"
#declare Cara = object {
  Cara_Raw
  texture {
    Blanco
  }
  translate  <-5.9, -0.2, 7.2>
}
#declare Cara_entera = union {
  sphere { // Ojo1
    <0,0,0>,1
    texture {
      Negro
    }
    no_shadow
    scale <1.0, 0.5, 0.5>
    rotate <0.0, -25.0, -110.0>
    translate  <-6.6, 1.7, 7.6>
  }
  sphere { // Ojo2
    <0,0,0>,1
    texture {
      Negro
    }
    no_shadow
    scale <1.0, 0.5, 0.5>
    rotate <0.0, 25.0, 110.0>
    translate  <-5.2, 1.7, 7.6>
  }
  cylinder { // Cuello
    <0,0,1>, <0,0,0>, 1
    texture {
      Blanco
    }
    scale <0.8, 0.6, 2.2>
    translate  <-5.9, -1.3, 4.3>
  }
  object { Cara }
  disc { // Nariz
    <0,0,0>, <0,0,1>, 1.0
    texture {
      Negro1
    }
    scale 0.01
    rotate -135.0*x
    translate  <-6.1, 1.3, 6.3>
  }
  disc { // Nariz1
    <0,0,0>, <0,0,1>, 1.0
    texture {
      Negro1
    }
    scale 0.01
    rotate -135.0*x
    translate  <-5.7, 1.3, 6.3>
  }
  translate  <6.1, 0.4, 0.8>
}
//
// Include file contains 'Tronco_'
//
#include "proyecto.in3"
#declare Tronco_ = object {
  Tronco__Raw
  texture {
    Polished_Chro1
  }
  scale <1.5, 1.0, 2.0>
  translate  <0.2, -0.8, 2.4>
}
//
// Include file contains 'Hacia_dedos2'
//
#include "proyecto.in4"
#declare Hacia_dedos2 = object {
  Hacia_dedos2_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.1, 0.4>
  translate  <-4.3, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos3'
//
#include "proyecto.in5"
#declare Hacia_dedos3 = object {
  Hacia_dedos3_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.11, 0.4>
  translate  <-4.3, 0.0, -9.2>
}
//
// Include file contains 'Hacia_dedos4'
//
#include "proyecto.in6"
#declare Hacia_dedos4 = object {
  Hacia_dedos4_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.12, 0.4>
  translate  <-4.3, 0.0, -9.1>
}
//
// Include file contains 'Hacia_dedos5'
//
#include "proyecto.in7"
#declare Hacia_dedos5 = object {
  Hacia_dedos5_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.13, 0.4>
  translate  <-4.3, 0.0, -9.0>
}
//
// Include file contains 'Hacia_dedos6'
//
#include "proyecto.in8"
#declare Hacia_dedos6 = object {
  Hacia_dedos6_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.15, 0.4>
  translate  <-4.3, 0.0, -8.8>
}
//
// Include file contains 'Hacia_dedos7'
//
#include "proyecto.in9"
#declare Hacia_dedos7 = object {
  Hacia_dedos7_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.16, 0.4>
  translate  <-4.3, 0.0, -8.7>
}
//
// Include file contains 'Hacia_dedos8'
//
#include "proyecto.i10"
#declare Hacia_dedos8 = object {
  Hacia_dedos8_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.17, 0.4>
  translate  <-4.3, 0.0, -8.6>
}
//
// Include file contains 'Hacia_dedos9'
//
#include "proyecto.i11"
#declare Hacia_dedos9 = object {
  Hacia_dedos9_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.18, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
//
// Include file contains 'Hacia_dedos10'
//
#include "proyecto.i12"
#declare Hacia_dedos10 = object {
  Hacia_dedos10_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.19, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
//
// Include file contains 'Hacia_dedos11'
//
#include "proyecto.i13"
#declare Hacia_dedos11 = object {
  Hacia_dedos11_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.2, 0.4>
  translate  <-4.3, 0.0, -8.4>
}
//
// Include file contains 'Ddo_indice1'
//
#include "proyecto.i14"
#declare Ddo_indice1 = object {
  Ddo_indice1_Raw
  texture {
    Blanco
  }
  scale <0.166141, 0.15, 0.29407>
  rotate <180.0, 31.962061, 180.0>
  translate  <-3.6, 0.0, -9.6>
}
//
// Include file contains 'Ddo_largo1'
//
#include "proyecto.i15"
#declare Ddo_largo1 = object {
  Ddo_largo1_Raw
  texture {
    Blanco
  }
  scale <0.15, 0.15, 0.411429>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.3, 0.0, -10.0>
}
//
// Include file contains 'Mediano1'
//
#include "proyecto.i16"
#declare Mediano1 = object {
  Mediano1_Raw
  texture {
    Blanco
  }
  scale <0.15, 0.15, 0.377143>
  rotate <-180.0, -15.0, -180.0>
  translate  <-4.9, 0.0, -9.9>
}
#declare Mano1 = union {
  object { Hacia_dedos2 }
  object { Hacia_dedos3 }
  object { Hacia_dedos4 }
  object { Hacia_dedos5 }
  object { Hacia_dedos6 }
  object { Hacia_dedos7 }
  object { Hacia_dedos8 }
  object { Hacia_dedos9 }
  object { Hacia_dedos10 }
  object { Hacia_dedos11 }
  object { Ddo_indice1 }
  object { Ddo_largo1 }
  object { Mediano1 }
  texture {
    Blanco
  }
  scale 0.5
  rotate <0.0, -5.0, -70.0>
  translate  <-1.9, -2.7, 5.2>
}
//
// Include file contains 'Brazo_2'
//
#include "proyecto.i17"
#declare Brazo_2 = object {
  Brazo_2_Raw
  texture {
    Polished_Chro1
  }
  scale <1.0, 1.0, 0.75>
  rotate <180.0, 5.0, 180.0>
  translate  <-2.7, -1.0, 3.4>
}
//
// Include file contains 'Brazo_'
//
#include "proyecto.i18"
#declare Brazo_ = object {
  Brazo__Raw
  texture {
    Polished_Chro1
  }
  scale <1.0, 1.0, 0.75>
  rotate <-32.498585, 21.469023, -13.124269>
  translate  <-2.7, -0.965064, 3.328461>
}
#declare Brazo_entero = union {
  object { Mano1 }
  object { Brazo_2 }
  object { Brazo_ }
  rotate 30.0*x
  translate  <-0.2, 1.5, 0.8>
}
//
// Include file contains 'Hacia_dedos12'
//
#include "proyecto.i19"
#declare Hacia_dedos12 = object {
  Hacia_dedos12_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.1, 0.4>
  translate  <-4.3, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos13'
//
#include "proyecto.i20"
#declare Hacia_dedos13 = object {
  Hacia_dedos13_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.11, 0.4>
  translate  <-4.3, 0.0, -9.2>
}
//
// Include file contains 'Hacia_dedos14'
//
#include "proyecto.i21"
#declare Hacia_dedos14 = object {
  Hacia_dedos14_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.12, 0.4>
  translate  <-4.3, 0.0, -9.1>
}
//
// Include file contains 'Hacia_dedos15'
//
#include "proyecto.i22"
#declare Hacia_dedos15 = object {
  Hacia_dedos15_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.13, 0.4>
  translate  <-4.3, 0.0, -9.0>
}
//
// Include file contains 'Hacia_dedos16'
//
#include "proyecto.i23"
#declare Hacia_dedos16 = object {
  Hacia_dedos16_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.15, 0.4>
  translate  <-4.3, 0.0, -8.8>
}
//
// Include file contains 'Hacia_dedos17'
//
#include "proyecto.i24"
#declare Hacia_dedos17 = object {
  Hacia_dedos17_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.16, 0.4>
  translate  <-4.3, 0.0, -8.7>
}
//
// Include file contains 'Hacia_dedos18'
//
#include "proyecto.i25"
#declare Hacia_dedos18 = object {
  Hacia_dedos18_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.17, 0.4>
  translate  <-4.3, 0.0, -8.6>
}
//
// Include file contains 'Hacia_dedos19'
//
#include "proyecto.i26"
#declare Hacia_dedos19 = object {
  Hacia_dedos19_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.18, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
//
// Include file contains 'Hacia_dedos20'
//
#include "proyecto.i27"
#declare Hacia_dedos20 = object {
  Hacia_dedos20_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.19, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
//
// Include file contains 'Hacia_dedos21'
//
#include "proyecto.i28"
#declare Hacia_dedos21 = object {
  Hacia_dedos21_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.2, 0.4>
  translate  <-4.3, 0.0, -8.4>
}
//
// Include file contains 'Ddo_indice2'
//
#include "proyecto.i29"
#declare Ddo_indice2 = object {
  Ddo_indice2_Raw
  texture {
    Blanco
  }
  scale <0.166141, 0.15, 0.29407>
  rotate <180.0, 31.962061, 180.0>
  translate  <-3.6, 0.0, -9.6>
}
//
// Include file contains 'Ddo_largo2'
//
#include "proyecto.i30"
#declare Ddo_largo2 = object {
  Ddo_largo2_Raw
  texture {
    Blanco
  }
  scale <0.15, 0.15, 0.411429>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.3, 0.0, -10.0>
}
//
// Include file contains 'Mediano2'
//
#include "proyecto.i31"
#declare Mediano2 = object {
  Mediano2_Raw
  texture {
    Blanco
  }
  scale <0.15, 0.15, 0.377143>
  rotate <-180.0, -15.0, -180.0>
  translate  <-4.9, 0.0, -9.9>
}
#declare Mano2 = union {
  object { Hacia_dedos12 }
  object { Hacia_dedos13 }
  object { Hacia_dedos14 }
  object { Hacia_dedos15 }
  object { Hacia_dedos16 }
  object { Hacia_dedos17 }
  object { Hacia_dedos18 }
  object { Hacia_dedos19 }
  object { Hacia_dedos20 }
  object { Hacia_dedos21 }
  object { Ddo_indice2 }
  object { Ddo_largo2 }
  object { Mediano2 }
  texture {
    Blanco
  }
  scale 0.5
  rotate <4.615632, -9.964914, -85.384369>
  translate  <-2.7, -2.5, 5.2>
}
//
// Include file contains 'Brazo_3'
//
#include "proyecto.i32"
#declare Brazo_3 = object {
  Brazo_3_Raw
  texture {
    Polished_Chro1
  }
  scale <1.0, 1.0, 0.75>
  rotate <180.0, 5.0, 180.0>
  translate  <-2.7, -1.0, 3.4>
}
//
// Include file contains 'Brazo_1'
//
#include "proyecto.i33"
#declare Brazo_1 = object {
  Brazo_1_Raw
  texture {
    Polished_Chro1
  }
  scale <1.0, 1.0, 0.75>
  rotate <26.708462, 20.589319, -7.24254>
  translate  <-2.7, -0.916535, 3.29241>
}
#declare Brazo_entero1 = union {
  object { Mano2 }
  object { Brazo_3 }
  object { Brazo_1 }
  rotate <-85.0, 0.0, 180.0>
  translate  <0.3, 3.8, 2.6>
}
//
// Include file contains 'Hacia_pierna'
//
#include "proyecto.i34"
#declare Hacia_pierna = object {
  Hacia_pierna_Raw
  texture {
    Polished_Chro1
  }
  scale <0.7, 0.6, 1.0>
  translate  <0.3, -0.9, -0.1>
}
//
// Include file contains 'Antepierna'
//
#include "proyecto.i35"
#declare Antepierna = object {
  Antepierna_Raw
  texture {
    Polished_Chro1
  }
  scale <0.9, 0.9, 1.0>
  rotate 20.0*x
  translate  <1.8, 1.4, -12.0>
}
//
// Include file contains 'Pierna2'
//
#include "proyecto.i36"
#declare Pierna2 = object {
  Pierna2_Raw
  texture {
    Polished_Chro1
  }
  scale <0.5, 0.5, 0.9>
  rotate -15.0*x
  translate  <1.8, 1.0, -14.8>
}
//
// Include file contains 'Mitad_bota3'
//
#include "proyecto.i37"
#declare Mitad_bota3 = object {
  Mitad_bota3_Raw
  texture {
    Polished_Chro1
  }
  scale <0.459184, 0.441285, 0.406469>
  rotate <63.256187, 0.0, -90.0>
  translate  <3.862057, -2.175618, -16.333165>
}
//
// Include file contains 'Comienzo_bota3'
//
#include "proyecto.i38"
#declare Comienzo_bota3 = object {
  Comienzo_bota3_Raw
  texture {
    Polished_Chro1
  }
  scale <0.280612, 0.269674, 0.406469>
  rotate <63.256187, 0.0, -90.0>
  translate  <3.2, -2.2, -16.0>
}
//
// Include file contains 'Bota7'
//
#include "proyecto.i39"
#declare Bota7 = object {
  Bota7_Raw
  texture {
    Polished_Chro1
  }
  scale <0.136261, 0.122449, 0.219394>
  rotate <0.0, -37.371494, 0.0>
  translate  <4.398056, -2.175618, -16.857107>
}
//
// Include file contains 'Bota8'
//
#include "proyecto.i40"
#declare Bota8 = object {
  Bota8_Raw
  texture {
    Polished_Chro1
  }
  scale <0.136261, 0.122449, 0.263273>
  rotate <0.0, -37.371494, 0.0>
  translate  <4.614633, -2.124597, -16.691692>
}
#declare Bota_entera3 = union {
  object { Mitad_bota3 }
  object { Comienzo_bota3 }
  object { Bota7 }
  object { Bota8 }
  scale <1.8, 1.8, 2.0>
  rotate <0.0, 80.0, 90.0>
  translate  <-2.2, 30.9, -5.9>
}
#declare Pierna = union {
  object { Antepierna }
  object { Pierna2 }
  object { Bota_entera3 }
  scale <0.7, 0.7, 0.8>
  translate  <-0.2, -1.1, 6.4>
}
//
// Include file contains 'Antepierna1'
//
#include "proyecto.i41"
#declare Antepierna1 = object {
  Antepierna1_Raw
  texture {
    Polished_Chro1
  }
  scale <0.9, 0.9, 1.0>
  translate  <1.8, 1.4, -12.0>
}
//
// Include file contains 'Pierna3'
//
#include "proyecto.i42"
#declare Pierna3 = object {
  Pierna3_Raw
  texture {
    Polished_Chro1
  }
  scale <0.5, 0.5, 0.9>
  translate  <1.8, 1.5, -14.7>
}
//
// Include file contains 'Mitad_bota4'
//
#include "proyecto.i43"
#declare Mitad_bota4 = object {
  Mitad_bota4_Raw
  texture {
    Polished_Chro1
  }
  scale <0.459184, 0.441285, 0.406469>
  rotate <78.256187, 0.0, -90.0>
  translate  <3.9, -2.2, -16.5>
}
//
// Include file contains 'Comienzo_bota4'
//
#include "proyecto.i44"
#declare Comienzo_bota4 = object {
  Comienzo_bota4_Raw
  texture {
    Polished_Chro1
  }
  scale <0.280612, 0.269674, 0.406469>
  rotate <78.256187, 0.0, -90.0>
  translate  <3.2, -2.2, -16.35>
}
//
// Include file contains 'Bota9'
//
#include "proyecto.i45"
#declare Bota9 = object {
  Bota9_Raw
  texture {
    Polished_Chro1
  }
  scale <0.136261, 0.122449, 0.219394>
  rotate <0.0, -37.371494, 0.0>
  translate  <4.398056, -2.175618, -16.857107>
}
//
// Include file contains 'Bota10'
//
#include "proyecto.i46"
#declare Bota10 = object {
  Bota10_Raw
  texture {
    Polished_Chro1
  }
  scale <0.136261, 0.122449, 0.263273>
  rotate <0.0, -37.371494, 0.0>
  translate  <4.614633, -2.124597, -16.691692>
}
#declare Bota_entera4 = union {
  object { Mitad_bota4 }
  object { Comienzo_bota4 }
  object { Bota9 }
  object { Bota10 }
  scale <1.8, 1.8, 2.0>
  rotate <0.0, 80.0, 90.0>
  translate  <-2.2, 32.7, -5.7>
}
#declare Pierna1 = union {
  object { Antepierna1 }
  object { Pierna3 }
  object { Bota_entera4 }
  scale <0.7, 0.7, 0.8>
  translate  <-1.9, -2.0, 6.2>
}
union { // Extraterrestre
  object { Cara_entera }
  object { Tronco_ }
  object { Brazo_entero }
  object { Brazo_entero1 }
  object { Hacia_pierna }
  object { Pierna }
  object { Pierna1 }
  rotate 37.0*z
  translate  <0.0, 41.000001, 1.6>
}




#declare Bola = difference {
  sphere { // Luz
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ovn1
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale <36.0, 35.0, 8.0>
    rotate <0.363115, 0.231355, 4.988297>
    translate  <-0.62826, 47.400001, 51.545995>
  }
  texture {
    Verde1
  }
  scale 0.1
  rotate <0.0, -10.247171, 0.0>
  translate  <0.7, -4.8, -4.8>
}
#declare Bola1 = difference {
  sphere { // Luz1
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ovn2
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale <36.0, 35.0, 8.0>
    rotate <0.363115, 0.231355, 4.988297>
    translate  <-0.62826, 47.400001, 51.545995>
  }
  texture {
    Amarillo
  }
  scale 0.1
  rotate <3.538087, 9.623119, -159.702087>
  translate  <-0.9, 4.2, -5.1>
}
#declare Bola2 = difference {
  sphere { // Luz2
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ovn3
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale <36.0, 35.0, 8.0>
    rotate <0.363115, 0.231355, 4.988297>
    translate  <-0.62826, 47.400001, 51.545995>
  }
  texture {
    Rojo
  }
  scale 0.1
  rotate <9.905042, -2.63898, -75.228722>
  translate  <-3.7, -1.6, -5.6>
}
#declare Bola3 = difference {
  sphere { // Luz3
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ovn4
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale <36.0, 35.0, 8.0>
    rotate <0.363115, 0.231355, 4.988297>
    translate  <-0.62826, 47.400001, 51.545995>
  }
  texture {
    Azul
  }
  scale 0.1
  rotate <-10.208998, 0.888381, 94.920639>
  translate  <5.3, 0.3, -4.0>
}
union { // Ovni
  torus { // Circulo_medio
    1.5, 0.5  rotate -x*90
    texture {
      Peel1
    }
    no_shadow
    scale <2.2, 1.9, 0.6>
    rotate <0.348668, -9.578864, 3.112406>
    translate  <-0.1, -0.1, 0.2>
  }
  sphere { // Centro_de_ovni
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    no_shadow
    scale <3.6, 3.5, 0.8>
    rotate <-0.536802, -9.976617, 5.065043>
    translate  <-0.1, -0.1, 0.2>
  }
  object { Bola }
  object { Bola1 }
  object { Bola2 }
  object { Bola3 }
  cylinder { // Abduce
    <0,0,1>, <0,0,0>, 1 open
    texture {
      Tubo
    }
    scale <0.65, 0.52, 4.0>
    rotate <0.0, -10.247171, 0.0>
    translate  <0.734706, -0.508, -4.064124>
  }
  no_shadow
  scale <20.0, 25.0, 20.0>
  rotate 10.247171*y
  translate  <0.0, 51.400001, 46.400001>
}

