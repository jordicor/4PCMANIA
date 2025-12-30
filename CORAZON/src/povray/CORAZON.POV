//  Persistance of Vision Raytracer V3.0
//  World definition file.
//
//  Contains 1 lights, 7 textures and 8 primitives.
//
//  This file was generated for POV-Ray V3.0 by
//  MORAY.EXE V2.5a.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  Date : 02/14/1998    (14.02.1998)
//

//
//  This is the standard include file for POV-Ray. It is included with
//  every scene that Moray exports for POV-Ray.
//





global_settings {
  adc_bailout 0.003922
  ambient_light <1.0,1.0,1.0>
  assumed_gamma 1.8
  hf_gray_16 off
  irid_wavelength <0.25,0.18,0.14>
  max_intersections 64
  max_trace_level 10
  number_of_waves 10
  radiosity {
    brightness       3.3
    count            100
    distance_maximum 0.0
    error_bound      0.4
    gray_threshold   0.5
    low_error_factor 0.8
    minimum_reuse    0.015
    nearest_count    6
    recursion_limit  1
  }
}

background { color <1.000,0.467,0.750> }

camera {  //  Camera StdCam
  location  <11.600, -6.100, 5.000>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <2.350, 1.300, 2.900>
}

// *******  L I G H T S *******
light_source {   // Light1
  <13.600, 0.850, 13.800>
  color rgb <1.000, 1.000, 1.000>
}


// ********  TEXTURES  *******
//

#include "corazon.inc"



// ********  REFERENCED OBJECTS  *******



// ********  OBJECTS  *******

//
// Include file contains 'Corazon'
//
#include "corazon.in1"
#declare Corazon = object {
  Corazon_Raw
  texture {
    Amor
  }
  translate  <0.0, 3.05, 2.9>
}
#declare Cola = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-1.013985, -1.002498>,
  <0.480677, -1.000444>,
  <1.494434, 0.007083>,
  <-0.013052, 0.006339>,
  <-1.013985, -1.002498>
  rotate -x*90
  texture {
    Pluma_verde
  }
  scale <0.9, 0.3, 0.05>
  rotate <-90.0, 90.0, 0.0>
  translate  <2.85, 3.75, 7.95>
}
#declare Cola1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-1.013985, -1.002498>,
  <0.480677, -1.000444>,
  <1.494434, 0.007083>,
  <-0.013052, 0.006339>,
  <-1.013985, -1.002498>
  rotate -x*90
  texture {
    Pluma_azul
  }
  scale <0.9, 0.3, 0.05>
  rotate <90.0, 90.0, 0.0>
  translate  <2.65, 3.8, 7.95>
}
#declare Cola2 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-1.013985, -1.002498>,
  <0.480677, -1.000444>,
  <1.494434, 0.007083>,
  <-0.013052, 0.006339>,
  <-1.013985, -1.002498>
  rotate -x*90
  texture {
    Pluma_amarilla
  }
  scale <0.9, 0.3, 0.05>
  rotate -90.0*y
  translate  <2.75, 4.15, 7.55>
}
#declare Cola3 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-1.013985, -1.002498>,
  <0.480677, -1.000444>,
  <1.494434, 0.007083>,
  <-0.013052, 0.006339>,
  <-1.013985, -1.002498>
  rotate -x*90
  texture {
    Pluma_morada
  }
  scale <0.9, 0.3, 0.05>
  rotate <-180.0, -90.0, 0.0>
  translate  <2.7, 3.35, 7.55>
}
#declare Flecha = union {
  cylinder { // Palo
    <0,0,1>, <0,0,0>, 1 
    texture {
      Madera
    }
    scale <0.1, 0.1, 7.0>
    rotate 0.0*z
    translate  <2.75, 3.75, 1.0>
  }
  cone { // Punta
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metal
    }
    scale <0.3, 0.3, 1.0>
    translate  <2.75, 3.75, 0.1>
  }
  object { Cola }
  object { Cola1 }
  object { Cola2 }
  object { Cola3 }
  scale <1.0, 1.0, 1.1>
  rotate <45.0, -45.0, 25.0>
  translate  <2.55, 4.0, -3.75>
}
union { // Enamorado
  object { Corazon }
  object { Flecha }
}




