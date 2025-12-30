//  Persistance of Vision Raytracer V3.0
//  World definition file.
//
//  Contains 1 lights, 6 textures and 50 primitives.
//
//  This file was generated for POV-Ray V3.0 by
//  MORAY.EXE V2.5a.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  Date : 06/12/1997    (12.06.1997)
//

//
//  This is the standard include file for POV-Ray. It is included with
//  every scene that Moray exports for POV-Ray.
//





global_settings {
  adc_bailout 0.003922
  ambient_light <1.0,1.0,1.0>
  assumed_gamma 1.8
  hf_gray_16 off
  irid_wavelength <0.25,0.18,0.14>
  max_intersections 64
  max_trace_level 10
  number_of_waves 10
  radiosity {
    brightness       3.3
    count            100
    distance_maximum 0.0
    error_bound      0.4
    gray_threshold   0.5
    low_error_factor 0.8
    minimum_reuse    0.015
    nearest_count    6
    recursion_limit  1
  }
}

background { color <0.000,0.000,0.000> }

camera {  //  Camera StdCam
  location  <9.400, -155.000, -13.000>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.300, -32.000, 2.500>
}

// *******  L I G H T S *******
light_source {   // Light1
  <16.531, -74.442, 42.234>
  color rgb <1.000, 1.000, 1.000>
}


// ********  TEXTURES  *******
//

#include "manga.inc"



// ********  REFERENCED OBJECTS  *******



// ********  OBJECTS  *******

#declare Habitacion = union {
  box { // pared_habita
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Manga_piedra
      scale 2.0
      rotate 90.0*x
  translate <-1.000000, -1.000000, -1.000000>
    }
    scale <70.0, 0.5, 40.0>
    translate  <0.0, 87.8, 11.1>
  }
  box { // pared_habita2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera_vieja
      rotate 90.0*x
    }
    scale <70.0, 0.5, 40.0>
    rotate -90.0*z
    translate  <69.4, 19.0, 11.1>
  }
  box { // pared_habita3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera_vieja
      rotate 90.0*x
    }
    scale <70.0, 0.5, 40.0>
    rotate 90.0*z
    translate  <-69.4, 19.0, 11.1>
  }
}
union { // Habita_Entera
  box { // Suelo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFDarkOak1
    }
    scale <70.0, 70.0, 1.0>
    translate  <0.0, 19.0, -27.86>
  }
  object { Habitacion }
  box { // Suelo1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFDarkOak1
    }
    scale <70.0, 70.0, 1.0>
    rotate -180.0*x
    translate  <0.0, 19.0, 50.0>
  }
  scale <1.0, 2.0, 1.0>
  translate  -92.0*y
}




//
// Include file contains 'Hacia_brazo2'
//
#include "manga.in1"
#declare Hacia_brazo2 = object {
  Hacia_brazo2_Raw
  texture {
    Rojo
  }
  scale 0.3
  rotate <180.0, 90.0, 0.0>
  translate  <-2.565745, 3.4, -1.365745>
}
//
// Include file contains 'AnteBrazo'
//
#include "manga.in2"
#declare AnteBrazo = object {
  AnteBrazo_Raw
  texture {
    Gris
  }
  scale 0.4
  rotate <180.0, -15.0, 0.0>
  translate  <-3.249331, 3.4, -0.350669>
}
//
// Include file contains 'AnteBrazo2'
//
#include "manga.in3"
#declare AnteBrazo2 = object {
  AnteBrazo2_Raw
  texture {
    Gris
  }
  scale <0.4, 0.4, 0.5>
  rotate -180.0*x
  translate  <-3.486352, 3.34, 1.626048>
}
//
// Include file contains 'Ddo_chiqui2'
//
#include "manga.in4"
#declare Ddo_chiqui2 = object {
  Ddo_chiqui2_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.65, 0.0, -9.7>
}
//
// Include file contains 'Mediano2'
//
#include "manga.in5"
#declare Mediano2 = object {
  Mediano2_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.4, 0.0, -9.72>
}
//
// Include file contains 'Ddo_largo2'
//
#include "manga.in6"
#declare Ddo_largo2 = object {
  Ddo_largo2_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.16, 0.0, -9.74>
}
//
// Include file contains 'Ddo_indice2'
//
#include "manga.in7"
#declare Ddo_indice2 = object {
  Ddo_indice2_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <-3.94, 0.0, -9.69>
}
//
// Include file contains 'Ddo_gordo2'
//
#include "manga.in8"
#declare Ddo_gordo2 = object {
  Ddo_gordo2_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.15>
  rotate <180.0, 25.0, 180.0>
  translate  <-3.7, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos3'
//
#include "manga.in9"
#declare Hacia_dedos3 = object {
  Hacia_dedos3_Raw
  texture {
    Negro
  }
  scale <0.3, 0.3, 0.5>
  translate  <-4.3, 0.0, -9.3>
}
#declare Mano2 = union {
  object { Ddo_chiqui2 }
  object { Mediano2 }
  object { Ddo_largo2 }
  object { Ddo_indice2 }
  object { Ddo_gordo2 }
  object { Hacia_dedos3 }
  scale 0.85
  rotate <-180.0, 0.0, 180.0>
  translate  <-1.392495, 3.31679, -3.919849>
}
#declare Brazo2 = union {
  object { Hacia_brazo2 }
  object { AnteBrazo }
  object { AnteBrazo2 }
  object { Mano2 }
  translate  <0.421945, 0.0, -1.802855>
}
//
// Include file contains 'Hacia_brazo3'
//
#include "manga.i10"
#declare Hacia_brazo3 = object {
  Hacia_brazo3_Raw
  texture {
    Rojo
  }
  scale 0.3
  rotate <180.0, 90.0, 0.0>
  translate  <-2.565745, 3.4, -1.365745>
}
//
// Include file contains 'AnteBrazo1'
//
#include "manga.i11"
#declare AnteBrazo1 = object {
  AnteBrazo1_Raw
  texture {
    Gris
  }
  scale 0.4
  rotate <180.0, -15.0, 0.0>
  translate  <-3.249331, 3.4, -0.350669>
}
//
// Include file contains 'AnteBrazo3'
//
#include "manga.i12"
#declare AnteBrazo3 = object {
  AnteBrazo3_Raw
  texture {
    Gris
  }
  scale <0.4, 0.4, 0.5>
  rotate -180.0*x
  translate  <-3.486352, 3.34, 1.626048>
}
//
// Include file contains 'Ddo_chiqui1'
//
#include "manga.i13"
#declare Ddo_chiqui1 = object {
  Ddo_chiqui1_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.65, 0.0, -9.7>
}
//
// Include file contains 'Mediano1'
//
#include "manga.i14"
#declare Mediano1 = object {
  Mediano1_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.4, 0.0, -9.72>
}
//
// Include file contains 'Ddo_largo1'
//
#include "manga.i15"
#declare Ddo_largo1 = object {
  Ddo_largo1_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.16, 0.0, -9.74>
}
//
// Include file contains 'Ddo_indice1'
//
#include "manga.i16"
#declare Ddo_indice1 = object {
  Ddo_indice1_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <-3.94, 0.0, -9.69>
}
//
// Include file contains 'Ddo_gordo1'
//
#include "manga.i17"
#declare Ddo_gordo1 = object {
  Ddo_gordo1_Raw
  texture {
    Gris
  }
  scale <0.1, 0.1, 0.15>
  rotate <180.0, 25.0, 180.0>
  translate  <-3.7, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos2'
//
#include "manga.i18"
#declare Hacia_dedos2 = object {
  Hacia_dedos2_Raw
  texture {
    Negro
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
  scale 0.85
  rotate <180.0, 0.0, -180.0>
  translate  <-1.398987, 3.33379, -4.006273>
}
#declare Brazo3 = union {
  object { Hacia_brazo3 }
  object { AnteBrazo1 }
  object { AnteBrazo3 }
  object { Mano1 }
  rotate -180.0*z
  translate  <-0.8, 7.0, -1.7>
}
//
// Include file contains 'Tronco'
//
#include "manga.i19"
#declare Tronco = object {
  Tronco_Raw
  texture {
    Rojo
  }
  scale 0.35
  rotate <180.0, 0.0, 180.0>
  translate  <-0.13468, 3.347641, -3.175131>
}
//
// Include file contains 'Tronco1'
//
#include "manga.i20"
#declare Tronco1 = object {
  Tronco1_Raw
  texture {
    Gris
  }
  scale <0.5, 0.35, 0.5>
  rotate <180.0, 0.0, 180.0>
  translate  <-0.114773, 3.500307, -3.178533>
}
#declare Tronco2 = lathe {
  quadratic_spline
  5  // control points
  <1.927671, -3.22383>,
  <2.005164, -1.981856>,
  <2.497717, -0.618236>,
  <2.704905, 0.873598>,
  <2.669696, 1.986007>
  rotate <90,0,90>
  texture {
    Negro
  }
  scale <0.62, 0.35, 0.8>
  rotate <180.0, 0.0, 180.0>
  translate  <-0.140395, 3.500307, -0.718862>
}
#declare Tronco3 = lathe {
  quadratic_spline
  7  // control points
  <0.031902, -2.395844>,
  <1.645549, -2.36777>,
  <2.861736, -1.98468>,
  <3.260084, -0.078037>,
  <2.882472, 0.80687>,
  <1.12467, 0.94255>,
  <0.008443, 0.95512>
  rotate <90,0,90>
  texture {
    Negro
  }
  scale <0.5, 0.3, 0.6>
  rotate <180.0, 0.0, 180.0>
  translate  <-0.136549, 3.522083, 0.937115>
}
#declare Cuerpo = union {
  object { Brazo2 }
  object { Brazo3 }
  object { Tronco }
  object { Tronco1 }
  object { Tronco2 }
  object { Tronco3 }
  rotate -180.0*x
}
//
// Include file contains 'Antepierna'
//
#include "manga.i21"
#declare Antepierna = object {
  Antepierna_Raw
  texture {
    Gris
  }
  scale <0.7, 0.7, 0.5>
  translate  <1.915427, -4.5, -9.697636>
}
//
// Include file contains 'Pierna2'
//
#include "manga.i22"
#declare Pierna2 = object {
  Pierna2_Raw
  texture {
    Gris
  }
  scale <0.4, 0.4, 0.5>
  translate  <1.9, -4.5, -10.5>
}
//
// Include file contains 'Bota7'
//
#include "manga.i23"
#declare Bota7 = object {
  Bota7_Raw
  scale <0.075, 0.06, 0.125>
  rotate <0.0, -30.0, 0.0>
  translate  <4.751842, -1.5, -0.980432>
}
//
// Include file contains 'Bota8'
//
#include "manga.i24"
#declare Bota8 = object {
  Bota8_Raw
  scale <0.075, 0.06, 0.15>
  rotate <0.0, -30.0, 0.0>
  translate  <4.881746, -1.475, -0.905432>
}
//
// Include file contains 'Mitad_bota3'
//
#include "manga.i25"
#declare Mitad_bota3 = object {
  Mitad_bota3_Raw
  scale <0.225, 0.225, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.535993, -1.5, -0.55657>
}
#declare Comienzo_bota3 = lathe {
  linear_spline
  4  // control points
  <0.006032, -0.029698>,
  <1.988167, -0.014849>,
  <2.0, 0.5>,
  <0.017865, 0.503016>
  rotate <90,0,90>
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
    Negro
  }
  scale <2.8, 2.8, 3.0>
  rotate <0.0, 30.0, 90.0>
  translate  <-2.3, -14.8, -5.8>
}
#declare Pierna = union {
  object { Antepierna }
  object { Pierna2 }
  object { Bota_entera3 }
  translate  <-0.883197, 1.1, 5.219752>
}
//
// Include file contains 'Antepierna1'
//
#include "manga.i26"
#declare Antepierna1 = object {
  Antepierna1_Raw
  texture {
    Gris
  }
  scale <0.7, 0.7, 0.5>
  translate  <1.915427, -4.5, -9.697636>
}
//
// Include file contains 'Pierna3'
//
#include "manga.i27"
#declare Pierna3 = object {
  Pierna3_Raw
  texture {
    Gris
  }
  scale <0.4, 0.4, 0.5>
  translate  <1.9, -4.5, -10.5>
}
//
// Include file contains 'Bota9'
//
#include "manga.i28"
#declare Bota9 = object {
  Bota9_Raw
  scale <0.075, 0.06, 0.125>
  rotate <0.0, -30.0, 0.0>
  translate  <4.751842, -1.5, -0.980432>
}
//
// Include file contains 'Bota10'
//
#include "manga.i29"
#declare Bota10 = object {
  Bota10_Raw
  scale <0.075, 0.06, 0.15>
  rotate <0.0, -30.0, 0.0>
  translate  <4.881746, -1.475, -0.905432>
}
//
// Include file contains 'Mitad_bota4'
//
#include "manga.i30"
#declare Mitad_bota4 = object {
  Mitad_bota4_Raw
  scale <0.225, 0.225, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.535993, -1.5, -0.55657>
}
#declare Comienzo_bota4 = lathe {
  linear_spline
  4  // control points
  <0.006032, -0.029698>,
  <1.988167, -0.014849>,
  <2.0, 0.5>,
  <0.017865, 0.503016>
  rotate <90,0,90>
  scale <0.1375, 0.1375, 0.25>
  rotate <30.0, 0.0, -90.0>
  translate  <4.298493, -1.5, -0.145208>
}
#declare Bota_entera4 = union {
  object { Bota9 }
  object { Bota10 }
  object { Mitad_bota4 }
  object { Comienzo_bota4 }
  texture {
    Negro
  }
  scale <2.8, 2.8, 3.0>
  rotate <0.0, 30.0, 90.0>
  translate  <-2.3, -14.8, -5.8>
}
#declare Pierna1 = union {
  object { Antepierna1 }
  object { Pierna3 }
  object { Bota_entera4 }
  translate  <-3.5, 1.1, 5.219752>
}
//
// Include file contains 'Casco2'
//
#include "manga.i31"
#declare Casco2 = object {
  Casco2_Raw
  texture {
    Rojo
  }
  scale <0.7, 0.3, 0.1>
  rotate 90.0*x
  translate  <0.93632, 10.756927, 17.451565>
}
//
// Include file contains 'Casco'
//
#include "manga.i32"
#declare Casco = object {
  Casco_Raw
  texture {
    Negro
  }
  scale <0.7, 0.7, 1.0>
  translate  <0.927194, 11.949911, 16.807111>
}
#declare Cabeza = union {
  object { Casco2 }
  object { Casco }
  rotate -180.0*z
  translate  <0.7, 8.5, -12.1>
}
#declare Adorno = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  15  // control points
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>,
  <-1.005949, -0.263627>,
  <-0.991247, -0.789579>,
  <-0.881289, -0.961093>,
  <-0.200469, -0.983214>,
  <-0.020929, -0.850264>,
  <0.014109, -0.404283>,
  <-0.007607, 0.516209>,
  <-0.00051, 0.986388>,
  <0.01342, 1.016022>,
  <-0.508039, 1.023185>,
  <-0.962229, 1.017683>,
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>
  rotate -x*90
  texture {
    Rojo
  }
  scale <4.0, 4.0, 0.1>
  rotate <83.0, 0.0, 0.0>
  translate  <-52.7, 71.8, -11.6>
}
#declare Adorno1 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  15  // control points
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>,
  <-1.005949, -0.263627>,
  <-0.991247, -0.789579>,
  <-0.881289, -0.961093>,
  <-0.200469, -0.983214>,
  <-0.020929, -0.850264>,
  <0.014109, -0.404283>,
  <-0.007607, 0.516209>,
  <-0.00051, 0.986388>,
  <0.01342, 1.016022>,
  <-0.508039, 1.023185>,
  <-0.962229, 1.017683>,
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>
  rotate -x*90
  texture {
    Negro
  }
  scale <3.6, 3.6, 0.1>
  rotate <83.0, 0.0, 0.0>
  translate  <-52.918485, 71.698142, -11.534472>
}
#declare Adorno_entero = union {
  object { Adorno }
  object { Adorno1 }
  scale 0.5
  rotate <0.0, 0.0, -180.0>
  translate  <-27.5, 33.4, 3.365>
}
#declare Adorno6 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  15  // control points
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>,
  <-1.005949, -0.263627>,
  <-0.991247, -0.789579>,
  <-0.881289, -0.961093>,
  <-0.200469, -0.983214>,
  <-0.020929, -0.850264>,
  <0.014109, -0.404283>,
  <-0.007607, 0.516209>,
  <-0.00051, 0.986388>,
  <0.01342, 1.016022>,
  <-0.508039, 1.023185>,
  <-0.962229, 1.017683>,
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>
  rotate -x*90
  texture {
    Rojo
  }
  scale <4.0, 4.0, 0.1>
  rotate <83.0, 0.0, 0.0>
  translate  <-52.7, 71.8, -11.6>
}
#declare Adorno7 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  15  // control points
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>,
  <-1.005949, -0.263627>,
  <-0.991247, -0.789579>,
  <-0.881289, -0.961093>,
  <-0.200469, -0.983214>,
  <-0.020929, -0.850264>,
  <0.014109, -0.404283>,
  <-0.007607, 0.516209>,
  <-0.00051, 0.986388>,
  <0.01342, 1.016022>,
  <-0.508039, 1.023185>,
  <-0.962229, 1.017683>,
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>
  rotate -x*90
  texture {
    Negro
  }
  scale <3.6, 3.6, 0.1>
  rotate <83.0, 0.0, 0.0>
  translate  <-52.918485, 71.698142, -11.534472>
}
#declare Adorno_entero3 = union {
  object { Adorno6 }
  object { Adorno7 }
  scale 0.5
  rotate <0.0, 0.0, -90.0>
  translate  <-37.942741, -30.839629, 3.226464>
}
#declare Adorno4 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  15  // control points
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>,
  <-1.005949, -0.263627>,
  <-0.991247, -0.789579>,
  <-0.881289, -0.961093>,
  <-0.200469, -0.983214>,
  <-0.020929, -0.850264>,
  <0.014109, -0.404283>,
  <-0.007607, 0.516209>,
  <-0.00051, 0.986388>,
  <0.01342, 1.016022>,
  <-0.508039, 1.023185>,
  <-0.962229, 1.017683>,
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>
  rotate -x*90
  texture {
    Rojo
  }
  scale <4.0, 4.0, 0.1>
  rotate <83.0, 0.0, 0.0>
  translate  <-52.7, 71.8, -11.6>
}
#declare Adorno5 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  15  // control points
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>,
  <-1.005949, -0.263627>,
  <-0.991247, -0.789579>,
  <-0.881289, -0.961093>,
  <-0.200469, -0.983214>,
  <-0.020929, -0.850264>,
  <0.014109, -0.404283>,
  <-0.007607, 0.516209>,
  <-0.00051, 0.986388>,
  <0.01342, 1.016022>,
  <-0.508039, 1.023185>,
  <-0.962229, 1.017683>,
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>
  rotate -x*90
  texture {
    Negro
  }
  scale <3.6, 3.6, 0.1>
  rotate <83.0, 0.0, 0.0>
  translate  <-52.918485, 71.698142, -11.534472>
}
#declare Adorno_entero2 = union {
  object { Adorno4 }
  object { Adorno5 }
  scale 0.5
  rotate <0.0, 0.0, 90.0>
  translate  <37.509481, 23.868338, 3.308454>
}
#declare Adorno2 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  15  // control points
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>,
  <-1.005949, -0.263627>,
  <-0.991247, -0.789579>,
  <-0.881289, -0.961093>,
  <-0.200469, -0.983214>,
  <-0.020929, -0.850264>,
  <0.014109, -0.404283>,
  <-0.007607, 0.516209>,
  <-0.00051, 0.986388>,
  <0.01342, 1.016022>,
  <-0.508039, 1.023185>,
  <-0.962229, 1.017683>,
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>
  rotate -x*90
  texture {
    Rojo
  }
  scale <4.0, 4.0, 0.1>
  rotate <83.0, 0.0, 0.0>
  translate  <-52.7, 71.8, -11.6>
}
#declare Adorno3 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  15  // control points
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>,
  <-1.005949, -0.263627>,
  <-0.991247, -0.789579>,
  <-0.881289, -0.961093>,
  <-0.200469, -0.983214>,
  <-0.020929, -0.850264>,
  <0.014109, -0.404283>,
  <-0.007607, 0.516209>,
  <-0.00051, 0.986388>,
  <0.01342, 1.016022>,
  <-0.508039, 1.023185>,
  <-0.962229, 1.017683>,
  <-1.0, 0.979581>,
  <-1.006806, 0.633486>
  rotate -x*90
  texture {
    Negro
  }
  scale <3.6, 3.6, 0.1>
  rotate <83.0, 0.0, 0.0>
  translate  <-52.918485, 71.698142, -11.534472>
}
#declare Adorno_entero1 = union {
  object { Adorno2 }
  object { Adorno3 }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <27.15, -40.575, 3.285>
}
union { // Persona
  object { Cuerpo }
  object { Pierna }
  object { Pierna1 }
  object { Cabeza }
  object { Adorno_entero }
  object { Adorno_entero3 }
  object { Adorno_entero2 }
  object { Adorno_entero1 }
  scale 2.0
  rotate -180.0*z
  translate  <-8.021607, -59.555679, -6.73>
}


