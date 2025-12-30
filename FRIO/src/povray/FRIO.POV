#include "colors.inc"
#include "frio.inc"
#include "skies.inc"

sky_sphere{S_Cloud2 rotate -90*x} 

background { color <0,0,.15>}

camera{location <0,-1,-10>
       direction <0,0,13>
       up <0,1,0>
       right<0,1.33,0>
       look_at <0,0,0>}

light_source{<1000,1000,-1000> White}

height_field { // Suelo
  tga "friot.tga"
  smooth
  texture {Blanco}
  translate <-.5, -1.5, -.5>
  scale <1.5, .15, 5.3>
  rotate x*-10
}

#declare R = 397
#declare posicion = <-2.5,-2.2,7>
#declare grande = .75
#declare arriba = 7
#declare lateral = 20
#declare interior = 10
#declare separa_x = .1275
#declare separa_y = 1.4
#declare separa_z = 2

#include "tiempo.inc"
