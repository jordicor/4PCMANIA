#include "stars.inc"
#include "navejan.inc"

atmosphere {
  type 1    // Isotropic
  distance     100.0
  color <0.5,0.5,0.703,0.495,0.5>
  scattering   0.3
  samples      10
  jitter       0.0
  aa_threshold 1.0
  aa_level     3.0
}

camera {  //  Camera StdCam
  location  <-0.128, -5.876, 2.665>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.337, -1.298, 1.975>
}

light_source {   // Spotlight SpotL002
  <1.886, 4.508, 0.455>
  color  rgbf <0.500, 0.500, 0.700, 0.700>
  spotlight
    point_at  <2.268, 5.432, 0.455>
    falloff   1.0  // outer radius (in deg)
      radius    0.5  // inner radius
    atmospheric_attenuation on
}

light_source {   // Spotlight SpotL2
  <0.952, 6.302, 0.586>
  color  rgbf <0.000, 0.000, 1.000, 0.500>
  spotlight
    point_at  <1.334, 7.226, 0.586>
    falloff   2.1  // outer radius (in deg)
      radius    1.0  // inner radius
  atmospheric_attenuation on
}

light_source {   // Spotlight SpotL001
  <-0.461, 5.504, -0.429>
  color  rgbf <0.500, 0.500, 0.700, 0.700>
  spotlight
    point_at  <-0.078, 6.428, -0.429>
    falloff   1.0  // outer radius (in deg)
      radius    0.5  // inner radius
  atmospheric_attenuation on
}

light_source {   // Light1
  <0.376, -88.160, 203.150>
  color rgb <1.000, 1.000, 1.000> atmosphere off
}

sphere { // fondo
  <0,0,0>,1
  texture {
    Starfield1
  }
  no_shadow
  hollow
  scale 5000.0
}

#declare cuerpo = object {
  cuerpo_Raw
  texture {
    Chrome_Metal1
  }
  scale <1.0, 1.0, 6.0>
}

#declare cristales = object {
  cristales_Raw
  texture {
    Jade1
  }
  scale <0.4, 0.5, 4.0>
  rotate <-1.04586, 0.0, 0.0>
  translate  <-0.067486, 0.181859, 2.034794>
}

#declare motor_pe_der = object {
  motor_pe_der_Raw
  texture {
    Bronze_Metal1
  }
  scale <0.2, 0.2, 0.5>
  rotate <90.0, 20.0, 180.0>
  translate  <1.33526, 5.567623, 2.324199>
}
#declare Motor = union {
  object { motor_pe_der }
  rotate <90.0, 0.0, -160.0>
  translate  <0.649656, -2.277347, 0.032377>
}

#declare motor_grande = object {
  motor_grande_Raw
  texture {
    Bronze_Metal1
  }
  scale 0.5
  rotate <90.0, 20.0, 180.0>
  translate  <-0.184921, 6.758065, 2.488951>
}
#declare Casho_motor = union {
  object { motor_grande }
  rotate <90.0, 0.0, -160.0>
  translate  <0.649656, -2.277347, 0.032377>
}

#declare motor_pe_izq = object {
  motor_pe_izq_Raw
  texture {
    Bronze_Metal1
  }
  scale <0.2, 0.2, 0.5>
  rotate <90.0, 20.0, 180.0>
  translate  <-1.20191, 5.567623, 1.400744>
}
#declare Motor1 = union {
  object { motor_pe_izq }
  rotate <90.0, 0.0, -160.0>
  translate  <0.649656, -2.277347, 0.032377>
}
union { // nave
  object { cuerpo }
  object { cristales }
  object { Motor }
  object { Casho_motor }
  object { Motor1 }
  rotate <90.0, 20.0, 157.519165>
  translate  <-1.54671, 0.169257, 0.521183>
}

union { // Planeta_y_cia
  sphere { // planeta
    <0,0,0>,1
    texture {
      Superficie
    }
    no_shadow
    scale 15.0
    translate  <-52.0, -4.0, -21.0>
  }
  sphere { // planeta3
    <0,0,0>,1
    texture {
      Superficie3
    }
    no_shadow
    scale 2.0
    translate  <-62.934498, -19.774755, -13.970607>
  }
  translate  <113.633099, 201.301946, 20.387472>
}
