#include "barlaura.inc"


camera {  //  Camera StdCam
  location  <-33.650, -202.400, 25.200>
  direction <0.0,     0.0,  1.8976>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <22.950, -90.100, 6.650>
}

light_source { <34.800, -51.750, 31.500> color rgb 1 }

light_source { // lampara
  <87.450, 15.450, 0.000>
  color rgb 1
  area_light <3.000, 0.000, 0.000>, <0.000, 7.000, 0.000>, 3, 3
  adaptive 1
  jitter
}

// Include contains 'pared_baja'
#include "barlaura.in1"

#declare pared_baja = object {
  pared_baja_Raw
  texture {
    Pared_del_bar
  }
  scale <85.300003, 85.5, 4.9>
  rotate 180.0*z
  translate  <26.45, -43.750001, -7.1>
}
#declare corta_pared = difference {
  object { pared_baja }
  box { // cortapared
    <-1, -1, -1>, <1, 1, 1>
    texture {
      transparente
    }
    scale <6.2, 10.0, 10.0>
    translate  <41.750001, 36.450001, -4.85>
  }
  scale <0.666667, 0.25, 1.428571>
  rotate <0.0, 0.0, -180.0>
  translate  <18.1, -24.9, 3.0>
}
#declare para_camara = difference {
  box { // Local
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Parte_blanca_de_pared
    }
    hollow
    scale <71.5, 96.349998, 21.0>
    rotate <0.0, 0.0, 180.0>
    translate  <39.52, -56.850003, 13.79>
  }
  box { // cortador
    <-1, -1, -1>, <1, 1, 1>
    texture {
      transparente
    }
    scale <80.0, 20.0, 30.0>
    translate  <38.000001, -165.100002, 14.35>
  }
  scale <0.769231, 0.212766, 1.425>
  rotate <0.0, 0.0, -180.0>
  translate  <30.000001, -26.595746, 3.0>
}
#declare Paredsuelotecho = union {
  object { corta_pared }
  box { // suelo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      White_Marble2
    }
    scale <55.0, 20.5, 0.1>
    rotate 0.0*x
    translate  <-0.4, -14.5, -7.0>
  }
  box { // Local1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Parte_blanca_de_pared
    }
    scale <15.0, 9.0, 30.0>
    rotate 0.0*x
    translate  <37.55, -25.25, 22.7>
  }
  object { para_camara }
  box { // Local2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Pared_del_bar
    }
    scale <17.0, 9.5, 3.5>
    rotate 0.0*x
    translate  <37.700001, -25.25, -3.9>
  }
  hollow
  scale <1.3, 4.7, 0.7>
  translate  <-39.0, 125.0, -2.1>
}

#declare Barra1 = object {
#include "barlaura.in2"
  texture {
    granito1
  }
  scale <6.0, 10.0, 3.0>
  translate  <-28.5, 32.2, 0.7>
}
//
// Include file contains 'Soporte_cerve1'
//
#include "barlaura.in3"
#declare Soporte_cerve1 = object {
  Soporte_cerve1_Raw
  texture {
    Negro
  }
  scale <0.5, 0.5, 1.0>
  translate  <-70.400001, 62.800001, 8.1>
}

#declare Soporte_cerve2 = object {
#include "barlaura.in4"
  texture {
    Color_grey_y_metal
  }
  scale <0.2, 0.2, 0.5>
  rotate 20.0*y
  translate  <-71.100001, 62.800001, 8.5>
}
#declare Soporte_cerve3 = object {
#include "barlaura.in4"
  texture {
    Color_grey_y_metal
  }
  scale <0.3, 0.5, 0.5>
  rotate -90.0*y
  translate  <-71.500001, 62.800001, 7.1>
}
//
// Include file contains 'Soporte_cerveza'
//
#include "barlaura.in6"
#declare Soporte_cerveza = object {
  Soporte_cerveza_Raw
  texture {
    White_Marble2
  }
  translate  <-70.400001, 62.800001, 4.2>
}
#declare echa_cerveza = union {
  cylinder { // hacia_arriba3
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.1, 0.1, 1.0>
    rotate 15.0*y
    translate  <-71.800001, 62.800001, 5.9>
  }
  cylinder { // hacia_arriba2
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.1, 0.1, 1.0>
    rotate 20.0*y
    translate  <-71.600001, 62.800001, 7.1>
  }
  object { Soporte_cerve1 }
  cylinder { // hacia_arriba1
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.3, 0.3, 0.5>
    rotate -90.0*y
    translate  <-70.700001, 62.800001, 7.1>
  }
  object { Soporte_cerve2 }
  object { Soporte_cerve3 }
  cylinder { // hacia_arriba
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 3.0>
    translate  <-70.400001, 62.800001, 4.8>
  }
  object { Soporte_cerveza }
  scale <0.5, 0.5, 1.0>
  translate  <4.55, -0.4, 0.0>
}

#declare Barra2 = object {
#include "barlaura.in2"
  texture {
    granito1
  }
  scale <6.0, 10.0, 1.0>
  translate  <-28.5, 32.2, -7.1>
}
#declare cachosbarra = union {
  box { // barracacho1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito
    }
    scale <7.0, 45.0, 4.0>
    translate  <59.000001, -55.0, -3.15>
  }
  box { // barracacho2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito
    }
    scale <7.0, 11.5, 4.0>
    rotate 30.0*z
    translate  <63.800001, -106.400002, -3.15>
  }
  box { // barracacho3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito
    }
    scale <6.0, 22.0, 4.0>
    rotate -90.0*z
    translate  <85.400001, -113.850002, -3.15>
  }
  scale <0.5, 0.5, 1.0>
  rotate -180.0*z
  translate  <2.55, -0.4, 0.0>
}
#declare barra_entera = union {
  object { Barra1 }
  object { echa_cerveza }
  object { Barra2 }
  object { cachosbarra }
  box { // cortes_barra
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito1
    }
    scale <1.0, 0.25, 4.0>
    rotate 120.0*z
    translate  <-26.05, 54.575, -3.0>
  }
  box { // cortes_barra1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito1
    }
    scale <1.0, 0.25, 4.0>
    rotate -180.0*z
    translate  <-34.125, 59.825, -3.0>
  }
  box { // cortes_barra2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito1
    }
    scale <1.0, 0.25, 4.0>
    rotate -180.0*z
    translate  <-44.125, 59.825, -3.0>
  }
  box { // cortes_barra3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito1
    }
    scale <1.0, 0.25, 4.0>
    rotate 90.0*z
    translate  <-23.2, 43.6, -3.0>
  }
  box { // cortes_barra4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito1
    }
    scale <1.0, 0.25, 4.0>
    rotate 90.0*z
    translate  <-23.2, 33.6, -3.0>
  }
  box { // cortes_barra5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito1
    }
    scale <1.0, 0.25, 4.0>
    rotate 90.0*z
    translate  <-23.2, 23.6, -3.0>
  }
  box { // cortes_barra6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      granito1
    }
    scale <1.0, 0.25, 4.0>
    rotate 90.0*z
    translate  <-23.2, 13.6, -3.0>
  }
  scale <2.0, 2.0, 1.0>
  translate  <-5.1, 0.8, 0.0>
}
#declare silla_barra1 = union {
  cylinder { // Lado56
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado57
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado60
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado61
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado63
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.1, 2.1, 0.5>
    translate  <9.5, 22.1, 1.7>
  }
  torus { // ultimo_lado7
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.6>
  }
  scale <0.8, 0.8, 0.9>
  rotate 180.0*z
  translate  <-36.500001, 81.500001, -0.9>
}
#declare silla_barra = union {
  cylinder { // Lado54
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado55
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado58
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado59
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado62
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.1, 2.1, 0.5>
    translate  <9.5, 22.1, 1.7>
  }
  torus { // ultimo_lado6
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.6>
  }
  scale <0.8, 0.8, 0.9>
  rotate 180.0*z
  translate  <-36.900001, 46.000001, -0.9>
}
#declare Hacia_maneta = union {
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.310902, 0.000000, 0.016914>, <-1.000000, -1.000000, 0.000000>, <1.000000, -1.000000, 0.000000>, <2.310902, 0.000000, -0.000375>,
      <-1.314571, 0.000000, 2.069905>, <-1.000000, -1.000000, 2.000000>, <1.000000, -1.000000, 2.000000>, <1.489333, 0.000000, 1.965048>,
      <-1.000000, 0.000000, 4.000000>, <-1.000000, -1.000000, 4.000000>, <1.000000, -1.000000, 4.000000>, <1.000000, 0.000000, 4.000000>,
      <-1.000000, 0.000000, 6.000000>, <-1.000000, -1.000000, 6.000000>, <1.022251, -0.989458, 6.000000>, <1.011125, 0.005271, 6.000000>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <2.310902, 0.000000, -0.000375>, <3.621803, 1.000000, -0.000749>, <-3.621803, 1.000000, 0.033828>, <-2.310902, 0.000000, 0.016914>,
      <1.489333, 0.000000, 1.965048>, <1.978667, 1.000000, 1.930095>, <-1.629143, 1.000000, 2.139810>, <-1.314571, 0.000000, 2.069905>,
      <1.000000, 0.000000, 4.000000>, <1.000000, 1.000000, 4.000000>, <-1.000000, 1.000000, 4.000000>, <-1.000000, 0.000000, 4.000000>,
      <1.011125, 0.005271, 6.000000>, <1.000000, 1.000000, 6.000000>, <-1.000000, 1.000000, 6.000000>, <-1.000000, 0.000000, 6.000000>
    }
  }
  texture {
    Gold_Metal2
  }
  scale <0.007855, 0.029093, 0.008296>
  rotate -90.0*x
  translate  <-0.814315, 0.006912, 1.93101>
}
// Include contains 'Maneta'
#include "barlaura.in8"

#declare Maneta = object {
  Maneta_Raw
  texture {
    Gold_Metal2
  }
  scale <0.215335, 0.3, 0.031397>
  rotate <90.0, 0.0, -180.0>
  translate  <-0.95, 0.1, 1.7>
}
#declare Para_abrir = union {
  box { // Para_clavar
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Gold_Metal1
    }
    scale <0.098793, 0.011275, 0.250114>
    translate  <-0.812879, 0.0, 1.923152>
  }
  box { // Antes_de_maneta
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Gold_Metal2
    }
    scale <0.057845, 0.011275, 0.184597>
    translate  <-0.812879, 0.0, 1.923152>
  }
  object { Hacia_maneta }
  cylinder { // Hacia_maneta2
    <0,0,1>, <0,0,0>, 1
    texture {
      Gold_Metal2
    }
    scale <0.007354, 0.021543, 0.029242>
    rotate -90.0*x
    translate  <-0.814291, 0.053377, 1.931197>
  }
  object { Maneta }
  sphere { // Tornillo_clavar
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.892426, 0.010749, 2.151605>
  }
  sphere { // Tornillo_clavar2
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.733641, 0.010749, 2.153541>
  }
  sphere { // Tornillo_clavar4
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.892426, 0.010749, 1.694613>
  }
  sphere { // Tornillo_clavar3
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-0.729768, 0.010749, 1.688804>
  }
  translate  1.3*x
}
#declare Puerta = union {
  box { // Tabla_de_puerta
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.895969, 0.097488, 1.832252>
    translate  <-0.104031, -0.109858, 2.052347>
  }
  object { Para_abrir }
}
#declare Marco3 = merge {
  box { // box0_6
    <-1, -1, -1>, <1, 1, 1>
    scale <0.130872, 0.089068, 1.909368>
    translate  <0.926436, -0.113278, 2.145823>
  }
  box { // box1_7
    <-1, -1, -1>, <1, 1, 1>
    scale <0.130872, 0.089068, 1.909368>
    translate  <-1.132136, -0.113278, 2.112295>
  }
  box { // box2_8
    <-1, -1, -1>, <1, 1, 1>
    scale <0.097344, 0.089068, 1.160176>
    rotate 270.0*y
    translate  <-0.105681, -0.113278, 3.971683>
  }
  cylinder { // cylinde0_9
    <0,0,1>, <0,0,0>, 1
    scale <0.07, 0.14, 3.8>
    rotate <180.0, 0.0, 180.0>
    translate  <0.9, -0.1, 4.05>
  }
  cylinder { // cylinde1_10
    <0,0,1>, <0,0,0>, 1
    scale <0.07, 0.14, 3.84>
    rotate <180.0, 0.0, 180.0>
    translate  <-1.17, -0.1, 4.05>
  }
  cylinder { // cylinde2_11
    <0,0,1>, <0,0,0>, 1
    scale <0.09, 0.115, 1.94>
    rotate 90.0*y
    translate  <-1.1, -0.1, 3.97>
  }
  texture {
    DMFWood3
  }
  scale <0.9, 1.3, 1.0>
  rotate <0.0, 0.0, 180.0>
  translate  <-0.23, -0.22, 0.0>
}
#declare Puerta_entera = union {
  object { Puerta }
  object { Marco3 }
  scale 5.0
  translate  <-51.0, -38.5, -8.25>
}
// Include contains 'entra_cocina'
#include "barlaura.in9"

#declare entra_cocina = object {
  entra_cocina_Raw
  texture {
    Parte_blanca_de_pared
  }
  scale <23.9, 20.5, 1.0>
  rotate 90.0*x
  translate  <84.400001, -4.05, 13.4>
}
// Include contains 'entra_cocina1'
#include "barlaura.i10"

#declare entra_cocina1 = object {
  entra_cocina1_Raw
  texture {
    Parte_blanca_de_pared
  }
  scale <25.0, 20.5, 1.0>
  rotate <90.0, 0.0, -90.0>
  translate  <61.350001, 19.8, 13.45>
}
// Include contains 'lamparacocina'
#include "barlaura.i11"

#declare lamparacocina = object {
  lamparacocina_Raw
  texture {
    Color_grey_y_metal
  }
  scale <2.0, 1.0, 7.0>
  rotate 90.0*x
  translate  <84.950001, 18.95, 32.65>
}
#declare luzcocina = union {
  object { lamparacocina }
  box { // luzlampara
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco_con_filtro
    }
    scale <1.6, 3.5, 1.0>
    translate  <84.95, 15.45, 32.65>
  }
  rotate 0.0*z
}
#declare Marco1 = merge {
  box { // box0_4
    <-1, -1, -1>, <1, 1, 1>
    scale <0.130872, 0.089068, 1.909368>
    translate  <0.926436, -0.113278, 2.145823>
  }
  box { // box1_5
    <-1, -1, -1>, <1, 1, 1>
    scale <0.130872, 0.089068, 1.909368>
    translate  <-1.132136, -0.113278, 2.112295>
  }
  box { // box2_6
    <-1, -1, -1>, <1, 1, 1>
    scale <0.097344, 0.089068, 1.160176>
    rotate 270.0*y
    translate  <-0.105681, -0.113278, 3.971683>
  }
  cylinder { // cylinde0_7
    <0,0,1>, <0,0,0>, 1
    scale <0.07, 0.14, 3.8>
    rotate <180.0, 0.0, 180.0>
    translate  <0.9, -0.1, 4.05>
  }
  cylinder { // cylinde1_8
    <0,0,1>, <0,0,0>, 1
    scale <0.07, 0.14, 3.84>
    rotate <180.0, 0.0, 180.0>
    translate  <-1.17, -0.1, 4.05>
  }
  cylinder { // cylinde2_9
    <0,0,1>, <0,0,0>, 1
    scale <0.09, 0.115, 1.94>
    rotate 90.0*y
    translate  <-1.1, -0.1, 3.97>
  }
  texture {
    DMFWood3
  }
  scale <4.15, 6.5, 5.5>
  rotate <0.0, 0.0, 0.0>
  translate  <89.5, -3.75, -8.25>
}
#declare Marco2 = merge {
  box { // box0_5
    <-1, -1, -1>, <1, 1, 1>
    scale <0.130872, 0.089068, 1.909368>
    translate  <0.926436, -0.113278, 2.145823>
  }
  box { // box1_6
    <-1, -1, -1>, <1, 1, 1>
    scale <0.130872, 0.089068, 1.909368>
    translate  <-1.132136, -0.113278, 2.112295>
  }
  box { // box2_7
    <-1, -1, -1>, <1, 1, 1>
    scale <0.097344, 0.089068, 1.160176>
    rotate 270.0*y
    translate  <-0.105681, -0.113278, 3.971683>
  }
  cylinder { // cylinde0_8
    <0,0,1>, <0,0,0>, 1
    scale <0.07, 0.14, 3.8>
    rotate <180.0, 0.0, 180.0>
    translate  <0.9, -0.1, 4.05>
  }
  cylinder { // cylinde1_9
    <0,0,1>, <0,0,0>, 1
    scale <0.07, 0.14, 3.84>
    rotate <180.0, 0.0, 180.0>
    translate  <-1.17, -0.1, 4.05>
  }
  cylinder { // cylinde2_10
    <0,0,1>, <0,0,0>, 1
    scale <0.09, 0.115, 1.94>
    rotate 90.0*y
    translate  <-1.1, -0.1, 3.97>
  }
  texture {
    DMFWood3
  }
  scale <4.55, 7.5, 5.5>
  rotate <0.0, 0.0, -90.0>
  translate  <61.5, 9.5, -8.5>
}


#declare pomo_plieges = object {
#include "barlaura.i12"
  texture {
    DMFWood3
  }
  scale <0.3, 0.5, 0.4>
  rotate <-90.0, 90.0, 0.0>
  translate  <57.499999, 10.4, 3.55>
}

#declare pomo_plieges1 = object {
#include "barlaura.i12"
  texture {
    DMFWood3
  }
  scale <0.3, 0.5, 0.4>
  rotate <90.0, 90.0, 0.0>
  translate  <59.124999, 10.8, 3.55>
}
#declare puerta_plieges = union {
  box { // puerta_plegable
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.3, 2.0, 9.9>
    rotate -90.0*z
    translate  <58.3, 14.35, 2.95>
  }
  box { // puerta_plegab1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.3, 2.0, 9.9>
    rotate -95.0*z
    translate  <58.3, 14.0, 2.95>
  }
  box { // puerta_plegab2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.3, 2.0, 9.9>
    rotate -85.0*z
    translate  <58.3, 13.5, 2.95>
  }
  box { // puerta_plegab3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.3, 2.0, 9.9>
    rotate -95.0*z
    translate  <58.3, 13.0, 2.95>
  }
  box { // puerta_plegab4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.3, 0.75, 9.9>
    rotate <-180.0, 0.0, 0.0>
    translate  <58.3, 10.55, 3.05>
  }
  box { // puerta_plegab5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.3, 2.0, 9.9>
    rotate <-180.0, 0.0, 95.0>
    translate  <58.3, 11.6, 3.05>
  }
  box { // puerta_plegab6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.3, 2.0, 9.9>
    rotate <-180.0, 0.0, 85.0>
    translate  <58.3, 12.1, 3.05>
  }
  box { // puerta_plegab7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      DMFWood3
    }
    scale <0.3, 2.0, 9.9>
    rotate <-180.0, 0.0, 95.0>
    translate  <58.3, 12.6, 3.05>
  }
  object { pomo_plieges }
  object { pomo_plieges1 }
  scale <0.4, 0.5, 1.0>
  rotate 0.0*z
  translate  <37.3, 7.15, 0.0>
}
#declare cortina_entera = union {
  cylinder { // cortina15
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <92.5, 0.0, -7.0>
  }
  cylinder { // cortina14
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <92.0, 0.0, -7.0>
  }
  cylinder { // cortina13
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <91.5, 0.0, -7.0>
  }
  cylinder { // cortina
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <85.0, 0.0, -7.0>
  }
  cylinder { // cortina1
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <85.5, 0.0, -7.0>
  }
  cylinder { // cortina2
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <86.0, 0.0, -7.0>
  }
  cylinder { // cortina3
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <86.5, 0.0, -7.0>
  }
  cylinder { // cortina4
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <87.0, 0.0, -7.0>
  }
  cylinder { // cortina5
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <87.5, 0.0, -7.0>
  }
  cylinder { // cortina6
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <88.0, 0.0, -7.0>
  }
  cylinder { // cortina7
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <88.5, 0.0, -7.0>
  }
  cylinder { // cortina8
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <89.0, 0.0, -7.0>
  }
  cylinder { // cortina9
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <89.5, 0.0, -7.0>
  }
  cylinder { // cortina10
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <90.0, 0.0, -7.0>
  }
  cylinder { // cortina11
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <90.5, 0.0, -7.0>
  }
  cylinder { // cortina12
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    translate  <91.0, 0.0, -7.0>
  }
  cylinder { // cortina31
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <99.0, 0.0, -7.0>
  }
  cylinder { // cortina16
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <100.5, 0.0, -7.0>
  }
  cylinder { // cortina17
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <100.0, 0.0, -7.0>
  }
  cylinder { // cortina18
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <99.5, 0.0, -7.0>
  }
  cylinder { // cortina19
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <93.0, 0.0, -7.0>
  }
  cylinder { // cortina20
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <93.5, 0.0, -7.0>
  }
  cylinder { // cortina21
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <94.0, 0.0, -7.0>
  }
  cylinder { // cortina22
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <94.5, 0.0, -7.0>
  }
  cylinder { // cortina23
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <95.0, 0.0, -7.0>
  }
  cylinder { // cortina24
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <95.5, 0.0, -7.0>
  }
  cylinder { // cortina25
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <96.0, 0.0, -7.0>
  }
  cylinder { // cortina26
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <96.5, 0.0, -7.0>
  }
  cylinder { // cortina27
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <97.0, 0.0, -7.0>
  }
  cylinder { // cortina28
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <97.5, 0.0, -7.0>
  }
  cylinder { // cortina29
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <98.0, 0.0, -7.0>
  }
  cylinder { // cortina30
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.1, 0.1, 20.0>
    rotate 0.0*y
    translate  <98.5, 0.0, -7.0>
  }
  box { // sujeta_cortina
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <8.0, 0.333333, 0.5>
    rotate 0.0*y
    translate  <92.800003, -0.066667, 12.65>
  }
  scale <0.5, 1.5, 0.970874>
  translate  <42.5, -4.4, 0.291262>
}
#declare cocina = union {
  object { entra_cocina }
  object { entra_cocina1 }
  object { luzcocina }
  object { Marco1 }
  object { Marco2 }
  object { puerta_plieges }
  object { cortina_entera }
  scale <1.0, 1.0, 1.03>
  rotate -180.0*z
  translate  -2.5*x
}
//
// Include file contains 'vaso'
//
#include "barlaura.i14"
#declare vaso = object {
  vaso_Raw
  texture {
    Cristal_blanco
  }
  scale <0.5, 0.5, 0.6>
  translate  <67.750001, -11.35, 23.6>
}
//
// Include file contains 'vaso1'
//
#include "barlaura.i15"
#declare vaso1 = object {
  vaso1_Raw
  texture {
    Agua
  }
  scale <0.5, 0.5, 0.6>
  translate  <67.750001, -11.35, 23.6>
}
// Include contains 'perejil'
#include "barlaura.i16"

#declare perejil = object {
  perejil_Raw
  texture {
    verde_perejil
  }
  scale <2.0, 5.0, 0.01>
  rotate <78.0, 22.0, -30.0>
  translate  <69.100001, -11.35, 27.2>
}
#declare vaso_y_agua = union {
  object { vaso }
  object { vaso1 }
  object { perejil }
}


#declare Sujeta_estan21 = object {
#include "barlaura.i17"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.4, 59.0, 19.1>
}
#declare Estante_ente10 = union {
  object { Sujeta_estan21 }
  box { // Estante10
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <0.5, 0.15, 1.0>
  rotate -90.0*z
  translate  <59.0, -34.25, 2.7>
}
#declare apoya_vaso = union {
  object { vaso_y_agua }
  object { Estante_ente10 }
  rotate 0.0*z
}
#declare columna_entera = union {
  box { // columna_espejos
    <-1, -1, -1>, <1, 1, 1>
    texture {
      mirror
    }
    scale <2.5, 2.5, 20.6>
    rotate 0.0*z
    translate  <67.650001, -7.55, 13.5>
  }
  box { // lado_columna
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Banyado_en_oro
    }
    scale <0.3, 0.3, 18.0>
    translate  <65.4, -9.8, 17.0>
  }
  box { // lado_columna1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Banyado_en_oro
    }
    scale <0.3, 0.3, 18.0>
    translate  <69.9, -9.8, 17.0>
  }
  box { // lado_columna2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Banyado_en_oro
    }
    scale <0.3, 0.3, 18.0>
    translate  <69.9, -5.3, 17.0>
  }
  box { // lado_columna3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Banyado_en_oro
    }
    scale <0.3, 0.3, 18.0>
    translate  <65.4, -5.3, 17.0>
  }
  box { // Foto_spancracio
    <-1, -1, -1>, <1, 1, 1>
    texture {
      San_Pancracio
      scale 2.0
      rotate 90.0*x
  translate <-1.000000, 1.000000, -1.000000>
    }
    scale <1.2, 0.01, 2.0>
    rotate 0.0*z
    translate  <67.75, -10.05, 25.0>
  }
  object { apoya_vaso }
  rotate -180.0*z
}

#declare Sujeta_estant1 = object {
#include "barlaura.i18"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}


#declare Sujeta_estante = object {
#include "barlaura.i19"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_entero = union {
  object { Sujeta_estant1 }
  object { Sujeta_estante }
  box { // Estante
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 1.0>
  rotate 180.0*z
  translate  <61.6, -12.5, 3.8>
}

#declare Sujeta_estant4 = object {
#include "barlaura.i18"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estant5 = object {
#include "barlaura.i19"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter2 = union {
  object { Sujeta_estant4 }
  object { Sujeta_estant5 }
  box { // Estante2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 1.0>
  rotate 180.0*z
  translate  <61.6, -12.5, -4.25>
}
#declare estantes = union {
  object { Estante_entero }
  object { Estante_enter2 }
  scale <1.0, 1.0, 0.854701>
  rotate 0.0*z
}
#declare Sujeta_estan10 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  15  // control points
  <-1.0, -1.0>,
  <-1.0, -1.0>,
  <-0.906995, -1.0>,
  <-0.906995, -1.0>,
  <-0.835092, -0.832461>,
  <-0.835092, -0.832461>,
  <-0.781581, 0.178837>,
  <-0.781581, 0.178837>,
  <-0.732174, 0.498756>,
  <-0.732174, 0.498756>,
  <1.0, 1.0>,
  <1.0, 1.0>,
  <-1.0, 1.0>,
  <-1.0, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estan11 = object {
#include "barlaura.i17"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter5 = union {
  object { Sujeta_estan10 }
  object { Sujeta_estan11 }
  box { // Estante5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 0.854701>
  rotate 180.0*z
  translate  <61.6, -24.75, -0.384615>
}
#declare Sujeta_estan12 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  15  // control points
  <-1.0, -1.0>,
  <-1.0, -1.0>,
  <-0.906995, -1.0>,
  <-0.906995, -1.0>,
  <-0.835092, -0.832461>,
  <-0.835092, -0.832461>,
  <-0.781581, 0.178837>,
  <-0.781581, 0.178837>,
  <-0.732174, 0.498756>,
  <-0.732174, 0.498756>,
  <1.0, 1.0>,
  <1.0, 1.0>,
  <-1.0, 1.0>,
  <-1.0, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estan13 = object {
#include "barlaura.i17"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter6 = union {
  object { Sujeta_estan12 }
  object { Sujeta_estan13 }
  box { // Estante6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 0.854701>
  rotate 180.0*z
  translate  <61.6, -48.75, -0.384615>
}
#declare Sujeta_estan14 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  15  // control points
  <-1.0, -1.0>,
  <-1.0, -1.0>,
  <-0.906995, -1.0>,
  <-0.906995, -1.0>,
  <-0.835092, -0.832461>,
  <-0.835092, -0.832461>,
  <-0.781581, 0.178837>,
  <-0.781581, 0.178837>,
  <-0.732174, 0.498756>,
  <-0.732174, 0.498756>,
  <1.0, 1.0>,
  <1.0, 1.0>,
  <-1.0, 1.0>,
  <-1.0, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estan15 = object {
#include "barlaura.i17"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter7 = union {
  object { Sujeta_estan14 }
  object { Sujeta_estan15 }
  box { // Estante7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 0.854701>
  rotate 180.0*z
  translate  <61.6, -72.75, -0.384615>
}

#declare Sujeta_estan16 = object {
#include "barlaura.i18"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estan17 = object {
#include "barlaura.i19"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter8 = union {
  object { Sujeta_estan16 }
  object { Sujeta_estan17 }
  box { // Estante8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 1.0>
  rotate 180.0*z
  translate  <61.6, -12.5, 3.8>
}

#declare Sujeta_estan18 = object {
#include "barlaura.i18"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estan19 = object {
#include "barlaura.i19"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter9 = union {
  object { Sujeta_estan18 }
  object { Sujeta_estan19 }
  box { // Estante9
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 1.0>
  rotate 180.0*z
  translate  <61.6, -12.5, -4.25>
}
#declare estantes2 = union {
  object { Estante_enter8 }
  object { Estante_enter9 }
  scale <1.0, 1.0, 0.854701>
  rotate 0.0*z
  translate  <0.0, -48.0, 0.0>
}

#declare Sujeta_estant6 = object {
#include "barlaura.i18"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estant7 = object {
#include "barlaura.i19"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter3 = union {
  object { Sujeta_estant6 }
  object { Sujeta_estant7 }
  box { // Estante3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 1.0>
  rotate 180.0*z
  translate  <61.6, -12.5, 3.8>
}

#declare Sujeta_estant8 = object {
#include "barlaura.i18"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estant9 = object {
#include "barlaura.i19"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter4 = union {
  object { Sujeta_estant8 }
  object { Sujeta_estant9 }
  box { // Estante4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 1.0>
  rotate 180.0*z
  translate  <61.6, -12.5, -4.25>
}
#declare estantes1 = union {
  object { Estante_enter3 }
  object { Estante_enter4 }
  scale <1.0, 1.0, 0.854701>
  rotate 0.0*z
  translate  <0.0, -24.0, 0.0>
}
#declare Sujeta_estant2 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  15  // control points
  <-1.0, -1.0>,
  <-1.0, -1.0>,
  <-0.906995, -1.0>,
  <-0.906995, -1.0>,
  <-0.835092, -0.832461>,
  <-0.835092, -0.832461>,
  <-0.781581, 0.178837>,
  <-0.781581, 0.178837>,
  <-0.732174, 0.498756>,
  <-0.732174, 0.498756>,
  <1.0, 1.0>,
  <1.0, 1.0>,
  <-1.0, 1.0>,
  <-1.0, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 46.900001, 19.1>
}

#declare Sujeta_estant3 = object {
#include "barlaura.i17"
  texture {
    poner_algun_glass_azulado
  }
  rotate 90.0*x
  translate  <-47.400001, 69.900001, 19.1>
}
#declare Estante_enter1 = union {
  object { Sujeta_estant2 }
  object { Sujeta_estant3 }
  box { // Estante1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      poner_algun_glass_azulado
    }
    scale <2.0, 12.0, 0.1>
    translate  <-46.400001, 57.900001, 20.2>
  }
  scale <1.0, 0.4, 0.854701>
  rotate 180.0*z
  translate  <61.6, -0.75, -0.384615>
}
#declare espejo_entero = union {
  box { // espejo1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      mirror
    }
    scale <14.0, 6.0, 0.3>
    rotate <-180.0, -90.0, 0.0>
    translate  <109.7, -72.0, 15.95>
  }
  box { // espejo2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      mirror
    }
    scale <14.0, 6.0, 0.3>
    rotate <-180.0, -90.0, 0.0>
    translate  <109.7, -48.0, 15.95>
  }
  box { // espejo3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      mirror
    }
    scale <14.0, 6.0, 0.3>
    rotate <-180.0, -90.0, 0.0>
    translate  <109.7, -96.0, 15.95>
  }
  box { // espejo4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      mirror
    }
    scale <14.0, 6.0, 0.3>
    rotate <-180.0, -90.0, 0.0>
    translate  <109.7, -36.0, 15.95>
  }
  box { // espejo5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      mirror
    }
    scale <14.0, 6.0, 0.3>
    rotate <-180.0, -90.0, 0.0>
    translate  <109.7, -24.0, 15.95>
  }
  box { // espejo6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      mirror
    }
    scale <14.0, 6.0, 0.3>
    rotate <-180.0, -90.0, 0.0>
    translate  <109.7, -84.0, 15.95>
  }
  box { // espejo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      mirror
    }
    scale <14.0, 6.0, 0.3>
    rotate <180.0, -90.0, 0.0>
    translate  <109.7, -60.0, 15.95>
  }
  object { estantes }
  object { Estante_enter5 }
  object { Estante_enter6 }
  object { Estante_enter7 }
  object { estantes2 }
  object { estantes1 }
  object { Estante_enter1 }
  scale <1.0, 1.2, 1.17>
  rotate -180.0*z
  translate  -17.0*y
}
#declare silla_entera6 = union {
  cylinder { // Lado64
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado65
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado66
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado67
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado68
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado69
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado70
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado71
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado72
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado8
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-17.0, -10.2, 1.1>
}
#declare silla_entera7 = union {
  cylinder { // Lado73
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado74
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado75
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado76
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado77
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado78
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado79
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado80
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado81
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado9
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <6.0, 58.300001, 1.3>
}
#declare Pata_entera8 = union {
  cylinder { // Pata17
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata18
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -34.680001, -5.14>
}
#declare Pata_entera9 = union {
  cylinder { // Pata19
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata20
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -5.880001, -5.14>
}
#declare Pata_entera10 = union {
  cylinder { // Pata21
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata22
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.44, -5.880001, -5.14>
}
#declare Pata_entera11 = union {
  cylinder { // Pata23
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata2
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.04, -34.880001, -5.14>
}
#declare Mesa2 = union {
  object { Pata_entera8 }
  object { Pata_entera9 }
  object { Pata_entera10 }
  object { Pata_entera11 }
  box { // Posador4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Blanco
    }
    scale <14.0, 14.0, 0.8>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  box { // Posador5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <16.0, 16.0, 0.6>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  scale <0.5, 0.5, 0.8>
  translate  <-7.1, 17.5, 8.6>
}
#declare silla_entera12 = union {
  cylinder { // Lado118
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado119
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado120
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado121
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado122
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado123
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado124
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado125
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado126
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado14
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <13.0, 58.300001, 1.3>
}
#declare silla_entera13 = union {
  cylinder { // Lado127
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado128
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado129
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado130
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado131
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado132
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado133
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado134
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado135
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado15
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-10.0, -10.2, 1.1>
}
#declare mesa_y_sillas2 = union {
  object { silla_entera6 }
  object { silla_entera7 }
  object { Mesa2 }
  object { silla_entera12 }
  object { silla_entera13 }
  translate  <-20.05, -5.85, 0.0>
}
#declare estante_vasos1 = union {
  box { // estante_v6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <4.5, 30.0, 0.3>
    rotate -90.0*y
    translate  <-108.200002, 97.900001, -2.6>
  }
  box { // estante_v7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.3, 5.0, 4.5>
    rotate -90.0*z
    translate  <-103.500002, 67.950001, -2.6>
  }
  box { // estante_v8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.500002, 97.900001, 1.6>
  }
  box { // estante_v9
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 24.0, 0.3>
    translate  <-103.5, 104.0, -1.25>
  }
  box { // estante_v10
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.500002, 97.900001, -6.7>
  }
  box { // estante_v12
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 24.0, 0.3>
    translate  <-103.5, 104.0, -4.7>
  }
  cylinder { // palo
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.333333, 9.0>
    rotate -180.0*z
    translate  <-99.1, 127.0, -7.1>
  }
  cylinder { // palo1
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.333333, 9.0>
    rotate -180.0*z
    translate  <-99.1, 81.4, -7.1>
  }
  scale <1.0, 1.5, 1.0>
  translate  <-1.75, -86.7, 0.0>
}
#declare silla_entera14 = union {
  cylinder { // Lado136
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado137
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado138
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado139
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado140
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado141
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado142
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado143
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado144
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado16
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-17.0, -10.2, 1.1>
}
#declare silla_entera15 = union {
  cylinder { // Lado145
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado146
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado147
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado148
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado149
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado150
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado151
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado152
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado153
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado17
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <6.0, 58.300001, 1.3>
}
#declare Pata_entera20 = union {
  cylinder { // Pata40
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata41
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -34.680001, -5.14>
}
#declare Pata_entera21 = union {
  cylinder { // Pata42
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata43
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -5.880001, -5.14>
}
#declare Pata_entera22 = union {
  cylinder { // Pata44
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata45
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.44, -5.880001, -5.14>
}
#declare Pata_entera23 = union {
  cylinder { // Pata46
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata47
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.04, -34.880001, -5.14>
}
#declare Mesa5 = union {
  object { Pata_entera20 }
  object { Pata_entera21 }
  object { Pata_entera22 }
  object { Pata_entera23 }
  box { // Posador10
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Blanco
    }
    scale <14.0, 14.0, 0.8>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  box { // Posador11
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <16.0, 16.0, 0.6>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  scale <0.5, 0.5, 0.8>
  translate  <-7.1, 17.5, 8.6>
}
#declare silla_entera16 = union {
  cylinder { // Lado154
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado155
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado156
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado157
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado158
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado159
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado160
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado161
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado162
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado18
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <13.0, 58.300001, 1.3>
}
#declare silla_entera17 = union {
  cylinder { // Lado163
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado164
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado165
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado166
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado167
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado168
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado169
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado170
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado171
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado19
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-10.0, -10.2, 1.1>
}
#declare mesa_y_sillas5 = union {
  object { silla_entera14 }
  object { silla_entera15 }
  object { Mesa5 }
  object { silla_entera16 }
  object { silla_entera17 }
  translate  <7.85, 83.0, 0.0>
}
#declare silla_entera8 = union {
  cylinder { // Lado82
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado83
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado84
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado85
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado86
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado87
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado88
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado89
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado90
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado10
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-17.0, -10.2, 1.1>
}
#declare silla_entera9 = union {
  cylinder { // Lado91
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado92
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado93
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado94
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado95
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado96
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado97
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado98
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado99
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado11
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <6.0, 58.300001, 1.3>
}
#declare Pata_entera12 = union {
  cylinder { // Pata24
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata25
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -34.680001, -5.14>
}
#declare Pata_entera13 = union {
  cylinder { // Pata26
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata27
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -5.880001, -5.14>
}
#declare Pata_entera14 = union {
  cylinder { // Pata28
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata29
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.44, -5.880001, -5.14>
}
#declare Pata_entera15 = union {
  cylinder { // Pata30
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata31
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.04, -34.880001, -5.14>
}
#declare Mesa3 = union {
  object { Pata_entera12 }
  object { Pata_entera13 }
  object { Pata_entera14 }
  object { Pata_entera15 }
  box { // Posador6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Blanco
    }
    scale <14.0, 14.0, 0.8>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  box { // Posador7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <16.0, 16.0, 0.6>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  scale <0.5, 0.5, 0.8>
  translate  <-7.1, 17.5, 8.6>
}
#declare silla_entera18 = union {
  cylinder { // Lado172
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado173
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado174
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado175
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado176
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado177
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado178
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado179
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado180
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado20
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <13.0, 58.300001, 1.3>
}
#declare silla_entera19 = union {
  cylinder { // Lado181
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado182
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado183
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado184
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado185
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado186
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado187
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado188
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado189
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado21
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-10.0, -10.2, 1.1>
}
#declare Plato = lathe {
  linear_spline
  4  // control points
  <0.001213, -1.211185>,
  <1.00167, -0.960768>,
  <2.211185, -0.152754>,
  <0.00167, -0.785475>
  rotate <90,0,90>
  texture {
    White_Marble2
  }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <-4.35, 23.6, 2.8>
}
#declare Plato1 = lathe {
  linear_spline
  4  // control points
  <0.040067, -1.211185>,
  <1.00167, -0.960768>,
  <2.211185, -0.152754>,
  <0.00167, -0.785475>
  rotate <90,0,90>
  texture {
    White_Marble2
  }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <0.95, 29.0, 2.8>
}
#declare mesa_y_sillas3 = union {
  object { silla_entera8 }
  object { silla_entera9 }
  object { Mesa3 }
  object { silla_entera18 }
  object { silla_entera19 }
  object { Plato }
  object { Plato1 }
  translate  <-20.05, -45.0, 0.0>
}
#declare silla_entera20 = union {
  cylinder { // Lado190
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado191
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado192
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado193
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado194
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado195
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado196
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado197
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado198
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado22
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-17.0, -10.2, 1.1>
}
#declare silla_entera21 = union {
  cylinder { // Lado199
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado200
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado201
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado202
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado203
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado204
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado205
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado206
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado207
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado23
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <6.0, 58.300001, 1.3>
}
#declare Pata_entera24 = union {
  cylinder { // Pata48
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata49
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -34.680001, -5.14>
}
#declare Pata_entera25 = union {
  cylinder { // Pata50
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata51
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -5.880001, -5.14>
}
#declare Pata_entera26 = union {
  cylinder { // Pata52
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata53
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.44, -5.880001, -5.14>
}
#declare Pata_entera27 = union {
  cylinder { // Pata54
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata55
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.04, -34.880001, -5.14>
}
#declare Mesa6 = union {
  object { Pata_entera24 }
  object { Pata_entera25 }
  object { Pata_entera26 }
  object { Pata_entera27 }
  box { // Posador12
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Blanco
    }
    scale <14.0, 14.0, 0.8>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  box { // Posador13
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <16.0, 16.0, 0.6>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  scale <0.5, 0.5, 0.8>
  translate  <-7.1, 17.5, 8.6>
}
#declare silla_entera22 = union {
  cylinder { // Lado208
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado209
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado210
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado211
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado212
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado213
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado214
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado215
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado216
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado24
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <13.0, 58.300001, 1.3>
}
#declare silla_entera23 = union {
  cylinder { // Lado217
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado218
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado219
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado220
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado221
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado222
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado223
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado224
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado225
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado25
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-10.0, -10.2, 1.1>
}
#declare Plato2 = lathe {
  linear_spline
  4  // control points
  <0.001213, -1.211185>,
  <1.00167, -0.960768>,
  <2.211185, -0.152754>,
  <0.00167, -0.785475>
  rotate <90,0,90>
  texture {
    White_Marble2
  }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <-4.35, 23.6, 2.8>
}
#declare Plato3 = lathe {
  linear_spline
  4  // control points
  <0.040067, -1.211185>,
  <1.00167, -0.960768>,
  <2.211185, -0.152754>,
  <0.00167, -0.785475>
  rotate <90,0,90>
  texture {
    White_Marble2
  }
  scale 0.5
  rotate <0.0, 0.0, 0.0>
  translate  <0.95, 29.0, 2.8>
}
#declare mesa_y_sillas6 = union {
  object { silla_entera20 }
  object { silla_entera21 }
  object { Mesa6 }
  object { silla_entera22 }
  object { silla_entera23 }
  object { Plato2 }
  object { Plato3 }
  translate  <8.45, 50.0, 0.0>
}
#declare silla_entera24 = union {
  cylinder { // Lado226
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado227
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado228
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado229
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado230
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado231
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado232
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado233
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado234
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado26
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-17.0, -10.2, 1.1>
}
#declare silla_entera25 = union {
  cylinder { // Lado235
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado236
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado237
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado238
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado239
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado240
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado241
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado242
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado243
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado27
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <6.0, 58.300001, 1.3>
}
#declare Pata_entera28 = union {
  cylinder { // Pata56
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata57
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -34.680001, -5.14>
}
#declare Pata_entera29 = union {
  cylinder { // Pata58
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata59
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <43.440001, -5.880001, -5.14>
}
#declare Pata_entera30 = union {
  cylinder { // Pata60
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata61
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.44, -5.880001, -5.14>
}
#declare Pata_entera31 = union {
  cylinder { // Pata62
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.7, 0.7, 0.5>
    translate  <-9.4, 17.2, -7.2>
  }
  cylinder { // Pata63
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.5, 5.0>
    translate  <-9.4, 17.2, -7.2>
  }
  scale 2.0
  rotate <0.0, 0.0, 0.0>
  translate  <14.04, -34.880001, -5.14>
}
#declare Mesa7 = union {
  object { Pata_entera28 }
  object { Pata_entera29 }
  object { Pata_entera30 }
  object { Pata_entera31 }
  box { // Posador14
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Blanco
    }
    scale <14.0, 14.0, 0.8>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  box { // Posador15
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <16.0, 16.0, 0.6>
    rotate <0.0, 0.0, 0.0>
    translate  <10.24, 14.12, -8.94>
  }
  scale <0.5, 0.5, 0.8>
  translate  <-7.1, 17.5, 8.6>
}
#declare silla_entera26 = union {
  cylinder { // Lado244
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado245
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado246
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado247
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado248
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado249
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado250
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado251
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado252
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado28
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  rotate 180.0*z
  translate  <13.0, 58.300001, 1.3>
}
#declare silla_entera27 = union {
  cylinder { // Lado253
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <7.8, 23.6, -6.9>
  }
  cylinder { // Lado254
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 4.5>
    translate  <11.1, 23.6, -6.9>
  }
  cylinder { // Lado255
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <7.8, 20.8, 1.9>
  }
  cylinder { // Lado256
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.35, 0.3>
    translate  <11.1, 20.8, 1.9>
  }
  cylinder { // Lado257
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <7.8, 20.8, -6.9>
  }
  cylinder { // Lado258
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.3, 0.3, 9.0>
    translate  <11.1, 20.8, -6.9>
  }
  cylinder { // Lado259
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, 1.0>
  }
  cylinder { // Lado260
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <0.2, 0.2, 3.5>
    rotate -90.0*y
    translate  <11.2, 20.8, -0.3>
  }
  cylinder { // Lado261
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro1
    }
    scale <2.0, 2.0, 0.5>
    translate  <9.5, 22.1, -2.9>
  }
  torus { // ultimo_lado29
    1.5, 0.5  rotate -x*90
    texture {
      Negro1
    }
    scale <1.1, 1.1, 0.2>
    translate  <9.5, 22.2, -3.4>
  }
  scale 1.2
  translate  <-10.0, -10.2, 1.1>
}
#declare mesa_y_sillas7 = union {
  object { silla_entera24 }
  object { silla_entera25 }
  object { Mesa7 }
  object { silla_entera26 }
  object { silla_entera27 }
  rotate -90.0*z
  translate  <-19.0, 134.0, 0.0>
}
// Include contains 'abrir'
#include "barlaura.i34"

#declare abrir = object {
  abrir_Raw
  texture {
    Color_grey_y_2
  }
  scale <0.5, 0.5, 0.1>
  rotate <-90.0, 90.0, 0.0>
  translate  <99.8, -41.1, -57.0>
}


#declare abrir1 = object {
#include "barlaura.i35"
  texture {
    Color_grey_y_2
  }
  scale <0.5, 0.5, 0.1>
  rotate <-90.0, 90.0, 0.0>
  translate  <99.8, -42.879996, -57.0>
}

#declare abrir2 = object {
#include "barlaura.i35"
  texture {
    Color_grey_y_2
  }
  scale <0.65, 0.5, 0.076923>
  rotate 90.0*z
  translate  <99.8, -44.829996, -54.600001>
}

#declare abrir3 = object {
#include "barlaura.i35"
  texture {
    Color_grey_y_2
  }
  scale <0.65, 0.5, 0.076923>
  rotate 90.0*z
  translate  <99.8, -38.199996, -54.600001>
}
#declare guarda = union {
  object { abrir }
  object { abrir1 }
  object { abrir2 }
  object { abrir3 }
  box { // estante_v17
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.1, 3.9, 2.5>
    rotate 180.0*z
    translate  <100.4, -45.804996, -58.100001>
  }
  box { // estante_v16
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.1, 3.9, 2.5>
    rotate 180.0*z
    translate  <100.4, -38.004996, -58.100001>
  }
  box { // estante_v15
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.1, 3.25, 1.0>
    rotate 180.0*z
    translate  <100.400001, -45.154997, -54.400001>
  }
  box { // estante_v14
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.1, 3.25, 1.0>
    rotate 180.0*z
    translate  <100.400001, -38.589997, -54.400001>
  }
  box { // estante_v13
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 8.84, 3.8>
    rotate 180.0*z
    translate  <105.500002, -41.709997, -57.100001>
  }
  rotate <0.0, 0.0, 180.0>
  translate  <0.25, -17.299999, 54.600001>
}
#declare estante_vasos2 = union {
  box { // estante_v18
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <4.5, 30.0, 0.3>
    rotate -90.0*y
    translate  <-108.200002, 97.900001, -2.6>
  }
  box { // estante_v20
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.500002, 97.900001, 1.6>
  }
  box { // estante_v21
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.5, 98.0, -2.75>
  }
  box { // estante_v22
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.500002, 97.900001, -6.7>
  }
  box { // estante_v23
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.3, 5.0, 4.5>
    rotate -90.0*z
    translate  <-103.500002, 127.700002, -2.6>
  }
  box { // estante_v24
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.5, 98.0, -4.75>
  }
  box { // estante_v25
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.5, 98.0, -0.75>
  }
  cylinder { // palo3
    <0,0,1>, <0,0,0>, 1
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 2.0, 8.8>
    rotate <0.0, 0.0, -180.0>
    translate  <-99.300001, 73.350001, -6.9>
  }
  scale <1.0, 0.175, 1.0>
  translate  <-1.55, -5.45, 0.0>
}
#declare boton_y_color = union {
  cylinder { // boton_gira2
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.15, 0.188571, 0.05>
    rotate <0.0, -90.0, 0.0>
    translate  <102.45, -8.53, 3.25>
  }
  cylinder { // boton_color
    <0,0,1>, <0,0,0>, 1
    texture {
      Verde
    }
    scale <0.0125, 0.015714, 0.05>
    rotate <0.0, -90.0, 0.0>
    translate  <102.425, -9.85, 3.2>
  }
  scale <2.0, 1.590909, 2.0>
  rotate <0.0, 0.0, 0.0>
  translate  <-105.05, 5.320455, -1.9>
}
#declare boton_y_color2 = union {
  cylinder { // boton_gira3
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.15, 0.188571, 0.05>
    rotate <0.0, -90.0, 0.0>
    translate  <102.45, -9.158572, 3.25>
  }
  cylinder { // boton_color1
    <0,0,1>, <0,0,0>, 1
    texture {
      Verde
    }
    scale <0.0125, 0.015714, 0.05>
    rotate <0.0, -90.0, 0.0>
    translate  <102.425, -9.221429, 3.2>
  }
  scale <2.0, 1.590909, 2.0>
  rotate <0.0, 0.0, 0.0>
  translate  <-105.05, 5.320455, -1.9>
}
#declare boton_y_color3 = union {
  cylinder { // boton_gira4
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.15, 0.188571, 0.05>
    rotate <0.0, -90.0, 0.0>
    translate  <102.45, -9.787143, 3.25>
  }
  cylinder { // boton_color2
    <0,0,1>, <0,0,0>, 1
    texture {
      Verde
    }
    scale <0.0125, 0.015714, 0.05>
    rotate <0.0, -90.0, 0.0>
    translate  <102.425, -8.592857, 3.2>
  }
  scale <2.0, 1.590909, 2.0>
  rotate <0.0, 0.0, 0.0>
  translate  <-105.05, 5.320455, -1.9>
}
#declare botoncolor_todo = union {
  object { boton_y_color }
  object { boton_y_color2 }
  object { boton_y_color3 }
  box { // pone_botones
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 1.575, 0.1>
    rotate <180.0, -90.0, 0.0>
    translate  <99.95, -9.2125, 4.65>
  }
  scale <1.0, 5.714286, 1.0>
  rotate <0.0, 0.0, -180.0>
  translate  <1.55, 30.857144, -10.8>
}
#declare Boton_gira_all = union {
  cylinder { // boton_gira
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.35, 0.44, 0.05>
    rotate <0.0, -90.0, 0.0>
    translate  <102.55, -12.647143, 3.325>
  }
  cylinder { // boton_gira1
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.278367, 0.1, 0.056452>
    rotate <-180.0, -43.470478, 90.0>
    translate  <102.5, -12.678572, 3.325>
  }
  scale <2.0, 9.090909, 2.0>
  rotate -180.0*z
  translate  <106.6, 0.454545, -12.7>
}
#declare parrilla_entera = union {
  cylinder { // trozo_parrilla
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  -0.2*y
  }
  cylinder { // trozo_parrill1
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  0.1*y
  }
  cylinder { // trozo_parrill2
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  0.4*y
  }
  cylinder { // trozo_parrill3
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  0.7*y
  }
  cylinder { // trozo_parrill4
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  1.0*y
  }
  cylinder { // trozo_parrill5
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  1.3*y
  }
  cylinder { // trozo_parrill6
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  1.6*y
  }
  cylinder { // trozo_parrill7
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  1.9*y
  }
  cylinder { // trozo_parrill8
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  2.2*y
  }
  cylinder { // trozo_parrill9
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  2.5*y
  }
  cylinder { // trozo_parril10
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.1, 0.1, 5.0>
    rotate -90.0*y
    translate  -0.5*y
  }
  cylinder { // trozo_parril11
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.1, 0.1, 5.0>
    rotate -90.0*y
    translate  4.3*y
  }
  cylinder { // trozo_parril12
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.1, 0.1, 5.0>
    rotate <90.0, -90.0, 0.0>
    translate  <-0.1, 4.4, 0.0>
  }
  cylinder { // trozo_parril13
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  2.8*y
  }
  cylinder { // trozo_parril14
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  3.1*y
  }
  cylinder { // trozo_parril15
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  3.4*y
  }
  cylinder { // trozo_parril16
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  3.7*y
  }
  cylinder { // trozo_parril17
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  4.0*y
  }
  cylinder { // trozo_parril18
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.1, 0.1, 5.0>
    rotate <90.0, -90.0, 0.0>
    translate  <-4.9, 4.4, 0.0>
  }
  cylinder { // trozo_parril19
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 1.75>
    rotate -70.0*y
    translate  <-4.8, 2.5, 0.0>
  }
  cylinder { // trozo_parril20
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 1.75>
    rotate -70.0*y
    translate  <-4.8, 1.3, 0.0>
  }
  cylinder { // trozo_parril21
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 1.3>
    rotate -90.0*x
    translate  <-6.4, 1.25, 0.6>
  }
  scale <1.86, 11.0, 2.0>
  rotate -180.0*z
  translate  <-107.8, 118.700002, -4.75>
}
#declare parrilla_ente1 = union {
  cylinder { // trozo_parril22
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  -0.2*y
  }
  cylinder { // trozo_parril23
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  0.1*y
  }
  cylinder { // trozo_parril24
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  0.4*y
  }
  cylinder { // trozo_parril25
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  0.7*y
  }
  cylinder { // trozo_parril26
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  1.0*y
  }
  cylinder { // trozo_parril27
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  1.3*y
  }
  cylinder { // trozo_parril28
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  1.6*y
  }
  cylinder { // trozo_parril29
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  1.9*y
  }
  cylinder { // trozo_parril30
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  2.2*y
  }
  cylinder { // trozo_parril31
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  2.5*y
  }
  cylinder { // trozo_parril32
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.1, 0.1, 5.0>
    rotate -90.0*y
    translate  -0.5*y
  }
  cylinder { // trozo_parril33
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.1, 0.1, 5.0>
    rotate -90.0*y
    translate  4.3*y
  }
  cylinder { // trozo_parril34
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.1, 0.1, 5.0>
    rotate <90.0, -90.0, 0.0>
    translate  <-0.1, 4.4, 0.0>
  }
  cylinder { // trozo_parril35
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  2.8*y
  }
  cylinder { // trozo_parril36
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  3.1*y
  }
  cylinder { // trozo_parril37
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  3.4*y
  }
  cylinder { // trozo_parril38
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  3.7*y
  }
  cylinder { // trozo_parril39
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 5.0>
    rotate -90.0*y
    translate  4.0*y
  }
  cylinder { // trozo_parril40
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.1, 0.1, 5.0>
    rotate <90.0, -90.0, 0.0>
    translate  <-4.9, 4.4, 0.0>
  }
  cylinder { // trozo_parril41
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 1.75>
    rotate -70.0*y
    translate  <-4.8, 2.5, 0.0>
  }
  cylinder { // trozo_parril42
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 1.75>
    rotate -70.0*y
    translate  <-4.8, 1.3, 0.0>
  }
  cylinder { // trozo_parril43
    <0,0,1>, <0,0,0>, 1
    texture {
      Chrome_Textur1
    }
    scale <0.05, 0.05, 1.3>
    rotate -90.0*x
    translate  <-6.4, 1.25, 0.6>
  }
  scale <1.86, 11.0, 2.0>
  rotate -180.0*z
  translate  <-107.8, 118.7, -1.35>
}
#declare tostadora = union {
  box { // estante_v19
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <4.5, 30.0, 0.3>
    rotate -90.0*y
    translate  <-108.200002, 97.900001, -2.6>
  }
  box { // estante_v26
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.500002, 97.900001, 1.6>
  }
  box { // estante_v27
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 0.3>
    translate  <-103.5, 98.0, -2.0>
  }
  box { // estante_v28
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <5.0, 30.0, 1.0>
    translate  <-103.500002, 97.900001, -6.1>
  }
  box { // estante_v29
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <1.0, 5.0, 4.5>
    rotate -90.0*z
    translate  <-103.5, 126.85, -2.6>
  }
  box { // estante_v32
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <1.0, 5.0, 4.5>
    rotate -90.0*z
    translate  <-103.500002, 69.0, -2.6>
  }
  object { botoncolor_todo }
  object { Boton_gira_all }
  object { parrilla_entera }
  object { parrilla_ente1 }
  cone { // pata
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Color_grey_y_metal
    }
    scale <1.0, 5.714286, 4.0>
    rotate <-180.0, 0.0, 180.0>
    translate  <-99.800001, 73.992859, -4.15>
  }
  cone { // pata3
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Color_grey_y_metal
    }
    scale <1.0, 5.714286, 4.0>
    rotate <-180.0, 0.0, 180.0>
    translate  <-106.350001, 73.992859, -4.15>
  }
  cone { // pata5
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Color_grey_y_metal
    }
    scale <1.0, 5.714286, 4.0>
    rotate <-180.0, 0.0, 180.0>
    translate  <-99.800001, 123.142859, -4.15>
  }
  cone { // pata7
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Color_grey_y_metal
    }
    scale <1.0, 5.714286, 4.0>
    rotate <-180.0, 0.0, 180.0>
    translate  <-106.350001, 123.142859, -4.15>
  }
  scale <0.5, 0.11, 0.5>
  translate  <-53.3, -0.05, 6.0>
}
#declare luz_barra = union {
  box { // caja_energia
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Plastico
    }
    scale <2.0, 2.0, 0.5>
    rotate 0.0*z
    translate  <87.0, -39.0, 27.5>
  }
  cylinder { // fluorescente
    <0,0,1>, <0,0,0>, 1
    texture {
      Blanco_de_luz
    }
    scale <0.2, 0.2, 5.0>
    rotate -90.0*x
    translate  <86.0, -46.0, 27.55>
  }
  cylinder { // fluorescente1
    <0,0,1>, <0,0,0>, 1
    texture {
      Blanco_de_luz
    }
    scale <0.2, 0.2, 5.0>
    rotate -90.0*x
    translate  <88.0, -46.0, 27.55>
  }
  box { // caja_energia1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Plastico
    }
    scale <2.0, 2.0, 0.5>
    rotate 0.0*z
    translate  <87.0, -48.0, 27.5>
  }
  cylinder { // fluorescente2
    <0,0,1>, <0,0,0>, 1
    texture {
      Blanco_de_luz
    }
    scale <0.2, 0.2, 5.0>
    rotate -90.0*x
    translate  <86.0, -55.0, 27.55>
  }
  cylinder { // fluorescente3
    <0,0,1>, <0,0,0>, 1
    texture {
      Blanco_de_luz
    }
    scale <0.2, 0.2, 5.0>
    rotate -90.0*x
    translate  <88.0, -55.0, 27.55>
  }
  box { // caja_energia2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Plastico
    }
    scale <2.0, 2.0, 0.5>
    rotate 0.0*z
    translate  <87.0, -57.0, 27.5>
  }
  scale <2.0, 2.0, 1.0>
  translate  <-87.6, 36.3, 0.0>
}
#declare encimabarraluz = union {
  box { // encima_barra
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Parte_blanca_de_pared
    }
    scale <25.0, 50.0, 3.5>
    rotate 0.0*z
    translate  <83.0, -55.25, 31.5>
  }
  object { luz_barra }
  rotate -180.0*z
}
// Include contains 'vitrina'
#include "barlaura.i38"

#declare vitrina = object {
  vitrina_Raw
  texture {
    Negro
  }
  scale <1.5, 1.5, 0.3>
  rotate 90.0*x
  translate  <59.8, -39.1, 5.2>
}

#declare vitrina1 = object {
#include "barlaura.i39"
  texture {
    Banyado_en_oro
  }
  scale <1.5, 1.5, 15.0>
  rotate 90.0*x
  translate  <59.8, -24.1, 5.2>
}
// Include contains 'vitrina2'
#include "barlaura.i40"

#declare vitrina2 = object {
  vitrina2_Raw
  texture {
    Negro
  }
  scale <1.5, 1.5, 0.3>
  rotate 90.0*x
  translate  <59.8, -24.1, 5.2>
}
#declare vitrina3 = object {
#include "barlaura.i39"
  texture {
    Banyado_en_oro
  }
  scale <1.5, 1.5, 15.0>
  rotate <90.0, 0.0, 180.0>
  translate  <59.75, -39.1, 5.25>
}
#declare vitrina_entera = union {
  object { vitrina }
  object { vitrina1 }
  object { vitrina2 }
  object { vitrina3 }
  box { // abajo_vitrina
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Banyado_en_oro
    }
    scale <2.3, 7.35, 0.1>
    translate  <59.75, -31.8, 4.0>
  }
  box { // abajo_vitrina1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <2.0, 7.65, 0.1>
    translate  <59.650001, -31.75, 3.8>
  }
  box { // cristal_vitrina
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco_con_mas_filtro
    }
    scale <1.0, 7.65, 0.07>
    rotate -65.0*y
    translate  <58.0, -31.75, 6.8>
  }
  box { // cristal_vitri1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco_con_mas_filtro
    }
    scale <1.0, 7.65, 0.07>
    rotate <0.0, -65.0, -180.0>
    translate  <61.55, -31.75, 6.85>
  }
  box { // cristal_vitri2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco_con_mas_filtro
    }
    scale <1.4, 7.65, 0.07>
    translate  <59.800001, -31.75, 7.7>
  }
  cone { // pata9
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.628571, 2.0>
    rotate <-180.0, 0.0, 0.0>
    translate  <61.375001, -38.345715, 5.175>
  }
  cone { // pata11
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.628571, 2.0>
    rotate <-180.0, 0.0, 0.0>
    translate  <58.275001, -38.345715, 5.175>
  }
  cone { // pata13
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.628571, 2.0>
    rotate <-180.0, 0.0, 0.0>
    translate  <58.275001, -25.345715, 5.175>
  }
  cone { // pata15
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Color_grey_y_metal
    }
    scale <0.5, 0.628571, 2.0>
    rotate <-180.0, 0.0, 0.0>
    translate  <61.375001, -25.345715, 5.175>
  }
  scale <2.0, 2.0, 1.0>
  rotate -180.0*z
  translate  <60.0, -36.6, 0.55>
}
// Include contains 'Caja'
#include "barlaura.i42"

#declare Caja = object {
  Caja_Raw
  scale <3.0, 3.0, 6.0>
  rotate <90.0, 0.0, -90.0>
  translate  <3.0, 1.0, 4.0>
}
#declare para_ticket = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <-1.0, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  scale <1.0, 1.0, 2.0>
  rotate <90.0, 0.0, -90.0>
  translate  <-0.8, 0.8, 4.45>
}
#declare grupo_botones = union {
  box { // boton
    <-1, -1, -1>, <1, 1, 1>
    texture {
      boton_naranja
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-2.3, -0.95, 3.2>
  }
  box { // boton1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-2.0, -0.95, 3.2>
  }
  box { // boton2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-2.0, -1.25, 3.1>
  }
  box { // boton3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-2.3, -1.25, 3.1>
  }
  box { // boton5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-2.3, -1.55, 3.0>
  }
  box { // boton6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-2.0, -1.55, 3.0>
  }
  box { // boton7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      boton_naranja
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-2.0, -1.85, 2.9>
  }
  box { // boton8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-2.3, -1.85, 2.9>
  }
  scale <1.5, 1.5, 1.0>
  rotate 5.0*x
  translate  <1.3, 0.65, 0.1>
}
#declare grupo_botones2 = union {
  box { // boton19
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-0.4, -1.85, 2.9>
  }
  box { // boton18
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale <0.25, 0.1, 0.1>
    rotate <20.0, 0.0, 0.0>
    translate  <-0.85, -1.85, 2.9>
  }
  box { // boton17
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-0.4, -1.55, 3.0>
  }
  box { // boton9
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-1.0, -0.95, 3.2>
  }
  box { // boton10
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-0.7, -0.95, 3.2>
  }
  box { // boton11
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-0.4, -0.95, 3.2>
  }
  box { // boton12
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-1.0, -1.25, 3.1>
  }
  box { // boton13
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-0.4, -1.25, 3.1>
  }
  box { // boton14
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-1.0, -1.55, 3.0>
  }
  box { // boton15
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-0.7, -1.25, 3.1>
  }
  box { // boton16
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <-0.7, -1.55, 3.0>
  }
  scale <1.5, 1.5, 1.0>
  rotate 5.0*x
  translate  <0.6, 0.65, 0.1>
}
#declare Grupo_botones3 = union {
  box { // boton20
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <0.4, -0.95, 3.2>
  }
  box { // boton21
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <0.7, -0.95, 3.2>
  }
  box { // boton22
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <0.4, -1.25, 3.1>
  }
  box { // boton23
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <0.7, -1.25, 3.1>
  }
  box { // boton24
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <0.4, -1.55, 3.0>
  }
  box { // boton25
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <0.7, -1.55, 3.0>
  }
  box { // boton26
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <0.4, -1.85, 2.9>
  }
  box { // boton27
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <0.7, -1.85, 2.9>
  }
  box { // boton28
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Amarillo
    }
    scale <0.1, 0.25, 0.1>
    rotate <20.0, 0.0, 0.0>
    translate  <1.0, -1.1, 3.15>
  }
  box { // boton29
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul
    }
    scale <0.1, 0.25, 0.1>
    rotate <20.0, 0.0, 0.0>
    translate  <1.0, -1.7, 2.95>
  }
  box { // boton30
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <1.3, -0.95, 3.2>
  }
  box { // boton31
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <1.6, -0.95, 3.2>
  }
  box { // boton32
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <1.3, -1.25, 3.1>
  }
  box { // boton33
    <-1, -1, -1>, <1, 1, 1>
    texture {
      gris
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <1.6, -1.25, 3.1>
  }
  box { // boton34
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <1.3, -1.55, 3.0>
  }
  box { // boton35
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul
    }
    scale 0.1
    rotate <20.0, 0.0, 0.0>
    translate  <1.6, -1.55, 3.0>
  }
  box { // boton36
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul
    }
    scale <0.25, 0.1, 0.1>
    rotate <20.0, 0.0, 0.0>
    translate  <1.45, -1.85, 2.9>
  }
  scale <1.5, 1.5, 1.0>
  rotate 5.0*x
  translate  <0.1, 0.65, 0.1>
}
// Include contains 'Llave'
#include "barlaura.i43"

#declare Llave = object {
  Llave_Raw
  texture {
    gris
  }
  scale <0.5, 0.5, 0.1>
  rotate <90.0, 0.0, 65.0>
  translate  <2.0, 0.4, 4.15>
}
#declare caja_botones = union {
  object { Caja }
  object { para_ticket }
  object { grupo_botones }
  object { grupo_botones2 }
  object { Grupo_botones3 }
  box { // Pantalla
    <-1, -1, -1>, <1, 1, 1>
    texture {
      negro_fuerte
    }
    scale <1.3, 1.2, 0.03>
    rotate 60.0*x
    translate  <1.15, 1.55, 5.05>
  }
  box { // palanquita
    <-1, -1, -1>, <1, 1, 1>
    texture {
      negro_fuerte
    }
    scale <0.1, 0.1, 0.3>
    translate  <0.3, 0.7, 3.9>
  }
  object { Llave }
  cylinder { // mete_llave
    <0,0,1>, <0,0,0>, 1
    texture {
      gris
    }
    scale <0.3, 0.3, 0.03>
    rotate <25.0, 0.0, 0.0>
    translate  <2.05, 0.5, 3.8>
  }
  texture {
    Blanco_pastel
  }
}
#declare caja_dineros = union {
  box { // guarda_dineros
    <-1, -1, -1>, <1, 1, 1>
    texture {
      negro_flojo
    }
    scale <3.0, 4.0, 1.0>
  }
  box { // guarda_dinero1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      negro_flojo
    }
    scale <2.8, 3.9, 0.8>
    translate  -0.2*y
  }
  cylinder { // cierre
    <0,0,1>, <0,0,0>, 1
    texture {
      negro_flojo
    }
    scale <0.5, 0.5, 0.1>
    rotate -90.0*x
    translate  -4.2*y
  }
}
#declare Caja_dineros = union {
  object { caja_botones }
  object { caja_dineros }
  scale <1.0, 1.0, 0.8>
  rotate <0.0, 0.0, 90.0>
  translate  <-104.0, 60.0, 2.7>
}
#declare marco_cuadro = union {
  superellipsoid { // SuprQ001
    <1.0, 0.1>
    texture {
      Gold_Texture1
    }
    scale <0.8, 1.0, 10.0>
    rotate <-90.0, 0.0, -90.0>
    translate  10.45*z
  }
  superellipsoid { // SuprQ2
    <1.0, 0.1>
    texture {
      Gold_Texture1
    }
    scale <0.8, 1.0, 10.0>
    rotate <0.0, 0.0, -90.0>
    translate  <-9.1, 0.0, 0.9>
  }
  superellipsoid { // SuprQ3
    <1.0, 0.1>
    texture {
      Gold_Texture1
    }
    scale <0.8, 1.0, 10.0>
    rotate <0.0, 0.0, -90.0>
    translate  <9.1, 0.0, 0.9>
  }
  superellipsoid { // SuprQ4
    <1.0, 0.1>
    texture {
      Gold_Texture1
    }
    scale <0.8, 1.0, 10.0>
    rotate <-90.0, 0.0, -90.0>
    translate  -8.65*z
  }
  box { // cristal
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco_con_filtro
      scale <2.0, 2.0, 1.0>
      rotate 90.0*x
  translate <-1.000000, 1.000000, -1.000000>
    }
    scale <8.5, 0.3, 9.0>
    translate  <0.1, 0.5, 0.85>
  }
  box { // foto
    <-1, -1, -1>, <1, 1, 1>
    texture {
      publicidad_heineken
      scale <2.0, 2.0, 1.0>
      rotate <90.0, 0.0, -180.0>
  translate <1.000000, 1.000000, -1.000000>
    }
    scale <8.5, 0.5, 9.0>
    translate  <0.15, -0.25, 1.05>
  }
  scale <0.4, 0.4, 0.7>
  translate  <8.2, 51.3, 15.0>
}
// Include contains 'frontal_maquina'
#include "barlaura.i44"

#declare frontal_maquina = object {
  frontal_maquina_Raw
  texture {
    Chrome_Textur2
  }
  scale <2.0, 2.0, 4.0>
  rotate <90.0, 0.0, -90.0>
  translate  <44.5, 32.0, 4.15>
}
// Include contains 'mete_dineros'
#include "barlaura.i45"

#declare mete_dineros = object {
  mete_dineros_Raw
  texture {
    Negro
  }
  scale <0.7, 0.7, 0.1>
  rotate 90.0*x
  translate  <43.0, 35.0, 6.85>
}
#declare metedineros = union {
  object { mete_dineros }
  cylinder { // mete_dineros2
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.2, 0.2, 0.05>
    rotate -90.0*x
    translate  <43.3, 34.95, 6.4>
  }
}
//
// Include file contains 'suelta_dineros'
//
#include "barlaura.i46"
#declare suelta_dineros = object {
  suelta_dineros_Raw
  texture {
    Chrome_Textur2
  }
  scale <1.0, 0.5, 1.0>
  rotate 35.0*x
  translate  <42.5, 32.528755, 3.522982>
}
#declare maquina_dineros = union {
  object { frontal_maquina }
  box { // atras_maquina
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Azul_metalico
    }
    scale 2.0
    translate  <42.5, 36.0, 4.15>
  }
  object { metedineros }
  object { suelta_dineros }
  rotate 0.0*z
}
// Include contains 'Mueble_negro'
#include "barlaura.i47"

#declare Mueble_negro = object {
  Mueble_negro_Raw
  texture {
    Negro
  }
  scale <4.5, 4.5, 5.0>
  rotate <90.0, 0.0, 90.0>
  translate  <40.0, 34.0, -2.35>
}
#declare Mueble_y_rayas = union {
  object { Mueble_negro }
  box { // lineas_mueble
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rojo
    }
    scale <1.0, 0.05, 0.05>
    rotate <0.0, -45.0, -15.0>
    translate  <44.250001, 32.3, -0.55>
  }
  box { // lineas_mueble1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rojo
    }
    scale <1.3, 0.05, 0.05>
    rotate <0.0, -45.0, -15.0>
    translate  <44.000001, 32.25, -0.35>
  }
  box { // lineas_mueble2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Rojo
    }
    scale <1.6, 0.05, 0.05>
    rotate <0.0, -45.0, -15.0>
    translate  <43.800001, 32.2, -0.15>
  }
}
#declare maquina_y_mueble = union {
  object { maquina_dineros }
  object { Mueble_y_rayas }
  rotate -180.0*z
}
//
// Include file contains 'Botella_vino'
//
#include "barlaura.i48"
#declare Botella_vino = object {
  Botella_vino_Raw
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.5, 0.5, 0.9>
  rotate 180.0*z
  translate  <-107.0, 66.3, 4.6>
}
#declare plastico_y_cafe = union {
  cylinder { // plastico
    <0,0,1>, <0,0,0>, 1
    texture {
      Plastico_cafe
    }
    translate  <0.0, -1.1, 1.3>
  }
  cylinder { // cafe
    <0,0,1>, <0,0,0>, 1
    texture {
      Cafe
    }
    scale <0.9, 0.9, 1.0>
    translate  <0.0, -1.1, 1.3>
  }
  translate  0.4*z
}
#declare plastico_entero = union {
  box { // parte_trasera
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro_cafe
    }
    scale <1.0, 1.0, 2.0>
    translate  <0.0, 1.0, 2.0>
  }
  box { // parte_inferior
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro_cafe
    }
    scale <1.0, 0.1, 1.5>
    rotate -90.0*x
    translate  <0.0, -1.4, 0.1>
  }
}
#declare mango = lathe {
  linear_spline
  13  // control points
  <0.004146, -0.834404>,
  <0.375281, -0.812663>,
  <0.424654, -0.570197>,
  <0.372306, -0.406065>,
  <0.424623, -0.182815>,
  <0.367908, -0.005651>,
  <0.396927, 0.230812>,
  <0.398454, 0.243257>,
  <0.341003, 0.389599>,
  <0.420935, 0.611553>,
  <0.397959, 0.796066>,
  <0.267645, 0.958655>,
  <0.015012, 1.014386>
  rotate <90,0,90>
  texture {
    Negro_cafe
  }
  scale 0.5
  rotate -90.0*y
  translate  <-2.0, -0.7, 1.0>
}
#declare palanca_entera = union {
  object { mango }
  cylinder { // palanca
    <0,0,1>, <0,0,0>, 1
    texture {
      Dorado_cafe
    }
    scale <0.1, 0.1, 1.0>
    rotate -90.0*y
    translate  <-0.75, -0.7, 1.0>
  }
}
#declare Plato_cafe = lathe {
  linear_spline
  6  // control points
  <0.005847, -0.005847>,
  <1.874423, 0.002309>,
  <2.02093, 0.93952>,
  <1.900462, 0.941151>,
  <1.774663, 0.10586>,
  <0.005847, 0.10003>
  rotate <90,0,90>
  texture {
    Negro_cafe
  }
  scale <0.4, 0.4, 0.2>
  translate  <0.0, -1.7, 0.205>
}
#declare Triangulo = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-1.0, -1.0>,
  <-0.864387, -0.993704>,
  <1.0, 1.0>,
  <-0.496342, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Negro_cafe
  }
  scale <0.7, 0.7, 0.1>
  rotate <20.0, -90.0, 0.0>
  translate  <1.15, -2.1, 1.5>
}
#declare aplasta_entero = union {
  object { Triangulo }
  cylinder { // aplasta_cafe
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro_cafe
    }
    scale <0.5, 0.5, 0.1>
    translate  <1.3, -2.7, 0.8>
  }
}
#declare cafe_molido = union {
  box { // sujeta_cafe
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Plastico_cafe
    }
    translate  <0.0, 1.0, 5.0>
  }
  box { // cafe_para_moler
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cafe
    }
    scale <0.95, 0.95, 0.9>
    translate  <0.0, 1.0, 4.9>
  }
}
#declare molinillo = union {
  object { plastico_y_cafe }
  superellipsoid { // Parte_arriba
    <1.0, 0.1>
    texture {
      Dorado_cafe
    }
    scale <1.0, 1.0, 0.7>
    translate  <0.0, -1.1, 3.3>
  }
  superellipsoid { // Parte_arriba1
    <1.0, 0.1>
    texture {
      Dorado_cafe
    }
    scale <1.0, 1.0, 0.5>
    translate  <0.0, -1.1, 1.3>
  }
  object { plastico_entero }
  object { palanca_entera }
  object { Plato_cafe }
  object { aplasta_entero }
  object { cafe_molido }
  rotate 90.0*z
  translate  <-106.0, 44.0, 1.9>
}
#declare plastico_y_ca1 = union {
  cylinder { // plastico1
    <0,0,1>, <0,0,0>, 1
    texture {
      Plastico_cafe
    }
    translate  <0.0, -1.1, 1.3>
  }
  cylinder { // cafe1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cafe
    }
    scale <0.9, 0.9, 1.0>
    translate  <0.0, -1.1, 1.3>
  }
  translate  0.4*z
}
#declare plastico_ente1 = union {
  box { // parte_trasera1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro_cafe
    }
    scale <1.0, 0.1, 2.0>
    translate  2.0*z
  }
  box { // parte_inferio1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro_cafe
    }
    scale <1.0, 0.1, 1.5>
    rotate -90.0*x
    translate  <0.0, -1.4, 0.1>
  }
}
#declare mango1 = lathe {
  linear_spline
  13  // control points
  <0.004146, -0.834404>,
  <0.375281, -0.812663>,
  <0.424654, -0.570197>,
  <0.372306, -0.406065>,
  <0.424623, -0.182815>,
  <0.367908, -0.005651>,
  <0.396927, 0.230812>,
  <0.398454, 0.243257>,
  <0.341003, 0.389599>,
  <0.420935, 0.611553>,
  <0.397959, 0.796066>,
  <0.267645, 0.958655>,
  <0.015012, 1.014386>
  rotate <90,0,90>
  texture {
    Negro_cafe
  }
  scale 0.5
  rotate -90.0*y
  translate  <-2.0, -0.7, 1.0>
}
#declare palanca_enter1 = union {
  object { mango1 }
  cylinder { // palanca1
    <0,0,1>, <0,0,0>, 1
    texture {
      Dorado_cafe
    }
    scale <0.1, 0.1, 1.0>
    rotate -90.0*y
    translate  <-0.75, -0.7, 1.0>
  }
}
#declare Plato_cafe1 = lathe {
  linear_spline
  6  // control points
  <0.005847, -0.005847>,
  <1.874423, 0.002309>,
  <2.02093, 0.93952>,
  <1.900462, 0.941151>,
  <1.774663, 0.10586>,
  <0.005847, 0.10003>
  rotate <90,0,90>
  texture {
    Negro_cafe
  }
  scale <0.4, 0.4, 0.2>
  translate  <0.0, -1.7, 0.2>
}
#declare Triangulo1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-1.0, -1.0>,
  <-0.864387, -0.993704>,
  <1.0, 1.0>,
  <-0.496342, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Negro_cafe
  }
  scale <0.7, 0.7, 0.1>
  rotate <20.0, -90.0, 0.0>
  translate  <1.15, -2.1, 1.5>
}
#declare aplasta_enter1 = union {
  object { Triangulo1 }
  cylinder { // aplasta_cafe1
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro_cafe
    }
    scale <0.5, 0.5, 0.1>
    translate  <1.3, -2.7, 0.8>
  }
}
#declare guarda_cafe = union {
  object { plastico_y_ca1 }
  superellipsoid { // Parte_arriba2
    <1.0, 0.1>
    texture {
      Dorado_cafe
    }
    scale <1.0, 1.0, 0.7>
    translate  <0.0, -1.1, 3.3>
  }
  superellipsoid { // Parte_arriba3
    <1.0, 0.1>
    texture {
      Dorado_cafe
    }
    scale <1.0, 1.0, 0.5>
    translate  <0.0, -1.1, 1.3>
  }
  object { plastico_ente1 }
  object { palanca_enter1 }
  object { Plato_cafe1 }
  object { aplasta_enter1 }
  rotate 90.0*z
  translate  <-106.0, 51.0, 1.9>
}
#declare partearriba = union {
  box { // c2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Banyado_en_oro
    }
    scale <2.3, 0.8, 0.3>
    translate  <0.0, -0.2, 1.7>
  }
  box { // bcup1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale 0.1
    rotate -20.0*x
    translate  <0.95, 0.55, 1.7>
  }
  cylinder { // botup2
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.15, 0.15, 0.1>
    rotate <-90.0, -90.0, 0.0>
    translate  <-1.95, 0.7, 1.7>
  }
  box { // bcup
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale 0.1
    rotate -20.0*x
    translate  <-1.3, 0.55, 1.7>
  }
  cylinder { // botup1
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.15, 0.15, 0.1>
    rotate <-90.0, -90.0, 0.0>
    translate  <1.95, 0.7, 1.7>
  }
  cylinder { // botup
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.15, 0.15, 0.1>
    rotate <90.0, -90.0, 0.0>
    translate  <1.55, 0.7, 1.7>
  }
}
#declare abajo = union {
  cone { // patas3
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Negro
    }
    scale <0.2, 0.2, 0.4>
    rotate 180.0*x
    translate  <-1.8, -0.8, 0.1>
  }
  cone { // patas2
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Negro
    }
    scale <0.2, 0.2, 0.4>
    rotate 180.0*x
    translate  <1.9, -0.8, 0.1>
  }
  cone { // patas1
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Negro
    }
    scale <0.2, 0.2, 0.4>
    rotate 180.0*x
    translate  <-1.8, 0.8, 0.1>
  }
  cone { // patas
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Negro
    }
    scale <0.2, 0.2, 0.4>
    rotate 180.0*x
    translate  <1.9, 0.8, 0.1>
  }
  cylinder { // b2
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.15, 0.15, 0.2>
    rotate -90.0*x
    translate  <-1.9, 0.9, 0.0>
  }
  cylinder { // b1
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.15, 0.15, 0.2>
    rotate -90.0*x
    translate  <1.9, 0.9, 0.0>
  }
  box { // c1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <2.3, 1.0, 0.2>
  }
}
#declare tuboa = union {
  cylinder { // tubo96
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.3>
    translate  <-2.07, 0.0, 0.62>
  }
  cylinder { // tubo97
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.2>
    rotate 45.0*y
    translate  <-2.08, 0.0, 0.9>
  }
  cylinder { // tubo98
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.4>
    translate  <-1.95, 0.0, 1.0>
  }
  cylinder { // fin_de_tuboa
    <0,0,1>, <0,0,0>, 1
    scale <0.08, 0.08, 0.1>
    rotate 90.0*z
    translate  <-2.1, 0.0, 0.55>
  }
  texture {
    Color_grey_y_metal
  }
  rotate -90.0*z
  translate  <-2.0, -1.6, 0.0>
}
#declare tuboa1 = union {
  cylinder { // tubo99
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.2>
    translate  <-2.07, 0.0, 0.74>
  }
  cylinder { // tubo100
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.2>
    rotate 45.0*y
    translate  <-2.08, 0.0, 0.9>
  }
  cylinder { // tubo101
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.4>
    translate  <-1.95, 0.0, 1.0>
  }
  cylinder { // fin_de_tuboa1
    <0,0,1>, <0,0,0>, 1
    scale <0.08, 0.08, 0.1>
    rotate 90.0*z
    translate  <-2.1, 0.0, 0.65>
  }
  texture {
    Color_grey_y_metal
  }
  rotate -90.0*z
  translate  <1.55, -1.6, 0.0>
}
#declare tuboa2 = union {
  cylinder { // tubo102
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.3>
    translate  <-2.07, 0.0, 0.62>
  }
  cylinder { // tubo103
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.2>
    rotate 45.0*y
    translate  <-2.08, 0.0, 0.9>
  }
  cylinder { // tubo104
    <0,0,1>, <0,0,0>, 1
    scale <0.05, 0.05, 0.4>
    translate  <-1.95, 0.0, 1.0>
  }
  cylinder { // fin_de_tuboa2
    <0,0,1>, <0,0,0>, 1
    scale <0.08, 0.08, 0.1>
    rotate 90.0*z
    translate  <-2.1, 0.0, 0.55>
  }
  texture {
    Color_grey_y_metal
  }
  rotate -90.0*z
  translate  <1.95, -1.6, 0.0>
}
#declare trapezios_esos = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-0.523566, -1.0>,
  <0.51676, -1.0>,
  <1.010465, 1.0>,
  <-1.0, 1.0>,
  <-0.523566, -1.0>
  rotate -x*90
  scale 0.3
  rotate 90.0*x
  translate  <-1.3, 0.05, 1.1>
}
#declare paratasas = union {
  cylinder { // Cylndr001
    <0,0,1>, <0,0,0>, 1
    scale <0.2, 0.2, 0.17>
    translate  <-1.3, 0.15, 0.75>
  }
  box { // fin_de_trapesio
    <-1, -1, -1>, <1, 1, 1>
    scale <0.1, 0.1, 0.3>
    translate  <-1.3, -0.15, 0.5>
  }
  object { trapezios_esos }
  texture {
    Color_grey_y_metal
  }
  translate  0.2*x
}
#declare trapezios_eso1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-0.523566, -1.0>,
  <0.51676, -1.0>,
  <1.010465, 1.0>,
  <-1.0, 1.0>,
  <-0.523566, -1.0>
  rotate -x*90
  scale 0.3
  rotate 90.0*x
  translate  <-1.3, 0.05, 1.1>
}
#declare paratasas1 = union {
  cylinder { // Cylndr2
    <0,0,1>, <0,0,0>, 1
    scale <0.2, 0.2, 0.17>
    translate  <-1.3, 0.15, 0.75>
  }
  box { // fin_de_trapes1
    <-1, -1, -1>, <1, 1, 1>
    scale <0.1, 0.1, 0.3>
    translate  <-1.3, -0.15, 0.5>
  }
  object { trapezios_eso1 }
  texture {
    Color_grey_y_metal
  }
  translate  1.95*x
}
#declare Cortando_esfera = difference {
  sphere { // Esfera_pa_corta
    <0,0,0>,1
    hollow
    scale 0.2
    translate  <10.0, -2.4, 0.1>
  }
  box { // corta_esfera
    <-1, -1, -1>, <1, 1, 1>
    scale 0.5
    translate  <10.0, -2.5, -0.4>
  }
  texture {
    Banyado_en_oro
  }
}
#declare Mete_cafe = union {
  object { Cortando_esfera }
  cylinder { // Sale_cafe1
    <0,0,1>, <0,0,0>, 1 open
    texture {
      Banyado_en_oro
    }
    scale <0.04, 0.04, 0.1>
    rotate <-25.0, 0.0, 0.0>
    translate  <10.1, -2.3, 0.25>
  }
  cylinder { // Sale_cafe
    <0,0,1>, <0,0,0>, 1 open
    texture {
      Banyado_en_oro
    }
    scale <0.04, 0.04, 0.1>
    rotate <-25.0, 0.0, 0.0>
    translate  <9.9, -2.3, 0.25>
  }
  cylinder { // tubito
    <0,0,1>, <0,0,0>, 1
    texture {
      Banyado_en_oro
    }
    scale <0.05, 0.05, 0.2>
    rotate <55.0, 0.0, 0.0>
    translate  <10.0, -2.505, 0.2>
  }
  cylinder { // finito
    <0,0,1>, <0,0,0>, 1
    texture {
      Banyado_en_oro
    }
    scale <0.09, 0.09, 0.01>
    rotate -90.0*x
    translate  <10.0, -2.65, 0.3>
  }
  cylinder { // partemango2
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.07, 0.07, 0.5>
    rotate -90.0*x
    translate  <10.0, -3.15, 0.3>
  }
  cylinder { // partemango1
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.1, 0.1, 0.6>
    rotate <90.0, -90.0, 0.0>
    translate  <10.0, -3.15, 0.3>
  }
  scale 0.8
  rotate 90.0*z
  translate  <-1.2, -7.65, 0.12>
}
#declare Cortando_esfe1 = difference {
  sphere { // Esfera_pa_cor1
    <0,0,0>,1
    scale 0.2
    translate  <10.0, -2.4, 0.1>
  }
  box { // corta_esfera1
    <-1, -1, -1>, <1, 1, 1>
    scale 0.5
    translate  <10.0, -2.5, -0.4>
  }
  texture {
    Banyado_en_oro
  }
}
#declare Mete_cafe1 = union {
  object { Cortando_esfe1 }
  cylinder { // Sale_cafe2
    <0,0,1>, <0,0,0>, 1 open
    texture {
      Banyado_en_oro
    }
    scale <0.04, 0.04, 0.1>
    rotate <-25.0, 0.0, 0.0>
    translate  <10.1, -2.3, 0.25>
  }
  cylinder { // Sale_cafe3
    <0,0,1>, <0,0,0>, 1 open
    texture {
      Banyado_en_oro
    }
    scale <0.04, 0.04, 0.1>
    rotate <-25.0, 0.0, 0.0>
    translate  <9.9, -2.3, 0.25>
  }
  cylinder { // tubito1
    <0,0,1>, <0,0,0>, 1
    texture {
      Banyado_en_oro
    }
    scale <0.05, 0.05, 0.2>
    rotate <55.0, 0.0, 0.0>
    translate  <10.0, -2.505, 0.2>
  }
  cylinder { // finito1
    <0,0,1>, <0,0,0>, 1
    texture {
      Banyado_en_oro
    }
    scale <0.09, 0.09, 0.01>
    rotate -90.0*x
    translate  <10.0, -2.65, 0.3>
  }
  cylinder { // partemango3
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.07, 0.07, 0.5>
    rotate -90.0*x
    translate  <10.0, -3.15, 0.3>
  }
  cylinder { // partemango4
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.1, 0.1, 0.6>
    rotate <90.0, -90.0, 0.0>
    translate  <10.0, -3.15, 0.3>
  }
  scale 0.8
  rotate -90.0*z
  translate  <1.35, 8.35, 0.12>
}
#declare cafetera_full = union {
  object { partearriba }
  object { abajo }
  box { // espalda
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <2.3, 1.1, 0.4>
    rotate -90.0*x
    translate  <0.0, -0.65, 0.9>
  }
  box { // lateral
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.05, 0.8, 0.8>
    translate  <2.35, -0.2, 0.9>
  }
  box { // lateral1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_grey_y_metal
    }
    scale <0.05, 0.8, 0.8>
    translate  <-2.35, -0.2, 0.9>
  }
  box { // esquinales
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Banyado_en_oro
    }
    scale <0.1, 0.9, 0.2>
    translate  <-2.4, -0.1, 1.9>
  }
  object { tuboa }
  object { tuboa1 }
  box { // esquinales1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Banyado_en_oro
    }
    scale <0.1, 0.9, 0.2>
    translate  <2.4, -0.1, 1.9>
  }
  object { tuboa2 }
  object { paratasas }
  object { paratasas1 }
  object { Mete_cafe }
  object { Mete_cafe1 }
  scale 3.5
  rotate -90.0*z
  translate  <-104.5, 28.0, 3.12>
}
#declare Botella3 = object {
#include "barlaura.i49"
  texture {
    Cristal_blanco
  }
  hollow
  scale <0.4, 0.4, 0.55>
  rotate <0.0, 0.0, 0.0>
  translate  <-106.85, 30.0, 25.75>
}
#declare Botella4 = object {
#include "barlaura.i49"
   texture {
    Cristal_Verde
  }
  hollow
  scale <0.4, 0.4, 0.55>
  rotate <0.0, 0.0, 0.0>
  translate  <-106.85, 52.0, 25.75>
}
#declare Botella5 = object {
#include "barlaura.i49"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.4, 0.4, 0.55>
  rotate <0.0, 0.0, 0.0>
  translate  <-106.85, 57.0, 25.75>
}
#declare Botella_cerveza = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -21.0, 17.55>
}
#declare Botella_cerve1 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -24.0, 17.55>
}
#declare Botella_cerve2 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -27.0, 17.55>
}
#declare Botella_cerve3 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -30.0, 17.55>
}
#declare Cervezas = union {
  object { Botella_cerveza }
  object { Botella_cerve1 }
  object { Botella_cerve2 }
  object { Botella_cerve3 }
  rotate -180.0*z
}
#declare Botella_cerve4 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -21.0, 17.55>
}
#declare Botella_cerve5 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -24.0, 17.55>
}
#declare Botella_cerve6 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -27.0, 17.55>
}
#declare Botella_cerve7 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -30.0, 17.55>
}
#declare Botella_suelta = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  translate  <106.85, -68.0, 21.5>
}
#declare Cervezas1 = union {
  object { Botella_cerve4 }
  object { Botella_cerve5 }
  object { Botella_cerve6 }
  object { Botella_cerve7 }
  object { Botella_suelta }
  rotate -180.0*z
  translate  <0.0, 15.15, 3.95>
}
#declare Botella_negra = object {
#include "barlaura.i61"
  texture {
    Cristal_negro
  }
  hollow
  scale 0.6
  rotate <0.0, 0.0, 180.0>
  translate  <106.85, -7.35, 21.7>
}
#declare Botella_negra2 = object {
#include "barlaura.i61"
  texture {
    Cristal_negro
  }
  hollow
  scale 0.6
  rotate <0.0, 0.0, 180.0>
  translate  <106.85, -11.35, 21.7>
}
#declare Botella_negra3 = object {
#include "barlaura.i61"
  texture {
    Cristal_negro
  }
  hollow
  scale 0.6
  rotate <0.0, 0.0, 180.0>
  translate  <106.85, -15.35, 21.7>
}
#declare Botellas_negras = union {
  object { Botella_negra }
  object { Botella_negra2 }
  object { Botella_negra3 }
  rotate -180.0*z
}
#declare Botella_amarilla = object {
#include "barlaura.i61"
  texture {
    Cristal_amarillo
  }
  hollow
  scale 0.6
  rotate <0.0, 0.0, 180.0>
  translate  <106.85, -7.35, 21.7>
}
#declare Botella_amarilla2 = object {
#include "barlaura.i61"
  texture {
    Cristal_amarillo
  }
  hollow
  scale 0.6
  rotate <0.0, 0.0, 180.0>
  translate  <106.85, -11.35, 21.7>
}
#declare Botella_amarilla3 = object {
#include "barlaura.i61"
  texture {
    Cristal_amarillo
  }
  hollow
  scale 0.6
  rotate <0.0, 0.0, 180.0>
  translate  <106.85, -15.35, 21.7>
}
#declare Botellas_yellows = union {
  object { Botella_amarilla }
  object { Botella_amarilla2 }
  object { Botella_amarilla3 }
  rotate -180.0*z
  translate  <0.0, 43.4, -3.65>
}
#declare Botella_vino1 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.5, 0.5, 0.9>
  translate  <106.0, -67.0, 22.65>
}
#declare Botella_vino2 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.5, 0.5, 0.9>
  translate  <106.0, -72.0, 22.65>
}
#declare Botellas_vino = union {
  object { Botella_vino1 }
  object { Botella_vino2 }
  rotate -180.0*z
}
#declare Botella_verde2 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  rotate 180.0*z
  translate  <-102.4, 38.55, -2.95>
}
#declare Botella_verde3 = object {
#include "barlaura.i52"
  texture {
    Cristal_Verde
  }
  hollow
  scale <0.3, 0.3, 0.5>
  rotate 180.0*z
  translate  <-102.4, 42.55, -2.95>
}
#declare fila_tubos = union {
  cylinder { // tubo
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo1
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo2
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo9
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
}
#declare fila_tubos_plus = union {
  cylinder { // tubo3
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo4
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo10
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo11
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
}
#declare fila_tubos_pl1 = union {
  cylinder { // tubo5
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo6
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo12
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo13
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  4.0*y
}
#declare fila_tubos_pl2 = union {
  cylinder { // tubo7
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo8
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo14
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo15
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -4.0*y
}
#declare fila_tubos1 = union {
  cylinder { // tubo16
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo17
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo18
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo19
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -4.0*y
}
#declare fila_tubos2 = union {
  cylinder { // tubo20
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo21
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo22
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo23
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -8.0*y
}
#declare fila_tubos3 = union {
  cylinder { // tubo24
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo25
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo26
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo27
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -12.0*y
}
#declare fila_tubos4 = union {
  cylinder { // tubo28
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo29
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo30
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo31
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -16.0*y
}
#declare fila_tubos5 = union {
  cylinder { // tubo32
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo33
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo34
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo35
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -20.0*y
}
#declare fila_tubos_pl3 = union {
  cylinder { // tubo36
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo37
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo38
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo39
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -8.0*y
}
#declare fila_tubos_pl4 = union {
  cylinder { // tubo40
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo41
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo42
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo43
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -12.0*y
}
#declare fila_tubos_pl5 = union {
  cylinder { // tubo44
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo45
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo46
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo47
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -16.0*y
}
#declare fila_tubos6 = union {
  cylinder { // tubo48
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo49
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo50
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo51
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -24.0*y
}
#declare fila_tubos_pl6 = union {
  cylinder { // tubo52
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo53
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo54
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo55
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -24.0*y
}
#declare fila_tubos_pl7 = union {
  cylinder { // tubo56
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo57
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo58
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo59
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -20.0*y
}
#declare fila_tubos_pl8 = union {
  cylinder { // tubo60
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo61
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo62
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo63
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -28.0*y
}
#declare fila_tubos7 = union {
  cylinder { // tubo64
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo65
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo66
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo67
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -28.0*y
}
#declare fila_tubos8 = union {
  cylinder { // tubo68
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo69
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo70
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo71
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -32.0*y
}
#declare fila_tubos9 = union {
  cylinder { // tubo72
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo73
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo74
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo75
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -36.0*y
}
#declare fila_tubos10 = union {
  cylinder { // tubo76
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo77
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo78
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo79
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -40.0*y
}
#declare fila_tubos11 = union {
  cylinder { // tubo80
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo81
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo82
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo83
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -44.0*y
}
#declare fila_tubos_pl9 = union {
  cylinder { // tubo84
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo85
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo86
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo87
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -32.0*y
}
#declare fila_tubos_p10 = union {
  cylinder { // tubo88
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo89
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo90
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo91
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -36.0*y
}
#declare fila_tubos_p11 = union {
  cylinder { // tubo92
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo93
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo94
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo95
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -40.0*y
}
#declare tubos = union {
  object { fila_tubos }
  object { fila_tubos_plus }
  object { fila_tubos_pl1 }
  object { fila_tubos_pl2 }
  object { fila_tubos1 }
  object { fila_tubos2 }
  object { fila_tubos3 }
  object { fila_tubos4 }
  object { fila_tubos5 }
  object { fila_tubos_pl3 }
  object { fila_tubos_pl4 }
  object { fila_tubos_pl5 }
  object { fila_tubos6 }
  object { fila_tubos_pl6 }
  object { fila_tubos_pl7 }
  object { fila_tubos_pl8 }
  object { fila_tubos7 }
  object { fila_tubos8 }
  object { fila_tubos9 }
  object { fila_tubos10 }
  object { fila_tubos11 }
  object { fila_tubos_pl9 }
  object { fila_tubos_p10 }
  object { fila_tubos_p11 }
  rotate -180.0*z
}
#declare fila_tubos12 = union {
  cylinder { // tubo105
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo106
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo107
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo108
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
}
#declare fila_tubos_p12 = union {
  cylinder { // tubo109
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo110
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo111
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo112
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
}
#declare fila_tubos_p13 = union {
  cylinder { // tubo113
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo114
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo115
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo116
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  4.0*y
}
#declare fila_tubos_p14 = union {
  cylinder { // tubo117
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo118
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo119
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo120
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -4.0*y
}
#declare fila_tubos13 = union {
  cylinder { // tubo121
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo122
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo123
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo124
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -4.0*y
}
#declare fila_tubos14 = union {
  cylinder { // tubo125
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo126
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo127
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo128
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -8.0*y
}
#declare fila_tubos15 = union {
  cylinder { // tubo129
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo130
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo131
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo132
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -12.0*y
}
#declare fila_tubos16 = union {
  cylinder { // tubo133
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo134
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo135
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo136
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -16.0*y
}
#declare fila_tubos17 = union {
  cylinder { // tubo137
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo138
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo139
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo140
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -20.0*y
}
#declare fila_tubos_p16 = union {
  cylinder { // tubo145
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo146
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo147
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo148
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -12.0*y
}
#declare fila_tubos_p17 = union {
  cylinder { // tubo149
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo150
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo151
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo152
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -16.0*y
}
#declare fila_tubos18 = union {
  cylinder { // tubo153
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo154
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo155
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo156
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -24.0*y
}
#declare fila_tubos_p18 = union {
  cylinder { // tubo157
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo158
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo159
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo160
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -24.0*y
}
#declare fila_tubos_p19 = union {
  cylinder { // tubo161
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo162
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo163
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo164
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -20.0*y
}
#declare fila_tubos_p20 = union {
  cylinder { // tubo165
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo166
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo167
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo168
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -28.0*y
}
#declare fila_tubos19 = union {
  cylinder { // tubo169
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo170
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo171
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo172
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -28.0*y
}
#declare fila_tubos20 = union {
  cylinder { // tubo173
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo174
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo175
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo176
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -32.0*y
}
#declare fila_tubos21 = union {
  cylinder { // tubo177
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo178
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo179
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo180
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -36.0*y
}
#declare fila_tubos22 = union {
  cylinder { // tubo181
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo182
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo183
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo184
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -40.0*y
}
#declare fila_tubos23 = union {
  cylinder { // tubo185
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <103.4, -36.55, -0.95>
  }
  cylinder { // tubo186
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <105.4, -36.55, -0.95>
  }
  cylinder { // tubo187
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <107.4, -36.55, -0.95>
  }
  cylinder { // tubo188
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <101.4, -36.55, -0.95>
  }
  translate  -44.0*y
}
#declare fila_tubos_p21 = union {
  cylinder { // tubo189
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo190
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo191
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo192
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -32.0*y
}
#declare fila_tubos_p22 = union {
  cylinder { // tubo193
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo194
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo195
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo196
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -36.0*y
}
#declare fila_tubos_p23 = union {
  cylinder { // tubo197
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <106.4, -38.55, -0.95>
  }
  cylinder { // tubo198
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <104.4, -38.55, -0.95>
  }
  cylinder { // tubo199
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <102.4, -38.55, -0.95>
  }
  cylinder { // tubo200
    <0,0,1>, <0,0,0>, 1
    texture {
      Cristal_blanco
    }
    scale <0.4, 0.4, 2.0>
    translate  <108.4, -38.55, -0.95>
  }
  translate  -40.0*y
}
#declare tubos1 = union {
  object { fila_tubos12 }
  object { fila_tubos_p12 }
  object { fila_tubos_p13 }
  object { fila_tubos_p14 }
  object { fila_tubos13 }
  object { fila_tubos14 }
  object { fila_tubos15 }
  object { fila_tubos16 }
  object { fila_tubos17 }
  object { fila_tubos_p16 }
  object { fila_tubos_p17 }
  object { fila_tubos18 }
  object { fila_tubos_p18 }
  object { fila_tubos_p19 }
  object { fila_tubos_p20 }
  object { fila_tubos19 }
  object { fila_tubos20 }
  object { fila_tubos21 }
  object { fila_tubos22 }
  object { fila_tubos23 }
  object { fila_tubos_p21 }
  object { fila_tubos_p22 }
  object { fila_tubos_p23 }
  rotate -180.0*z
  translate  <0.0, 15.0, -3.5>
}
#declare Botella2 = object {
#include "barlaura.i49"
  texture {
    Cristal_blanco
  }
  hollow
  scale <0.4, 0.4, 0.55>
  rotate <0.0, 0.0, 0.0>
  translate  <-106.85, 22.0, 25.75>
}
union { // Bar_Laura_entero
  object { Paredsuelotecho }
  object { barra_entera }
  object { silla_barra1 }
  object { silla_barra }
  object { Puerta_entera }
  object { cocina }
  object { columna_entera }
  object { espejo_entero }
  object { mesa_y_sillas2 }
  object { estante_vasos1 }
  object { mesa_y_sillas5 }
  object { mesa_y_sillas3 }
  object { mesa_y_sillas6 }
  object { mesa_y_sillas7 }
  object { guarda }
  object { estante_vasos2 }
  object { tostadora }
  object { encimabarraluz }
  object { vitrina_entera }
  object { Caja_dineros }
  object { marco_cuadro }
  object { maquina_y_mueble }
  object { Botella_vino }
  object { molinillo }
  object { guarda_cafe }
  object { cafetera_full }
  object { Botella3 }
  object { Botella4 }
  object { Botella5 }
  object { Cervezas }
  object { Cervezas1 }
  object { Botellas_negras }
  object { Botellas_yellows }
  object { Botellas_vino }
  object { Botella_verde2 }
  object { Botella_verde3 }
  object { tubos }
  object { tubos1 }
  object { Botella2 }
  rotate -180.0*z
}
