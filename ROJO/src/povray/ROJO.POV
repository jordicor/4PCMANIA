#include "colors.inc"
#include "textures.inc"
#include "rojo.inc"

#declare sky_vect = y

#declare cam_loc = <0, -1, -10>
#declare lookat = <0,0,0>

#declare light_loc = <-2, 13, 100>

background { color <0,0,.15>}

camera{location cam_loc
       direction <0,0,13>
       up <0,1,0>
       right<0,1.33,0>
       look_at lookat}

#declare flare_type = "SPARKLE3"

#declare flare_scale_factor= .5

#include "lnsflare.inc"

light_source { light_loc White }

light_source{<1000,1000,-1000> White}

sphere { // Fondo
  <0,0,0>,1
  texture {Starfield scale 0.07}
  hollow
  scale 1000000}


height_field { // Suelo
  tga "rojo_t.tga"
  smooth
  pigment {Red}
  translate <-.5, -1.5, -.5>
  scale <1.5, .3, 5.3>
  rotate x*-10
}

sphere { // Planeta
  <0,0,0>,1
  texture{Textura_planeta}
  translate <1.5, 4.3, 50>
}
