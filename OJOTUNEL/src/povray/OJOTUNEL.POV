#include "ojotunel.inc"

camera {  //  Camera StdCam
  location  <4.300, -45.000, -3.500>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.000, 0.000, 0.000>
}

light_source {   // Light1
  <-30.825, -67.823, 22.310>
  color rgb <1.000, 1.000, 1.000>
}

#declare Crea_tunel = difference {
  sphere { // Ojo
    <0,0,0>,1
    scale 10.0
    translate  <0.0, 6.289579, -0.196549>
  }
  cylinder { // Tunel
    <0,0,1>, <0,0,0>, 1
    scale <3.0, 3.0, 23.0>
    rotate -90.0*x
    translate  <0.0, -2.4, -0.2>
  }
  sphere { // Pupila
    <0,0,0>,1
    texture {
      Azul_ojo
    }
    scale <5.0, 1.5, 5.0>
    translate  <0.0, -2.4, -0.2>
  }
  texture {
    Blanco
  }
}
#declare Corta_parpado = difference {
  sphere { // parpado
    <0,0,0>,1
    scale 10.0
    translate  <0.0, -16.5, 14.5>
  }
  box { // cut_parpado
    <-1, -1, -1>, <1, 1, 1>
    scale 10.0
    translate  <0.0, -16.5, 4.5>
  }
  texture {
    Carne
  }
  scale <1.0, 0.9, 0.5>
  translate  <0.0, 21.0, -2.4>
}
#declare Corta_parpado1 = difference {
  sphere { // parpado1
    <0,0,0>,1
    scale 10.0
    translate  <0.0, -16.5, 14.5>
  }
  box { // cut_parpado1
    <-1, -1, -1>, <1, 1, 1>
    scale 10.0
    translate  <0.0, -16.5, 4.5>
  }
  texture {
    Carne
  }
  scale <1.0, 0.9, 0.5>
  rotate <-180.0, 0.0, -180.0>
  translate  <0.0, 21.0, 2.0>
}
union { // Ojo_entero
  object { Crea_tunel }
  object { Corta_parpado }
  object { Corta_parpado1 }
  cylinder { // Tunel1
    <0,0,1>, <0,0,0>, 1 open
    texture {
      TIerra
    }
    scale <2.8, 2.8, 20.0>
    rotate -90.0*x
    translate  <0.0, -2.3, -0.2>
  }
  cylinder { // Tunel2
    <0,0,1>, <0,0,0>, 1
    texture {
      Think
      scale 2.1
      rotate -180.0*y
  translate <1.100000, -1.000000, -0.300000>
    }
    scale <2.8, 2.8, 1.0>
    rotate <90.0, 0.0, -180.0>
    translate  <0.0, 4.8, -0.2>
  }
  rotate 7.0*x
  translate  <2.0, -3.5, 0.0>
}




#declare Oreja3 = lathe {
  linear_spline
  3  // control points
  <1.87639, -0.605951>,
  <2.158927, 0.5>,
  <0.011124, 0.858732>
  rotate <90,0,90>
  texture {
    Carne2
  }
  scale 0.3
  rotate <105.0, 0.0, -85.0>
  translate  <-2.1, 0.2, 1.7>
}
#declare Oreja4 = lathe {
  linear_spline
  3  // control points
  <1.87639, -0.605951>,
  <2.158927, 0.5>,
  <0.011124, 0.858732>
  rotate <90,0,90>
  texture {
    Carne2
  }
  scale 0.3
  rotate <105.0, 0.0, 85.0>
  translate  <2.1, 0.2, 1.7>
}

#declare Pelo1 = object {
  Pelo1_Raw
  texture {
    Marron1
  }
  translate  <0.0, 0.2, 2.6>
}
#declare Ceja3 = lathe {
  linear_spline
  4  // control points
  <0.02168, 0.189815>,
  <2.222509, 0.049462>,
  <2.649763, 0.652885>,
  <0.025355, 0.847115>
  rotate <90,0,90>
  texture {
    Negro1
  }
  scale 0.2
  rotate <0.0, 35.0, 0.0>
  translate  <-1.0, 2.2, 2.3>
}
#declare Ceja4 = lathe {
  linear_spline
  4  // control points
  <0.02168, 0.189815>,
  <2.222509, 0.049462>,
  <2.649763, 0.652885>,
  <0.025355, 0.847115>
  rotate <90,0,90>
  texture {
    Negro1
  }
  scale 0.2
  rotate <0.0, -25.0, 0.0>
  translate  <0.670378, 2.2, 2.338264>
}
#declare Nariz1 = object {
  Nariz1_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate -5.0*x
  translate  <0.0, 2.1, 0.8>
}
#declare Cara1 = object {
  Cara1_Raw
  texture {
    Carne2
  }
  hollow
  rotate <180.0, 0.0, 0.0>
  translate  <0.0, 0.2, 3.4>
}
union { // Cabeza1
  object { Oreja3 }
  object { Oreja4 }
  object { Pelo1 }
  object { Ceja3 }
  object { Ceja4 }
  object { Nariz1 }
  object { Cara1 }
  scale 30.0
  rotate -180.0*z
  translate  <-35.0, 71.5, -58.0>
}
