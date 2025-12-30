camera {  //  Camera StdCam1
  location  <-99.200, 113.300, 7.200>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 7.200, 16.700>
}

// *******  L U C E S *******
light_source {   <-312.200, 236.700, 433.000>
  color rgb 1 shadowless
}


// ********  T E X T U R A S  *******
//

#include "humaufo.inc"


// ********  O B J E T O S  *******



union { // Monticulos2
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, -3.000000, 0.000000>, <-2.000000, -3.000000, 0.000000>, <0.314006, -2.933032, 0.000000>, <0.657003, -2.966516, 0.000000>,
      <-3.000000, -2.000000, 0.000000>, <-3.463103, -3.239910, 5.521727>, <-0.287240, -2.370735, 0.000000>, <0.785707, -2.686249, 0.000000>,
      <-3.000000, -1.000000, 0.000000>, <-3.523305, -1.806751, 0.000000>, <-1.711048, -1.561715, -0.022259>, <0.333155, -1.195352, 3.097489>,
      <-3.000000, 0.000000, 0.000000>, <-3.054294, -1.140337, 0.000000>, <-1.355524, -0.280857, -0.011130>, <0.166578, 0.129333, 1.862984>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, 0.000000, 0.000000>, <-3.054294, -1.140337, 0.000000>, <-1.355524, -0.280857, -0.011130>, <0.166578, 0.129333, 1.862984>,
      <-3.000000, 1.000000, 0.000000>, <-2.585284, -0.473923, 0.000000>, <-1.000000, 1.000000, 0.000000>, <0.000000, 1.454019, 0.628479>,
      <-3.000000, 2.000000, 0.000000>, <-2.000000, 2.000000, 0.000000>, <-4.717030, 4.789367, 0.009147>, <-0.092830, 3.225749, 0.004573>,
      <-3.000000, 3.000000, 0.000000>, <-2.000000, 3.000000, 0.000000>, <-1.052067, 3.000000, -0.010413>, <-0.026034, 3.000000, -0.005207>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.657003, -2.966516, 0.000000>, <1.000000, -3.000000, 0.000000>, <2.000000, -3.000000, 0.000000>, <3.000000, -3.000000, 0.000000>,
      <0.785707, -2.686249, 0.000000>, <1.858654, -3.001763, 0.000000>, <3.530612, -2.850340, 0.000000>, <3.000000, -2.000000, 0.000000>,
      <0.333155, -1.195352, 3.097489>, <2.377359, -0.828990, 6.217237>, <3.134281, -2.622809, 0.001019>, <3.010413, -0.666769, 0.000000>,
      <0.166578, 0.129333, 1.862984>, <1.688679, 0.539524, 3.737097>, <2.645889, -0.646676, 0.065705>, <3.103594, 0.847462, 0.022938>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.166578, 0.129333, 1.862984>, <1.688679, 0.539524, 3.737097>, <2.645889, -0.646676, 0.065705>, <3.103594, 0.847462, 0.022938>,
      <0.000000, 1.454019, 0.628479>, <1.000000, 1.908037, 1.256957>, <2.157497, 1.329457, 0.130392>, <3.196775, 2.361692, 0.045876>,
      <-0.092830, 3.225749, 0.004573>, <4.531369, 1.662130, 0.000000>, <3.430943, 2.644932, 0.000000>, <3.375661, 1.821417, -0.038358>,
      <-0.026034, 3.000000, -0.005207>, <1.000000, 3.000000, 0.000000>, <1.363800, 2.944193, 0.033484>, <3.114630, 2.931973, 0.020154>
    }
  }
  texture {
    Texture02
  }
  scale <300.0, 300.0, 2.0>
  translate  <101.200002, 0.2, -3.2>
}


plane { // Cielo
  z,0
  texture {
    Blue_Sky3
  }
  scale <5000.0, 500.0, 0.5>
  rotate -90.0*x
  translate  <139.900002, -879.200013, 500.300007>
}


// Include contains 'Planta1'
#include "humaufo.in1"

#declare Planta1 = object {
  Planta1_Raw
  texture {
    Chrome_Metal2
  }
  scale <6.0, 2.0, 14.0>
  rotate 90.0*x
  translate  <0.0, -5.4, 5.0>
}
// Include contains 'Planta2'
#include "humaufo.in2"

#declare Planta2 = object {
  Planta2_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <6.0, 2.0, 1.0>
  rotate 90.0*x
  translate  <0.0, -4.4, 5.0>
}
// Include contains 'Planta3'
#include "humaufo.in3"

#declare Planta3 = object {
  Planta3_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <6.0, 2.0, 1.0>
  rotate 90.0*x
  translate  <0.0, -19.4, 5.0>
}
// Include contains 'Planta4'
#include "humaufo.in4"

#declare Planta4 = object {
  Planta4_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <8.0, 2.072115, 0.965197>
  rotate <167.576584, 0.0, -90.0>
  translate  <6.7, -12.4, 6.5>
}
// Include contains 'Planta5'
#include "humaufo.in5"

#declare Planta5 = object {
  Planta5_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <8.0, 2.088503, 0.957624>
  rotate <15.5746, 0.0, -90.0>
  translate  <-6.4, -12.4, 5.5>
}
#declare Planta_uno = union {
  object { Planta1 }
  object { Planta2 }
  object { Planta3 }
  object { Planta4 }
  object { Planta5 }
  scale <0.5, 0.5, 1.0>
}
// Include contains 'Centro'
#include "humaufo.in6"

#declare Centro = object {
  Centro_Raw
  texture {
    Chrome_Metal2
  }
  scale <6.0, 3.0, 20.200001>
  rotate 90.0*x
}
// Include contains 'Centro1'
#include "humaufo.in7"

#declare Centro1 = object {
  Centro1_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <6.0, 3.0, 0.4>
  rotate 65.0*x
  translate  <0.0, 1.3, -0.2>
}
// Include contains 'Centro2'
#include "humaufo.in8"

#declare Centro2 = object {
  Centro2_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <5.16, 3.108173, 0.424687>
  rotate <125.0, 0.0, 90.0>
  translate  <13.5, -10.0, -0.2>
}
// Include contains 'Centro3'
#include "humaufo.in9"

#declare Centro3 = object {
  Centro3_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <5.16, 3.108173, 0.424687>
  rotate <55.0, 0.0, 90.0>
  translate  <-13.8, -10.0, -0.5>
}
// Include contains 'Centro4'
#include "humaufo.i10"

#declare Centro4 = object {
  Centro4_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <6.0, 3.0, 0.4>
  rotate -130.0*x
  translate  <0.0, -22.6, -5.0>
}
#declare Planta_baja = union {
  object { Centro }
  object { Centro1 }
  object { Centro2 }
  object { Centro3 }
  object { Centro4 }
  scale <0.5, 0.5, 1.0>
}
// Include contains 'Planta6'
#include "humaufo.i11"

#declare Planta6 = object {
  Planta6_Raw
  texture {
    Chrome_Metal2
  }
  scale <6.0, 2.0, 14.0>
  rotate 90.0*x
  translate  <0.0, -5.4, 5.0>
}
// Include contains 'Planta7'
#include "humaufo.i12"

#declare Planta7 = object {
  Planta7_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <6.0, 2.0, 1.0>
  rotate 90.0*x
  translate  <0.0, -4.4, 5.0>
}
// Include contains 'Planta8'
#include "humaufo.i13"

#declare Planta8 = object {
  Planta8_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <6.0, 2.0, 1.0>
  rotate 90.0*x
  translate  <0.0, -19.4, 5.0>
}
// Include contains 'Planta9'
#include "humaufo.i14"

#declare Planta9 = object {
  Planta9_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <8.0, 2.072115, 0.965197>
  rotate <110.310028, -39.386566, -97.627174>
  translate  <5.4, -11.7, 10.0>
}
// Include contains 'Planta10'
#include "humaufo.i15"

#declare Planta10 = object {
  Planta10_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <8.0, 2.088503, 0.957624>
  rotate <67.545425, -39.238411, -81.515671>
  translate  <-4.6, -11.7, 9.6>
}
#declare Planta_dos = union {
  object { Planta6 }
  object { Planta7 }
  object { Planta8 }
  object { Planta9 }
  object { Planta10 }
  scale <0.3, 0.3, 0.7>
  translate  <0.0, -4.0, 4.9>
}
// Include contains 'Escalera2'
#include "humaufo.i16"

#declare Escalera2 = object {
  Escalera2_Raw
  texture {
    Chrome_Metal2
  }
  scale <5.0, 11.0, 1.4>
  rotate <180.0, -90.0, 0.0>
  translate  <-0.8, 5.2, 2.0>
}
// Include contains 'Escalera5'
#include "humaufo.i17"

#declare Escalera5 = object {
  Escalera5_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <5.0, 11.0, 0.2>
  rotate <-180.0, 0.0, 0.0>
  translate  <-5.8, 5.1, 6.8>
}
// Include contains 'Escalera6'
#include "humaufo.i18"

#declare Escalera6 = object {
  Escalera6_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <5.0, 11.0, 0.2>
  rotate <0.0, 0.0, -180.0>
  translate  <5.6, 5.2, 6.8>
}
#declare Escalera_larga = union {
  object { Escalera2 }
  object { Escalera5 }
  object { Escalera6 }
  scale <0.7, 0.7, 1.3>
  translate  <0.0, -21.5, 0.9>
}
// Include contains 'Castillo'
#include "humaufo.i19"

#declare Castillo = object {
  Castillo_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <2.5, 4.0, 3.0>
  translate  <0.0, -15.3, 9.9>
}
// Include contains 'Castillo1'
#include "humaufo.i20"

#declare Castillo1 = object {
  Castillo1_Raw
  texture {
    Chrome_Metal2
  }
  scale <2.5, 4.0, 0.3>
  translate  <0.0, -15.3, 12.8>
}
#declare Castillo_entero = union {
  object { Castillo }
  object { Castillo1 }
  scale <0.5, 0.5, 1.0>
  translate  -0.1*z
}
// Include contains 'Escalera'
#include "humaufo.i21"

#declare Escalera = object {
  Escalera_Raw
  texture {
    Chrome_Metal2
  }
  scale <3.43, 6.0, 1.4>
  rotate <-90.0, 90.0, 0.0>
  translate  <-6.8, 0.0, 0.4>
}
// Include contains 'Escalera3'
#include "humaufo.i22"

#declare Escalera3 = object {
  Escalera3_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <3.43, 6.0, 0.2>
  rotate <-90.0, 90.0, 0.0>
  translate  <-6.8, 1.4, 0.4>
}
#declare Escalera_corta = union {
  object { Escalera }
  object { Escalera3 }
  scale <0.5, 0.5, 1.0>
  rotate -90.0*x
  translate  <0.4, 3.0, 3.9>
}
// Include contains 'Escalera4'
#include "humaufo.i23"

#declare Escalera4 = object {
  Escalera4_Raw
  texture {
    Chrome_Metal2
  }
  scale <3.43, 6.0, 0.2>
  rotate <90.0, 90.0, 0.0>
  translate  <6.8, 1.6, 0.4>
}
// Include contains 'Escalera1'
#include "humaufo.i24"

#declare Escalera1 = object {
  Escalera1_Raw
  texture {
    Chrome_Textur1
  }
  scale <3.43, 6.0, 1.4>
  rotate <90.0, 90.0, 0.0>
  translate  <6.8, 1.4, 0.4>
}
#declare Escalera_corta2 = union {
  object { Escalera4 }
  object { Escalera1 }
  scale <0.5, 0.5, 1.0>
  rotate -90.0*x
  translate  <0.0, 3.0, 3.9>
}
// Include contains 'soporte_escalera'
#include "humaufo.i25"

#declare soporte_escalera = object {
  soporte_escalera_Raw
  texture {
    Chrome_Metal2
  }
  scale <2.0, 1.5, 4.0>
  rotate <-90.0, 0.0, 180.0>
  translate  <-1.4, -15.1, 3.8>
}
// Include contains 'Muralla_rara'
#include "humaufo.i26"

#declare Muralla_rara = object {
  Muralla_rara_Raw
  texture {
    Cambiar_por_ladrillo
  }
  scale <1.6, 1.0, 5.0>
  translate  <0.2, 0.5, 1.0>
}
// Include contains 'Muralla_rara1'
#include "humaufo.i27"

#declare Muralla_rara1 = object {
  Muralla_rara1_Raw
  texture {
    Chrome_Metal2
  }
  scale <1.6, 1.0, 0.3>
  translate  <0.2, 0.5, 5.9>
}
#declare Bola_y_lo_demas = union {
  sphere { // Bola
    <0,0,0>,1
    texture {
      Blue
    }
    scale <0.9, 0.9, 1.0>
    translate  <0.0, -1.0, 6.2>
  }
  object { Muralla_rara }
  object { Muralla_rara1 }
  scale <0.5, 1.0, 0.5>
  rotate <-90.0, 0.0, -180.0>
  translate  <-0.05, -9.05, 12.6>
}
//
// Include file contains 'Fuego'
//
#include "humaufo.i28"
#declare Fuego = object {
  Fuego_Raw
  hollow texture {
    Halo_fuego
  }
  scale <2.0, 4.0, 2.5>
  rotate <-90.0, 0.0, -175.0>
  translate  <0.214356, -20.126266, 3.1>
}
union { // Monumento_ufo
  object { Planta_uno }
  object { Planta_baja }
  object { Planta_dos }
  object { Escalera_larga }
  object { Castillo_entero }
  object { Escalera_corta }
  object { Escalera_corta2 }
  object { soporte_escalera }
  object { Bola_y_lo_demas }
  object { Fuego }
  scale <2.0, 2.0, 1.0>
  rotate <7.507252, 18.38798, 106.124016>
  translate  <10.7, -28.1, 16.1>
}




//
// Include file contains 'Parte_inferior'
//
#include "humaufo.i29"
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
#include "humaufo.i30"
#declare Parte_superior = object {
  Parte_superior_Raw
  texture {
    Chrome_Metal1
  }
  scale <100.0, 100.0, 50.0>
  translate  <1.9, 0.0, 30.6>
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
  sphere { // Bola1
    <0,0,0>,1
    texture {
      Blue
    }
    scale <120.0, 120.0, 30.0>
    rotate <0.0, 0.0, 0.0>
    translate  <2.0, -0.2, 52.700001>
  }
  sphere { // Bola2
    <0,0,0>,1
    hollow texture {
      Halo2
    }
    scale <160.0, 160.0, 40.0>
    rotate <0.0, 0.0, 0.0>
    translate  <2.6, -0.3, 52.700001>
  }
  translate  <125.700002, -263.000004, 40.000001>
}


