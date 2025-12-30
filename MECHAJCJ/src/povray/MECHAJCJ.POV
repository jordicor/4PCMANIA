camera {  //  Camera Camara
  location  <-20.000, -25.000, -4.000>
  direction <0.0,     0.0,  2.5899>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <-1.625, -1.666, -1.820>
}

light_source {   // Luz
  <-13.000, -43.000, 40.000>
  color rgb <1.000, 1.000, 1.000>
}

#include "mechajcj.inc"

box { // Fondo1
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Blue_Sky3
    scale 2.0
  translate <-1.000000, -1.000000, -1.000000>
  }
  scale <500.0, 50.0, 1.0>
  rotate -90.0*x
  translate  <-0.8, 96.6, 44.24>
}


//
// Include file contains 'Eso'
//
#include "mechajcj.in1"
#declare Eso = object {
  Eso_Raw
  texture {
    Gold_Metal1
  }
  rotate 90.0*x
}
//
// Include file contains 'Eso_pispo1'
//
#include "mechajcj.in2"
#declare Eso_pispo1 = object {
  Eso_pispo1_Raw
  texture {
    Gris
  }
  scale <0.9, 1.0, 1.0>
  rotate 45.0*y
  translate  <0.09, 1.08, 0.05345>
}
#declare Brazo1 = union {
  object { Eso }
  object { Eso_pispo1 }
}
//
// Include file contains 'Eso_pispo2'
//
#include "mechajcj.in3"
#declare Eso_pispo2 = object {
  Eso_pispo2_Raw
  texture {
    Gris
  }
  scale <0.9, 1.0, 1.0>
  rotate -45.0*y
  translate  <-3.05, 1.08, -0.02>
}
//
// Include file contains 'Eso1'
//
#include "mechajcj.in4"
#declare Eso1 = object {
  Eso1_Raw
  texture {
    Gold_Metal1
  }
  rotate 90.0*x
  translate  -3.05*x
}
#declare Brazo2 = union {
  object { Eso_pispo2 }
  object { Eso1 }
}
//
// Include file contains 'Patas1'
//
#include "mechajcj.in5"
#declare Patas1 = object {
  Patas1_Raw
  texture {
    Chrome_Metal2
  }
  scale 1.2
  rotate <15.0, -25.0, 0.0>
  translate  <2.87, 1.6737, -3.82907>
}
//
// Include file contains 'Patas'
//
#include "mechajcj.in6"
#declare Patas = object {
  Patas_Raw
  texture {
    Chrome_Metal2
  }
  scale <1.0, 1.0, 0.7>
  rotate 45.0*y
  translate  <0.65, 1.0, -2.5>
}
#declare Pierna_entera = union {
  object { Patas1 }
  superellipsoid { // Bola
    <1.0, 1.0>
    texture {
      Chrome_Textur1
    }
    scale 0.8
    translate  <-0.5, 1.0, -3.7>
  }
  object { Patas }
  superellipsoid { // Bola2
    <1.0, 1.0>
    texture {
      Chrome_Textur1
    }
    scale 0.8
    translate  <1.8, 1.0, -1.55>
  }
  rotate -30.0*x
  translate  <0.144793, 2.016571, 0.660771>
}
//
// Include file contains 'Patas2'
//
#include "mechajcj.in7"
#declare Patas2 = object {
  Patas2_Raw
  texture {
    Chrome_Metal2
  }
  scale 1.2
  rotate <15.0, -25.0, 0.0>
  translate  <2.87, 1.70622, -3.792437>
}
//
// Include file contains 'Patas3'
//
#include "mechajcj.in8"
#declare Patas3 = object {
  Patas3_Raw
  texture {
    Chrome_Metal2
  }
  scale <1.0, 1.0, 0.7>
  rotate 45.0*y
  translate  <0.65, 1.0, -2.5>
}
#declare Pierna_entera1 = union {
  object { Patas2 }
  superellipsoid { // Bola1
    <1.0, 1.0>
    texture {
      Chrome_Textur1
    }
    scale 0.8
    translate  <-0.5, 1.0, -3.7>
  }
  object { Patas3 }
  superellipsoid { // Bola3
    <1.0, 1.0>
    texture {
      Chrome_Textur1
    }
    scale 0.8
    translate  <1.8, 1.0, -1.55>
  }
  rotate <-30.0, 0.0, 180.0>
  translate  <-2.7, 0.030886, 0.640251>
}
//
// Include file contains 'Cuerpo'
//
#include "mechajcj.in9"
#declare Cuerpo = object {
  Cuerpo_Raw
  texture {
    Rojo
  }
  scale <1.0, 0.5, 1.0>
  translate  <-1.46, 1.02, -0.05>
}
//
// Include file contains 'Cuerpo2'
//
#include "mechajcj.i10"
#declare Cuerpo2 = object {
  Cuerpo2_Raw
  texture {
    negro
  }
  scale <0.65, 0.3, 0.7>
  translate  <-1.45, 1.0, -1.95>
}
#declare Cuerpo_entero = union {
  object { Cuerpo }
  object { Cuerpo2 }
}
// Include contains 'Ojo'
#include "mechajcj.i11"

#declare Ojo = object {
  Ojo_Raw
  texture {
    Rojo1
  }
  scale <0.2, 0.2, 0.001>
  rotate <-124.43, 24.219999, -15.88>
  translate  <-1.672215, 0.136454, 1.324492>
}
// Include contains 'Ojo1'
#include "mechajcj.i12"

#declare Ojo1 = object {
  Ojo1_Raw
  texture {
    Rojo1
  }
  scale <0.2, 0.2, 0.001>
  rotate <-54.421001, 22.41852, -164.085342>
  translate  <-1.087432, 0.140069, 1.311041>
}
//
// Include file contains 'Cabeza'
//
#include "mechajcj.i13"
#declare Cabeza = object {
  Cabeza_Raw
  texture {
    negro
  }
  scale <0.7, 0.5, 0.7>
  translate  <-1.4, 1.0, 1.0>
}
#declare Cabeza_entera = union {
  object { Ojo }
  object { Ojo1 }
  object { Cabeza }
}
union { // Mecha
  object { Brazo1 }
  object { Brazo2 }
  object { Pierna_entera }
  object { Pierna_entera1 }
  object { Cuerpo_entero }
  object { Cabeza_entera }
}


box { // Fondo
  <-1, -1, -1>, <1, 1, 1>
  texture {
    DMFDarkOak1
    scale 2.0
  translate <-1.000000, -1.000000, -1.000000>
  }
  scale <100.0, 100.0, 1.0>
  translate  <-0.8, 0.0, -6.6>
}
