#include "fadao.inc"

background { color <0.000,0.000,1.000> }

fog {
  fog_type 2
  distance     10.0
  color <0.547,0.547,0.547,0.0,0.0>
  up           <0,0,1>
  fog_offset   0.0
  fog_alt      3.0
}

camera {  //  Camara
  location  <-19.150, -74.050, 13.750>
  direction <0.0,     0.0,  1.8317>
  sky       <0.0,     0.0,  1.0>
  up        <0.0,     0.0,  1.0>
  right     <1.33333, 0.0,  0.0>
  look_at   <-0.600, 0.850, 16.150>
}

light_source { <-20.000, -45.000, 80.000> color rgb 1 }

plane { // Suelo
  z,0
  texture {
    Verde
  }
  scale <100000.0, 100000.0, 1.0>
  translate  <0.05, 0.0, 0.7>
}


plane { // Cielo
  z,0
  texture {
    Color_cielo
  }
  scale <500000.0, 500000.0, 1.0>
  rotate <180.0, 0.0, 180.0>
  translate  <0.0, -6315.800094, 70.0>
}


#declare Cabeza = object {
  #include "fadao.in1"
  texture {
    Azul
  }
  rotate <0.0, 0.0, 0.0>
  translate  <-5.9, -0.3, 7.15>
}

#declare Ojo1 = object {
  #include "fadao.in2"
  texture {
    Rojo
  }
  scale 0.8
  rotate <90.0, 5.0, 0.0>
  translate  <1.35, 0.0, 7.2>
}

#declare Cristal1 = object {
  #include "fadao.in3"
  texture {
    Color_cristal
  }
  scale <0.5, 0.5, 0.05>
  rotate <90.0, 5.0, 0.0>
  translate  <1.2, 0.05, 7.2>
}
#declare Ojo_y_cristal1 = union {
  object { Ojo1 }
  object { Cristal1 }
  scale <0.8, 1.0, 0.7>
  rotate 180.0*z
  translate  <-0.45, 1.9, 2.0>
}

#declare Ojo = object {
  #include "fadao.in2"
  texture {
    Rojo
  }
  scale 0.8
  rotate <90.0, 5.0, 0.0>
  translate  <1.35, 0.0, 7.2>
}

#declare Cristal = object {
  #include "fadao.in3"
  texture {
    Color_cristal
  }
  scale <0.5, 0.5, 0.05>
  rotate <90.0, 5.0, 0.0>
  translate  <1.2, -0.8, 7.2>
}
#declare Ojo_y_cristal = union {
  object { Ojo }
  object { Cristal }
  scale <0.8, 1.0, 0.7>
  translate  <0.1, 2.7, 2.0>
}
#declare Ojos = union {
  object { Ojo_y_cristal1 }
  object { Ojo_y_cristal }
  rotate <0.0, 0.0, -180.0>
  translate  <-6.1, 3.8, 0.7>
}
#declare Boca = object {
  #include "fadao.in4"
  texture {
    Metalico
  }
  scale <1.1, 1.0, 0.7>
  rotate <0.0, 0.0, 0.0>
  translate  <-5.9, -0.05, 6.65>
}
#declare Diamante = lathe {
  linear_spline
  3  // control points
  <0.006795, -2.917438>,
  <1.944822, 0.93463>,
  <0.006795, 1.979411>
  rotate <90,0,90>
  texture {
    Joya
  }
  scale 0.2
  rotate <-30.0, 0.0, -180.0>
  translate  <-5.9, 1.6, 8.3>
}
#declare Cabeza_entera = union {
  object { Cabeza }
  object { Ojos }
  object { Boca }
  object { Diamante }
  cylinder { // Cuello
    <0,0,1>, <0,0,0>, 1
    texture {
      Azul
    }
    scale <0.8, 0.6, 2.2>
    rotate <0.0, 0.0, 0.0>
    translate  <-5.9, -1.0, 4.0>
  }
  translate  <6.05, -1.05, 1.15>
}
#declare Brazo = object {
  #include "fadao.in5"
  texture {
    Metal_oscuro
  }
  scale <1.5, 1.5, 1.0>
  translate  <1.4, -0.95, 1.35>
}
#declare Antebrazo = object {
  #include "fadao.in6"
  texture {
    Metal_oscuro
  }
  scale <1.5, 1.5, 1.0>
  rotate -180.0*x
  translate  <1.4, -0.95, 1.2>
}
#declare Hacia_dedos2 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.1, 0.4>
  translate  <-4.3, 0.0, -9.3>
}
#declare Hacia_dedos3 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.11, 0.4>
  translate  <-4.3, 0.0, -9.2>
}
#declare Hacia_dedos4 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.12, 0.4>
  translate  <-4.3, 0.0, -9.1>
}
#declare Hacia_dedos5 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.13, 0.4>
  translate  <-4.3, 0.0, -9.0>
}
#declare Hacia_dedos6 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.15, 0.4>
  translate  <-4.3, 0.0, -8.8>
}
#declare Hacia_dedos7 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.16, 0.4>
  translate  <-4.3, 0.0, -8.7>
}
#declare Hacia_dedos8 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.17, 0.4>
  translate  <-4.3, 0.0, -8.6>
}
#declare Hacia_dedos9 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.18, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
#declare Hacia_dedos = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.19, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
#declare Hacia_dedos1 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.2, 0.4>
  translate  <-4.3, 0.0, -8.4>
}
#declare Dedo3 = lathe {
  quadratic_spline
  6  // control points
  <0.792784, -1.207216>,
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.166141, 0.15, 0.29407>
  rotate <180.0, -23.037941, -180.0>
  translate  <-4.9, 0.0, -9.55>
}
#declare Dedo2 = lathe {
  quadratic_spline
  6  // control points
  <0.792784, -1.207216>,
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.15, 0.15, 0.411429>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.35, 0.0, -9.9>
}
#declare Dedo = lathe {
  quadratic_spline
  6  // control points
  <0.792784, -1.207216>,
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.15, 0.15, 0.377143>
  rotate <180.0, 10.0, 180.0>
  translate  <-3.8, 0.0, -9.9>
}
#declare Mano = union {
  object { Hacia_dedos2 }
  object { Hacia_dedos3 }
  object { Hacia_dedos4 }
  object { Hacia_dedos5 }
  object { Hacia_dedos6 }
  object { Hacia_dedos7 }
  object { Hacia_dedos8 }
  object { Hacia_dedos9 }
  object { Hacia_dedos }
  object { Hacia_dedos1 }
  object { Dedo3 }
  object { Dedo2 }
  object { Dedo }
  cone { // Pincho_mano
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 3.0>
    rotate <-5.0, 0.0, 0.0>
    translate  <-4.5, -0.4, -11.45>
  }
  cone { // Pincho_mano1
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 3.0>
    rotate <-5.0, 0.0, 0.0>
    translate  <-4.0, -0.4, -11.45>
  }
  rotate <0.0, 0.0, 0.0>
  translate  <5.7, -0.9, 5.0>
}
#declare Hombro_pinchos = union {
  sphere { // Hombro
    <0,0,0>,1
    texture {
      Metal_oscuro
    }
    scale 1.5
    translate  <2.75, 5.0, 3.75>
  }
  cone { // Pincho_largo
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate -180.0*x
    translate  <2.75, 5.05, 7.05>
  }
  cone { // Pincho_largo1
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <-180.0, 90.0, 0.0>
    translate  <6.2, 5.05, 3.75>
  }
  cone { // Pincho_largo2
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <180.0, 0.0, -90.0>
    translate  <2.75, 5.05, 7.1>
  }
  cone { // Pincho_largo3
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <-90.0, 90.0, 0.0>
    translate  <2.75, 1.6, 3.8>
  }
  cone { // Pincho_largo4
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <-180.0, 0.0, 45.0>
    translate  <2.723654, 4.965433, 7.05>
  }
  cone { // Pincho_largo5
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <90.0, 90.0, 0.0>
    translate  <2.75, 8.45, 3.75>
  }
  cone { // Pincho_largo6
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <135.0, 90.0, 0.0>
    translate  <5.163173, 7.404951, 3.75>
  }
  cone { // Pincho_largo7
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <180.0, 0.0, -45.0>
    translate  <2.723654, 4.965433, 7.1>
  }
  cone { // Pincho_largo8
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <-135.0, 90.0, 0.0>
    translate  <5.163173, 2.525915, 3.8>
  }
  cone { // Pincho_largo9
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <45.0, 90.0, 0.0>
    translate  <0.319491, 7.369596, 3.75>
  }
  cone { // Pincho
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 15.0, 0.0>
    translate  <3.65, 5.05, 6.05>
  }
  cone { // Pincho1
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 45.0, 0.0>
    translate  <4.45, 5.05, 5.45>
  }
  cone { // Pincho2
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 70.0, 0.0>
    translate  <5.0, 5.05, 4.6>
  }
  cone { // Pincho3
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, -15.0, 0.0>
    translate  <1.9, 5.05, 6.0>
  }
  cone { // Pincho4
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, -45.0, 0.0>
    translate  <0.95, 5.05, 5.4>
  }
  cone { // Pincho5
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, -180.0>
    translate  <5.0, 5.05, 2.8>
  }
  cone { // Pincho6
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 15.0, -90.0>
    translate  <2.75, 4.2, 6.05>
  }
  cone { // Pincho7
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 45.0, -90.0>
    translate  <2.75, 3.35, 5.5>
  }
  cone { // Pincho8
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 70.0, -90.0>
    translate  <2.75, 2.8, 4.65>
  }
  cone { // Pincho9
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, -15.0, -90.0>
    translate  <2.75, 5.9, 6.05>
  }
  cone { // Pincho10
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, -45.0, -90.0>
    translate  <2.75, 6.8, 5.4>
  }
  cone { // Pincho11
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, 90.0>
    translate  <2.75, 2.8, 2.85>
  }
  cone { // Pincho12
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 15.0, 45.0>
    translate  <3.360051, 5.601829, 6.05>
  }
  cone { // Pincho13
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 45.0, 45.0>
    translate  <3.925736, 6.167515, 5.45>
  }
  cone { // Pincho14
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 70.0, 90.0>
    translate  <2.75, 7.25, 4.6>
  }
  cone { // Pincho15
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 70.0, 45.0>
    translate  <4.314645, 6.556423, 4.6>
  }
  cone { // Pincho16
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, -15.0, 45.0>
    translate  <2.122614, 4.364392, 6.0>
  }
  cone { // Pincho17
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, -90.0>
    translate  <2.75, 7.25, 2.8>
  }
  cone { // Pincho18
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, -45.0, 45.0>
    translate  <1.450862, 3.692641, 5.4>
  }
  cone { // Pincho19
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, -135.0>
    translate  <4.314645, 6.556423, 2.8>
  }
  cone { // Pincho20
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 15.0, -45.0>
    translate  <3.324695, 4.364392, 6.05>
  }
  cone { // Pincho21
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 45.0, -45.0>
    translate  <3.925736, 3.763351, 5.5>
  }
  cone { // Pincho22
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 70.0, -45.0>
    translate  <4.314645, 3.374443, 4.65>
  }
  cone { // Pincho23
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, -15.0, -45.0>
    translate  <2.122614, 5.566474, 6.05>
  }
  cone { // Pincho24
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, -45.0, -45.0>
    translate  <1.486218, 6.20287, 5.4>
  }
  cone { // Pincho25
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, 135.0>
    translate  <4.314645, 3.374443, 2.85>
  }
  cone { // Pincho26
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 70.0, 135.0>
    translate  <1.16802, 6.521068, 4.6>
  }
  cone { // Pincho27
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, -45.0>
    translate  <1.16802, 6.521068, 2.8>
  }
  rotate <0.0, 0.0, 0.0>
  translate  <-1.6, -5.95, 2.8>
}
#declare Brazo_entero = union {
  object { Brazo }
  object { Antebrazo }
  cylinder { // Eje_hombro
    <0,0,1>, <0,0,0>, 1
    texture {
      Metalico
    }
    scale <0.5, 0.5, 0.7>
    rotate 0.0*y
    translate  <1.4, -0.95, 4.55>
  }
  sphere { // Eje_brazo
    <0,0,0>,1
    texture {
      Metalico
    }
    scale 0.4
    rotate <0.0, 0.0, 0.0>
    translate  <1.4, -0.95, 1.25>
  }
  sphere { // Eje_mano
    <0,0,0>,1
    texture {
      Rojo
    }
    scale 0.4
    rotate <0.0, 0.0, 0.0>
    translate  <1.4, -0.95, -2.55>
  }
  object { Mano }
  object { Hombro_pinchos }
  scale <1.2, 1.2, 1.1>
  rotate <0.0, 0.0, -180.0>
  translate  <-2.85, -3.25, -1.4>
}
#declare Brazo1 = object {
  #include "fadao.in5"
  texture {
    Metal_oscuro
  }
  scale <1.5, 1.5, 1.0>
  translate  <1.4, -0.95, 1.35>
}
#declare Antebrazo1 = object {
  #include "fadao.in6"
  texture {
    Metal_oscuro
  }
  scale <1.5, 1.5, 1.0>
  rotate -180.0*x
  translate  <1.4, -0.95, 1.2>
}
#declare Hacia_dedos10 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.1, 0.4>
  translate  <-4.3, 0.0, -9.3>
}
#declare Hacia_dedos11 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.11, 0.4>
  translate  <-4.3, 0.0, -9.2>
}
#declare Hacia_dedos12 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.12, 0.4>
  translate  <-4.3, 0.0, -9.1>
}
#declare Hacia_dedos13 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.13, 0.4>
  translate  <-4.3, 0.0, -9.0>
}
#declare Hacia_dedos14 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.15, 0.4>
  translate  <-4.3, 0.0, -8.8>
}
#declare Hacia_dedos15 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.16, 0.4>
  translate  <-4.3, 0.0, -8.7>
}
#declare Hacia_dedos16 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.17, 0.4>
  translate  <-4.3, 0.0, -8.6>
}
#declare Hacia_dedos17 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.18, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
#declare Hacia_dedos18 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.19, 0.4>
  translate  <-4.3, 0.0, -8.5>
}
#declare Hacia_dedos19 = lathe {
  quadratic_spline
  4  // control points
  <1.0, -1.0>,
  <1.597762, -0.117286>,
  <1.920624, 1.294217>,
  <0.910543, 2.055595>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.3, 0.2, 0.4>
  translate  <-4.3, 0.0, -8.4>
}
#declare Dedo4 = lathe {
  quadratic_spline
  6  // control points
  <0.792784, -1.207216>,
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.166141, 0.15, 0.29407>
  rotate <180.0, 23.037941, -180.0>
  translate  <-3.6, 0.0, -9.5>
}
#declare Dedo5 = lathe {
  quadratic_spline
  6  // control points
  <0.792784, -1.207216>,
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.15, 0.15, 0.411429>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.25, 0.0, -9.9>
}
#declare Dedo1 = lathe {
  quadratic_spline
  6  // control points
  <0.792784, -1.207216>,
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <0.15, 0.15, 0.377143>
  rotate <180.0, -10.0, 180.0>
  translate  <-4.8, 0.0, -9.9>
}
#declare Mano1 = union {
  object { Hacia_dedos10 }
  object { Hacia_dedos11 }
  object { Hacia_dedos12 }
  object { Hacia_dedos13 }
  object { Hacia_dedos14 }
  object { Hacia_dedos15 }
  object { Hacia_dedos16 }
  object { Hacia_dedos17 }
  object { Hacia_dedos18 }
  object { Hacia_dedos19 }
  object { Dedo4 }
  object { Dedo5 }
  object { Dedo1 }
  cone { // Pincho_mano2
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 3.0>
    rotate <-5.0, 0.0, 0.0>
    translate  <-4.5, -0.4, -11.45>
  }
  cone { // Pincho_mano3
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 3.0>
    rotate <-5.0, 0.0, 0.0>
    translate  <-4.0, -0.4, -11.45>
  }
  rotate <0.0, 0.0, -180.0>
  translate  <-2.9, -0.95, 4.95>
}
#declare Hombro_pincho1 = union {
  sphere { // Hombro1
    <0,0,0>,1
    texture {
      Metal_oscuro
    }
    scale 1.5
    translate  <2.75, 5.0, 3.75>
  }
  cone { // Pincho_largo10
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate -180.0*x
    translate  <2.75, 5.05, 7.05>
  }
  cone { // Pincho_largo11
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <-180.0, 90.0, 0.0>
    translate  <6.2, 5.05, 3.75>
  }
  cone { // Pincho_largo12
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <180.0, 0.0, -90.0>
    translate  <2.75, 5.05, 7.1>
  }
  cone { // Pincho_largo13
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <-90.0, 90.0, 0.0>
    translate  <2.75, 1.6, 3.8>
  }
  cone { // Pincho_largo14
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <-180.0, 0.0, 45.0>
    translate  <2.723654, 4.965433, 7.05>
  }
  cone { // Pincho_largo15
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <90.0, 90.0, 0.0>
    translate  <2.75, 8.45, 3.75>
  }
  cone { // Pincho_largo16
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <135.0, 90.0, 0.0>
    translate  <5.163173, 7.404951, 3.75>
  }
  cone { // Pincho_largo17
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <180.0, 0.0, -45.0>
    translate  <2.723654, 4.965433, 7.1>
  }
  cone { // Pincho_largo18
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <-135.0, 90.0, 0.0>
    translate  <5.163173, 2.525915, 3.8>
  }
  cone { // Pincho_largo19
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.3, 0.3, 2.0>
    rotate <45.0, 90.0, 0.0>
    translate  <0.319491, 7.369596, 3.75>
  }
  cone { // Pincho28
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 15.0, 0.0>
    translate  <3.65, 5.05, 6.05>
  }
  cone { // Pincho29
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 45.0, 0.0>
    translate  <4.45, 5.05, 5.45>
  }
  cone { // Pincho30
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 70.0, 0.0>
    translate  <5.0, 5.05, 4.6>
  }
  cone { // Pincho31
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, -15.0, 0.0>
    translate  <1.9, 5.05, 6.0>
  }
  cone { // Pincho32
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, -45.0, 0.0>
    translate  <0.95, 5.05, 5.4>
  }
  cone { // Pincho33
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, -180.0>
    translate  <5.0, 5.05, 2.8>
  }
  cone { // Pincho34
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 15.0, -90.0>
    translate  <2.75, 4.2, 6.05>
  }
  cone { // Pincho35
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 45.0, -90.0>
    translate  <2.75, 3.35, 5.5>
  }
  cone { // Pincho36
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 70.0, -90.0>
    translate  <2.75, 2.8, 4.65>
  }
  cone { // Pincho37
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, -15.0, -90.0>
    translate  <2.75, 5.9, 6.05>
  }
  cone { // Pincho38
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, -45.0, -90.0>
    translate  <2.75, 6.8, 5.4>
  }
  cone { // Pincho39
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, 90.0>
    translate  <2.75, 2.8, 2.85>
  }
  cone { // Pincho40
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 15.0, 45.0>
    translate  <3.360051, 5.601829, 6.05>
  }
  cone { // Pincho41
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 45.0, 45.0>
    translate  <3.925736, 6.167515, 5.45>
  }
  cone { // Pincho42
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 70.0, 90.0>
    translate  <2.75, 7.25, 4.6>
  }
  cone { // Pincho43
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 70.0, 45.0>
    translate  <4.314645, 6.556423, 4.6>
  }
  cone { // Pincho44
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, -15.0, 45.0>
    translate  <2.122614, 4.364392, 6.0>
  }
  cone { // Pincho45
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, -90.0>
    translate  <2.75, 7.25, 2.8>
  }
  cone { // Pincho46
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, -45.0, 45.0>
    translate  <1.450862, 3.692641, 5.4>
  }
  cone { // Pincho47
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, -135.0>
    translate  <4.314645, 6.556423, 2.8>
  }
  cone { // Pincho48
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, 15.0, -45.0>
    translate  <3.324695, 4.364392, 6.05>
  }
  cone { // Pincho49
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 45.0, -45.0>
    translate  <3.925736, 3.763351, 5.5>
  }
  cone { // Pincho50
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 70.0, -45.0>
    translate  <4.314645, 3.374443, 4.65>
  }
  cone { // Pincho51
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <180.0, -15.0, -45.0>
    translate  <2.122614, 5.566474, 6.05>
  }
  cone { // Pincho52
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, -45.0, -45.0>
    translate  <1.486218, 6.20287, 5.4>
  }
  cone { // Pincho53
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, 135.0>
    translate  <4.314645, 3.374443, 2.85>
  }
  cone { // Pincho54
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <-180.0, 70.0, 135.0>
    translate  <1.16802, 6.521068, 4.6>
  }
  cone { // Pincho55
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Metalico
    }
    scale <0.1, 0.1, 1.0>
    rotate <0.0, 70.0, -45.0>
    translate  <1.16802, 6.521068, 2.8>
  }
  rotate <0.0, 0.0, 0.0>
  translate  <-1.6, -5.95, 2.8>
}
#declare Brazo_entero1 = union {
  object { Brazo1 }
  object { Antebrazo1 }
  cylinder { // Eje_hombro1
    <0,0,1>, <0,0,0>, 1
    texture {
      Metalico
    }
    scale <0.5, 0.5, 0.7>
    rotate 0.0*y
    translate  <1.4, -0.95, 4.55>
  }
  sphere { // Eje_brazo1
    <0,0,0>,1
    texture {
      Metalico
    }
    scale 0.4
    rotate <0.0, 0.0, 0.0>
    translate  <1.4, -0.95, 1.25>
  }
  sphere { // Eje_mano1
    <0,0,0>,1
    texture {
      Rojo
    }
    scale 0.4
    rotate <0.0, 0.0, 0.0>
    translate  <1.4, -0.95, -2.55>
  }
  object { Mano1 }
  object { Hombro_pincho1 }
  scale <1.2, 1.2, 1.1>
  rotate 0.0*y
  translate  <2.65, -1.0, -1.35>
}
#declare Tronco_ = lathe {
  quadratic_spline
  6  // control points
  <0.52281, 0.002435>,
  <0.749956, -0.956468>,
  <1.351739, 0.293253>,
  <1.374897, 1.292084>,
  <0.637688, 1.448826>,
  <0.004492, 1.468949>
  rotate <90,0,90>
  texture {
    Metal_oscuro
  }
  scale <2.4, 1.5, 3.0>
  rotate 0.0*z
  translate  <0.07, -2.25, 0.84>
}
#declare Abdominales = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  6  // control points
  <0.006296, 0.993194>,
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <1.0, -1.0>,
  <0.006296, 0.993194>,
  <0.006296, 0.993194>
  rotate -x*90
  texture {
    Oro
  }
  scale <1.8, 2.4, 1.5>
  rotate <90.0, 0.0, -180.0>
  translate  <0.07, -1.6, 0.36>
}
#declare Hacia_pierna = object {
  #include "fadao.in7"
  texture {
    Metal_oscuro
  }
  scale <1.3, 0.8, 1.4>
  translate  <0.0, -1.9, -2.8>
}
#declare Comienzo_bota = lathe {
  linear_spline
  4  // control points
  <0.006032, -0.029698>,
  <1.988167, -0.014849>,
  <2.0, 0.5>,
  <0.017865, 0.503016>
  rotate <90,0,90>
  scale <0.5, 0.55, 0.7>
  rotate <0.0, 0.0, 0.0>
  translate  <3.95, -15.45, -28.1>
}
#declare Mitad_bota = lathe {
  linear_spline
  4  // control points
  <0.782037, -0.979393>,
  <0.958359, -0.171564>,
  <1.118281, 0.645138>,
  <1.227472, 1.958259>
  rotate <90,0,90>
  scale <0.8, 0.8, 0.7>
  rotate <0.0, 0.0, 0.0>
  translate  <3.95, -15.45, -29.4>
}
#declare Bota = object {
  #include "fadao.in8"
  scale <0.255648, 0.220408, 0.420974>
  rotate <0.0, -0.319035, 90.0>
  translate  <3.916112, -15.606688, -30.915215>
}
#declare Bota1 = object {
  #include "fadao.in9"
  scale <0.255648, 0.220408, 0.505169>
  rotate <0.0, -0.319035, 90.0>
  translate  <3.824275, -15.0954, -30.912368>
}
#declare Bota_entera = union {
  object { Comienzo_bota }
  object { Mitad_bota }
  object { Bota }
  object { Bota1 }
  texture {
    Bronze
  }
  scale 2.0
  rotate -180.0*z
  translate  <9.1, -28.85, 38.900001>
}
#declare Pierna = object {
  #include "fadao.i10"
  texture {
    Metal_oscuro
  }
  scale <1.3, 1.5, 1.3>
  rotate 0.0*x
  translate  <1.25, 2.150001, -8.6375>
}
#declare Antepierna = object {
  #include "fadao.i11"
  texture {
    Metal_oscuro
  }
  scale 1.3
  rotate 180.0*x
  translate  <1.285714, 2.142857, -12.0>
}
#declare Pierna_entera = union {
  object { Bota_entera }
  sphere { // Eje_pierna
    <0,0,0>,1
    texture {
      Metalico
    }
    scale <1.142857, 1.142857, 0.875>
    rotate 0.0*x
    translate  <1.285714, 2.214286, -2.3125>
  }
  object { Pierna }
  sphere { // Eje_antepierna
    <0,0,0>,1
    texture {
      Rojo
    }
    scale <1.0, 1.0, 0.875>
    rotate 0.0*x
    translate  <1.285714, 2.214286, -10.3125>
  }
  object { Antepierna }
  scale <0.7, 0.7, 0.8>
  rotate -180.0*z
  translate  <-0.8, -0.4, -1.75>
}
#declare Comienzo_bota1 = lathe {
  linear_spline
  4  // control points
  <0.006032, -0.029698>,
  <1.988167, -0.014849>,
  <2.0, 0.5>,
  <0.017865, 0.503016>
  rotate <90,0,90>
  scale <0.5, 0.55, 0.7>
  rotate <0.0, 0.0, 0.0>
  translate  <3.95, -15.45, -28.1>
}
#declare Mitad_bota1 = lathe {
  linear_spline
  4  // control points
  <0.782037, -0.979393>,
  <0.958359, -0.171564>,
  <1.118281, 0.645138>,
  <1.227472, 1.958259>
  rotate <90,0,90>
  scale <0.8, 0.8, 0.7>
  rotate <0.0, 0.0, 0.0>
  translate  <3.95, -15.45, -29.4>
}
#declare Bota2 = object {
  #include "fadao.in8"
  scale <0.255648, 0.220408, 0.420974>
  rotate <0.0, -0.319035, 90.0>
  translate  <3.916112, -15.606688, -30.915215>
}
#declare Bota3 = object {
  #include "fadao.in9"
  scale <0.255648, 0.220408, 0.505169>
  rotate <0.0, -0.319035, 90.0>
  translate  <3.824275, -15.0954, -30.912368>
}
#declare Bota_entera1 = union {
  object { Comienzo_bota1 }
  object { Mitad_bota1 }
  object { Bota2 }
  object { Bota3 }
  texture {
    Bronze
  }
  scale 2.0
  rotate -180.0*z
  translate  <9.1, -28.85, 38.900001>
}
#declare Pierna1 = object {
  #include "fadao.i10"
  texture {
    Metal_oscuro
  }
  scale <1.3, 1.5, 1.3>
  rotate 0.0*x
  translate  <1.25, 2.150001, -8.6375>
}
#declare Antepierna1 = object {
  #include "fadao.i11"
  texture {
    Metal_oscuro
  }
  scale 1.3
  rotate 180.0*x
  translate  <1.285714, 2.142857, -12.0>
}
#declare Pierna_entera1 = union {
  object { Bota_entera1 }
  sphere { // Eje_pierna1
    <0,0,0>,1
    texture {
      Metalico
    }
    scale <1.142857, 1.142857, 0.875>
    rotate 0.0*x
    translate  <1.285714, 2.214286, -2.3125>
  }
  object { Pierna1 }
  sphere { // Eje_antepiern1
    <0,0,0>,1
    texture {
      Rojo
    }
    scale <1.0, 1.0, 0.875>
    rotate 0.0*x
    translate  <1.285714, 2.214286, -10.3125>
  }
  object { Antepierna1 }
  scale <0.7, 0.7, 0.8>
  rotate -180.0*z
  translate  <2.6, -0.4, -1.75>
}
#declare motor_grande = object {
  #include "fadao.i12"
  texture {
    Oro_motor
  }
  scale <2.0, 0.5, 3.0>
  rotate <180.0, 0.0, -180.0>
  translate  <0.15, -4.85, 2.2>
}
#declare Fadao = union {
  object { Cabeza_entera }
  object { Brazo_entero }
  object { Brazo_entero1 }
  object { Tronco_ }
  object { Abdominales }
  object { Hacia_pierna }
  object { Pierna_entera }
  object { Pierna_entera1 }
  object { motor_grande }
  rotate 180.0*z
  translate  <0.3, 4.2, 21.0>
}
#declare Corta_capsula = difference {
  sphere { // Capsula
    <0,0,0>,1
    scale 2.0
    translate  <14.95, 0.0, 0.7>
  }
  box { // Cortador
    <-1, -1, -1>, <1, 1, 1>
    scale <3.0, 3.0, 2.0>
    translate  <14.85, 0.0, -1.35>
  }
  texture {
    Edificio_blanco
  }
}
#declare Capsula_entera = union {
  object { Corta_capsula }
  sphere { // Ventana_capsula
    <0,0,0>,1
    texture {
      Azul_ventanas
    }
    scale 0.5
    translate  <13.65, 0.0, 2.1>
  }
  scale 0.5
  translate  <13.25, 1.1, 0.35>
}
#declare Corta_capsula1 = difference {
  sphere { // Capsula1
    <0,0,0>,1
    scale 2.0
    translate  <14.95, 0.0, 0.7>
  }
  box { // Cortador1
    <-1, -1, -1>, <1, 1, 1>
    scale <3.0, 3.0, 2.0>
    translate  <14.85, 0.0, -1.35>
  }
  texture {
    Edificio_blanco
  }
}
#declare Capsula_enter1 = union {
  object { Corta_capsula1 }
  sphere { // Ventana_capsu1
    <0,0,0>,1
    texture {
      Azul_ventanas
    }
    scale 0.5
    translate  <13.65, 0.0, 2.1>
  }
  scale 0.5
  rotate 90.0*z
  translate  <11.85, -6.3, 0.4>
}
#declare Corta_capsula2 = difference {
  sphere { // Capsula2
    <0,0,0>,1
    scale 2.0
    translate  <14.95, 0.0, 0.7>
  }
  box { // Cortador2
    <-1, -1, -1>, <1, 1, 1>
    scale <3.0, 3.0, 2.0>
    translate  <14.85, 0.0, -1.35>
  }
  texture {
    Edificio_blanco
  }
}
#declare Capsula_enter2 = union {
  object { Corta_capsula2 }
  sphere { // Ventana_capsu2
    <0,0,0>,1
    texture {
      Azul_ventanas
    }
    scale 0.5
    translate  <13.65, 0.0, 2.1>
  }
  scale 0.5
  rotate -180.0*z
  translate  <0.75, 9.15, 0.35>
}
#declare Corta_capsula3 = difference {
  sphere { // Capsula3
    <0,0,0>,1
    scale 2.0
    translate  <14.95, 0.0, 0.7>
  }
  box { // Cortador3
    <-1, -1, -1>, <1, 1, 1>
    scale <3.0, 3.0, 2.0>
    translate  <14.85, 0.0, -1.35>
  }
  texture {
    Edificio_blanco
  }
}
#declare Capsula_enter3 = union {
  object { Corta_capsula3 }
  sphere { // Ventana_capsu3
    <0,0,0>,1
    texture {
      Azul_ventanas
    }
    scale 0.5
    translate  <13.65, 0.0, 2.1>
  }
  scale 0.5
  rotate -180.0*z
  translate  <-6.9, 8.55, 0.35>
}
#declare Corta_capsula4 = difference {
  sphere { // Capsula4
    <0,0,0>,1
    scale 2.0
    translate  <14.95, 0.0, 0.7>
  }
  box { // Cortador4
    <-1, -1, -1>, <1, 1, 1>
    scale <3.0, 3.0, 2.0>
    translate  <14.85, 0.0, -1.35>
  }
  texture {
    Edificio_blanco
  }
}
#declare Capsula_enter4 = union {
  object { Corta_capsula4 }
  sphere { // Ventana_capsu4
    <0,0,0>,1
    texture {
      Azul_ventanas
    }
    scale 0.5
    translate  <13.65, 0.0, 2.1>
  }
  scale 0.5
  rotate -180.0*z
  translate  <-2.6, 3.3, 0.35>
}
#declare Corta_capsula5 = difference {
  sphere { // Capsula5
    <0,0,0>,1
    scale 2.0
    translate  <14.95, 0.0, 0.7>
  }
  box { // Cortador5
    <-1, -1, -1>, <1, 1, 1>
    scale <3.0, 3.0, 2.0>
    translate  <14.85, 0.0, -1.35>
  }
  texture {
    Edificio_blanco
  }
}
#declare Capsula_enter5 = union {
  object { Corta_capsula5 }
  sphere { // Ventana_capsu5
    <0,0,0>,1
    texture {
      Azul_ventanas
    }
    scale 0.5
    translate  <13.65, 0.0, 2.1>
  }
  scale 0.5
  rotate -180.0*z
  translate  <12.4, 16.4, 0.35>
}
#declare Edificio_entero = union {
  cylinder { // Edificio
    <0,0,1>, <0,0,0>, 1
    texture {
      Edificio_blanco
    }
    scale <2.0, 3.0, 5.0>
    translate  <8.6, 0.0, 0.7>
  }
  cylinder { // Sube
    <0,0,1>, <0,0,0>, 1
    texture {
      Tubo
    }
    hollow
    scale <0.5, 0.5, 5.0>
    translate  <8.65, -3.2, 0.7>
  }
  torus { // Ventanas
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 4.8>
  }
  torus { // Ventanas1
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 3.8>
  }
  torus { // Ventanas2
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 2.8>
  }
  translate  <-0.95, 3.8, 0.0>
}
#declare Edificio_ente1 = union {
  cylinder { // Edificio1
    <0,0,1>, <0,0,0>, 1
    texture {
      Edificio_blanco
    }
    scale <2.0, 3.0, 5.0>
    translate  <8.6, 0.0, 0.7>
  }
  cylinder { // Sube1
    <0,0,1>, <0,0,0>, 1
    texture {
      Tubo
    }
    scale <0.5, 0.5, 5.0>
    translate  <8.65, -3.2, 0.7>
  }
  torus { // Ventanas3
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 4.8>
  }
  torus { // Ventanas4
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 3.8>
  }
  torus { // Ventanas5
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 2.8>
  }
  translate  <10.25, 8.5, 0.0>
}
#declare Edificio_ente2 = union {
  cylinder { // Edificio2
    <0,0,1>, <0,0,0>, 1
    texture {
      Edificio_blanco
    }
    scale <2.0, 3.0, 5.0>
    translate  <8.6, 0.0, 0.7>
  }
  cylinder { // Sube2
    <0,0,1>, <0,0,0>, 1
    texture {
      Tubo
    }
    scale <0.5, 0.5, 5.0>
    translate  <8.65, -3.2, 0.7>
  }
  torus { // Ventanas6
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 4.8>
  }
  torus { // Ventanas7
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 3.8>
  }
  torus { // Ventanas8
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 2.8>
  }
  translate  <-19.0, 13.5, 0.0>
}
#declare Edificio_ente3 = union {
  cylinder { // Edificio3
    <0,0,1>, <0,0,0>, 1
    texture {
      Edificio_blanco
    }
    scale <2.0, 3.0, 5.0>
    translate  <8.6, 0.0, 0.7>
  }
  cylinder { // Sube3
    <0,0,1>, <0,0,0>, 1
    texture {
      Tubo
    }
    scale <0.5, 0.5, 5.0>
    translate  <8.65, -3.2, 0.7>
  }
  torus { // Ventanas9
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 4.8>
  }
  torus { // Ventanas10
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 3.8>
  }
  torus { // Ventanas11
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 2.8>
  }
  translate  <-33.650001, 6.05, 0.0>
}
#declare Edificio_ente4 = union {
  cylinder { // Edificio4
    <0,0,1>, <0,0,0>, 1
    texture {
      Edificio_blanco
    }
    scale <2.0, 3.0, 5.0>
    translate  <8.6, 0.0, 0.7>
  }
  cylinder { // Sube4
    <0,0,1>, <0,0,0>, 1
    texture {
      Tubo
    }
    scale <0.5, 0.5, 5.0>
    translate  <8.65, -3.2, 0.7>
  }
  torus { // Ventanas12
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 4.8>
  }
  torus { // Ventanas13
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 3.8>
  }
  torus { // Ventanas14
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.1, 1.6, 0.5>
    translate  <8.6, 0.05, 2.8>
  }
  translate  <-29.55, 22.65, 0.0>
}
#declare rascacielos_all = union {
  box { // Rascacielos
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_rascacielos
    }
    scale <3.0, 3.0, 7.0>
    translate  <27.0, 6.8, 7.75>
  }
  box { // rascaventanas
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 14.0>
  }
  box { // rascaventanas1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 13.0>
  }
  box { // rascaventanas2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 12.0>
  }
  box { // rascaventanas3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 11.0>
  }
  box { // rascaventanas4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 10.0>
  }
  box { // rascaventanas5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 9.0>
  }
  box { // rascaventanas6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 8.0>
  }
  box { // rascaventanas7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 7.0>
  }
  box { // rascaventanas8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 6.0>
  }
  box { // rascaventanas9
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 5.0>
  }
  box { // rascaventana10
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 4.0>
  }
  box { // rascaventana13
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <0.35, 0.05, 0.5>
    translate  <26.8, 3.75, 1.25>
  }
  box { // rascaventana11
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 3.0>
  }
  box { // rascaventana14
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <0.35, 0.05, 0.5>
    translate  <27.55, 3.7, 1.25>
  }
  translate  -0.05*z
}
#declare rascacielos_a1 = union {
  box { // Rascacielos1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_rascacielos
    }
    scale <3.0, 3.0, 7.0>
    translate  <27.0, 6.8, 7.75>
  }
  box { // rascaventana12
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 14.0>
  }
  box { // rascaventana15
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 13.0>
  }
  box { // rascaventana16
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 12.0>
  }
  box { // rascaventana17
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 11.0>
  }
  box { // rascaventana18
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 10.0>
  }
  box { // rascaventana19
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 9.0>
  }
  box { // rascaventana20
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 8.0>
  }
  box { // rascaventana21
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 7.0>
  }
  box { // rascaventana22
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 6.0>
  }
  box { // rascaventana23
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 5.0>
  }
  box { // rascaventana24
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 4.0>
  }
  box { // rascaventana25
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <0.35, 0.05, 0.5>
    translate  <26.8, 3.75, 1.25>
  }
  box { // rascaventana26
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <3.05, 3.05, 0.3>
    translate  <27.0, 6.8, 3.0>
  }
  box { // rascaventana27
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_ventanas
    }
    scale <0.35, 0.05, 0.5>
    translate  <27.55, 3.7, 1.25>
  }
  translate  <-38.750001, 14.9, -0.05>
}
#declare Conoedificio = union {
  cone { // Edificio_cono
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Edificio_cristal
    }
    scale <4.0, 4.0, 7.0>
    translate  <11.85, 11.35, -0.2>
  }
  torus { // Triventana
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <2.0, 2.0, 0.2>
    translate  <11.8, 11.35, 6.15>
  }
  torus { // Triventana1
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.8, 1.8, 0.2>
    translate  <11.8, 11.35, 5.15>
  }
  torus { // Triventana2
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.6, 1.6, 0.2>
    translate  <11.8, 11.35, 4.15>
  }
  torus { // Triventana3
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.4, 1.4, 0.2>
    translate  <11.8, 11.35, 3.15>
  }
  torus { // Triventana4
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.2, 1.2, 0.2>
    translate  <11.8, 11.35, 2.15>
  }
}
#declare Conoedificio1 = union {
  cone { // Edificio_cono1
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Edificio_cristal
    }
    scale <4.0, 4.0, 7.0>
    translate  <11.85, 11.35, -0.2>
  }
  torus { // Triventana5
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <2.0, 2.0, 0.2>
    translate  <11.8, 11.35, 6.15>
  }
  torus { // Triventana6
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.8, 1.8, 0.2>
    translate  <11.8, 11.35, 5.15>
  }
  torus { // Triventana7
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.6, 1.6, 0.2>
    translate  <11.8, 11.35, 4.15>
  }
  torus { // Triventana8
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.4, 1.4, 0.2>
    translate  <11.8, 11.35, 3.15>
  }
  torus { // Triventana9
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.2, 1.2, 0.2>
    translate  <11.8, 11.35, 2.15>
  }
  translate  <-31.35, 1.95, 0.0>
}
#declare Conoedificio2 = union {
  cone { // Edificio_cono2
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Edificio_cristal
    }
    scale <4.0, 4.0, 7.0>
    translate  <11.85, 11.35, -0.2>
  }
  torus { // Triventana10
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <2.0, 2.0, 0.2>
    translate  <11.8, 11.35, 6.15>
  }
  torus { // Triventana11
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.8, 1.8, 0.2>
    translate  <11.8, 11.35, 5.15>
  }
  torus { // Triventana12
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.6, 1.6, 0.2>
    translate  <11.8, 11.35, 4.15>
  }
  torus { // Triventana13
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.4, 1.4, 0.2>
    translate  <11.8, 11.35, 3.15>
  }
  torus { // Triventana14
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.2, 1.2, 0.2>
    translate  <11.8, 11.35, 2.15>
  }
  translate  <-28.6, -9.75, 0.0>
}
#declare Conoedificio3 = union {
  cone { // Edificio_cono3
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Edificio_cristal
    }
    scale <4.0, 4.0, 7.0>
    translate  <11.85, 11.35, -0.2>
  }
  torus { // Triventana15
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <2.0, 2.0, 0.2>
    translate  <11.8, 11.35, 6.15>
  }
  torus { // Triventana16
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.8, 1.8, 0.2>
    translate  <11.8, 11.35, 5.15>
  }
  torus { // Triventana17
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.6, 1.6, 0.2>
    translate  <11.8, 11.35, 4.15>
  }
  torus { // Triventana18
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.4, 1.4, 0.2>
    translate  <11.8, 11.35, 3.15>
  }
  torus { // Triventana19
    1.5, 0.5  rotate -x*90
    texture {
      Azul_ventanas
    }
    scale <1.2, 1.2, 0.2>
    translate  <11.8, 11.35, 2.15>
  }
  translate  <5.6, 12.2, 0.0>
}
#declare Carroceria = union {
  superellipsoid { // Pasajeros
    <0.1, 0.1>
    scale <1.7, 0.7, 1.0>
    translate  <1.7, 0.0, -0.25>
  }
  superellipsoid { // Hacia_helice
    <0.1, 0.1>
    scale <1.0, 0.7, 0.2>
    translate  <1.0, 0.0, 0.9>
  }
  superellipsoid { // Cola
    <1.0, 0.1>
    scale <0.2, 0.2, 1.0>
    rotate <0.0, 90.0, 0.0>
    translate  <4.2, 0.0, 0.5>
  }
  superellipsoid { // Cola1
    <2.0, 2.0>
    scale <0.5, 0.1, 0.5>
    rotate <0.0, 90.0, 0.0>
    translate  <5.15, 0.0, 0.55>
  }
  texture {
    Metal_oscuro
  }
}
#declare Helices = union {
  box { // Helice
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Metalico
    }
    scale <0.1, 2.5, 0.005>
    rotate <0.0, 0.0, -30.0>
    translate  <0.95, -0.05, 1.1>
  }
  box { // Helice1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Metalico
    }
    scale <0.1, 2.5, 0.005>
    rotate <0.0, 0.0, -160.0>
    translate  <0.95, -0.05, 1.1>
  }
}
#declare Posarse = union {
  superellipsoid { // Posa
    <1.0, 0.1>
    scale <0.15, 0.15, 2.5>
    rotate -90.0*y
    translate  <1.95, -0.7, -1.35>
  }
  superellipsoid { // Posa1
    <1.0, 0.1>
    scale <0.15, 0.15, 2.5>
    rotate -90.0*y
    translate  <1.95, 0.7, -1.3>
  }
  texture {
    Metal_oscuro
  }
}
#declare Helicoptero = union {
  sphere { // Cabina
    <0,0,0>,1
    texture {
      Azul_ventanas
    }
  }
  object { Carroceria }
  object { Helices }
  object { Posarse }
  scale 0.7
  rotate <15.0, -3.0, 25.0>
  translate  <5.75, 0.0, 9.9>
}
#declare Ciudad = union {
  superellipsoid { // Edificio_raro
    <0.1, 1.0>
    texture {
      Metalico
    }
    scale 2.0
    translate  <15.5, 2.7, 2.65>
  }
  superellipsoid { // Edificio_raro1
    <0.1, 1.0>
    texture {
      Metalico
    }
    scale 2.0
    translate  <23.0, 16.35, 2.65>
  }
  superellipsoid { // Edificio_raro2
    <0.1, 1.0>
    texture {
      Metalico
    }
    scale 2.0
    translate  <-11.45, -4.05, 2.65>
  }
  object { Capsula_entera }
  object { Capsula_enter1 }
  object { Capsula_enter2 }
  object { Capsula_enter3 }
  object { Capsula_enter4 }
  object { Capsula_enter5 }
  object { Edificio_entero }
  object { Edificio_ente1 }
  object { Edificio_ente2 }
  object { Edificio_ente3 }
  object { Edificio_ente4 }
  object { rascacielos_all }
  object { rascacielos_a1 }
  object { Conoedificio }
  object { Conoedificio1 }
  object { Conoedificio2 }
  object { Conoedificio3 }
  box { // Asfalto
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Marron_arena
    }
    scale <40.0, 40.0, 0.005>
    translate  <1.7, 10.7, 0.71>
  }
  object { Helicoptero }
}
union { // Fadao_y_cia
  object { Fadao }
  object { Ciudad }
}
