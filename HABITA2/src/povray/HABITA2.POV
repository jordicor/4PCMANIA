#include "glass.inc"

camera {  //  Camera StdCam
  location  <17.000, -15.100, 5.100>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <4.600, -3.800, 2.000>
}

// *******  L U C E S *******
light_source {   // Light1
  <9.900, -9.700, 12.700>
  color rgb <1.000, 1.000, 1.000>
}


// ********  T E X T U R A S  *******
//

#include "habita2.inc"



// ********  O B J E T O S  *******

plane { // Pared1
  z,0
  texture {
    Texture01
  }
  scale <8.0, 15.0, 1.0>
  rotate <90.0, 90.0, 0.0>
  translate  <-3.8, 5.9, 6.8>
}


plane { // Pared
  z,0
  texture {
    Texture01
  }
  scale <8.0, 12.0, 1.0>
  rotate 90.0*y
  translate  <-18.8, -6.1, 6.8>
}


plane { // Suelo
  z,0
  texture {
    White_Marble1
  }
  scale <15.0, 12.0, 1.0>
  translate  <-3.9, -6.1, -1.2>
}




//
// Include file contains 'Almohada'
//
#include "habita2.in1"
#declare Almohada = object {
  Almohada_Raw
  texture {
    Blue_Agate1
  }
  scale <1.7, 0.3, 0.5>
  translate  <0.0, 4.1, 1.2>
}
// Include contains 'Cabecera'
#include "habita2.in2"

#declare Cabecera = object {
  Cabecera_Raw
  texture {
    DMFWood4
  }
  scale <1.8, 1.0, 1.0>
  rotate 90.0*x
  translate  <-0.2, 5.7, 1.0>
}
// Include contains 'Cabecera1'
#include "habita2.in3"

#declare Cabecera1 = object {
  Cabecera1_Raw
  texture {
    DMFWood4
  }
  scale <1.9, 0.7, 1.0>
  rotate 90.0*x
  translate  <-0.2, -4.7, 0.4>
}
union { // Cama
  object { Almohada }
  box { // Colchon
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Blue_Agate1
  translate <-0.500000, -0.600000, 1.000000>
    }
    scale <3.7, 4.7, 1.0>
  }
  object { Cabecera }
  object { Cabecera1 }
  translate  <-0.1, 0.0, -0.2>
}


//
// Include file contains 'Tronco1'
//
#include "habita2.in4"
#declare Tronco1 = object {
  Tronco1_Raw
  texture {
    Candy_Cane2
  }
  translate  -2.9*z
}
//
// Include file contains 'Hacia_brazo5'
//
#include "habita2.in5"
#declare Hacia_brazo5 = object {
  Hacia_brazo5_Raw
  texture {
    Carne
  }
  scale <0.35, 0.3, 0.3>
  rotate -25.0*y
  translate  <4.7, 0.0, -5.5>
}
//
// Include file contains 'Hacia_brazo1'
//
#include "habita2.in6"
#declare Hacia_brazo1 = object {
  Hacia_brazo1_Raw
  texture {
    Candy_Cane2
  }
  scale 0.4
  rotate -25.0*y
  translate  <3.5, 0.0, -3.0>
}
//
// Include file contains 'AnteBrazo2'
//
#include "habita2.in7"
#declare AnteBrazo2 = object {
  AnteBrazo2_Raw
  texture {
    Carne
  }
  scale <0.4, 0.4, 0.5>
  translate  <4.8, 0.0, -6.7>
}
//
// Include file contains 'Ddo_chiqui2'
//
#include "habita2.in8"
#declare Ddo_chiqui2 = object {
  Ddo_chiqui2_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <5.2, 0.0, -9.7>
}
//
// Include file contains 'Mediano2'
//
#include "habita2.in9"
#declare Mediano2 = object {
  Mediano2_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.93, 0.0, -9.72>
}
//
// Include file contains 'Ddo_gordo2'
//
#include "habita2.i10"
#declare Ddo_gordo2 = object {
  Ddo_gordo2_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <-180.0, -25.0, -180.0>
  translate  <4.2, 0.0, -9.3>
}
//
// Include file contains 'Ddo_indice2'
//
#include "habita2.i11"
#declare Ddo_indice2 = object {
  Ddo_indice2_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.4, 0.0, -9.69>
}
//
// Include file contains 'Ddo_largo2'
//
#include "habita2.i12"
#declare Ddo_largo2 = object {
  Ddo_largo2_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.66, 0.0, -9.74>
}
//
// Include file contains 'Hacia_dedos4'
//
#include "habita2.i13"
#declare Hacia_dedos4 = object {
  Hacia_dedos4_Raw
  texture {
    Carne
  }
  scale <0.2, 0.3, 0.5>
  rotate <0.0, 0.0, 90.0>
  translate  <4.8, -0.2, -9.3>
}
#declare Mano2 = union {
  object { Ddo_chiqui2 }
  object { Mediano2 }
  object { Ddo_gordo2 }
  object { Ddo_indice2 }
  object { Ddo_largo2 }
  object { Hacia_dedos4 }
  translate  0.2*y
}
#declare Brazo1 = union {
  object { Hacia_brazo5 }
  object { Hacia_brazo1 }
  object { AnteBrazo2 }
  object { Mano2 }
}
//
// Include file contains 'Hacia_brazo6'
//
#include "habita2.i14"
#declare Hacia_brazo6 = object {
  Hacia_brazo6_Raw
  texture {
    Carne
  }
  scale <0.35, 0.3, 0.3>
  rotate 25.0*y
  translate  <-4.3, 0.0, -5.5>
}
//
// Include file contains 'Hacia_brazo7'
//
#include "habita2.i15"
#declare Hacia_brazo7 = object {
  Hacia_brazo7_Raw
  texture {
    Candy_Cane2
  }
  scale 0.4
  rotate 25.0*y
  translate  <-3.2, 0.0, -3.0>
}
//
// Include file contains 'AnteBrazo3'
//
#include "habita2.i16"
#declare AnteBrazo3 = object {
  AnteBrazo3_Raw
  texture {
    Carne
  }
  scale <0.4, 0.4, 0.5>
  translate  <-4.3, 0.0, -6.6>
}
//
// Include file contains 'Ddo_chiqui3'
//
#include "habita2.i17"
#declare Ddo_chiqui3 = object {
  Ddo_chiqui3_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.65, 0.0, -9.7>
}
//
// Include file contains 'Mediano3'
//
#include "habita2.i18"
#declare Mediano3 = object {
  Mediano3_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.4, 0.0, -9.72>
}
//
// Include file contains 'Ddo_largo3'
//
#include "habita2.i19"
#declare Ddo_largo3 = object {
  Ddo_largo3_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.16, 0.0, -9.74>
}
//
// Include file contains 'Ddo_indice3'
//
#include "habita2.i20"
#declare Ddo_indice3 = object {
  Ddo_indice3_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <-3.94, 0.0, -9.69>
}
//
// Include file contains 'Ddo_gordo3'
//
#include "habita2.i21"
#declare Ddo_gordo3 = object {
  Ddo_gordo3_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <180.0, 25.0, 180.0>
  translate  <-3.7, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos3'
//
#include "habita2.i22"
#declare Hacia_dedos3 = object {
  Hacia_dedos3_Raw
  texture {
    Carne
  }
  scale <0.2, 0.3, 0.5>
  rotate <0.0, 0.0, 90.0>
  translate  <-4.3, -0.2, -9.3>
}
#declare Mano3 = union {
  object { Ddo_chiqui3 }
  object { Mediano3 }
  object { Ddo_largo3 }
  object { Ddo_indice3 }
  object { Ddo_gordo3 }
  object { Hacia_dedos3 }
  translate  0.2*y
}
#declare Brazo3 = union {
  object { Hacia_brazo6 }
  object { Hacia_brazo7 }
  object { AnteBrazo3 }
  object { Mano3 }
}
#declare Cuerpo1 = union {
  object { Tronco1 }
  object { Brazo1 }
  object { Brazo3 }
}
//
// Include file contains 'Antepierna2'
//
#include "habita2.i23"
#declare Antepierna2 = object {
  Antepierna2_Raw
  texture {
    Candy_Cane1
  }
  scale <0.9, 0.9, 0.8>
  rotate <65.0, 0.0, 0.0>
  translate  <1.8, 2.3, -10.0>
}
//
// Include file contains 'Pierna5'
//
#include "habita2.i24"
#declare Pierna5 = object {
  Pierna5_Raw
  texture {
    Candy_Cane1
  }
  scale <0.5, 0.5, 0.4>
  rotate <-140.0, 0.0, 0.0>
  translate  <1.8, 3.0, -10.2>
}
//
// Include file contains 'Pierna6'
//
#include "habita2.i25"
#declare Pierna6 = object {
  Pierna6_Raw
  texture {
    Candy_Cane1
  }
  scale <0.4, 0.4, 0.9>
  rotate <30.0, 0.0, 0.0>
  translate  <1.8, 4.7, -12.9>
}
//
// Include file contains 'Pie1'
//
#include "habita2.i26"
#declare Pie1 = object {
  Pie1_Raw
  texture {
    Carne
  }
  scale <0.06, 0.06, 0.12>
  rotate <0.0, -30.0, 0.0>
  translate  <4.68, -1.49, -0.98>
}
//
// Include file contains 'Pie3'
//
#include "habita2.i27"
#declare Pie3 = object {
  Pie3_Raw
  texture {
    Carne
  }
  scale <0.06, 0.06, 0.123>
  rotate <0.0, -30.0, 0.0>
  translate  <4.8, -1.49, -0.89>
}
//
// Include file contains 'Ddo_gordo5'
//
#include "habita2.i28"
#declare Ddo_gordo5 = object {
  Ddo_gordo5_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.0, -0.1, -9.8>
}
//
// Include file contains 'Ddo_indice8'
//
#include "habita2.i29"
#declare Ddo_indice8 = object {
  Ddo_indice8_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.6, -0.3, -9.8>
}
//
// Include file contains 'Ddo_indice9'
//
#include "habita2.i30"
#declare Ddo_indice9 = object {
  Ddo_indice9_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.3, -0.2, -9.8>
}
//
// Include file contains 'Ddo_indice10'
//
#include "habita2.i31"
#declare Ddo_indice10 = object {
  Ddo_indice10_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.21>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.9, -0.3, -9.8>
}
//
// Include file contains 'Ddo_indice11'
//
#include "habita2.i32"
#declare Ddo_indice11 = object {
  Ddo_indice11_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-60.0, 0.0, -180.0>
  translate  <5.2, -0.3, -9.8>
}
#declare Dedos_pies1 = union {
  object { Ddo_gordo5 }
  object { Ddo_indice8 }
  object { Ddo_indice9 }
  object { Ddo_indice10 }
  object { Ddo_indice11 }
  scale 0.3
  rotate <-10.0, 0.0, 90.0>
  translate  <4.5, -2.9, 2.2>
}
#declare Pie_entero1 = union {
  object { Pie1 }
  object { Pie3 }
  object { Dedos_pies1 }
  scale 3.333333
  rotate 90.0*z
  translate  <-3.2, -9.0, -13.4>
}
#declare Pierna7 = union {
  object { Antepierna2 }
  object { Pierna5 }
  object { Pierna6 }
  object { Pie_entero1 }
}
//
// Include file contains 'Hacia_antepie1'
//
#include "habita2.i33"
#declare Hacia_antepie1 = object {
  Hacia_antepie1_Raw
  texture {
    Candy_Cane1
  }
  scale <1.1, 1.1, 1.0>
  translate  -8.3*z
}
//
// Include file contains 'Antepierna3'
//
#include "habita2.i34"
#declare Antepierna3 = object {
  Antepierna3_Raw
  texture {
    Candy_Cane1
  }
  scale <0.9, 0.9, 0.8>
  rotate <65.0, 0.0, 0.0>
  translate  <-1.7, 2.3, -10.0>
}
//
// Include file contains 'Pierna8'
//
#include "habita2.i35"
#declare Pierna8 = object {
  Pierna8_Raw
  texture {
    Candy_Cane1
  }
  scale <0.4, 0.4, 0.9>
  rotate 30.0*x
  translate  <-1.7, 4.7, -12.9>
}
//
// Include file contains 'Pierna9'
//
#include "habita2.i36"
#declare Pierna9 = object {
  Pierna9_Raw
  texture {
    Candy_Cane1
  }
  scale <0.5, 0.5, 0.4>
  rotate <-140.0, 0.0, 0.0>
  translate  <-1.7, 3.0, -10.2>
}
//
// Include file contains 'Pie2'
//
#include "habita2.i37"
#declare Pie2 = object {
  Pie2_Raw
  texture {
    Carne
  }
  scale <0.06, 0.06, 0.12>
  rotate <0.0, -30.0, 0.0>
  translate  <4.68, -1.49, -0.98>
}
//
// Include file contains 'Pie4'
//
#include "habita2.i38"
#declare Pie4 = object {
  Pie4_Raw
  texture {
    Carne
  }
  scale <0.06, 0.06, 0.123>
  rotate <0.0, -30.0, 0.0>
  translate  <4.8, -1.49, -0.89>
}
//
// Include file contains 'Ddo_gordo6'
//
#include "habita2.i39"
#declare Ddo_gordo6 = object {
  Ddo_gordo6_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.0, -0.1, -9.8>
}
//
// Include file contains 'Ddo_indice12'
//
#include "habita2.i40"
#declare Ddo_indice12 = object {
  Ddo_indice12_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.6, -0.3, -9.8>
}
//
// Include file contains 'Ddo_indice13'
//
#include "habita2.i41"
#declare Ddo_indice13 = object {
  Ddo_indice13_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.3, -0.2, -9.8>
}
//
// Include file contains 'Ddo_indice14'
//
#include "habita2.i42"
#declare Ddo_indice14 = object {
  Ddo_indice14_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.21>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.9, -0.3, -9.8>
}
//
// Include file contains 'Ddo_indice15'
//
#include "habita2.i43"
#declare Ddo_indice15 = object {
  Ddo_indice15_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-60.0, 0.0, -180.0>
  translate  <5.2, -0.3, -9.8>
}
#declare Dedos_pies2 = union {
  object { Ddo_gordo6 }
  object { Ddo_indice12 }
  object { Ddo_indice13 }
  object { Ddo_indice14 }
  object { Ddo_indice15 }
  scale 0.3
  rotate <-10.0, 0.0, 90.0>
  translate  <4.5, -2.9, 2.2>
}
#declare Pie_entero2 = union {
  object { Pie2 }
  object { Pie4 }
  object { Dedos_pies2 }
  scale 3.333333
  rotate 90.0*z
  translate  <-6.6, -9.0, -13.3>
}
#declare Pierna10 = union {
  object { Antepierna3 }
  object { Pierna8 }
  object { Pierna9 }
  object { Pie_entero2 }
}
//
// Include file contains 'Cara1'
//
#include "habita2.i44"
#declare Cara1 = object {
  Cara1_Raw
  texture {
    Carne
  }
  rotate 180.0*x
  translate  <0.0, 0.2, 3.4>
}
//
// Include file contains 'Oreja3'
//
#include "habita2.i45"
#declare Oreja3 = object {
  Oreja3_Raw
  texture {
    Carne
  }
  scale 0.3
  rotate <105.0, 0.0, -85.0>
  translate  <-2.3, 0.2, 1.7>
}
//
// Include file contains 'Oreja4'
//
#include "habita2.i46"
#declare Oreja4 = object {
  Oreja4_Raw
  texture {
    Carne
  }
  scale 0.3
  rotate <105.0, 0.0, 85.0>
  translate  <2.3, 0.2, 1.7>
}
//
// Include file contains 'Pelo1'
//
#include "habita2.i47"
#declare Pelo1 = object {
  Pelo1_Raw
  texture {
    Amarillo
  }
  no_shadow
  scale 1.3
  translate  <0.2, 0.2, 2.0>
}
//
// Include file contains 'Nariz1'
//
#include "habita2.i48"
#declare Nariz1 = object {
  Nariz1_Raw
  texture {
    Carne
  }
  scale 0.3
  rotate <-11.298734, 0.0, 0.0>
  translate  <0.0, 1.907089, 0.584039>
}
//
// Include file contains 'Cuello1'
//
#include "habita2.i49"
#declare Cuello1 = object {
  Cuello1_Raw
  texture {
    Carne
  }
  scale <0.5, 0.5, 0.7>
  translate  <0.0, -0.2, -1.9>
}
//
// Include file contains 'Boca2'
//
#include "habita2.i50"
#declare Boca2 = object {
  Boca2_Raw
  texture {
    para_Boca
  }
  scale <0.4, 0.4, 0.6>
  translate  <-16.004283, 8.573544, 0.051096>
}
//
// Include file contains 'Boca3'
//
#include "habita2.i51"
#declare Boca3 = object {
  Boca3_Raw
  texture {
    Blanco
  }
  scale 0.2
  translate  <-16.030014, 8.75, 0.031028>
}
#declare Boca_entera = union {
  object { Boca2 }
  object { Boca3 }
  translate  <16.0, -6.9, -0.4>
}
//
// Include file contains 'Ceja1'
//
#include "habita2.i52"
#declare Ceja1 = object {
  Ceja1_Raw
  texture {
    Negro
  }
  no_shadow
  scale 0.3
  rotate <-5.0, 0.0, 0.0>
  translate  <-2.2, 0.3, 3.2>
}
//
// Include file contains 'Ceja2'
//
#include "habita2.i53"
#declare Ceja2 = object {
  Ceja2_Raw
  texture {
    Negro
  }
  no_shadow
  scale 0.3
  rotate <-5.0, 0.0, 0.0>
  translate  <1.3, 0.3, 3.2>
}
#declare Cejas = union {
  object { Ceja1 }
  object { Ceja2 }
  scale 0.666667
  rotate 0.0*z
  translate  <0.333333, 2.0, 0.0>
}
#declare Cabeza1 = union {
  object { Cara1 }
  object { Oreja3 }
  object { Oreja4 }
  object { Pelo1 }
  object { Nariz1 }
  object { Cuello1 }
  object { Boca_entera }
  plane { // Ojo1
    z,0
    texture {
      Carne1
      scale <2.0, 2.0, 1.0>
      rotate 90.0*z
  translate <1.000000, -1.000000, 0.000000>
    }
    no_shadow
    scale <0.233333, 0.4, 0.5>
    rotate <169.0, 80.0, -80.0>
    translate  <-1.166667, 2.523333, 1.833333>
  }
  plane { // Ojo
    z,0
    texture {
      Carne1
      scale <2.0, 2.0, 1.0>
      rotate 90.0*z
  translate <1.000000, -1.000000, 0.000000>
    }
    no_shadow
    scale <0.233333, 0.4, 0.5>
    rotate <10.0, 80.0, -100.0>
    translate  <1.166667, 2.523333, 1.833333>
  }
  object { Cejas }
}
union { // Persona1
  object { Cuerpo1 }
  object { Pierna7 }
  object { Hacia_antepie1 }
  object { Pierna10 }
  sphere { // Boton1
    <0,0,0>,1
    texture {
      Cherry_Wood1
    }
    scale 0.3
    translate  <0.0, 3.218816, -7.845412>
  }
  object { Cabeza1 }
  scale 0.3
  rotate -90.0*z
  translate  <2.7, -2.0, 4.0>
}


union { // Armario
  sphere { // Pomo4
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale 0.3
    translate  <0.691567, 2.307408, 2.046286>
  }
  sphere { // Pomo3
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale 0.3
    translate  <-0.699715, 2.307408, 2.05018>
  }
  sphere { // Pomo2
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale 0.3
    translate  <2.99116, 2.307408, -2.983551>
  }
  sphere { // Pomo1
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale 0.3
    translate  <-3.002074, 2.307408, -3.006186>
  }
  box { // Cajon
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFLightOak1
    }
    scale <4.875755, 0.1, 0.735744>
    translate  <0.031833, 2.250085, -3.171072>
  }
  box { // Puerta1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFLightOak1
    }
    scale <4.0, 0.1, 2.4>
    rotate -90.0*y
    translate  <2.470772, 2.230924, 2.057903>
  }
  box { // Puerta2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFLightOak1
    }
    scale <4.0, 0.1, 2.4>
    rotate -90.0*y
    translate  <-2.412712, 2.235993, 2.057903>
  }
  box { // Caja_armario
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFLightOak1
    }
    scale <5.8, 3.0, 5.7>
    translate  <0.0, -0.872428, 1.160895>
  }
  rotate -180.0*z
  translate  <-9.9, 1.8, 3.4>
}


#declare Cadena = union {
  sphere { // Sphere13
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.663256, 0.0, 3.980478>
  }
  sphere { // Sphere12
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.693384, 0.0, 4.010606>
  }
  sphere { // Sphere11
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.723512, 0.0, 4.028683>
  }
  sphere { // Sphere10
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.661251, 0.0, 3.671143>
  }
  sphere { // Sphere9
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.645179, 0.0, 3.944324>
  }
  sphere { // Sphere8
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.654356, 0.0, 3.810633>
  }
  sphere { // Sphere7
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.65723, 0.0, 3.763556>
  }
  sphere { // Sphere6
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.651205, 0.0, 3.907228>
  }
  sphere { // Sphere5
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.654356, 0.0, 3.85893>
  }
  sphere { // Sphere003
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.651205, 0.0, 3.907228>
  }
  sphere { // Sphere14
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.667278, 0.0, 3.621919>
  }
  sphere { // Sphere15
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.653716, 0.0, 3.580722>
  }
  sphere { // Sphere16
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.651205, 0.0, 3.721376>
  }
  cylinder { // Hacia_cadena
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Metal2
    }
    scale <0.051786, 0.1, 0.087947>
    rotate -90.0*y
    translate  <0.830251, 0.0, 4.029664>
  }
  cylinder { // Tirar_cadena
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Metal1
    }
    scale <0.03811, 0.037249, 0.200412>
    translate  <0.653357, -0.001603, 3.374219>
  }
  translate  <0.079785, 0.0, -0.016559>
}
#declare Lamparita = union {
  cylinder { // Cylndr001
    <0,0,1>, <0,0,0>, 1
    texture {
      DMFWood6
    }
    scale <1.130241, 1.0, 0.587392>
    translate  <5.730601, -6.464185, 0.275072>
  }
  box { // Cube003
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <0.479036, 0.587392, 0.3415>
    translate  <5.730601, -6.464185, 0.977341>
  }
  cylinder { // Cylndr002
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Metal2
    }
    scale <0.218554, 0.174785, 1.412608>
    translate  <5.730601, -6.464185, 1.230528>
  }
  cone { // Cone002
    <0,0,0>, 0.0, <0,0,1>, 1.0
    open
    texture {
      Candy_Cane1
    }
    scale 1.428571
    rotate <180.0, 0.0, 0.0>
    translate  <5.825826, -6.267066, 3.981702>
  }
  sphere { // Sphere002
    <0,0,0>,1
    texture {
      Texture02
    }
    scale 0.285714
    rotate <0.0, 0.0, 0.0>
    translate  <5.734736, -6.477333, 2.765718>
  }
  scale 0.7
  translate  <-2.987129, 4.509065, 2.200574>
}
#declare Group002 = union {
  sphere { // Sphere3
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale 0.2
    translate  <1.237143, 2.21356, 1.946319>
  }
  sphere { // Sphere4
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale 0.2
    translate  <-1.107193, 2.21356, 1.946319>
  }
  box { // Cube3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood2
    }
    scale <1.602409, 0.162464, 0.31459>
    translate  <0.004382, 2.091801, 1.881732>
  }
}
#declare Group003 = union {
  sphere { // Sphere001
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale 0.2
    translate  <-1.163597, 2.250606, 1.164874>
  }
  sphere { // Sphere2
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale 0.2
    translate  <1.237143, 2.21356, 1.164874>
  }
  box { // Cube002
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood2
    }
    scale <1.602409, 0.162464, 0.31459>
    translate  <0.0, 2.076024, 1.100287>
  }
  translate  -0.390723*z
}
#declare El_mueble = union {
  box { // Cube001
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <2.041928, 2.100287, 1.267777>
    translate  1.295114*z
  }
  object { Group002 }
  object { Group003 }
}
//
// Include file contains 'Botella'
//
#include "habita2.i54"
#declare Botella = object {
  Botella_Raw
  texture {
    T_Glass2
  }
  translate  <0.0, -0.096177, -3.991355>
}
//
// Include file contains 'Agua'
//
#include "habita2.i55"
#declare Agua = object {
  Agua_Raw
  texture {
    Water1
  }
  scale 0.98
  translate  <0.0, -0.096177, -3.991355>
}
#declare Botella_entera = union {
  object { Botella }
  object { Agua }
  scale 0.3
  rotate <0.0, 0.0, -180.0>
  translate  <-0.7, 1.5, 4.8>
}
union { // The_mueble
  object { Cadena }
  object { Lamparita }
  object { El_mueble }
  object { Botella_entera }
  rotate -180.0*z
  translate  <5.7, 3.5, -1.2>
}


