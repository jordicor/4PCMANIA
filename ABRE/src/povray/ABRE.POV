#include "colors.inc"
#include "textures.inc"
#include "abre.inc"

camera {  //  Camera StdCam
  location  <-7.500, 115.000, 33.400>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.300, 0.150, 1.200>
}

light_source {   <0.000, 150.000, 245.000> White
}

light_source {   <-28.000, -162.000, -52.000> White
}

#declare Corta_cielo = difference {
  box { // Cielo
    <-1, -1, -1>, <1, 1, 1>
    scale <250.0, 0.25, 250.0>
  }
  box { // Cortador_cielo
    <-1, -1, -1>, <1, 1, 1>
    scale <5.0, 0.5, 10.0>
    translate  5.0*x
  }
  texture {
    Bright_Blue_S1
  }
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

#declare Maneta = object {
  Maneta_Raw
  texture {
    Gold_Metal2
  }
  scale <0.215335, 0.3, 0.031397>
  rotate 90.0*x
  translate  <-0.690997, 0.111809, 1.713293>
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
}
#declare Para_cerrar = union {
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-1.000000, 0.000000, 0.000000>, <-1.000000, -1.000000, 0.000000>, <1.000000, -1.000000, 0.000000>, <0.292995, 0.000000, 0.837243>,
      <-1.000000, 0.000000, 2.000000>, <-1.000000, -1.000000, 2.000000>, <1.000000, -1.000000, 2.000000>, <1.000000, 0.000000, 2.000000>,
      <-1.000000, 0.000000, 4.000000>, <-1.000000, -1.000000, 4.000000>, <1.000000, -1.000000, 4.000000>, <1.000000, 0.000000, 4.000000>,
      <-1.000000, 0.000000, 6.000000>, <-1.000000, -1.000000, 6.000000>, <1.000000, -1.000000, 6.000000>, <1.000000, 0.000000, 6.000000>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.292995, 0.000000, 0.837243>, <-0.414010, 1.000000, 1.674485>, <-1.000000, 1.000000, 0.000000>, <-1.000000, 0.000000, 0.000000>,
      <1.000000, 0.000000, 2.000000>, <1.000000, 1.000000, 2.000000>, <-1.000000, 1.000000, 2.000000>, <-1.000000, 0.000000, 2.000000>,
      <1.000000, 0.000000, 4.000000>, <1.000000, 1.000000, 4.000000>, <-1.000000, 1.000000, 4.000000>, <-1.000000, 0.000000, 4.000000>,
      <1.000000, 0.000000, 6.000000>, <1.000000, 1.000000, 6.000000>, <-1.000000, 1.000000, 6.000000>, <-1.000000, 0.000000, 6.000000>
    }
  }
  texture {
    Gold_Metal1
  }
  scale <0.048345, 0.047924, 0.022597>
  rotate <-90.804794, 37.920925, -91.142502>
  translate  <-1.095023, -0.118058, 1.896608>
}
#declare Cerradura = union {
  sphere { // Tornillo_lado
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-1.005553, -0.111412, 1.723964>
  }
  sphere { // Tornillo_lado2
    <0,0,0>,1
    texture {
      Gold_Metal1
    }
    scale 0.01
    translate  <-1.005553, -0.113996, 2.074149>
  }
  object { Para_cerrar }
  box { // lado_cerradura
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Gold_Metal1
    }
    scale <0.090909, 0.000091, 0.272727>
    rotate <0.0, 0.0, 90.0>
    translate  <-1.000782, -0.10977, 1.945455>
  }
}
#declare Puerta = union {
  box { // Tabla_de_puerta
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Bright_Blue_S1
    }
    scale <0.895969, 0.097488, 1.832252>
    translate  <-0.104031, -0.109858, 2.052347>
  }
  object { Para_abrir }
  object { Cerradura }
  scale 5.5
  rotate -60.0*z
  translate  <8.1, 3.8, -11.25>
}
union { // Cielo_puerta
  object { Corta_cielo }
  object { Puerta }
  scale 2.0
}


sphere { // Exterior
  <0,0,0>,1
  texture {
    Starfield
  }
  hollow
  scale 500.0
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
    scale 2.0
    translate  <-62.9, -19.7, -13.9>
  }
  translate  <100.0, -420.0, -135.0>
}
