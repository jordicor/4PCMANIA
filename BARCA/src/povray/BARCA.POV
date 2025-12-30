#include "colors.inc"
#include "skies.inc"
#include "barca.inc"

camera {  //  Camera StdCam
  location  <-119.700, -103.850, 48.050>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <-15.200, -17.750, 23.550>
}

light_source {     <4272.900, 6416.050, 11675.650> White }

sky_sphere { S_Cloud5 rotate -90*x }


box { // Cartel
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Nombres
  }
  scale <0.01, 4.0, 3.0>
  translate  <0.0, 42.700001, 25.35>
}


cylinder { // Palo
  <0,0,1>, <0,0,0>, 1
  texture {
    Metal
  }
  scale <0.5, 0.5, 10.0>
  translate  <0.0, 38.300001, 18.4>
}


sphere { // Aura
  <0,0,0>,1
  texture {
    Halo
  }
  hollow
  scale <70.0, 70.0, 30.0>
  translate  <0.0, -1.35, 18.3>
}

sphere { // Aura2
  <0,0,0>,1
  texture {
    Halo2
  }
  hollow
  scale <75.0, 75.0, 35.0>
  translate  <0.0, -1.35, 18.3>
}

plane { // Suelo
  z,0
  texture {
    Marron
  }
  scale <500.0, 500.0, 1.0>
  rotate -35.0*z
}


//
// Include file contains 'Barca'
//
#include "barca.in1"
#declare Barca = object {
  Barca_Raw
  scale <2.0, 4.0, 2.0>
  translate  5.0*z
}
union { // Barca_entera
  object { Barca }
  box { // Tabla
    <-1, -1, -1>, <1, 1, 1>
    scale <7.5, 1.0, 0.5>
    translate  <0.0, 6.0, 5.35>
  }
  box { // Tabla1
    <-1, -1, -1>, <1, 1, 1>
    scale <7.5, 1.0, 0.5>
    translate  <0.0, -6.0, 5.35>
  }
  texture {
    Madera
  }
  scale 2.0
  translate  5.0*z
}
