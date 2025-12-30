#include "colors.inc"
#include "textures.inc"
#include "atmos.inc"

atmosphere { Atmosphere2 }

camera {  //  Camera Camera01
  location  <87.700, -135.000, 2.400>
  direction <0.0,     0.0,  2.4880>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <5.900, -0.900, 22.700>
}

//    Other cameras are commented out.
/*
camera {  //  Camera SpotCam001
  location  <0.000, 29.200, 29.200> // Attached to SpotL001
  direction <0.0,     0.0,  1.0725>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 28.493, 28.493> // Following SpotL001
}

*/

// *******  L U C E S *******
light_source {   <0.000, 29.200, 29.200> color red 0 green 1 blue 1 * 5
  spotlight
    point_at  <0.000, 28.493, 28.493>
    falloff   25.0  // outer radius (in deg)
    radius    20.0  // inner radius
    tightness 2
    atmospheric_attenuation on
}

light_source {   <-183.800, -13.500, 188.100>
  color rgb <0.698, 0.698, 0.698> atmosphere off
}


// ********  T E X T U R A S  *******
//

#include "lightr.inc"


// ********  O B J E T O S  *******



cylinder { // Cylndr001
  <0,0,1>, <0,0,0>, 1 open
  texture {
    Tubo
  }
  scale <13.0, 13.0, 80.0>
  rotate -40.0*x
  translate  <0.0, -10.7, -17.6>
}


#declare Bola8 = difference {
  sphere { // Luz8
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ov11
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
#declare Bola9 = difference {
  sphere { // Luz9
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ov12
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
#declare Bola10 = difference {
  sphere { // Luz10
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ov13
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
#declare Bola11 = difference {
  sphere { // Luz11
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ov14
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
union { // Ovni2
  torus { // Circulo_medio2
    1.5, 0.5  rotate -x*90
    texture {
      Peel1
    }
    scale <2.2, 1.9, 0.6>
    rotate <0.348668, -9.578864, 3.112406>
    translate  <-0.1, -0.1, 0.2>
  }
  sphere { // Centro_de_ov10
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale <3.6, 3.5, 0.8>
    rotate <-0.536802, -9.976617, 5.065043>
    translate  <-0.1, -0.1, 0.2>
  }
  object { Bola8 }
  object { Bola9 }
  object { Bola10 }
  object { Bola11 }
  scale 10.0
  rotate <0.0, 10.247171, -115.0>
  translate  <-27.2, 223.800003, 36.800001>
}


#declare Bola4 = difference {
  sphere { // Luz4
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ovn6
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
#declare Bola5 = difference {
  sphere { // Luz5
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ovn7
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
#declare Bola6 = difference {
  sphere { // Luz6
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ovn8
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
#declare Bola7 = difference {
  sphere { // Luz7
    <0,0,0>,1
    scale 5.0
    rotate <0.0, 0.0, 0.0>
    translate  <17.1, 43.800001, 46.300001>
  }
  sphere { // Centro_de_ovn9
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
  object { Bola4 }
  object { Bola5 }
  object { Bola6 }
  object { Bola7 }
  scale 10.0
  rotate <0.0, 10.247171, 55.0>
  translate  <-135.800002, 170.100003, 1.8>
}


box { // Cube001
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Textura
  }
  scale <250.0, 250.0, 130.0>
  rotate 25.0*z
  translate  <37.200001, 44.200001, 99.600001>
}




union { // Suelo
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-5.000000, -5.000000, 0.000000>, <-4.000000, -5.000000, 0.000000>, <-3.000000, -5.000000, 0.000000>, <-2.000000, -5.000000, 0.000000>,
      <-5.000000, -4.000000, 0.000000>, <-4.000000, -4.000000, 0.000000>, <-3.000000, -4.000000, 0.000000>, <-2.000000, -4.000000, 0.000000>,
      <-5.000000, -3.000000, 0.000000>, <-4.000000, -3.000000, 0.000000>, <-2.549327, -0.617872, 6.599137>, <-1.774664, -1.808936, 3.299569>,
      <-5.000000, -2.000000, 0.000000>, <-4.000000, -2.000000, 0.000000>, <-2.774664, -0.808936, 3.299569>, <-2.329195, -1.262007, 1.649784>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-5.000000, -2.000000, 0.000000>, <-4.000000, -2.000000, 0.000000>, <-2.774664, -0.808936, 3.299569>, <-2.329195, -1.262007, 1.649784>,
      <-5.000000, -1.000000, 0.000000>, <-4.000000, -1.000000, 0.000000>, <-3.000000, -1.000000, 0.000000>, <-2.883726, -0.715078, 0.000000>,
      <-5.000000, 0.000000, 0.000000>, <-5.609546, -0.032191, 2.349937>, <-3.000000, 0.000000, 0.000000>, <-2.000000, 0.000000, 0.000000>,
      <-5.000000, 1.000000, 0.000000>, <-4.804773, 0.983905, 1.174968>, <-3.724778, 1.000000, 1.270988>, <-2.368888, 0.381087, 1.355020>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-5.000000, 1.000000, 0.000000>, <-4.804773, 0.983905, 1.174968>, <-3.724778, 1.000000, 1.270988>, <-2.368888, 0.381087, 1.355020>,
      <-5.000000, 2.000000, 0.000000>, <-4.000000, 2.000000, 0.000000>, <-4.449556, 2.000000, 2.541976>, <-2.737777, 0.762174, 2.710040>,
      <-5.000000, 3.000000, 0.000000>, <-6.780960, 4.676811, 2.352903>, <-5.682284, 4.894175, 1.407540>, <-3.855839, 4.503801, 1.995766>,
      <-5.000000, 4.000000, 0.000000>, <-8.048542, 6.597408, 0.152579>, <-6.428196, 6.133714, -0.026774>, <-5.867043, 6.526303, 0.423979>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.000000, -5.000000, 0.000000>, <-1.000000, -5.000000, 0.000000>, <0.000000, -5.000000, 0.000000>, <1.000000, -5.000000, 0.000000>,
      <-2.000000, -4.000000, 0.000000>, <-1.000000, -4.000000, 0.000000>, <0.000000, -4.000000, 0.000000>, <1.000000, -4.000000, 0.000000>,
      <-1.774664, -1.808936, 3.299569>, <-1.000000, -3.000000, 0.000000>, <0.000000, -4.827702, 3.634395>, <1.000000, -4.365524, 2.846593>,
      <-2.329195, -1.262007, 1.649784>, <-1.883726, -1.715078, 0.000000>, <0.000000, -2.913851, 1.817198>, <0.959761, -2.110292, 2.394741>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.329195, -1.262007, 1.649784>, <-1.883726, -1.715078, 0.000000>, <0.000000, -2.913851, 1.817198>, <0.959761, -2.110292, 2.394741>,
      <-2.883726, -0.715078, 0.000000>, <-2.767453, -0.430155, 0.000000>, <0.000000, -1.000000, 0.000000>, <0.919523, 0.144939, 1.942889>,
      <-2.000000, 0.000000, 0.000000>, <-1.000000, 0.000000, 0.000000>, <-0.588226, 0.000000, 3.802460>, <1.735996, 1.260849, 2.581364>,
      <-2.368888, 0.381087, 1.355020>, <-1.012998, -0.237826, 1.439052>, <-0.294113, 0.401270, 2.583992>, <1.367998, 1.241775, 2.115249>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.368888, 0.381087, 1.355020>, <-1.012998, -0.237826, 1.439052>, <-0.294113, 0.401270, 2.583992>, <1.367998, 1.241775, 2.115249>,
      <-2.737777, 0.762174, 2.710040>, <-1.025997, -0.475653, 2.878105>, <0.000000, 0.802540, 1.365524>, <1.000000, 1.222702, 1.649133>,
      <-3.855839, 4.503801, 1.995766>, <-2.029395, 4.113427, 2.583992>, <-0.770907, 4.290127, 2.530475>, <-0.362328, 3.949680, 2.746306>,
      <-5.867043, 6.526303, 0.423979>, <-5.305889, 6.918893, 0.874732>, <-2.708904, 8.418596, 1.130089>, <0.247147, 7.332449, 1.857040>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <1.000000, -5.000000, 0.000000>, <2.000000, -5.000000, 0.000000>, <3.000000, -5.000000, 0.000000>, <4.000000, -5.000000, 0.000000>,
      <1.000000, -4.000000, 0.000000>, <2.000000, -4.000000, 0.000000>, <3.000000, -4.000000, 0.000000>, <4.000000, -4.651250, 1.638629>,
      <1.000000, -4.365524, 2.846593>, <2.000000, -3.903347, 2.058790>, <3.000000, -2.285726, 1.785685>, <5.029395, -2.453790, 0.126048>,
      <0.959761, -2.110292, 2.394741>, <1.919523, -1.306734, 2.972284>, <3.000000, -1.653367, 1.291996>, <4.514698, -2.136552, 0.094536>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.959761, -2.110292, 2.394741>, <1.919523, -1.306734, 2.972284>, <3.000000, -1.653367, 1.291996>, <4.514698, -2.136552, 0.094536>,
      <0.919523, 0.144939, 1.942889>, <1.839045, 1.289879, 3.885778>, <3.000000, -1.021008, 0.798306>, <4.000000, -1.819314, 0.063024>,
      <1.735996, 1.260849, 2.581364>, <4.060219, 2.521698, 1.360269>, <3.000000, 0.021008, 1.008387>, <4.000000, -0.378145, 0.273105>,
      <1.367998, 1.241775, 2.115249>, <3.030109, 2.082280, 1.646505>, <3.000000, 0.306734, 1.029395>, <6.555478, -1.345764, 0.147056>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <1.367998, 1.241775, 2.115249>, <3.030109, 2.082280, 1.646505>, <3.000000, 0.306734, 1.029395>, <6.555478, -1.345764, 0.147056>,
      <1.000000, 1.222702, 1.649133>, <2.000000, 1.642863, 1.932742>, <3.000000, 0.592460, 1.050403>, <9.110955, -2.313382, 0.021008>,
      <-0.362328, 3.949680, 2.746306>, <0.046250, 3.609234, 2.962137>, <8.538253, 0.460109, 3.184044>, <10.010912, -2.191401, 1.722661>,
      <0.247147, 7.332449, 1.857040>, <3.203198, 6.246303, 2.583992>, <5.885282, 4.471504, 1.624502>, <8.505066, 1.610467, 0.000000>
    }
  }
  texture {
    Texture02
  }
  scale <30.0, 30.0, 10.0>
  translate  <3.0, 0.0, -28.8>
}


//
// Include file contains 'Tronco'
//
#include "lightr.in1"
#declare Tronco = object {
  Tronco_Raw
  texture {
    Verde
  }
  rotate 15.0*x
  translate  <0.0, -0.2, -2.8>
}
//
// Include file contains 'Hacia_brazo'
//
#include "lightr.in2"
#declare Hacia_brazo = object {
  Hacia_brazo_Raw
  texture {
    Verde
  }
  scale <0.4, 0.4, 0.6>
  rotate <140.357925, 25.251925, 7.714723>
  translate  <2.9, 1.1, -1.6>
}
//
// Include file contains 'AnteBrazo1'
//
#include "lightr.in3"
#declare AnteBrazo1 = object {
  AnteBrazo1_Raw
  texture {
    Carne
  }
  scale <0.4, 0.4, 0.7>
  rotate <122.88562, -1.635153, 49.650574>
  translate  <2.6, 3.4, 0.8>
}
//
// Include file contains 'Ddo_chiqui'
//
#include "lightr.in4"
#declare Ddo_chiqui = object {
  Ddo_chiqui_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <5.2, 0.0, -9.7>
}
//
// Include file contains 'Mediano'
//
#include "lightr.in5"
#declare Mediano = object {
  Mediano_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.93, 0.0, -9.72>
}
//
// Include file contains 'Ddo_gordo'
//
#include "lightr.in6"
#declare Ddo_gordo = object {
  Ddo_gordo_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <-180.0, -25.0, -180.0>
  translate  <4.2, 0.0, -9.3>
}
//
// Include file contains 'Ddo_indice'
//
#include "lightr.in7"
#declare Ddo_indice = object {
  Ddo_indice_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.4, 0.0, -9.69>
}
//
// Include file contains 'Ddo_largo'
//
#include "lightr.in8"
#declare Ddo_largo = object {
  Ddo_largo_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.66, 0.0, -9.74>
}
//
// Include file contains 'Hacia_dedos1'
//
#include "lightr.in9"
#declare Hacia_dedos1 = object {
  Hacia_dedos1_Raw
  texture {
    Carne
  }
  scale <0.3, 0.3, 0.5>
  translate  <4.8, 0.0, -9.4>
}
#declare Mano = union {
  object { Ddo_chiqui }
  object { Mediano }
  object { Ddo_gordo }
  object { Ddo_indice }
  object { Ddo_largo }
  object { Hacia_dedos1 }
  rotate <-180.0, -60.0, -15.0>
  translate  <6.0, 3.5, -6.3>
}
#declare Brazo = union {
  object { Hacia_brazo }
  object { AnteBrazo1 }
  object { Mano }
}
//
// Include file contains 'Hacia_brazo2'
//
#include "lightr.i10"
#declare Hacia_brazo2 = object {
  Hacia_brazo2_Raw
  texture {
    Verde
  }
  scale <0.4, 0.4, 0.6>
  rotate <131.076645, -16.731781, 21.086182>
  translate  <-2.7, 1.1, -1.4>
}
//
// Include file contains 'AnteBrazo'
//
#include "lightr.i11"
#declare AnteBrazo = object {
  AnteBrazo_Raw
  texture {
    Carne
  }
  scale <0.4, 0.4, 0.7>
  rotate <132.037903, 41.623585, -18.009102>
  translate  <-3.0, 3.4, 0.8>
}
//
// Include file contains 'Ddo_chiqui1'
//
#include "lightr.i12"
#declare Ddo_chiqui1 = object {
  Ddo_chiqui1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.65, 0.0, -9.7>
}
//
// Include file contains 'Mediano1'
//
#include "lightr.i13"
#declare Mediano1 = object {
  Mediano1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.4, 0.0, -9.72>
}
//
// Include file contains 'Ddo_largo1'
//
#include "lightr.i14"
#declare Ddo_largo1 = object {
  Ddo_largo1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.16, 0.0, -9.74>
}
//
// Include file contains 'Ddo_indice1'
//
#include "lightr.i15"
#declare Ddo_indice1 = object {
  Ddo_indice1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <-3.94, 0.0, -9.69>
}
//
// Include file contains 'Ddo_gordo1'
//
#include "lightr.i16"
#declare Ddo_gordo1 = object {
  Ddo_gordo1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <180.0, 25.0, 180.0>
  translate  <-3.7, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos2'
//
#include "lightr.i17"
#declare Hacia_dedos2 = object {
  Hacia_dedos2_Raw
  texture {
    Carne
  }
  scale <0.3, 0.3, 0.5>
  translate  <-4.3, 0.0, -9.3>
}
#declare Mano1 = union {
  object { Ddo_chiqui1 }
  object { Mediano1 }
  object { Ddo_largo1 }
  object { Ddo_indice1 }
  object { Ddo_gordo1 }
  object { Hacia_dedos2 }
  rotate <180.0, -80.0, -160.0>
  translate  <-10.4, 1.8, 4.6>
}
#declare Brazo2 = union {
  object { Hacia_brazo2 }
  object { AnteBrazo }
  object { Mano1 }
}
#declare Cuerpo = union {
  object { Tronco }
  object { Brazo }
  object { Brazo2 }
}
//
// Include file contains 'Antepierna'
//
#include "lightr.i18"
#declare Antepierna = object {
  Antepierna_Raw
  texture {
    Tejanos
  }
  scale <0.9, 0.9, 1.0>
  rotate 20.0*x
  translate  <1.8, 1.4, -12.0>
}
//
// Include file contains 'Pierna2'
//
#include "lightr.i19"
#declare Pierna2 = object {
  Pierna2_Raw
  texture {
    Tejanos
  }
  scale <0.5, 0.5, 0.9>
  rotate -15.0*x
  translate  <1.8, 1.0, -14.8>
}
//
// Include file contains 'Bota7'
//
#include "lightr.i20"
#declare Bota7 = object {
  Bota7_Raw
  texture {
    cambiar_por_militar
  }
  scale <0.075, 0.06, 0.125>
  rotate <0.0, -30.0, 0.0>
  translate  <4.751842, -1.5, -0.980432>
}
//
// Include file contains 'Bota8'
//
#include "lightr.i21"
#declare Bota8 = object {
  Bota8_Raw
  texture {
    cambiar_por_militar
  }
  scale <0.075, 0.06, 0.15>
  rotate <0.0, -30.0, 0.0>
  translate  <4.881746, -1.475, -0.905432>
}
//
// Include file contains 'Mitad_bota3'
//
#include "lightr.i22"
#declare Mitad_bota3 = object {
  Mitad_bota3_Raw
  texture {
    cambiar_por_militar
  }
  scale <0.225, 0.225, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.535993, -1.5, -0.55657>
}
//
// Include file contains 'Comienzo_bota3'
//
#include "lightr.i23"
#declare Comienzo_bota3 = object {
  Comienzo_bota3_Raw
  texture {
    cambiar_por_militar
  }
  scale <0.1375, 0.1375, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.298493, -1.5, -0.145208>
}
#declare Bota_entera3 = union {
  object { Bota7 }
  object { Bota8 }
  object { Mitad_bota3 }
  object { Comienzo_bota3 }
  texture {
    Blue_Sky1
  }
  scale <3.8, 3.8, 4.0>
  rotate <0.0, 45.0, 90.0>
  translate  <-3.9, -10.8, -5.3>
}
#declare Pierna = union {
  object { Antepierna }
  object { Pierna2 }
  object { Bota_entera3 }
  translate  <0.0, 1.1, -0.5>
}
//
// Include file contains 'Hacia_antepierna'
//
#include "lightr.i24"
#declare Hacia_antepierna = object {
  Hacia_antepierna_Raw
  texture {
    Tejanos
  }
  scale <1.1, 1.1, 1.0>
  rotate 15.0*x
  translate  <0.0, 1.0, -8.0>
}
//
// Include file contains 'Pierna3'
//
#include "lightr.i25"
#declare Pierna3 = object {
  Pierna3_Raw
  texture {
    Tejanos
  }
  scale <0.5, 0.5, 0.8>
  translate  <-1.7, 0.9, -15.0>
}
//
// Include file contains 'Antepierna1'
//
#include "lightr.i26"
#declare Antepierna1 = object {
  Antepierna1_Raw
  texture {
    Tejanos
  }
  scale <0.9, 0.9, 1.0>
  rotate 10.0*x
  translate  <-1.7, 0.7, -12.3>
}
//
// Include file contains 'Bota5'
//
#include "lightr.i27"
#declare Bota5 = object {
  Bota5_Raw
  texture {
    cambiar_por_militar
  }
  scale <0.075, 0.06, 0.125>
  rotate <0.0, -30.0, 0.0>
  translate  <4.751842, -1.5, -0.980432>
}
//
// Include file contains 'Bota6'
//
#include "lightr.i28"
#declare Bota6 = object {
  Bota6_Raw
  texture {
    cambiar_por_militar
  }
  scale <0.075, 0.06, 0.15>
  rotate <0.0, -30.0, 0.0>
  translate  <4.881746, -1.475, -0.905432>
}
//
// Include file contains 'Mitad_bota2'
//
#include "lightr.i29"
#declare Mitad_bota2 = object {
  Mitad_bota2_Raw
  texture {
    cambiar_por_militar
  }
  scale <0.225, 0.225, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.535993, -1.5, -0.55657>
}
//
// Include file contains 'Comienzo_bota2'
//
#include "lightr.i30"
#declare Comienzo_bota2 = object {
  Comienzo_bota2_Raw
  texture {
    cambiar_por_militar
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
  texture {
    Blue_Sky1
  }
  scale <3.8, 3.8, 4.0>
  rotate <0.0, 30.0, 90.0>
  translate  <-7.4, -12.8, -8.7>
}
#declare Pierna01 = union {
  object { Pierna3 }
  object { Antepierna1 }
  object { Bota_entera2 }
  translate  <0.0, 1.3, -0.3>
}
//
// Include file contains 'Cara1'
//
#include "lightr.i31"
#declare Cara1 = object {
  Cara1_Raw
  texture {
    Carne2
  }
  rotate 180.0*x
  translate  <0.0, 0.2, 3.4>
}
//
// Include file contains 'Oreja3'
//
#include "lightr.i32"
#declare Oreja3 = object {
  Oreja3_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate <105.0, 0.0, -85.0>
  translate  <-2.3, 0.2, 1.7>
}
//
// Include file contains 'Oreja4'
//
#include "lightr.i33"
#declare Oreja4 = object {
  Oreja4_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate <105.0, 0.0, 85.0>
  translate  <2.3, 0.2, 1.7>
}
//
// Include file contains 'Pelo1'
//
#include "lightr.i34"
#declare Pelo1 = object {
  Pelo1_Raw
  texture {
    Marron1
  }
  translate  <0.0, 0.2, 2.6>
}
//
// Include file contains 'Nariz1'
//
#include "lightr.i35"
#declare Nariz1 = object {
  Nariz1_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate -5.0*x
  translate  <0.0, 2.1, 0.8>
}
//
// Include file contains 'Cuello1'
//
#include "lightr.i36"
#declare Cuello1 = object {
  Cuello1_Raw
  texture {
    Carne2
  }
  scale <0.5, 0.5, 0.7>
  translate  <0.0, -0.2, -1.9>
}
#declare Cabeza1 = union {
  object { Cara1 }
  object { Oreja3 }
  object { Oreja4 }
  object { Pelo1 }
  object { Nariz1 }
  object { Cuello1 }
  rotate 15.0*x
  translate  <0.2, -0.9, 0.0>
}
union { // Persona
  object { Cuerpo }
  object { Pierna }
  object { Hacia_antepierna }
  object { Pierna01 }
  object { Cabeza1 }
  translate  <0.8, 8.5, 14.2>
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
  scale 20.0
  rotate 10.247171*y
  translate  <0.0, 51.400001, 46.400001>
}


