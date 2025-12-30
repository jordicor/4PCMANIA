#include "colors.inc"
#include "textures.inc"
#include "luna.inc"

background { color <0,0,.15>}

camera{location <0,-1,-10>
       direction <0,0,13>
       up <0,1,0>
       right<0,1.33,0>
       look_at <0,0,0>}

light_source{<1000,1000,-1000> White}

sphere { // Fondo
  <0,0,0>,1
  texture {Starfield scale 0.05}
  hollow
  scale 1000000}


height_field { // Suelo
  tga "lunar.tga"
  smooth
  pigment {White}
  translate <-.5, -1.5, -.5>
  scale <1.5, .15, 5.3>
  rotate x*-10
}

sphere { // Marte
  <0,0,0>,1
  texture {Textura_marte}
  scale 100
  translate <-200, 500+100, 5000>
}
