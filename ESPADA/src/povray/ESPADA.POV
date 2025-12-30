#include "colors.inc"
#include "skies.inc"
#include "espada.inc"

camera {  //  Camera Camara
  location  <2.150, -47.200, -5.650>
  direction <0.0,     0.0,  2.5899>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.400, 4.250, 11.000>
}

light_source {   // Luz
  <-7.100, -47.000, 32.150> White
}

sky_sphere { S_Cloud3 }

#declare Mango1 = object {
  Mango1_Raw
  texture {
    mango_textura
  }
  scale <1.0, 1.0, 2.0>
  translate  <0.0, 10.0, -0.5>
}

#declare Mango2 = object {
  Mango2_Raw
  texture {
    mango_textura
  }
  scale <1.0, 1.0, 2.0>
  translate  <0.0, 10.0, 1.2>
}

#declare Mango = object {
  Mango_Raw
  texture {
    Gold_Metal1
  }
  scale <1.3, 0.7, 1.0>
  translate  <0.0, 10.0, 3.4>
}

#declare bola = object {
  bola_Raw
  texture {
    verde_bola
  }
  scale <1.0, 1.0, 2.0>
  translate  <0.0, 10.0, -0.5>
}

#declare halo_bola = object {
  halo_bola_Raw
  hollow texture {
    Halo
  }
  scale <1.2, 1.2, 2.0>
  translate  <0.0, 10.0, -0.65>
}
#declare mango_entero = union {
  object { Mango1 }
  object { Mango2 }
  object { Mango }
  object { bola }
  object { halo_bola }
}

#declare vaina = object {
  vaina_Raw
  texture {
    textura_vaina
  }
  scale <1.35, 0.1, 1.5>
  translate  <-0.05, 10.0, 1.9>
}
union { // espada
  object { mango_entero }
  object { vaina }
  sphere { // aura_espada
    <0,0,0>,1
    hollow texture {
      Halo1
    }
    scale <3.0, 3.0, 14.0>
    rotate 0.0*y
    translate  <-0.1, 9.95, 18.9>
  }
  sphere { // aura_espada1
    <0,0,0>,1
    hollow texture {
      Halo2
    }
    scale <2.8, 2.8, 13.0>
    rotate <180.0, 0.0, -180.0>
    translate  <-0.25, 10.5, 18.7>
  }
  rotate 50.0*y
  translate  <-11.55, 0.0, 2.85>
}
