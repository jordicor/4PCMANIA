#version 3.0
global_settings { assumed_gamma 2.2 }

#include "colors.inc"
#include "skies.inc"
#include "mars2.inc"

#declare sky_vect = z

#declare cam_loc = <-61.350, -185.000, 41.800>
#declare lookat =  <2.850, -11.550, 19.000>

#declare light_loc = <-39.750, 130.400, 69.800>

camera {  //  Camera StdCam
  location  cam_loc
  direction <0.0,     0.0,  1.9067>
  sky       sky_vect
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   lookat
}

#declare flare_type = "TV-DAY"

#include "lnsflare.inc"

light_source { light_loc White }

light_source { <-39.750, 130.400, 69.800>
               color rgb <1, 0.7, 0.7> }

sky_sphere { S_Cloud5 rotate -90*x }

sphere { // Jupiter
  <0,0,0>,1
  texture {
    Textura_jupiter
  }
  scale 100000.0
  translate  <1730470.925786, 4067070.410604, 402069.005991>
}


box { // Ring
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Cristal
  }
  scale <50.0, 50.0, 0.5>
  translate  10.0*z
}


sphere { // Tierra
  <0,0,0>,1
  texture {
    Textura_tierra
  rotate <-90,-90,0>
  }
  scale 1000000.0
  translate  <6111508.491069, 8569803.4777, 402069.005991>
}


plane { // Agua
  z,0
  texture {
    Textura_agua
  }
  scale 1000.0
}
