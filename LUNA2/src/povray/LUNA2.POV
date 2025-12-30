#include "colors.inc"
#include "textures.inc"
#include "luna2.inc"

#declare galaxy_seed=9784
#declare options_only=true
#include "galaxy.inc"

#declare galaxy_object_name="Meteor2"
#declare galaxy_object_position=<20,-20,0>
#include "galaxy.obj"
#include "galaxy.bg"
#include "galaxy.sf"

#declare galaxy_object_name="Star4"
#declare galaxy_object_position=<5,5,0>
#include "galaxy.obj"

#declare galaxy_cluster_name="Star2"
#declare galaxy_cluster_objects=5
#declare galaxy_object_position=<-10,-10,0>
#include "galaxy.obj"

camera{location <0,10,-300>}

light_source{<10000,10000,-10000> White}

height_field { // Suelo
  tga "luna2t.tga"
  smooth
  pigment {White}
  scale <2000,250,2000>
  translate <-800,-400,0>
}

sphere { // Tierra
  <0,0,0>,1
  texture {Textura_tierra}
  scale 1300
  translate <2350, 1000, 5000>
}
