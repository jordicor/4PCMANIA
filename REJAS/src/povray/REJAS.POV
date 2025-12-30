#include "colors.inc"
#include "rejas.inc"
#include "skies.inc"

background {color <0,0,1>}

sky_sphere {S_Cloud3 rotate -70*x}

camera {
  location  <0.000, 6.700, -19.350>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>
  up        <0.0,     0.0,  1.0>
  right     <1.33333, 0.0,  0.0>
  look_at   <0.000, 1.150, 0.350>
}

light_source {<-6.200, 15.650, -6.350> color rgb 1}

#declare rejas=union {
#declare kuerda=object {cylinder { <0,0,1>, <0,0,0>, 1 texture { Color_reja } scale <0.1, 0.1, 10.0> translate 8*x}}
#declare vertikales=24
#declare xpos=0
#while(vertikales!=0)
     #declare xpos1=2
     #declare lado=15
     #while(lado!=0)
       object {kuerda scale <1,1,1.6> translate <xpos1,0.5,-8> rotate -90*y }
       #declare xpos1=xpos1-0.7
       #declare lado=lado-1
     #end
object {kuerda translate <xpos,0,0>}
#declare xpos=xpos-0.7
#declare vertikales=vertikales-1
#end }

object {rejas rotate -90*x translate -8*z}
