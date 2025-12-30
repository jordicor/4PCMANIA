#include "basta.inc"

background { color <1.000,0.000,0.000> }

camera {  //  Camera StdCam
  location  <0.250, -9.700, 1.650>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.337, 0.164, 1.210>
}

light_source {   // Light1
  <-2.988, -10.111, 15.687>
  color rgb <1.000, 1.000, 1.000>
}

object {
  TraSwp001_Raw
  texture {
    Negro
  }
  scale <2.0, 2.0, 0.1>
  rotate 90.0*x
  translate  <0.0, 0.35, 1.65>
}
