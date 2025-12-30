#include "colors.inc"

// *******  C A M A R A  ********

camera {  //  Camera Camera01
  location  <1.000, -33.000, -2.900>
  direction <0.0,     0.0,  2.4880>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, -0.200, -0.800>
}

// *******  L U C E S *******
light_source {   <-12.200, -58.100, 42.400> Gray35
}


// ********  T E X T U R A S  *******
//

#include "vela.inc"


// ********  O B J E T O S   *******

#declare Vela = union {
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-0.917846, -0.331721, -0.509690>, <-0.869923, -0.405597, -0.615456>, <-0.550000, -1.000000, 0.000000>, <0.000000, -1.013692, -0.047923>,
      <-1.000000, 0.000000, 0.500000>, <-1.000000, -0.550000, 0.500000>, <-0.550000, -1.000000, 0.500000>, <0.000000, -1.000000, 0.500000>,
      <-1.246461, -0.167731, 0.335924>, <-0.958923, -0.550000, 0.993154>, <-0.550000, -1.000000, 1.000000>, <0.000000, -1.000000, 1.000000>,
      <-1.071885, -0.013692, 1.318577>, <-1.000000, -0.515769, 1.226154>, <-0.591077, -1.095846, 1.034462>, <-0.020538, -1.068461, 1.092654>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.000000, -1.013692, -0.047923>, <0.550000, -1.027385, -0.095846>, <1.000000, -0.550000, 0.000000>, <1.000000, 0.000000, 0.000000>,
      <0.000000, -1.000000, 0.500000>, <0.550000, -1.000000, 0.500000>, <1.000000, -0.550000, 0.500000>, <1.000000, 0.000000, 0.500000>,
      <0.000000, -1.000000, 1.000000>, <0.550000, -1.000000, 1.000000>, <0.945231, -0.550000, 0.986308>, <0.952077, 0.000000, 1.174577>,
      <-0.020538, -1.068461, 1.092654>, <0.550000, -1.041077, 1.150847>, <1.239615, -0.550000, 0.685309>, <1.253307, 0.000000, 0.842770>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <1.000000, 0.000000, 0.000000>, <1.000000, 0.550000, 0.000000>, <0.550000, 1.000000, 0.000000>, <-0.133500, 0.965769, -0.164308>,
      <1.000000, 0.000000, 0.500000>, <1.000000, 0.550000, 0.500000>, <0.550000, 1.000000, 0.500000>, <0.000000, 1.000000, 0.500000>,
      <0.952077, 0.000000, 1.174577>, <0.958923, 0.550000, 1.362846>, <0.741692, 1.000000, -0.601998>, <0.099269, 1.000000, 0.195578>,
      <1.253307, 0.000000, 0.842770>, <1.267000, 0.550000, 1.000231>, <0.556846, 1.000000, 1.534231>, <-0.003423, 1.000000, 1.421269>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-0.133500, 0.965769, -0.164308>, <-0.817000, 0.931539, -0.328615>, <-0.965769, -0.257845, -0.403923>, <-0.917846, -0.331721, -0.509690>,
      <0.000000, 1.000000, 0.500000>, <-0.550000, 1.000000, 0.500000>, <-1.000000, 0.550000, 0.500000>, <-1.000000, 0.000000, 0.500000>,
      <0.099269, 1.000000, 0.195578>, <-0.543154, 1.000000, 0.993154>, <-1.533999, 0.214539, -0.321306>, <-1.246461, -0.167731, 0.335924>,
      <-0.003423, 1.000000, 1.421269>, <-0.563692, 1.000000, 1.308308>, <-1.143769, 0.488385, 1.411000>, <-1.071885, -0.013692, 1.318577>
    }
  }
  texture {
    Blanco
  }
  scale <0.5, 0.5, 1.3>
  translate  <-3.5, -3.8, -4.6>
}

//
// Include file contains 'Soporte_vela'
//
#include "vela.in1"
#declare Soporte_vela = object {
  Soporte_vela_Raw
  texture {
    Brass_Texture1
  }
  translate  <-3.5, -3.8, -5.4>
}

//
// Include file contains 'Alrededor_vela'
//
#include "vela.in2"
#declare Alrededor_vela = object {
  Alrededor_vela_Raw
   pigment { color rgbt <1, 1, 1, 1> }
   halo {
     emitting
     spherical_mapping
     linear
     color_map {
       [ 0 color rgbt <1, 0, 0, -0.5> ]
       [ 1 color rgbt <1, 1, 0, -1.0> ]
     }
     samples 10
   }
   scale <0.5, 0.5, 0.7>
   translate  <-3.5, -3.8, -1.9>
   hollow
}

//
// Include file contains 'Alrededor_vela2'
//
#include "vela.in3"
#declare Alrededor_vela2 = object {
  Alrededor_vela2_Raw
  pigment { color rgbt <1, 1, 1, 1> }
  halo {
     emitting
     spherical_mapping
     linear
     colour_map {
        [ 0 color rgbt <1, 0, 0,-0.3> ]
        [ 1 color rgbt <1, 0.1, 0,-0.1> ]
     }
     samples 10
  }
  scale <0.2, 0.2, 0.3>
  translate  <-3.5, -3.8, -2.5>
  hollow
}

#declare Vela_entera = union {
  cylinder { // Mecha_vela
    <0,0,1>, <0,0,0>, 1
    texture {
      DMFLightOak1
    }
    scale <0.05, 0.05, 0.8>
    translate  <-3.5, -3.8, -3.4>
  }
  object { Vela }
  object { Soporte_vela }
  object { Alrededor_vela }
  object { Alrededor_vela2 }
  cylinder { // Soporte_mecha
    <0,0,1>, <0,0,0>, 1
    texture {
      Blanco
    }
    scale 0.5
    translate  <-3.5, -3.8, -3.8>
  }
}
//
// Include file contains 'Tronco'
//
#include "vela.in4"
#declare Tronco = object {
  Tronco_Raw
  texture {
    Verde
  }
  scale <1.0, 0.9, 1.0>
  translate  <0.0, 0.9, -2.7>
}
//
// Include file contains 'Hacia_brazo'
//
#include "vela.in5"
#declare Hacia_brazo = object {
  Hacia_brazo_Raw
  texture {
    Verde
  }
  scale <0.4, 0.4, 0.6>
  rotate <35.62735, -15.932817, -11.541609>
  translate  <3.0, 1.2, -3.6>
}
//
// Include file contains 'AnteBrazo1'
//
#include "vela.in6"
#declare AnteBrazo1 = object {
  AnteBrazo1_Raw
  texture {
    Carne
  }
  scale <0.4, 0.4, 0.7>
  rotate <70.0, 0.0, 0.0>
  translate  <3.9, 3.9, -5.9>
}
//
// Include file contains 'Ddo_chiqui'
//
#include "vela.in7"
#declare Ddo_chiqui = object {
  Ddo_chiqui_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <5.2, 0.0, -9.7>
}
//
// Include file contains 'Mediano'
//
#include "vela.in8"
#declare Mediano = object {
  Mediano_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.93, 0.0, -9.72>
}
//
// Include file contains 'Ddo_gordo'
//
#include "vela.in9"
#declare Ddo_gordo = object {
  Ddo_gordo_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <-180.0, -25.0, -180.0>
  translate  <4.2, 0.0, -9.3>
}
//
// Include file contains 'Ddo_indice'
//
#include "vela.i10"
#declare Ddo_indice = object {
  Ddo_indice_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.4, 0.0, -9.69>
}
//
// Include file contains 'Ddo_largo'
//
#include "vela.i11"
#declare Ddo_largo = object {
  Ddo_largo_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.66, 0.0, -9.74>
}
//
// Include file contains 'Hacia_dedos1'
//
#include "vela.i12"
#declare Hacia_dedos1 = object {
  Hacia_dedos1_Raw
  texture {
    Carne
  }
  scale <0.3, 0.15, 0.5>
  translate  <4.8, -0.1, -9.4>
}
#declare Mano = union {
  object { Ddo_chiqui }
  object { Mediano }
  object { Ddo_gordo }
  object { Ddo_indice }
  object { Ddo_largo }
  object { Hacia_dedos1 }
  rotate <70.0, 0.0, 0.0>
  translate  <-0.9, -1.8, -3.6>
}
#declare Brazo = union {
  object { Hacia_brazo }
  object { AnteBrazo1 }
  object { Mano }
  translate  <0.3, 0.2, 0.2>
}
//
// Include file contains 'Hacia_brazo2'
//
#include "vela.i13"
#declare Hacia_brazo2 = object {
  Hacia_brazo2_Raw
  texture {
    Verde
  }
  scale <0.4, 0.4, 0.6>
  rotate <-41.753078, 22.419054, -29.140085>
  translate  <-3.6, 0.8, -3.1>
}
//
// Include file contains 'AnteBrazo'
//
#include "vela.i14"
#declare AnteBrazo = object {
  AnteBrazo_Raw
  texture {
    Carne
  }
  scale <0.4, 0.4, 0.7>
  rotate <34.868328, -28.799944, -7.055493>
  translate  <-4.1, 0.5, -5.4>
}
//
// Include file contains 'Ddo_chiqui1'
//
#include "vela.i15"
#declare Ddo_chiqui1 = object {
  Ddo_chiqui1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-150.077942, -0.859419, -178.206345>
  translate  <-4.6, -0.1, -9.7>
}
//
// Include file contains 'Mediano1'
//
#include "vela.i16"
#declare Mediano1 = object {
  Mediano1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-150.065231, -0.814009, -178.377533>
  translate  <-4.4, -0.1, -9.6>
}
//
// Include file contains 'Ddo_largo1'
//
#include "vela.i17"
#declare Ddo_largo1 = object {
  Ddo_largo1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.24>
  rotate <-150.055679, -0.625184, -178.458984>
  translate  <-4.2, -0.1, -9.7>
}
//
// Include file contains 'Ddo_indice1'
//
#include "vela.i18"
#declare Ddo_indice1 = object {
  Ddo_indice1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.19>
  rotate <-150.085831, -0.885655, -178.10733>
  translate  <-4.0, -0.1, -9.6>
}
//
// Include file contains 'Ddo_gordo1'
//
#include "vela.i19"
#declare Ddo_gordo1 = object {
  Ddo_gordo1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <180.0, 25.0, 180.0>
  translate  <-3.9, -0.4, -9.6>
}
//
// Include file contains 'Hacia_dedos2'
//
#include "vela.i20"
#declare Hacia_dedos2 = object {
  Hacia_dedos2_Raw
  texture {
    Carne
  }
  scale <0.3, 0.2, 0.5>
  translate  <-4.3, -0.1, -9.3>
}
#declare Mano1 = union {
  object { Ddo_chiqui1 }
  object { Mediano1 }
  object { Ddo_largo1 }
  object { Ddo_indice1 }
  object { Ddo_gordo1 }
  object { Hacia_dedos2 }
  rotate <-49.370571, -44.660751, 98.05909>
  translate  <-9.3, 0.2, -0.4>
}
#declare Brazo2 = union {
  object { Hacia_brazo2 }
  object { AnteBrazo }
  object { Mano1 }
  rotate <50.0, 0.0, 15.0>
  translate  <0.6, -0.9, -1.9>
}
#declare Cuerpo = union {
  object { Tronco }
  object { Brazo }
  object { Brazo2 }
}
//
// Include file contains 'Hacia_antepierna'
//
#include "vela.i21"
#declare Hacia_antepierna = object {
  Hacia_antepierna_Raw
  texture {
    Tejanos
  }
  scale <1.1, 1.0, 0.9>
  translate  <0.0, 1.0, -8.0>
}
//
// Include file contains 'Cara1'
//
#include "vela.i22"
#declare Cara1 = object {
  Cara1_Raw
  texture {
    Carne2
  }
  rotate 180.0*x
  translate  <0.0, 0.2, 3.4>
}
//
// Include file contains 'Oreja3'
//
#include "vela.i23"
#declare Oreja3 = object {
  Oreja3_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate <105.0, 0.0, -85.0>
  translate  <-2.3, 0.2, 1.7>
}
//
// Include file contains 'Oreja4'
//
#include "vela.i24"
#declare Oreja4 = object {
  Oreja4_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate <105.0, 0.0, 85.0>
  translate  <2.3, 0.2, 1.7>
}
//
// Include file contains 'Pelo1'
//
#include "vela.i25"
#declare Pelo1 = object {
  Pelo1_Raw
  texture {
    Marron1
  }
  translate  <0.0, 0.2, 2.6>
}
//
// Include file contains 'Ceja3'
//
#include "vela.i26"
#declare Ceja3 = object {
  Ceja3_Raw
  texture {
    Negro1
  }
  scale 0.2
  rotate <0.0, 10.0, 0.0>
  translate  <-1.2, 2.2, 2.3>
}
//
// Include file contains 'Ceja4'
//
#include "vela.i27"
#declare Ceja4 = object {
  Ceja4_Raw
  texture {
    Negro1
  }
  scale 0.2
  rotate <0.0, -10.0, 0.0>
  translate  <1.0, 2.2, 2.3>
}
//
// Include file contains 'Nariz1'
//
#include "vela.i28"
#declare Nariz1 = object {
  Nariz1_Raw
  texture {
    Carne2
  }
  scale 0.3
  rotate -5.0*x
  translate  <0.0, 2.1, 0.8>
}
//
// Include file contains 'Cuello1'
//
#include "vela.i29"
#declare Cuello1 = object {
  Cuello1_Raw
  texture {
    Carne2
  }
  scale <0.5, 0.5, 0.7>
  translate  <0.0, -0.2, -1.9>
}
#declare Ojos1 = union {
  plane { // Ojo2
    z,0
    texture {
      Carne3
      scale <2.0, 2.0, 1.0>
      rotate 90.0*z
  translate <1.000000, -1.000000, 0.000000>
    }
    no_shadow
    scale <0.07, 0.12, 0.15>
    rotate <10.0, 80.0, 170.0>
    translate  <3.457, -2.35, 2.05>
  }
  plane { // Ojo3
    z,0
    texture {
      Carne3
      scale <2.0, 2.0, 1.0>
      rotate 90.0*z
  translate <1.000000, -1.000000, 0.000000>
    }
    no_shadow
    scale <0.07, 0.12, 0.15>
    rotate <169.0, 80.0, -170.0>
    translate  <3.457, -1.65, 2.05>
  }
  scale 3.0
  rotate <0.0, 0.0, 90.0>
  translate  <-6.1, -8.0, -4.2>
}
#declare Cabeza1 = union {
  object { Cara1 }
  object { Oreja3 }
  object { Oreja4 }
  object { Pelo1 }
  object { Ceja3 }
  object { Ceja4 }
  object { Nariz1 }
  object { Cuello1 }
  object { Ojos1 }
  box { // Boca
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro1
    }
    no_shadow
    scale <0.428571, 0.142857, 0.071429>
    rotate <34.367336, -14.123822, -174.896301>
    translate  <-0.057143, 1.828572, 0.228571>
  }
  translate  <0.2, 1.1, 0.2>
}
#declare Persona = union {
  object { Cuerpo }
  object { Hacia_antepierna }
  object { Cabeza1 }
  scale 0.7
  rotate 180.0*z
  translate  <0.8, 4.5, -0.6>
}
//
// Include file contains 'Posador'
//
#include "vela.i30"
#declare Posador = object {
  Posador_Raw
  texture {
    EMBWood2
  }
  scale <6.5, 6.5, 2.0>
  translate  <9.274553, 19.917513, -9.198097>
}
// Include contains 'Suelo_mesa'
#include "vela.i31"

#declare Suelo_mesa = object {
  Suelo_mesa_Raw
  texture {
    EMBWood2
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, 135.0>
  translate  <6.42863, 22.37598, -18.904915>
}
// Include contains 'Suelo_mesa1'
#include "vela.i32"

#declare Suelo_mesa1 = object {
  Suelo_mesa1_Raw
  texture {
    EMBWood2
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, -135.0>
  translate  <6.948455, 17.059876, -18.904915>
}
// Include contains 'Suelo_mesa2'
#include "vela.i33"

#declare Suelo_mesa2 = object {
  Suelo_mesa2_Raw
  texture {
    EMBWood2
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, -45.0>
  translate  <12.133123, 17.589592, -18.904915>
}
// Include contains 'Suelo_mesa3'
#include "vela.i34"

#declare Suelo_mesa3 = object {
  Suelo_mesa3_Raw
  texture {
    EMBWood2
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, 45.0>
  translate  <11.690003, 22.77485, -18.904915>
}
#declare Mesa = union {
  object { Posador }
  cylinder { // Centro
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <1.0, 1.0, 11.0>
    translate  <9.267117, 19.938315, -19.878675>
  }
  box { // Tabla1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      EMBWood2
    }
    scale <2.0, 0.2, 5.5>
    rotate -44.678963*z
    translate  <7.862827, 21.362113, -14.377611>
  }
  box { // Tabla2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      EMBWood2
    }
    scale <2.0, 0.2, 5.5>
    rotate 45.0*z
    translate  <7.85099, 18.509952, -14.377611>
  }
  box { // Tabla3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      EMBWood2
    }
    scale <2.0, 0.2, 5.5>
    rotate 135.0*z
    translate  <10.69082, 18.506755, -14.377611>
  }
  box { // Tabla4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      EMBWood2
    }
    scale <2.0, 0.2, 5.5>
    rotate -135.0*z
    translate  <10.707279, 21.322381, -14.377611>
  }
  cylinder { // Lado_tabla
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.4, 0.4, 9.0>
    translate  <11.972114, 22.582592, -17.867717>
  }
  cylinder { // Lado_tabla1
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.4, 0.4, 9.0>
    translate  <6.584432, 22.601608, -17.893172>
  }
  cylinder { // Lado_tabla2
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.4, 0.4, 9.0>
    translate  <11.964523, 17.231347, -17.867717>
  }
  cylinder { // Lado_tabla3
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.4, 0.4, 9.0>
    translate  <6.578216, 17.237018, -17.893172>
  }
  object { Suelo_mesa }
  object { Suelo_mesa1 }
  object { Suelo_mesa2 }
  object { Suelo_mesa3 }
  scale 0.9
  rotate 20.0*z
  translate  <-2.0, -27.7, 2.0>
}
#declare Cadena = union {
  sphere { // Sphere13
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.663256, 0.0, 3.980478>
  }
  sphere { // Sphere12
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.693384, 0.0, 4.010606>
  }
  sphere { // Sphere11
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.723512, 0.0, 4.028683>
  }
  sphere { // Sphere10
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.661251, 0.0, 3.671143>
  }
  sphere { // Sphere9
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.645179, 0.0, 3.944324>
  }
  sphere { // Sphere8
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.654356, 0.0, 3.810633>
  }
  sphere { // Sphere7
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.65723, 0.0, 3.763556>
  }
  sphere { // Sphere6
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.651205, 0.0, 3.907228>
  }
  sphere { // Sphere5
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.654356, 0.0, 3.85893>
  }
  sphere { // Sphere003
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.651205, 0.0, 3.907228>
  }
  sphere { // Sphere14
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.667278, 0.0, 3.621919>
  }
  sphere { // Sphere15
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.653716, 0.0, 3.580722>
  }
  sphere { // Sphere16
    <0,0,0>,1
    texture {
      Chrome_Metal2
    }
    scale 0.03
    translate  <0.651205, 0.0, 3.721376>
  }
  cylinder { // Hacia_cadena
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Metal2
    }
    scale <0.051786, 0.1, 0.087947>
    rotate -90.0*y
    translate  <0.830251, 0.0, 4.029664>
  }
  cylinder { // Tirar_cadena
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Metal1
    }
    scale <0.03811, 0.037249, 0.200412>
    translate  <0.653357, -0.001603, 3.374219>
  }
  scale 1.428571
  rotate <0.0, 0.0, 0.0>
  translate  <4.381306, -6.441521, -3.167333>
}
#declare Lamparita = union {
  cylinder { // Cylndr001
    <0,0,1>, <0,0,0>, 1
    texture {
      DMFWood6
    }
    scale <1.130241, 1.0, 0.587392>
    translate  <5.730601, -6.464185, 0.275072>
  }
  box { // Cube003
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <0.479036, 0.587392, 0.3415>
    translate  <5.730601, -6.464185, 0.977341>
  }
  cylinder { // Hacia_bombilla
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Metal2
    }
    scale <0.218554, 0.174785, 1.412608>
    translate  <5.730601, -6.464185, 1.230528>
  }
  cone { // Cone002
    <0,0,0>, 0.0, <0,0,1>, 1.0
    open
    texture {
      Apocalypse1
    }
    scale 1.428571
    rotate <180.0, 0.0, 0.0>
    translate  <5.8, -6.3, 3.8>
  }
  sphere { // Sphere002
    <0,0,0>,1
    texture {
      Texture02
    }
    scale 0.285714
    rotate <0.0, 0.0, 0.0>
    translate  <5.734736, -6.477333, 2.765718>
  }
  object { Cadena }
  scale <0.75, 0.75, 0.6>
  rotate 0.0*z
  translate  <-3.8, 5.1, 2.68>
}
// Include contains 'Libro10'
#include "vela.i35"

#declare Libro10 = object {
  Libro10_Raw
  texture {
    Apocalypse1
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-1.05, 0.7, 3.68>
}
// Include contains 'Libro9'
#include "vela.i36"

#declare Libro9 = object {
  Libro9_Raw
  texture {
    Tejanos
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-1.55, 0.7, 3.68>
}
// Include contains 'Libro8'
#include "vela.i37"

#declare Libro8 = object {
  Libro8_Raw
  texture {
    Verde
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-2.05, 0.7, 3.68>
}
// Include contains 'Libro7'
#include "vela.i38"

#declare Libro7 = object {
  Libro7_Raw
  texture {
    DMFWood7
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-2.55, 0.7, 3.68>
}
// Include contains 'Libro6'
#include "vela.i39"

#declare Libro6 = object {
  Libro6_Raw
  texture {
    DMFWood7
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-3.05, 0.7, 3.68>
}
// Include contains 'Libro5'
#include "vela.i40"

#declare Libro5 = object {
  Libro5_Raw
  texture {
    Marron1
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-3.55, 0.7, 3.68>
}
// Include contains 'Libro4'
#include "vela.i41"

#declare Libro4 = object {
  Libro4_Raw
  texture {
    Marron1
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-4.05, 0.7, 3.68>
}
// Include contains 'Libro3'
#include "vela.i42"

#declare Libro3 = object {
  Libro3_Raw
  texture {
    Negro1
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-4.55, 0.7, 3.68>
}
// Include contains 'Libro2'
#include "vela.i43"

#declare Libro2 = object {
  Libro2_Raw
  texture {
    DMFWood7
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-5.05, 0.7, 3.68>
}
// Include contains 'Libro1'
#include "vela.i44"

#declare Libro1 = object {
  Libro1_Raw
  texture {
    DMFWood7
  }
  scale <0.5, 0.8, 1.5>
  rotate <-90.0, 0.0, 180.0>
  translate  <-5.55, 0.7, 3.68>
}
#declare Pomo_y_puerta = union {
  box { // Caja_armario6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <11.6, 0.2, 5.0>
    rotate -180.0*z
    translate  <2.9, 27.600001, -1.525>
  }
  torus { // Pomo
    1.5, 0.5  rotate -x*90
    texture {
      Chrome_Metal1
    }
    scale 0.5
    rotate <0.0, 0.0, 0.0>
    translate  <2.9, 27.5, 2.5>
  }
  scale <0.5, 0.5, 0.4>
  rotate <0.0, 0.0, 180.0>
  translate  <1.45, 16.8, 1.24>
}
#declare Pomo_y_puerta1 = union {
  box { // Caja_armario7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <11.6, 0.2, 5.0>
    rotate -180.0*z
    translate  <2.9, 27.600001, -1.525>
  }
  torus { // Pomo1
    1.5, 0.5  rotate -x*90
    texture {
      Chrome_Metal1
    }
    scale 0.5
    rotate <0.0, 0.0, 0.0>
    translate  <2.9, 27.5, 2.5>
  }
  scale <0.145, 0.5, 0.55>
  rotate <0.0, -90.0, 180.0>
  translate  <-2.0, 16.8, -3.48>
}
#declare Pomo_y_puerta2 = union {
  box { // Caja_armario8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <11.6, 0.2, 5.0>
    rotate -180.0*z
    translate  <2.9, 27.600001, -1.525>
  }
  torus { // Pomo2
    1.5, 0.5  rotate -x*90
    texture {
      Chrome_Metal1
    }
    scale 0.5
    rotate <0.0, 0.0, 0.0>
    translate  <2.8, 27.7, 2.5>
  }
  scale <0.145, 0.5, 0.55>
  rotate <0.0, -90.0, 0.0>
  translate  <2.0, -10.8, -3.48>
}
//
// Include file contains 'Espejos'
//
#include "vela.i45"
#declare Espejos = object {
  Espejos_Raw
  texture {
    Para_espejos
  }
  scale <1.4, 1.4, 0.15>
  rotate <-6.443195, -7.98493, 39.109982>
  translate  <-0.230937, -0.076, 0.715327>
}
#declare Ovni1 = union {
  torus { // Circulo_medio1
    1.5, 0.5  rotate -x*90
    texture {
      Peel1
    }
    scale <2.2, 1.9, 0.6>
    rotate <0.348668, -9.578864, 3.112406>
    translate  <-0.1, -0.1, 0.2>
  }
  sphere { // Centro_de_ovn5
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale <3.6, 3.5, 0.8>
    rotate <-0.536802, -9.976617, 5.065043>
    translate  <-0.1, -0.1, 0.2>
  }
  object { Espejos }
  torus { // Circulo_medio2
    1.5, 0.5  rotate -x*90
    texture {
      Amarillo1
    }
    scale <2.0, 1.6, 0.001>
    rotate <0.348668, -9.578864, 3.112406>
    translate  <-0.1, -0.1, -0.1>
  }
  no_shadow
  scale <0.39784, 0.549239, 0.322183>
  rotate <4.087216, 7.998167, -179.119553>
  translate  <3.4, 1.15, 3.72>
}
#declare Armario1 = union {
  box { // Caja_armario1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <5.8, 0.1, 5.8>
    translate  <0.0, -0.9, 1.05>
  }
  box { // Caja_armario2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <5.8, 0.1, 2.0>
    rotate -90.0*x
    translate  <0.0, 1.0, 6.75>
  }
  box { // Caja_armario3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <5.8, 0.1, 2.0>
    rotate <0.0, -90.0, -90.0>
    translate  <5.7, 1.0, 1.05>
  }
  box { // Caja_armario4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <5.8, 0.1, 2.0>
    rotate <0.0, -90.0, -90.0>
    translate  <-5.7, 1.0, 1.05>
  }
  box { // Caja_armario5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood4
    }
    scale <5.8, 0.1, 2.0>
    rotate -90.0*x
    translate  <0.0, 1.0, 2.75>
  }
  object { Lamparita }
  object { Libro10 }
  object { Libro9 }
  object { Libro8 }
  object { Libro7 }
  object { Libro6 }
  object { Libro5 }
  object { Libro4 }
  object { Libro3 }
  object { Libro2 }
  object { Libro1 }
  object { Pomo_y_puerta }
  object { Pomo_y_puerta1 }
  object { Pomo_y_puerta2 }
  object { Ovni1 }
  scale <2.0, 2.0, 2.5>
  rotate -180.0*z
  translate  <-4.6, 33.600001, -3.1>
}
// Include contains 'Libro12'
#include "vela.i46"

#declare Libro12 = object {
  Libro12_Raw
  texture {
    DMFWood7
  }
  scale <0.2, 1.875, 2.0>
  rotate <-90.0, 0.0, 75.0>
  translate  <2.4, 0.6, -3.6>
}
// Include contains 'Libro13'
#include "vela.i47"

#declare Libro13 = object {
  Libro13_Raw
  texture {
    DMFWood7
  }
  scale <0.2, 1.875, 2.0>
  rotate <-90.0, 0.0, -85.0>
  translate  <2.4, 0.4, -3.6>
}
// Include contains 'Libro18'
#include "vela.i48"

#declare Libro18 = object {
  Libro18_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 75.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro19'
#include "vela.i49"

#declare Libro19 = object {
  Libro19_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 65.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro20'
#include "vela.i50"

#declare Libro20 = object {
  Libro20_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 70.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro21'
#include "vela.i51"

#declare Libro21 = object {
  Libro21_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 60.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro22'
#include "vela.i52"

#declare Libro22 = object {
  Libro22_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 55.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro23'
#include "vela.i53"

#declare Libro23 = object {
  Libro23_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 50.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro24'
#include "vela.i54"

#declare Libro24 = object {
  Libro24_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 45.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro25'
#include "vela.i55"

#declare Libro25 = object {
  Libro25_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 40.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro26'
#include "vela.i56"

#declare Libro26 = object {
  Libro26_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, 35.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro27'
#include "vela.i57"

#declare Libro27 = object {
  Libro27_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, -75.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro33'
#include "vela.i58"

#declare Libro33 = object {
  Libro33_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, -85.0>
  translate  <2.4, 0.65, -3.6>
}
// Include contains 'Libro34'
#include "vela.i59"

#declare Libro34 = object {
  Libro34_Raw
  texture {
    Blanco
  }
  scale <0.05, 1.875, 1.9>
  rotate <-90.0, 0.0, -80.0>
  translate  <2.4, 0.65, -3.6>
}
#declare Libro = union {
  object { Libro12 }
  object { Libro13 }
  object { Libro18 }
  object { Libro19 }
  object { Libro20 }
  object { Libro21 }
  object { Libro22 }
  object { Libro23 }
  object { Libro24 }
  object { Libro25 }
  object { Libro26 }
  object { Libro27 }
  cylinder { // Encuadernacion
    <0,0,1>, <0,0,0>, 1
    texture {
      DMFWood7
    }
    scale <0.1, 0.1, 3.83>
    rotate <-180.0, 0.0, 130.0>
    translate  <2.4, 0.4, -1.7>
  }
  object { Libro33 }
  object { Libro34 }
  rotate 75.0*z
  translate  <2.7, -2.1, 0.0>
}
union { // Todo
  object { Vela_entera }
  object { Persona }
  object { Mesa }
  object { Armario1 }
  object { Libro }
  box { // Habitacion
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Texture01
    }
    scale <50.0, 50.0, 40.0>
    translate  <0.0, -13.9, 24.1>
    hollow
  }
}


