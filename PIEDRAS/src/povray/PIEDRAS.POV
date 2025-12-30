#include "colors.inc"
#include "atmos.inc"
#include "glass.inc"

atmosphere { Atmosphere1 }

camera {  //  Camera StdCam
  location  <4.300, 14.500, 6.100>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 0.000, 0.000>
}

// *******  L U C E S *******
light_source {   <0.376, -6.266, 10.316> White * 4 atmosphere off
}

light_source {   // Spotlight SpotL001
  <0.000, 0.400, -0.700> White * 2
  spotlight
    point_at  <0.000, 0.400, 0.300>
    falloff   74.6  // outer radius (in deg)
    radius    74.5  // inner radius
    tightness 3
    atmospheric_attenuation on
}


// ********  T E X T U R A S  *******
//

#include "piedras.inc"


// ********  O B J E T O S  *******



// Include contains 'Octogono'
#include "piedras.in1"

#declare Octogono = object {
  Octogono_Raw
  texture {
    T_Glass2
  }
  scale <2.0, 2.0, 4.0>
  rotate -90.0*x
  translate  <0.021192, -1.550388, 2.077267>
}
union { // Group001
  sphere { // Limon
    <0,0,0>,1
    texture {
      Yellow_Pine1
    }
    no_shadow
    scale <1.5, 1.8, 0.9>
    rotate <0.0, 0.0, 78.855431>
    translate  <0.0, -0.1, 2.1>
  }
  object { Octogono }
  sphere { // Perla
    <0,0,0>,1
    texture {
      Chrome_Textur1
    }
    no_shadow
    scale 0.5
    translate  <0.0, 1.9, 2.1>
  }
}


