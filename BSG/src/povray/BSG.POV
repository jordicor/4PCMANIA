#version 3.0
global_settings { assumed_gamma 2.2 }

#include "colors.inc"
#include "skies.inc"
#include "bsg.inc"

#declare sky_vect = y

#declare cam_loc = <0.000, -0.001, 25.000>
#declare lookat = <0.000, 0.000, 0.000>

#declare light_loc = <-6.000, 4.000, 0.000>

camera {  //  Camera StdCam
  location   cam_loc
  direction <0.0,     0.0,  1.9067>
  sky       sky_vect
  up        <0.0,     0.0,  1.0>
  right     <1.33333, 0.0,  0.0>
  look_at   lookat
}

#declare flare_type = "50mm"

#include "lnsflare.inc"

light_source {   light_loc White }

light_source {   <3.450, 173.750, 100> White }

sky_sphere { S_Cloud5 }

plane { // Mar
  z,0
  texture {
    Water
  }
  scale <1000.0, 1000.0, 1.0>
  rotate -90.0*x
  translate  -3.6*y
}


// Include contains 'B'
#include "bsg.in1"

#declare B = object {
  B_Raw
  rotate 90.0*x
}
// Include contains 'A'
#include "bsg.in2"

#declare A = object {
  A_Raw
  scale <0.7, 1.0, 1.0>
  rotate 90.0*x
  translate  <0.5, 0.0, -0.15>
}
// Include contains 'CK'
#include "bsg.in3"

#declare CK = object {
  CK_Raw
  rotate 90.0*x
  translate  <1.55, 0.0, -0.1>
}
#declare Back = union {
  object { B }
  object { A }
  object { CK }
  texture {
    Rojo
  }
  translate  3.0*y
}
// Include contains 'R'
#include "bsg.in4"

#declare R = object {
  R_Raw
  texture {
    AzulAmarillo
  }
  scale <1.0, 1.7, 2.0>
  rotate <90.0, 0.0, 0.0>
  translate  <2.9, 0.0, -3.45>
}
// Include contains 'Stt'
#include "bsg.in5"

#declare Stt = object {
  Stt_Raw
  scale <3.0, 1.5, 1.0>
  rotate 90.0*x
  translate  <3.1, 0.0, -2.55>
}
#declare E1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  12  // control points
  <0.513207, -0.98601>,
  <0.316386, -0.720193>,
  <-0.628042, -0.651228>,
  <-0.656083, -0.151714>,
  <0.087315, 0.016048>,
  <-0.653741, 0.213874>,
  <-0.560259, 0.702429>,
  <0.399952, 0.54245>,
  <1.027225, 1.0>,
  <-1.016675, 0.803874>,
  <-0.85644, -1.001524>,
  <0.513207, -0.98601>
  rotate -x*90
  rotate 90.0*x
  translate  <3.95, 0.0, -2.4>
}
#declare E2 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  12  // control points
  <0.513207, -0.98601>,
  <0.316386, -0.720193>,
  <-0.628042, -0.651228>,
  <-0.656083, -0.151714>,
  <0.087315, 0.016048>,
  <-0.653741, 0.213874>,
  <-0.560259, 0.702429>,
  <0.399952, 0.54245>,
  <1.027225, 1.0>,
  <-1.016675, 0.803874>,
  <-0.85644, -1.001524>,
  <0.513207, -0.98601>
  rotate -x*90
  rotate 90.0*x
  translate  <5.85, 0.0, -2.4>
}
#declare Street = union {
  object { Stt }
  object { E1 }
  object { E2 }
  texture {
    Verde
  }
  rotate 0.0*z
  translate  <0.0, 0.0, 0.0>
}
// Include contains 'G'
#include "bsg.in6"

#declare G = object {
  G_Raw
  rotate 90.0*x
  translate  <0.3, 0.0, -4.65>
}
#declare I = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  8  // control points
  <-0.387443, -0.258125>,
  <-0.461409, -0.981283>,
  <0.060501, -0.999064>,
  <-0.100613, 0.730034>,
  <-0.100613, 0.730034>,
  <0.006296, 1.042011>,
  <-0.503148, 1.081674>,
  <-0.387443, -0.258125>
  rotate -x*90
  rotate 90.0*x
  translate  <1.5, 0.0, -4.8>
}
#declare L = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  13  // control points
  <-0.291312, -0.842171>,
  <0.784418, -0.84584>,
  <1.046101, -0.846431>,
  <1.115398, -0.660577>,
  <1.250379, -0.265976>,
  <0.194732, -0.551438>,
  <0.601343, 0.777033>,
  <1.078321, 1.158351>,
  <0.127006, 1.037978>,
  <0.267688, 0.678018>,
  <0.130601, 0.051923>,
  <-0.102311, -0.564522>,
  <-0.291312, -0.842171>
  rotate -x*90
  rotate 90.0*x
  translate  <3.55, 0.0, -4.95>
}
#declare S = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  35  // control points
  <-1.190573, 0.715161>,
  <-1.079546, 0.803641>,
  <-0.965222, 0.849414>,
  <-0.774467, 0.865958>,
  <-0.549355, 0.87327>,
  <0.524313, 0.925132>,
  <-1.074868, 0.924604>,
  <-1.074868, 0.924604>,
  <-1.225625, 0.83518>,
  <-1.341909, 0.708834>,
  <-1.387351, 0.508004>,
  <-1.373118, 0.357203>,
  <-1.324302, 0.2875>,
  <-1.169456, 0.200535>,
  <-1.064612, 0.155802>,
  <-0.951454, 0.063017>,
  <-0.914438, -0.120401>,
  <-0.9935, -0.298076>,
  <-1.102926, -0.430138>,
  <-1.256504, -0.465322>,
  <-1.433058, -0.487468>,
  <-1.873495, -0.574842>,
  <-1.36844, -0.565375>,
  <-1.153579, -0.542936>,
  <-0.979555, -0.452434>,
  <-0.865082, -0.302919>,
  <-0.814116, -0.17502>,
  <-0.818804, 0.017315>,
  <-0.871136, 0.127976>,
  <-0.981275, 0.216901>,
  <-1.121232, 0.289258>,
  <-1.226651, 0.340668>,
  <-1.255973, 0.442812>,
  <-1.244122, 0.616425>,
  <-1.190573, 0.715161>
  rotate -x*90
  scale <2.5, 1.5, 1.0>
  rotate 90.0*x
  translate  <8.1, 0.0, -5.3>
}
#declare Girls = union {
  object { G }
  object { I }
  object { L }
  object { S }
  texture {
    Rosa
  }
  rotate 0.0*z
  translate  <0.0, 0.0, 0.0>
}
#declare StreetGirls = union {
  object { R }
  object { Street }
  object { Girls }
  translate  3.0*y
}
union { // Backstreetgirls
  object { Back }
  object { StreetGirls }
  rotate -90.0*x
  translate  <-3.15, 2.75, 3.05>
  scale <1.0,1.0,4.0>
}
