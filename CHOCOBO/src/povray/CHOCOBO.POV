#include "colors.inc"
#include "skies.inc"
#include "chocobo.inc"

sky_sphere { S_Cloud5 rotate -90*x }

camera {  //  Camera StdCam
  location  <-61.700, -62.900, 28.600>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.300, -9.700, 22.050>
}

light_source {   <-557462.658, -463396.507, 939578.064> White }

#declare Ojo = object {
  #include "chocobo.i11"
  texture {
    Pupila
    scale <3.5, 2.5, 2.0>
    rotate <0.0, -90.0, -180.0>
  translate <-1.050000, 1.200000, -1.150000>
  }
  no_shadow
  scale <0.5, 0.7, 0.7>
  translate  <1.25, -5.45, 30.35>
}

#declare Ojo1 = object {
  #include "chocobo.i11"
  texture {
    Pupila
    scale <3.5, 2.5, 2.0>
    rotate -90.0*y
  translate <-1.050000, -1.250000, -1.100000>
  }
  no_shadow
  scale <0.5, 0.7, 0.7>
  rotate 180.0*z
  translate  <5.55, -5.45, 30.3>
}
union { // Ojos
  object { Ojo }
  object { Ojo1 }
}

sphere { // aura4
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 170000.0
  rotate < 0.0, 180.0, 45.0>
  translate  <681444.0, 411132.0, 141488.0>
}

sphere { // aura3
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 170000.0
  rotate <-45.0, -45.0, 0.0>
  translate  <681444.0, 411132.0, 141488.0>
}

sphere { // aura2
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 130000.0
  rotate 90.0*x
  translate  <681444.0, 411132.0, 141488.0>
}

sphere { // aura
  <0,0,0>,1
  hollow texture {
    Halo
  }
  rotate <0.0, 0.0, 45>
  scale 130000.0
  translate  <681444.0, 411132.0, 141488.0>
}

sphere { // aura sin turbulence
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  rotate <0.0, 0.0, 45>
  scale 110000.0
  translate  <681444.0, 411132.0, 141488.0>
}

sphere { // meteorito
  <0,0,0>,1
  hollow texture {
    Rocas
  }
  scale 100000.0
  translate  <681444.0, 411132.0, 141488.0>
}

plane { // Suelo
  z,0
  texture {
    Cesped
  }
  scale <750.0, 1000.0, 1.0>
}


#declare Pluma = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 2.981066>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-78.079185, 50.54464, 147.705124>
  translate  <1.5, 9.25, 20.7>
}
#declare Pluma1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 2.979948>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-98.399826, 49.968739, 37.138111>
  translate  <5.2, 9.35, 20.8>
}
#declare Pluma2 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.013544, 3.995759>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-96.192825, 20.161545, 41.386055>
  translate  <4.45, 9.0, 22.9>
}
#declare Pluma3 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 3.983615>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-81.676521, 15.988614, 140.827362>
  translate  <2.45, 8.85, 22.9>
}
#declare Plumas_cabeza = union {
  object { Pluma }
  object { Pluma1 }
  object { Pluma2 }
  object { Pluma3 }
  translate  <0.25, -10.5, 14.1>
}

#include "chocobo.in1"
#declare frontal = object {
  frontal_Raw
  scale <1.7, 2.0, 2.0>
  rotate 40.0*x
  translate  <3.55, -3.65, 29.5>
}
#declare cabeza = union {
  object { Plumas_cabeza }
  object { frontal }
  texture {
    Oro
  }
  rotate -15.0*x
  translate  <0.0, -7.65, -0.6>
}
#declare Pluma_cola = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-0.100484, 89.587357, 114.836418>
  translate  <4.4, 7.95, 18.65>
}
#declare Pluma_cola1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <1.0, 0.5, 0.01>
  rotate <-82.124908, 1.980909, -19.708815>
  translate  <2.5, 7.95, 18.65>
}
#declare Pluma_cola2 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 1.990893>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-97.115776, 64.049736, 32.537987>
  translate  <5.0, 8.8, 19.55>
}
#declare Pluma_cola3 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 1.990893>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-71.722214, 64.946281, 155.593246>
  translate  <1.95, 8.85, 19.5>
}
#declare Pluma_cola4 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 2.981066>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-80.45562, 35.763584, 144.169601>
  translate  <2.0, 9.1, 21.2>
}
#declare Pluma_cola5 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 2.979948>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-97.210556, 40.042393, 38.859612>
  translate  <5.05, 9.25, 21.1>
}
#declare Pluma_cola6 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.013544, 3.995759>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-96.192825, 20.161545, 41.386055>
  translate  <4.6, 9.25, 22.8>
}
#declare Pluma_cola7 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 3.983615>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Oro
  }
  scale <0.5, 1.0, 0.01>
  rotate <-81.738037, 11.034308, 140.140823>
  translate  <2.85, 8.8, 22.9>
}
#declare Cola = union {
  object { Pluma_cola }
  object { Pluma_cola1 }
  object { Pluma_cola2 }
  object { Pluma_cola3 }
  object { Pluma_cola4 }
  object { Pluma_cola5 }
  object { Pluma_cola6 }
  object { Pluma_cola7 }
}
#declare Dedo_y_unya1 = union {
  cylinder { // Dedo1
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 3.5>
    rotate <-80.0, 0.0, 0.0>
    translate  0.5*z
  }
  cone { // unya1
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Oro
    }
    scale <0.5, 0.5, 3.0>
    rotate <70.0, 0.0, 0.0>
    translate  <0.0, 6.0, 0.1>
  }
  rotate <0.0, 0.0, -160.0>
  translate  <-0.05, 0.2, 0.0>
}
#declare Dedo_y_unya2 = union {
  cylinder { // Dedo2
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 3.5>
    rotate <-80.0, 0.0, 0.0>
    translate  0.5*z
  }
  cone { // unya2
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Oro
    }
    scale <0.5, 0.5, 3.0>
    rotate <70.0, 0.0, 0.0>
    translate  <0.0, 6.0, 0.1>
  }
  rotate <0.0, 0.0, 160.0>
  translate  <-0.05, 0.2, 0.0>
}
#declare Dedo_y_unya = union {
  cylinder { // Dedo
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 3.0>
    rotate -90.0*x
    translate  0.5*z
  }
  cone { // unya
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Oro
    }
    scale <0.5, 0.5, 2.0>
    rotate 75.0*x
    translate  4.8*y
  }
}

#declare Muslo = object {
  #include "chocobo.in2"
  texture {
    Oro
  }
  scale <1.0, 3.5, 3.0>
  translate  <0.0, 2.05, 14.75>
}
#declare Pata_entera = union {
  cylinder { // Antepata
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 5.0>
    rotate 20.0*x
    translate  <0.0, 3.6, 8.0>
  }
  cylinder { // Pata
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 9.0>
    rotate -25.0*x
    translate  <0.0, -0.2, 0.25>
  }
  object { Dedo_y_unya1 }
  object { Dedo_y_unya2 }
  object { Dedo_y_unya }
  object { Muslo }
}
#declare Dedo_y_unya3 = union {
  cylinder { // Dedo3
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 3.5>
    rotate <-80.0, 0.0, 0.0>
    translate  0.5*z
  }
  cone { // unya3
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Oro
    }
    scale <0.5, 0.5, 3.0>
    rotate <70.0, 0.0, 0.0>
    translate  <0.0, 6.0, 0.1>
  }
  rotate <0.0, 0.0, -160.0>
  translate  <-0.05, 0.2, 0.0>
}
#declare Dedo_y_unya4 = union {
  cylinder { // Dedo4
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 3.5>
    rotate <-80.0, 0.0, 0.0>
    translate  0.5*z
  }
  cone { // unya4
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Oro
    }
    scale <0.5, 0.5, 3.0>
    rotate <70.0, 0.0, 0.0>
    translate  <0.0, 6.0, 0.1>
  }
  rotate <0.0, 0.0, 160.0>
  translate  <-0.05, 0.2, 0.0>
}
#declare Dedo_y_unya5 = union {
  cylinder { // Dedo5
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 3.0>
    rotate -90.0*x
    translate  0.5*z
  }
  cone { // unya5
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Oro
    }
    scale <0.5, 0.5, 2.0>
    rotate 75.0*x
    translate  4.8*y
  }
}
#declare Muslo1 = object {
  #include "chocobo.in2"
  texture {
    Oro
  }
  scale <1.0, 3.5, 3.0>
  translate  <0.0, 2.05, 14.75>
}
#declare Pata_entera1 = union {
  cylinder { // Antepata1
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 5.0>
    rotate 20.0*x
    translate  <0.0, 3.6, 8.0>
  }
  cylinder { // Pata1
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 9.0>
    rotate -25.0*x
    translate  <0.0, -0.2, 0.25>
  }
  object { Dedo_y_unya3 }
  object { Dedo_y_unya4 }
  object { Dedo_y_unya5 }
  object { Muslo1 }
  translate  6.95*x
}
//
// Include file contains 'cuerpo'
//
#include "chocobo.in4"
#declare cuerpo = object {
  cuerpo_Raw
  texture {
    Oro
  }
  scale <2.0, 4.0, 4.0>
  translate  <3.5, 0.4, 15.95>
}

#declare Ala = object {
  #include "chocobo.in5"
  scale <2.0, 2.5, 2.5>
  rotate -70.0*x
  translate  <0.25, -0.75, 16.1>
}
#declare Pluma_ala = object {
  #include "chocobo.in7"
  scale <1.0, 1.0, 2.0>
  rotate -60.0*x
  translate  <0.1, 3.65, 18.65>
}
#declare Pluma_ala1 = object {
  #include "chocobo.in7"
  scale <0.5, 0.5, 1.0>
  rotate -60.0*x
  translate  <0.15, 4.95, 17.65>
}
#declare Ala_y_plumas = union {
  object { Ala }
  object { Pluma_ala }
  object { Pluma_ala1 }
  texture {
    Oro
  }
}

#declare Ala1 = object {
  #include "chocobo.in5"
  scale <2.0, 2.5, 2.5>
  rotate -70.0*x
  translate  <0.25, -0.75, 16.1>
}
#declare Pluma_ala2 = object {
  #include "chocobo.in7"
  scale <1.0, 1.0, 2.0>
  rotate -60.0*x
  translate  <0.1, 3.65, 18.65>
}
#declare Pluma_ala3 = object {
  #include "chocobo.in7"
  scale <0.5, 0.5, 1.0>
  rotate -60.0*x
  translate  <0.15, 4.95, 17.65>
}
#declare Ala_y_plumas1 = union {
  object { Ala1 }
  object { Pluma_ala2 }
  object { Pluma_ala3 }
  texture {
    Oro
  }
  translate  <6.4, 0.0, 0.2>
}
#declare Cuerpo_y_alas = union {
  object { cuerpo }
  object { Ala_y_plumas }
  object { Ala_y_plumas1 }
}
#declare doble_pico = lathe {
  linear_spline
  9  // control points
  <0.02539, -0.014099>,
  <2.533952, -0.011662>,
  <3.003495, -0.051516>,
  <2.569226, 0.725982>,
  <2.144876, 1.230725>,
  <1.64533, 1.591344>,
  <0.9974, 2.0039>,
  <0.430244, 2.239854>,
  <0.009932, 2.278315>
  rotate <90,0,90>
  translate  <0.25, 0.0, -2.7>
}
#declare pico_cortado = difference {
  object { doble_pico }
  box { // corta_pico
    <-1, -1, -1>, <1, 1, 1>
    scale <5.0, 3.0, 3.0>
    translate  <-4.75, 0.0, -1.7>
  }
  superellipsoid { // recorta_pico
    <1.0, 1.0>
    scale <7.0, 1.5, 3.0>
    rotate <-79.660057, 0.0, 90.0>
    translate  <0.9, 0.1, -3.15>
  }
  texture {
    Amarillo_pico
  }
  scale <1.8, 0.5, 3.0>
  rotate <0.0, 15.0, -90.0>
  translate  <3.55, -5.45, 32.7>
}
union { // Chocobo
  object { cabeza }
  cylinder { // Cuello
    <0,0,1>, <0,0,0>, 1
    texture {
      Oro
    }
    scale <1.0, 1.0, 8.0>
    rotate -10.0*x
    translate  <3.5, -5.55, 19.1>
  }
  object { Cola }
  object { Pata_entera }
  object { Pata_entera1 }
  object { Cuerpo_y_alas }
  object { pico_cortado }
}
