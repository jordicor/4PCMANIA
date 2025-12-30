#include "colors.inc"
#include "skies.inc"
#include "textures.inc"

sky_sphere {S_Cloud1}

camera {
  location  <0.0, 5.0, -15.0>
  up <0,1,0>
}

light_source {<-6.200, 15.650, -6.350> color rgb 1}

#declare R=seed(9735)
#declare gota=object {#include "gota.inc" texture {Water} scale .4 translate <-40,0.3,-10> rotate -90*x no_shadow}
#declare sube=20
#declare zpos=0
#declare xpos=0
#declare ypos=0
#while(sube!=0)
  #declare xpos=0
  #declare lado=20
  #while(lado!=0)
        #declare zpos=0
        #declare entra=7
          #while(entra!=0)
          object{gota translate <xpos,ypos,zpos> scale .2+rand(R)*.3}
          #declare zpos=zpos+3+(rand(R)*12)
          #declare entra=entra-1
          #end
        #declare xpos=xpos+1+(rand(R)*7)
        #declare lado=lado-1
    #end
#declare ypos=ypos+1+(rand(R)*3)
#declare sube=sube-1
#end 

height_field { // Suelo
  tga "gotat.tga"
//smooth
  pigment {Green} 
  scale <100,10,100>
  translate <-50,-10,0>}
