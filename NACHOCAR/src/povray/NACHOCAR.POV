#include "colors.inc"
#include "skies.inc"
#include "nachocar.inc"

camera {  //  Camera camara
  location  <-11.150, -19.750, 2.450>
  direction <0.0,     0.0,  2.5899>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.200, -3.350, 2.500>
}

light_source {   <-18.100, -25.350, 34.200> White
}

box { // Cube001
  <-1, -1, -1>, <1, 1, 1>
  texture {
    suelo
  }
  scale <1000.0, 1000.0, 0.001>
}

sky_sphere { S_Cloud5 }

// Include contains 'morro'
#include "nachocar.in1"

#declare morro = object {
  morro_Raw
  texture {
    colour_ingles
  }
  scale <1.0, 1.0, 7.0>
  rotate -90.0*y
  translate  <7.8, 0.75, 1.5>
}
#declare chasis = union {
  box { // cubo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      colour_ingles
    }
    scale <3.7, 2.5, 1.0>
    translate  <4.35, 4.25, 1.5>
  }
  sphere { // medio_huevo
    <0,0,0>,1
    texture {
      color_huevo
    }
    scale <4.0, 2.0, 1.0>
    translate  <4.25, 4.5, 2.5>
  }
  object { morro }
  sphere { // faro_1
    <0,0,0>,1
    texture {
      faros
    }
    scale <0.5, 0.2, 0.2>
    translate  <6.2, 7.0, 1.55>
  }
  sphere { // faro_2
    <0,0,0>,1
    texture {
      faros
    }
    scale <0.5, 0.2, 0.2>
    translate  <1.65, 6.95, 1.55>
  }
}
#declare ruedas = union {
  sphere { // esfera
    <0,0,0>,1
    texture {
      ruedas_negras
    }
  }
  sphere { // esfera1
    <0,0,0>,1
    texture {
      ruedas_negras
    }
    translate  6.25*y
  }
  sphere { // esfera2
    <0,0,0>,1
    texture {
      ruedas_negras
    }
    translate  <8.0, 6.25, 0.0>
  }
  sphere { // esfera3
    <0,0,0>,1
    texture {
      ruedas_negras
    }
    translate  8.0*x
  }
}
//
// Include file contains 'copa'
//
#include "nachocar.in2"
#declare copa = object {
  copa_Raw
  texture {
    Gold_Metal1
  }
  scale 0.2
  translate  <4.1, 2.15, 3.25>
}
//
// Include file contains 'jordi'
//
#include "nachocar.in3"
#declare jordi = object {
  jordi_Raw
  texture {
    Chrome_Textur1
  }
  rotate 90.0*x
  translate  <4.15, -1.55, 2.5>
}
union { // coche
  object { chasis }
  object { ruedas }
  object { copa }
  object { jordi }
  translate  <0.0, -0.2, 1.0>
}
