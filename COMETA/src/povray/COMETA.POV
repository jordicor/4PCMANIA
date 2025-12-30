#include "cometa.inc"
#include "colors.inc"
#include "textures.inc"
#include "atmos.inc"

global_settings { ambient_light <0.5, 0.5, 0.7> }

atmosphere {
  type 1    // Isotropic
  distance     100.0
  color <0.652,0.652,0.495,0.0,0.0>
  scattering   0.3
  samples      10
  jitter       0.0
  aa_threshold 1.0
  aa_level     3.0
}

camera {
  location  <-20.000, -0.500, 5.900>
  direction <0.0,     0.0,  1.9070>
  sky       <0.0,     0.0,  1.0>
  up        <0.0,     0.0,  1.0>
  right     <1.33333, 0.0,  0.0>
  look_at   <0.337, 0.164, 1.210>
}

light_source {   <0.750, -1.800, 1.650> White
  spotlight
    point_at  <0.750, -0.800, 1.650>
    falloff   25.0
    radius    25.0
  atmospheric_attenuation on
}

light_source {   <15.000, -20.000, 27.000> White atmosphere off }


sphere { // Fondo
  <0,0,0>,1
  texture {
    Starfield
  }
  hollow
  scale 50.0
}

superellipsoid { // Cabeza
  <1.0, 1.0>
  texture {
    Blanco
  }
  translate  <0.8, 0.0, 1.5>
}
