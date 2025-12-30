#include "colors.inc"
#include "skies.inc"
#include "mecha.inc"

#declare sky_vect = z

#declare T = clock
#declare SCurve = (T*T) * (3-(2*T))


#declare cam_loc = <-787.900, -1461.950, -51.150>
#declare lookat = <-80.350, 22.100, -290.000>

#declare light_loc = <(262.900 - (1100 * SCurve)) , -195.900, (69.550 - (20 * SCurve)) >

camera {  //  Camera StdCam
  location  cam_loc
  direction <0.0,     0.0,  1.9067>
  sky       sky_vect
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   lookat
}

#declare flare_type = "50MM"

#include "lnsflare.inc"

light_source { light_loc White }

light_source { <(262.900 - (900 * SCurve)) , -195.900, 69.550>
               color rgb < 0.8, 0.8, 0.3 > }

sky_sphere { S_Cloud5 rotate -90*x rotate 180*clock*x }

#declare Cabeza = object {
  #include "mecha.in2"
  texture {
    Rojo
  }
  scale <25.0, 15.0, 20.0>
  rotate 90.0*x
  translate  <0.05, 38.0, 79.05>
}

#declare Disparo_lado = object {
  #include "mecha.in3"
  texture {
    Rojo
  }
  scale <7.0, 7.0, 15.0>
  rotate <0.0, 0.0, 0.0>
  translate  <33.0, -12.55, 116.700002>
}
#declare Disparos_lado = union {
  object { Disparo_lado }
  sphere { // Dispara
    <0,0,0>,1
    texture {
      Amarillo
    }
    scale <5.0, 3.0, 3.0>
    rotate <0.0, 0.0, 0.0>
    translate  <33.0, -22.25, 124.9>
  }
  rotate 70.0*y
  translate  <-87.850001, 51.600001, 72.950001>
}

#declare Disparo_lado1 = object {
  #include "mecha.in3"
  texture {
    Rojo
  }
  scale <7.0, 7.0, 15.0>
  rotate <0.0, 0.0, 0.0>
  translate  <33.0, -12.55, 116.700002>
}
#declare Disparos_lado1 = union {
  object { Disparo_lado1 }
  sphere { // Dispara1
    <0,0,0>,1
    texture {
      Amarillo
    }
    scale <5.0, 3.0, 3.0>
    rotate <0.0, 0.0, 0.0>
    translate  <33.0, -22.25, 124.9>
  }
  rotate -70.0*y
  translate  <65.650001, 52.150001, 10.7>
}
#declare Cabeza_entera = union {
  object { Cabeza }
  object { Disparos_lado }
  object { Disparos_lado1 }
  rotate 360*clock*z
}

box { // Mar
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Agua_clara
  }
  scale <10000.0, 5000.0, 500.0>
  translate  <11320.250169, 4500.0, -1300.700019>
}

object {
  #include "mecha.i11"
  texture {
    Arena
  }
  scale <1500.0, 500.0, 10000.0>
  rotate <90.0, 0.0, -180.0>
  translate  <-244.1, -500.0, -1234.65>
}
