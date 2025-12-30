#include "colors.inc"
#include "textures.inc"

camera {  //  Camera Camera01
  location  <3.500, 61.600, 4.700>
  direction <0.0,     0.0,  2.4880>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 10.400, -3.400>
}

// *******  L I G H T S *******
light_source {   // Light001
  <13.400, 18.100, 11.500>
  color rgb <1.000, 1.000, 1.000>
}


// ********  TEXTURES  *******
//

#include "fighter.inc"



// ********  REFERENCED OBJECTS  *******



// ********  OBJECTS  *******

//
// Include file contains 'Cara'
//
#include "fighter.in1"
#declare Cara = object {
  Cara_Raw
  texture {
    Carne2
  }
  rotate 180.0*x
  translate  <0.0, 0.2, 3.4>
}
//
// Include file contains 'Oreja1'
//
#include "fighter.in2"
#declare Oreja1 = object {
  Oreja1_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate <105.0, 0.0, -85.0>
  translate  <-2.3, 0.2, 1.7>
}
//
// Include file contains 'Oreja2'
//
#include "fighter.in3"
#declare Oreja2 = object {
  Oreja2_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate <105.0, 0.0, 85.0>
  translate  <2.3, 0.2, 1.7>
}
//
// Include file contains 'Pelo'
//
#include "fighter.in4"
#declare Pelo = object {
  Pelo_Raw
  texture {
    Marron1
  }
  translate  <0.0, 0.2, 2.6>
}
//
// Include file contains 'Ceja1'
//
#include "fighter.in5"
#declare Ceja1 = object {
  Ceja1_Raw
  texture {
    Negro1
  }
  scale 0.2
  rotate <0.0, 35.0, 0.0>
  translate  <-1.0, 2.2, 2.3>
}
//
// Include file contains 'Ceja2'
//
#include "fighter.in6"
#declare Ceja2 = object {
  Ceja2_Raw
  texture {
    Negro1
  }
  scale 0.2
  rotate <0.0, -25.0, 0.0>
  translate  <0.8, 2.2, 2.2>
}
//
// Include file contains 'Nariz'
//
#include "fighter.in7"
#declare Nariz = object {
  Nariz_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate -5.0*x
  translate  <0.0, 2.1, 0.8>
}
//
// Include file contains 'Cuello'
//
#include "fighter.in8"
#declare Cuello = object {
  Cuello_Raw
  texture {
    Carne2
  }
  scale <0.5, 0.5, 0.7>
  translate  <0.0, -0.2, -1.9>
}
// Include contains 'Boca'
#include "fighter.in9"

#declare Boca = object {
  Boca_Raw
  texture {
    Bocar
    scale <0.8, 0.6, 0.00001>
  translate <-0.400000, -0.200000, -146.199997>
  }
  no_shadow
  scale <1.5, 1.5, 0.00001>
  rotate <50.0, 0.0, -10.0>
  translate  <0.1, 1.5, -0.2>
}
#declare Ojos = union {
  plane { // Ojo
    z,0
    texture {
      Carne3
      scale <2.0, 2.0, 1.0>
      rotate 90.0*z
  translate <1.000000, -1.000000, 0.000000>
    }
    no_shadow
    scale <0.07, 0.12, 0.15>
    rotate <10.0, 80.0, 170.0>
    translate  <3.457, -2.35, 2.05>
  }
  plane { // Ojo1
    z,0
    texture {
      Carne3
      scale <2.0, 2.0, 1.0>
      rotate 90.0*z
  translate <1.000000, -1.000000, 0.000000>
    }
    no_shadow
    scale <0.07, 0.12, 0.15>
    rotate <169.0, 80.0, -170.0>
    translate  <3.457, -1.65, 2.05>
  }
  scale 3.0
  rotate <0.0, 0.0, 90.0>
  translate  <-6.1, -8.0, -4.2>
}
#declare Cabeza = union {
  object { Cara }
  object { Oreja1 }
  object { Oreja2 }
  object { Pelo }
  object { Ceja1 }
  object { Ceja2 }
  object { Nariz }
  object { Cuello }
  object { Boca }
  object { Ojos }
}
//
// Include file contains 'Hacia_brazo3'
//
#include "fighter.i10"
#declare Hacia_brazo3 = object {
  Hacia_brazo3_Raw
  texture {
    Carne2
  }
  scale <0.35, 0.35, 0.45>
  rotate <0.0, -25.0, 0.0>
  translate  <4.6, 0.0, -4.7>
}
//
// Include file contains 'Hacia_brazo'
//
#include "fighter.i11"
#declare Hacia_brazo = object {
  Hacia_brazo_Raw
  texture {
    Carne2
  }
  scale 0.5
  rotate <180.0, 40.0, 180.0>
  translate  <3.5, 0.0, -3.0>
}
//
// Include file contains 'AnteBrazo1'
//
#include "fighter.i12"
#declare AnteBrazo1 = object {
  AnteBrazo1_Raw
  texture {
    Carne2
  }
  scale <0.5, 0.5, 0.55>
  rotate 60.0*y
  translate  <4.7, 0.0, -6.4>
}
//
// Include file contains 'Ddo_chiqui2'
//
#include "fighter.i13"
#declare Ddo_chiqui2 = object {
  Ddo_chiqui2_Raw
  texture {
    Carne2
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.65, 0.0, -9.7>
}
//
// Include file contains 'Mediano2'
//
#include "fighter.i14"
#declare Mediano2 = object {
  Mediano2_Raw
  texture {
    Carne2
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.4, 0.0, -9.72>
}
//
// Include file contains 'Ddo_largo2'
//
#include "fighter.i15"
#declare Ddo_largo2 = object {
  Ddo_largo2_Raw
  texture {
    Carne2
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.16, 0.0, -9.74>
}
//
// Include file contains 'Ddo_indice2'
//
#include "fighter.i16"
#declare Ddo_indice2 = object {
  Ddo_indice2_Raw
  texture {
    Carne2
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <-3.94, 0.0, -9.69>
}
//
// Include file contains 'Ddo_gordo2'
//
#include "fighter.i17"
#declare Ddo_gordo2 = object {
  Ddo_gordo2_Raw
  texture {
    Carne2
  }
  scale <0.1, 0.1, 0.15>
  rotate <180.0, 25.0, 180.0>
  translate  <-3.7, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos1'
//
#include "fighter.i18"
#declare Hacia_dedos1 = object {
  Hacia_dedos1_Raw
  texture {
    Carne2
  }
  scale <0.266667, 0.266667, 0.4>
  rotate <-158.512405, -2.325121, -167.79071>
  translate  <-4.208657, -0.069708, -8.489609>
}
#declare Mano2 = union {
  object { Ddo_chiqui2 }
  object { Mediano2 }
  object { Ddo_largo2 }
  object { Ddo_indice2 }
  object { Ddo_gordo2 }
  object { Hacia_dedos1 }
  scale 1.5
  rotate <3.364762, 55.208939, -36.260975>
  translate  <13.9, -8.6, -5.4>
}
#declare Brazo = union {
  object { Hacia_brazo3 }
  object { Hacia_brazo }
  object { AnteBrazo1 }
  object { Mano2 }
  rotate <19.719746, -3.404867, -0.591956>
  translate  <-0.3, -1.6, -0.5>
}
//
// Include file contains 'Hacia_brazo4'
//
#include "fighter.i19"
#declare Hacia_brazo4 = object {
  Hacia_brazo4_Raw
  texture {
    Polished_Chrome
  }
  scale <0.35, 0.3, 0.4>
  rotate <156.665512, -14.265568, 119.795921>
  translate  <-3.5, 1.3, -4.0>
}
//
// Include file contains 'Hacia_brazo2'
//
#include "fighter.i20"
#declare Hacia_brazo2 = object {
  Hacia_brazo2_Raw
  texture {
    Polished_Chrome
  }
  scale 0.4
  rotate <12.471038, 47.982922, -62.412815>
  translate  <-3.2, 0.0, -3.0>
}
//
// Include file contains 'AnteBrazo'
//
#include "fighter.i21"
#declare AnteBrazo = object {
  AnteBrazo_Raw
  texture {
    Polished_Chrome
  }
  scale <0.4, 0.4, 0.5>
  rotate <-118.308456, -63.185207, 156.346878>
  translate  <-2.3, 2.9, -5.4>
}
//
// Include file contains 'Ddo_chiqui1'
//
#include "fighter.i22"
#declare Ddo_chiqui1 = object {
  Ddo_chiqui1_Raw
  texture {
    Polished_Chrome
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.65, 0.0, -9.7>
}
//
// Include file contains 'Mediano1'
//
#include "fighter.i23"
#declare Mediano1 = object {
  Mediano1_Raw
  texture {
    Polished_Chrome
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.4, 0.0, -9.72>
}
//
// Include file contains 'Ddo_largo1'
//
#include "fighter.i24"
#declare Ddo_largo1 = object {
  Ddo_largo1_Raw
  texture {
    Polished_Chrome
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.16, 0.0, -9.74>
}
//
// Include file contains 'Ddo_indice1'
//
#include "fighter.i25"
#declare Ddo_indice1 = object {
  Ddo_indice1_Raw
  texture {
    Polished_Chrome
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <-3.94, 0.0, -9.69>
}
//
// Include file contains 'Ddo_gordo1'
//
#include "fighter.i26"
#declare Ddo_gordo1 = object {
  Ddo_gordo1_Raw
  texture {
    Polished_Chrome
  }
  scale <0.1, 0.1, 0.15>
  rotate <180.0, 25.0, 180.0>
  translate  <-3.7, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos2'
//
#include "fighter.i27"
#declare Hacia_dedos2 = object {
  Hacia_dedos2_Raw
  texture {
    Polished_Chrome
  }
  scale <0.3, 0.3, 0.5>
  rotate <0.0, 0.0, 0.0>
  translate  <-4.3, 0.2, -9.3>
}
#declare Mano1 = union {
  object { Ddo_chiqui1 }
  object { Mediano1 }
  object { Ddo_largo1 }
  object { Ddo_indice1 }
  object { Ddo_gordo1 }
  object { Hacia_dedos2 }
  rotate <164.903152, -67.516647, -131.414841>
  translate  <-8.6, -1.4, -4.1>
}
#declare Brazo2 = union {
  object { Hacia_brazo4 }
  object { Hacia_brazo2 }
  object { AnteBrazo }
  object { Mano1 }
}
//
// Include file contains 'Tronco1'
//
#include "fighter.i28"
#declare Tronco1 = object {
  Tronco1_Raw
  texture {
    Carne2
  }
  scale <1.0, 0.8, 1.6>
  translate  <0.0, -0.3, -3.3>
}
#declare Cuerpo = union {
  object { Brazo }
  object { Brazo2 }
  object { Tronco1 }
}
//
// Include file contains 'Hacia_antepierna'
//
#include "fighter.i29"
#declare Hacia_antepierna = object {
  Hacia_antepierna_Raw
  texture {
    Tejanos1
  }
  scale <0.9, 0.9, 0.7>
  translate  <0.0, -0.7, -8.3>
}
//
// Include file contains 'Hacia_antepie1'
//
#include "fighter.i30"
#declare Hacia_antepie1 = object {
  Hacia_antepie1_Raw
  texture {
    Tejanos1
  }
  scale <1.2, 0.9, 1.0>
  rotate <180.0, 0.0, 180.0>
  translate  -8.5*z
}
//
// Include file contains 'Pierna4'
//
#include "fighter.i31"
#declare Pierna4 = object {
  Pierna4_Raw
  texture {
    Tejanos1
  }
  scale <0.5, 0.5, 0.9>
  rotate -60.0*x
  translate  <-1.4, -1.6, -13.9>
}
//
// Include file contains 'Bota3'
//
#include "fighter.i32"
#declare Bota3 = object {
  Bota3_Raw
  texture {
    New_Brass
  }
  scale <0.075, 0.06, 0.125>
  rotate <0.0, -30.0, 0.0>
  translate  <4.751842, -1.5, -0.980432>
}
//
// Include file contains 'Bota4'
//
#include "fighter.i33"
#declare Bota4 = object {
  Bota4_Raw
  texture {
    New_Brass
  }
  scale <0.075, 0.06, 0.15>
  rotate <0.0, -30.0, 0.0>
  translate  <4.9, -1.5, -0.9>
}
//
// Include file contains 'Mitad_bota1'
//
#include "fighter.i34"
#declare Mitad_bota1 = object {
  Mitad_bota1_Raw
  texture {
    New_Brass
  }
  scale <0.225, 0.225, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.535993, -1.5, -0.55657>
}
//
// Include file contains 'Comienzo_bota1'
//
#include "fighter.i35"
#declare Comienzo_bota1 = object {
  Comienzo_bota1_Raw
  texture {
    New_Brass
  }
  scale <0.1375, 0.1375, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.298493, -1.5, -0.145208>
}
//
// Include file contains 'Bota7'
//
#include "fighter.i36"
#declare Bota7 = object {
  Bota7_Raw
  texture {
    New_Brass
  }
  scale <0.05, 0.06, 0.1>
  rotate <0.0, -90.0, 0.0>
  translate  <5.0, -1.5, -0.6>
}
#declare Bota_entera1 = union {
  object { Bota3 }
  object { Bota4 }
  object { Mitad_bota1 }
  object { Comienzo_bota1 }
  object { Bota7 }
  scale 4.0
  rotate <-90.0, 90.0, 0.0>
  translate  <-7.4, -3.8, 1.7>
}
//
// Include file contains 'Antepierna2'
//
#include "fighter.i37"
#declare Antepierna2 = object {
  Antepierna2_Raw
  texture {
    Tejanos1
  }
  scale <0.9, 1.0, 1.111111>
  rotate <15.0, 0.0, 0.0>
  translate  <-1.3, -0.2, -12.675>
}
#declare Pierna2 = union {
  object { Pierna4 }
  object { Bota_entera1 }
  object { Antepierna2 }
  scale <1.0, 1.0, 0.8>
  rotate <0.0, 0.0, 0.0>
  translate  <3.0, 1.1, -2.5>
}
//
// Include file contains 'Pierna5'
//
#include "fighter.i38"
#declare Pierna5 = object {
  Pierna5_Raw
  texture {
    Tejanos1
  }
  scale <0.5, 0.5, 0.9>
  translate  <-1.4, 5.0, -10.7>
}
//
// Include file contains 'Bota5'
//
#include "fighter.i39"
#declare Bota5 = object {
  Bota5_Raw
  texture {
    New_Brass
  }
  scale <0.075, 0.06, 0.125>
  rotate <0.0, -30.0, 0.0>
  translate  <4.751842, -1.5, -0.980432>
}
//
// Include file contains 'Bota6'
//
#include "fighter.i40"
#declare Bota6 = object {
  Bota6_Raw
  texture {
    New_Brass
  }
  scale <0.075, 0.06, 0.15>
  rotate <0.0, -30.0, 0.0>
  translate  <4.881746, -1.475, -0.905432>
}
//
// Include file contains 'Mitad_bota2'
//
#include "fighter.i41"
#declare Mitad_bota2 = object {
  Mitad_bota2_Raw
  texture {
    New_Brass
  }
  scale <0.225, 0.225, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.535993, -1.5, -0.55657>
}
//
// Include file contains 'Comienzo_bota2'
//
#include "fighter.i42"
#declare Comienzo_bota2 = object {
  Comienzo_bota2_Raw
  texture {
    New_Brass
  }
  scale <0.1375, 0.1375, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.298493, -1.5, -0.145208>
}
#declare Bota_entera2 = union {
  object { Bota5 }
  object { Bota6 }
  object { Mitad_bota2 }
  object { Comienzo_bota2 }
  scale <3.8, 3.8, 4.0>
  rotate <0.0, 30.0, 90.0>
  translate  <-7.1, -9.1, -5.5>
}
//
// Include file contains 'Antepierna3'
//
#include "fighter.i43"
#declare Antepierna3 = object {
  Antepierna3_Raw
  texture {
    Tejanos1
  }
  scale <0.9, 1.0, 1.111111>
  rotate <75.0, 0.0, 0.0>
  translate  <-1.3, 4.7, -8.9>
}
#declare Pierna3 = union {
  object { Pierna5 }
  object { Bota_entera2 }
  object { Antepierna3 }
  scale <1.0, 1.0, 0.8>
  translate  <-0.3, -0.4, -2.8>
}
#declare Persona = union {
  object { Cabeza }
  object { Cuerpo }
  object { Hacia_antepierna }
  object { Hacia_antepie1 }
  object { Pierna2 }
  object { Pierna3 }
  rotate 10.0*z
  translate  <-7.1, -1.6, -0.3>
}
union { // Todo
  plane { // Fondo
    z,0
    texture {
      Desierto
      scale <2.0, 2.0, 1.0>
      rotate <0.0, 0.0, 180.0>
  translate <1.000000, 1.000000, 0.000000>
    }
    no_shadow
    scale <50.0, 30.0, 1.0>
    rotate -90.0*x
    translate  <0.0, -50.300001, 12.1>
  }
  plane { // Plane001
    z,0
    texture {
      Suelo
      scale <2.0, 1.0, 1.0>
  translate <-1.000000, -1.000000, 0.000000>
    }
    scale <50.0, 50.0, 1.0>
    translate  <0.0, -0.3, -17.6>
  }
  object { Persona }
  hollow
}


