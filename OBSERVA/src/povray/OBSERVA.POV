#include "stars.inc"

camera {  //  Camera StdCam
  location  <-296.300, 637.400, 173.500>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 61.900, 123.900>
}

// *******  L U C E S *******
light_source {   // Light1
  <-1867.900, 2222.000, 2290.800>
  color rgb <1.000, 1.000, 1.000>
}


// ********  T E X T U R A S  *******
//

#include "observa.inc"


// ********  O B J E T O S  *******

sphere { // Estrella23
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <4188.700062, -4328.900065, -720.000011>
}


sphere { // Estrella22
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1894.800028, -2368.500035, -409.300006>
}


sphere { // Estrella21
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <2686.50004, -2285.800034, -572.500009>
}


sphere { // Estrella20
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <2414.300036, -2315.800035, 259.700004>
}


sphere { // Estrella19
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <749.100011, -3858.200057, 218.900003>
}


sphere { // Estrella18
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <783.400012, -6493.600097, 329.800005>
}


sphere { // Estrella17
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <2396.800036, -3116.500046, 937.900014>
}


//
// Include file contains 'Parte_inferior'
//
#include "observa.in1"
#declare Parte_inferior = object {
  Parte_inferior_Raw
  texture {
    Chrome_Metal1
  }
  scale <100.0, 100.0, 50.0>
  rotate <180.0, 0.0, 180.0>
  translate  <1.2, 0.0, 3.3>
}
//
// Include file contains 'Parte_superior'
//
#include "observa.in2"
#declare Parte_superior = object {
  Parte_superior_Raw
  texture {
    Chrome_Metal1
  }
  scale <100.0, 100.0, 50.0>
  translate  <1.9, 0.0, 30.6>
}
//
// Include file contains 'Sujeta_palanca'
//
#include "observa.in3"
#declare Sujeta_palanca = object {
  Sujeta_palanca_Raw
  texture {
    Negro
  }
  scale <0.5, 0.5, 2.0>
  translate  <9.2, 50.500001, 53.900001>
}
#declare Palanca_entera = union {
  sphere { // Bola_palanca
    <0,0,0>,1
    texture {
      Polished_Chro1
    }
    scale 0.5
    translate  <9.2, 50.600001, 60.600001>
  }
  object { Sujeta_palanca }
  cylinder { // Palanca
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Metal1
    }
    scale <0.5, 0.5, 7.0>
    translate  <9.2, 50.600001, 53.600001>
  }
}
#declare Dentro_y_mandos = union {
  object { Palanca_entera }
  box { // Mandos_control
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Chrome_Metal2
      scale <10.0, 10.0, 1.0>
  translate <-1.000000, -1.000000, 1.000000>
    }
    scale <10.0, 5.0, 1.0>
    translate  <2.4, 53.700001, 52.700001>
  }
  box { // Dentro
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Polished_Chro1
      scale <2.0, 2.0, 1.0>
  translate <-1.000000, -1.000000, 1.000000>
    }
    scale <120.0, 120.0, 1.0>
    translate  <2.4, 0.0, 52.000001>
  }
  box { // Dentro2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
      scale <2.0, 2.0, 1.0>
  translate <-1.000000, -1.000000, 1.000000>
    }
    scale <120.0, 5.0, 1.0>
    translate  <2.4, 53.700001, 52.100001>
  }
}
//
// Include file contains 'Cara'
//
#include "observa.in4"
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
    no_shadow
    scale <0.05, 0.05, 0.01>
    rotate -135.0*x
    translate  <-6.1, 1.35, 6.3>
  }
  disc { // Nariz1
    <0,0,0>, <0,0,1>, 1.0
    texture {
      Negro1
    }
    no_shadow
    scale <0.05, 0.05, 0.01>
    rotate -135.0*x
    translate  <-5.7, 1.35, 6.3>
  }
  translate  <6.1, 0.4, 0.8>
}
//
// Include file contains 'Tronco_'
//
#include "observa.in5"
#declare Tronco_ = object {
  Tronco__Raw
  texture {
    Polished_Chro1
  }
  scale <1.5, 1.0, 2.0>
  translate  <0.2, -0.8, 2.4>
}
//
// Include file contains 'Hacia_dedos12'
//
#include "observa.in6"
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
#include "observa.in7"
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
#include "observa.in8"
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
#include "observa.in9"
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
#include "observa.i10"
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
#include "observa.i11"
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
#include "observa.i12"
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
#include "observa.i13"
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
#include "observa.i14"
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
#include "observa.i15"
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
#include "observa.i16"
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
#include "observa.i17"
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
#include "observa.i18"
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
#include "observa.i19"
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
#include "observa.i20"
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
// Include file contains 'Hacia_dedos22'
//
#include "observa.i21"
#declare Hacia_dedos22 = object {
  Hacia_dedos22_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.1, 0.4>
  translate  <-4.3, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos23'
//
#include "observa.i22"
#declare Hacia_dedos23 = object {
  Hacia_dedos23_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.11, 0.4>
  translate  <-4.3, 0.0, -9.2>
}
//
// Include file contains 'Hacia_dedos24'
//
#include "observa.i23"
#declare Hacia_dedos24 = object {
  Hacia_dedos24_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.12, 0.4>
  translate  <-4.3, 0.0, -9.1>
}
//
// Include file contains 'Hacia_dedos25'
//
#include "observa.i24"
#declare Hacia_dedos25 = object {
  Hacia_dedos25_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.13, 0.4>
  translate  <-4.3, 0.0, -9.0>
}
//
// Include file contains 'Hacia_dedos26'
//
#include "observa.i25"
#declare Hacia_dedos26 = object {
  Hacia_dedos26_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.15, 0.4>
  translate  <-4.3, 0.0, -8.8>
}
//
// Include file contains 'Hacia_dedos27'
//
#include "observa.i26"
#declare Hacia_dedos27 = object {
  Hacia_dedos27_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.16, 0.4>
  translate  <-4.3, 0.0, -8.7>
}
//
// Include file contains 'Hacia_dedos28'
//
#include "observa.i27"
#declare Hacia_dedos28 = object {
  Hacia_dedos28_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.17, 0.4>
  translate  <-4.3, 0.0, -8.6>
}
//
// Include file contains 'Hacia_dedos29'
//
#include "observa.i28"
#declare Hacia_dedos29 = object {
  Hacia_dedos29_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.18, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
//
// Include file contains 'Hacia_dedos30'
//
#include "observa.i29"
#declare Hacia_dedos30 = object {
  Hacia_dedos30_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.19, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
//
// Include file contains 'Hacia_dedos31'
//
#include "observa.i30"
#declare Hacia_dedos31 = object {
  Hacia_dedos31_Raw
  texture {
    Blanco
  }
  scale <0.3, 0.2, 0.4>
  translate  <-4.3, 0.0, -8.4>
}
//
// Include file contains 'Ddo_indice3'
//
#include "observa.i31"
#declare Ddo_indice3 = object {
  Ddo_indice3_Raw
  texture {
    Blanco
  }
  scale <0.166141, 0.15, 0.29407>
  rotate <180.0, 31.962061, 180.0>
  translate  <-3.6, 0.0, -9.6>
}
//
// Include file contains 'Ddo_largo3'
//
#include "observa.i32"
#declare Ddo_largo3 = object {
  Ddo_largo3_Raw
  texture {
    Blanco
  }
  scale <0.15, 0.15, 0.411429>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.3, 0.0, -10.0>
}
//
// Include file contains 'Mediano3'
//
#include "observa.i33"
#declare Mediano3 = object {
  Mediano3_Raw
  texture {
    Blanco
  }
  scale <0.15, 0.15, 0.377143>
  rotate <-180.0, -15.0, -180.0>
  translate  <-4.9, 0.0, -9.9>
}
#declare Mano3 = union {
  object { Hacia_dedos22 }
  object { Hacia_dedos23 }
  object { Hacia_dedos24 }
  object { Hacia_dedos25 }
  object { Hacia_dedos26 }
  object { Hacia_dedos27 }
  object { Hacia_dedos28 }
  object { Hacia_dedos29 }
  object { Hacia_dedos30 }
  object { Hacia_dedos31 }
  object { Ddo_indice3 }
  object { Ddo_largo3 }
  object { Mediano3 }
  texture {
    Blanco
  }
  scale 0.5
  rotate <9.112121, -15.505466, 19.207914>
  translate  <-1.4, -1.3, 5.3>
}
//
// Include file contains 'Brazo_4'
//
#include "observa.i34"
#declare Brazo_4 = object {
  Brazo_4_Raw
  texture {
    Polished_Chro1
  }
  scale <1.0, 1.0, 0.75>
  rotate <180.0, 5.0, 180.0>
  translate  <-2.7, -1.0, 3.4>
}
//
// Include file contains 'Brazo_5'
//
#include "observa.i35"
#declare Brazo_5 = object {
  Brazo_5_Raw
  texture {
    Polished_Chro1
  }
  scale <1.0, 1.0, 0.75>
  rotate <26.708462, 20.589319, -7.24254>
  translate  <-2.7, -0.916535, 3.29241>
}
#declare Brazo_entero2 = union {
  object { Mano3 }
  object { Brazo_4 }
  object { Brazo_5 }
  rotate <-65.721039, -38.380806, 167.747055>
  translate  <-5.1, 3.5, 3.3>
}
#declare Extraterrestre = union {
  object { Cara_entera }
  object { Tronco_ }
  object { Brazo_entero1 }
  object { Brazo_entero2 }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <4.6, 42.866667, 50.666667>
}
union { // Ovni
  object { Parte_inferior }
  torus { // Medio
    1.5, 0.5  rotate -x*90
    texture {
      Chrome_Metal2
    }
    scale <110.0, 110.0, 15.0>
    translate  <-0.5, 0.0, 19.1>
  }
  object { Parte_superior }
  object { Dentro_y_mandos }
  sphere { // Bola
    <0,0,0>,1
    texture {
      Blue
    }
    scale <120.0, 120.0, 30.0>
    rotate <0.0, 0.0, 0.0>
    translate  <2.0, -0.2, 52.700001>
  }
  sphere { // Bola1
    <0,0,0>,1
    hollow texture {
      Halo2
    }
    scale <160.0, 160.0, 40.0>
    rotate <0.0, 0.0, 0.0>
    translate  <2.6, -0.3, 52.700001>
  }
  object { Extraterrestre }
  scale 1.5
  translate  <196.200003, -320.900005, 85.100001>
}


sphere { // Estrella16
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <3145.500047, -8335.000124, 937.900014>
}


sphere { // Estrella15
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <3202.400048, -4438.900066, -808.800012>
}


sphere { // Estrella14
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <2292.700034, -3539.700053, 937.900014>
}


sphere { // Estrella13
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1723.700026, -8191.400122, 937.900014>
}


sphere { // Estrella12
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <4515.600067, -4808.600072, 937.900014>
}


union { // Nebulosa
  sphere { // Estrella11
    <0,0,0>,1
    hollow texture {
      Halo_nebulosa
    }
    scale 120.0
    translate  <4065.700061, -7340.300109, 1150.900017>
  }
  sphere { // Estrella10
    <0,0,0>,1
    hollow texture {
      Halo_nebulosa2
    }
    scale 180.0
    translate  <4072.800061, -7340.300109, 1144.000017>
  }
  sphere { // Estrella9
    <0,0,0>,1
    hollow texture {
      Halo_nebulosa3
    }
    scale 160.0
    translate  <4126.200061, -7340.300109, 1078.900016>
  }
  scale 10.0
  translate  <-36338.500541, 68105.601015, -11424.40017>
}


sphere { // Estrella8
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <3180.000047, -4644.200069, 997.300015>
}


sphere { // Estrella7
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1716.600026, -6048.60009, 937.900014>
}


sphere { // Estrella6
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <4251.800063, -3858.200057, 997.300015>
}


sphere { // Estrella3
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 50.0
  translate  <733.500011, -4872.100073, 862.500013>
}


sphere { // Estrella2
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 100.0
  translate  <2734.100041, -2800.100042, 862.500013>
}


sphere { // Estrella1
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 100.0
  translate  <3037.200045, -6048.60009, 1048.000016>
}


sphere { // Estrella
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <4251.800063, -3858.200057, 185.300003>
}


sphere { // Universo
  <0,0,0>,1
  texture {
    Starfield1
  }
  no_shadow
  scale 12000.0
  hollow
}


sphere { // Tierra
  <0,0,0>,1
  texture {
    Tierra_textura
  translate <-1.600000, -1.400000, 0.000000>
  }
  scale 1000.0
  rotate -5.0*z
  translate  <156.600002, -958.600014, -954.900014>
}
