#include "colors.inc"
#include "textures.inc"
#include "stones.inc"
#include "metals.inc"

camera {  //  Camera StdCam
  location  <-44.700, -78.900, -9.800>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <-20.700, -28.900, -12.900>
}

// *******  L U C E S *******
light_source {   <-49.500, -39.000, 105.800> White
}

// ********  T E X T U R A S  *******
//

#include "tetrico.inc"


// ********  O B J E T O S  *******

#declare Madera_rota = difference {
  box { // Madera7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 3.0, 0.7>
    rotate <0.049409, 5.036649, 0.415533>
    translate  <-9.4, -19.1, -26.9>
  }
  box { // Madera8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <2.7, 2.4, 0.8>
    rotate <-3.111689, 3.598675, -49.710049>
    translate  <2.7, -18.5, -26.9>
  }
  texture {
    Dark_Wood1
  }
}
union { // Maderas
  box { // Madera10
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood2
    }
    scale <12.0, 3.0, 0.7>
    rotate <-0.976008, -4.857405, 5.507542>
    translate  <-9.8, -33.5, -27.5>
  }
  box { // Madera9
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 3.0, 0.7>
    rotate <-0.756514, -4.975461, -4.692967>
    translate  <-10.3, -25.6, -27.0>
  }
  object { Madera_rota }
  box { // Madera6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 3.0, 0.7>
    rotate <0.049409, 5.036649, 0.415533>
    translate  <-9.9, -12.0, -26.9>
  }
  box { // Madera5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood2
    }
    scale <12.0, 3.0, 0.7>
    rotate <-0.976008, -4.857405, 5.507542>
    translate  <-10.2, 25.7, -27.5>
  }
  box { // Madera4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 3.0, 0.7>
    rotate <-0.166516, -4.950564, -4.52873>
    translate  <-10.7, 31.5, -26.2>
  }
  box { // Madera1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 3.0, 0.7>
    rotate <-0.36758, 5.047139, -4.603888>
    translate  <-10.0, 11.6, -26.9>
  }
  box { // Madera2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <11.0, 3.0, 0.7>
    rotate <0.036597, 0.05368, 0.415588>
    translate  <-10.4, 19.2, -26.9>
  }
  box { // Madera3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <11.0, 3.0, 0.7>
    rotate <0.169855, 5.048826, 5.411333>
    translate  <-10.0, -3.5, -27.6>
  }
  box { // Madera
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 3.0, 0.7>
    rotate <0.264792, -4.993001, -10.011545>
    translate  <-10.3, 3.5, -26.9>
  }
}


cylinder { // Une_madera9
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 20.0>
  rotate <-94.833221, 1.287872, -0.164365>
  translate  <-20.3, -40.900001, -24.2>
}


cylinder { // Une_madera8
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 20.0>
  rotate <-89.831955, 1.292508, -0.051698>
  translate  <-20.3, -21.8, -25.8>
}


cylinder { // Une_madera7
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 20.0>
  rotate <-94.833221, 1.287854, -0.164784>
  translate  <-20.8, -2.1, -25.7>
}


cylinder { // Une_madera6
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 20.0>
  rotate <-94.833221, 1.287854, -0.164784>
  translate  <-20.8, 17.4, -27.0>
}


cylinder { // Une_madera5
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 20.0>
  rotate <-94.833221, 1.287854, -0.164784>
  translate  <0.4, 22.8, -27.0>
}


cylinder { // Une_madera4
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 7.0>
  rotate <-79.829453, 1.272694, 0.169774>
  translate  <0.4, 16.0, -28.2>
}


cylinder { // Une_madera3
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 17.0>
  rotate <-84.830681, 1.287627, 0.05842>
  translate  <0.4, 0.4, -29.6>
}


cylinder { // Une_madera2
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 17.0>
  rotate <-99.812698, 0.85714, 4.963247>
  translate  <2.0, -16.1, -26.7>
}


cylinder { // Une_madera1
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 15.0>
  rotate <-79.962906, -0.850924, -4.743823>
  translate  <0.8, -30.6, -29.3>
}


cylinder { // Une_madera
  <0,0,1>, <0,0,0>, 1
  texture {
    EMBWood2
  }
  scale <0.2, 0.2, 10.0>
  rotate <-99.963432, -0.849822, -4.927433>
  translate  <0.0, -40.200001, -27.6>
}


//
// Include file contains 'Suelo1'
//
#include "tetrico.in1"
object {   // Suelo1
  Suelo1_Raw
  texture {
      T_Stone10
    scale 0.09
  }
  scale <8.0, 8.0, 15.0>
  translate  <-6.9, 69.300001, -55.800001>
}


//
// Include file contains 'Piedra1'
//
#include "tetrico.in2"
#declare Piedra1 = object {
  Piedra1_Raw
  texture {
     T_Stone22
   scale 0.1
  }
  scale 8.0
  translate  <-6.9, -53.600001, -17.5>
}
union { // Piedra_y_agar1
  object { Piedra1 }
  box { // Agarre1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Brass_Metal
    }
    scale <2.0, 0.1, 1.5>
    rotate -25.0*z
    translate  <-2.2, -41.200001, -12.8>
  }
  box { // Agarre3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Brass_Metal
    }
    scale <2.0, 0.1, 1.5>
    rotate 65.0*z
    translate  <-18.0, -45.800001, -12.8>
  }
  rotate -180.0*z
  translate  <-21.0, 5.2, 0.9>
}


//
// Include file contains 'Piedra'
//
#include "tetrico.in3"
#declare Piedra = object {
  Piedra_Raw
  texture {
     T_Stone22
   scale 0.1
  }
  scale 8.0
  translate  <-6.9, -53.600001, -17.5>
}
union { // Piedra_y_agarre
  object { Piedra }
  box { // Agarre
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Brass_Metal
    }
    scale <2.0, 0.1, 1.5>
    rotate -25.0*z
    translate  <-2.2, -41.200001, -12.8>
  }
  box { // Agarre2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Brass_Metal
    }
    scale <2.0, 0.1, 1.5>
    rotate 65.0*z
    translate  <-18.0, -45.800001, -12.8>
  }
  translate  <-0.4, 2.5, -0.3>
}


//
// Include file contains 'Suelo'
//
#include "tetrico.in4"
object {   // Suelo
  Suelo_Raw
  texture {
    T_Stone10
  scale 0.09
  }
  scale <10.0, 10.0, 15.0>
  translate  <-6.9, -52.700001, -58.500001>
}


// Include contains 'Adorno7'
#include "tetrico.in5"

#declare Adorno7 = object {
  Adorno7_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno8'
#include "tetrico.in6"

#declare Adorno8 = object {
  Adorno8_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos3 = union {
  object { Adorno7 }
  object { Adorno8 }
  scale <0.3, 1.0, 1.5>
  translate  <0.2, 3.2, -14.0>
}
// Include contains 'Pincho3'
#include "tetrico.in7"

#declare Pincho3 = object {
  Pincho3_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adorna3 = union {
  object { Adornos3 }
  object { Pincho3 }
}
//
// Include file contains 'Entremedias3'
//
#include "tetrico.in8"
#declare Entremedias3 = object {
  Entremedias3_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#include "calabera.inc"

#declare Calabera3_Ref = object {
  Calabera
  texture {
    Blanco
  }
  rotate <0.0, 15.0, -180.0>
  translate  <-0.4, 1.5, 1.0>
}
#declare Lanza_y_calab3 = union {
  object { Pincho_adorna3 }
  object { Entremedias3 }
  cylinder { // Palo3
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  object { Calabera3_Ref }
  torus { // Arandela3
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    rotate -90.0*x
    translate  <-1.6, -0.6, -10.5>
  }
  translate  <-0.8, 29.5, -0.9>
}
// Include contains 'Adorno9'
#include "tetrico.in9"

#declare Adorno9 = object {
  Adorno9_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno10'
#include "tetrico.i10"

#declare Adorno10 = object {
  Adorno10_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos4 = union {
  object { Adorno9 }
  object { Adorno10 }
  scale <0.3, 1.0, 1.5>
  translate  <0.3, 3.2, -14.0>
}
// Include contains 'Pincho4'
#include "tetrico.i11"

#declare Pincho4 = object {
  Pincho4_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adorna4 = union {
  object { Adornos4 }
  object { Pincho4 }
}
//
// Include file contains 'Entremedias4'
//
#include "tetrico.i12"
#declare Entremedias4 = object {
  Entremedias4_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#declare Calabera4_Ref = object {
  Calabera
  texture {
    Blanco
  }
  rotate <4.099181, -2.865438, -110.10257>
  translate  <0.5, 1.3, 1.4>
}
#declare Lanza_y_calab4 = union {
  object { Pincho_adorna4 }
  object { Entremedias4 }
  cylinder { // Palo4
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  object { Calabera4_Ref }
  torus { // Arandela4
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    rotate <-90.0, 0.0, 20.0>
    translate  <-0.6, -0.7, -10.5>
  }
  rotate -20.0*z
  translate  <-1.9, -26.1, -2.6>
}
// Include contains 'Adorno11'
#include "tetrico.i13"

#declare Adorno11 = object {
  Adorno11_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno12'
#include "tetrico.i14"

#declare Adorno12 = object {
  Adorno12_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos5 = union {
  object { Adorno11 }
  object { Adorno12 }
  scale <0.3, 1.0, 1.5>
  translate  <0.2, 3.2, -14.0>
}
// Include contains 'Pincho5'
#include "tetrico.i15"

#declare Pincho5 = object {
  Pincho5_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adorna5 = union {
  object { Adornos5 }
  object { Pincho5 }
}
//
// Include file contains 'Entremedias5'
//
#include "tetrico.i16"
#declare Entremedias5 = object {
  Entremedias5_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#declare Calabera5_Ref = object {
  Calabera
  texture {
    Blanco
  }
  rotate <12.860687, 5.887345, -179.354218>
  translate  <-0.5, 0.6, 0.2>
}
#declare Lanza_y_calab5 = union {
  object { Pincho_adorna5 }
  object { Entremedias5 }
  cylinder { // Palo5
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  object { Calabera5_Ref }
  torus { // Arandela5
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    rotate -90.0*x
    translate  <-1.7, -0.2, -10.3>
  }
  rotate -5.0*y
  translate  <-1.8, 0.0, -0.9>
}
#declare Cuerda1 = union {
  torus { // Eslabon32
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
  }
  torus { // Eslabon33
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, -0.7, 0.1>
  }
  torus { // Eslabon34
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, -2.2, 0.2>
  }
  torus { // Eslabon35
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, -1.5, 0.1>
  }
  torus { // Eslabon36
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, 2.8, 0.2>
  }
  torus { // Eslabon37
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, 2.1, 0.3>
  }
  torus { // Eslabon38
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, 0.6, 0.4>
  }
  torus { // Eslabon39
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, 1.3, 0.3>
  }
  torus { // Eslabon40
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -5.133333, -1.0>
  }
  torus { // Eslabon41
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -4.433092, -0.916592>
  }
  torus { // Eslabon42
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.939151, 1.064791>
    rotate -72.276749*x
    translate  <0.0, -2.950421, -0.125914>
  }
  torus { // Eslabon43
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -3.636136, -0.707419>
  }
  torus { // Eslabon44
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -7.916868, -1.931347>
  }
  torus { // Eslabon45
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -7.216627, -1.84794>
  }
  torus { // Eslabon46
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -5.719429, -1.555358>
  }
  torus { // Eslabon47
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -6.419671, -1.638766>
  }
  torus { // Eslabon48
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.796395, 1.255658>
    rotate <69.764977, 0.0, -180.0>
    translate  <0.0, 4.062979, 1.165007>
  }
  torus { // Eslabon49
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.868961, 1.1508>
    rotate <77.000076, 0.0, -180.0>
    translate  <0.0, 4.660997, 1.498735>
  }
  torus { // Eslabon50
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.026033, 0.974628>
    rotate <88.231018, 0.0, 180.0>
    translate  <0.0, 5.424152, 2.225614>
  }
  torus { // Eslabon51
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.796395, 1.255658>
    rotate <69.764977, 0.0, 180.0>
    translate  <0.0, 3.160252, 0.711398>
  }
  torus { // Eslabon52
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 9.387, 5.369231>
  }
  torus { // Eslabon53
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 13.549108, 8.611404>
  }
  torus { // Eslabon54
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 12.881587, 7.971291>
  }
  torus { // Eslabon55
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 11.441326, 6.710013>
  }
  torus { // Eslabon56
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 12.108847, 7.350126>
  }
  torus { // Eslabon57
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.318436, 0.758474>
    rotate <102.876152, 0.0, 180.0>
    translate  <0.0, 6.535883, 3.115303>
  }
  torus { // Eslabon58
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.318436, 0.758474>
    rotate <102.876152, 0.0, 180.0>
    translate  <0.0, 5.889499, 2.303091>
  }
  torus { // Eslabon59
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.318436, 0.758474>
    rotate <102.876152, 0.0, 180.0>
    translate  <0.0, 7.934021, 4.748363>
  }
  torus { // Eslabon60
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.146157, 0.872481>
    rotate <-81.638779, 0.0, 180.0>
    translate  <0.0, 8.676342, 5.212081>
  }
  torus { // Eslabon61
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.318436, 0.758474>
    rotate <102.876152, 0.0, 180.0>
    translate  <0.0, 7.287637, 3.936151>
  }
  torus { // Eslabon62
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, 180.0>
    translate  <0.0, 10.827261, 6.630509>
  }
  torus { // Eslabon63
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, 180.0>
    translate  <0.0, 10.15974, 5.990396>
  }
  scale <0.5, 4.0, 0.5>
  rotate <175.0, 0.0, -180.0>
  translate  <-2.9, -4.2, -11.8>
}
union { // Trio1
  object { Lanza_y_calab3 }
  object { Lanza_y_calab4 }
  object { Lanza_y_calab5 }
  object { Cuerda1 }
  rotate -180.0*z
  translate  <-21.3, 7.4, -2.2>
}


// Include contains 'Adorno3'
#include "tetrico.i17"

#declare Adorno3 = object {
  Adorno3_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno4'
#include "tetrico.i18"

#declare Adorno4 = object {
  Adorno4_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos1 = union {
  object { Adorno3 }
  object { Adorno4 }
  scale <0.3, 1.0, 1.5>
  translate  <0.2, 2.5, -14.0>
}
// Include contains 'Pincho1'
#include "tetrico.i19"

#declare Pincho1 = object {
  Pincho1_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adorna1 = union {
  object { Adornos1 }
  object { Pincho1 }
}
//
// Include file contains 'Entremedias1'
//
#include "tetrico.i20"
#declare Entremedias1 = object {
  Entremedias1_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#declare Calabera1_Ref = object {
  Calabera
  texture {
    Blanco
  }
  translate  <0.0, 2.1, 1.6>
}
#declare Lanza_y_calab1 = union {
  object { Pincho_adorna1 }
  object { Entremedias1 }
  cylinder { // Palo1
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  object { Calabera1_Ref }
  torus { // Arandela2
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    rotate -90.0*x
    translate  <-1.6, -0.6, -10.5>
  }
  translate  <0.0, 29.5, -0.9>
}
// Include contains 'Adorno5'
#include "tetrico.i21"

#declare Adorno5 = object {
  Adorno5_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno6'
#include "tetrico.i22"

#declare Adorno6 = object {
  Adorno6_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos2 = union {
  object { Adorno5 }
  object { Adorno6 }
  scale <0.3, 1.0, 1.5>
  translate  <0.2, 2.5, -14.0>
}
// Include contains 'Pincho2'
#include "tetrico.i23"

#declare Pincho2 = object {
  Pincho2_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adorna2 = union {
  object { Adornos2 }
  object { Pincho2 }
}
//
// Include file contains 'Entremedias2'
//
#include "tetrico.i24"
#declare Entremedias2 = object {
  Entremedias2_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#declare Calabera2_Ref = object {
  Calabera
  texture {
    Blanco
  }
  rotate <4.099181, -2.865438, -110.10257>
  translate  <0.5, 1.3, 1.4>
}
#declare Lanza_y_calab2 = union {
  object { Pincho_adorna2 }
  object { Entremedias2 }
  cylinder { // Palo2
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  object { Calabera2_Ref }
  torus { // Arandela1
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    rotate <-90.0, 0.0, 20.0>
    translate  <-0.6, -0.7, -10.5>
  }
  rotate -20.0*z
  translate  <-1.9, -26.1, -2.6>
}
// Include contains 'Adorno1'
#include "tetrico.i25"

#declare Adorno1 = object {
  Adorno1_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno2'
#include "tetrico.i26"

#declare Adorno2 = object {
  Adorno2_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos = union {
  object { Adorno1 }
  object { Adorno2 }
  scale <0.3, 1.0, 1.5>
  translate  <0.2, 2.5, -14.0>
}
// Include contains 'Pincho'
#include "tetrico.i27"

#declare Pincho = object {
  Pincho_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adornado = union {
  object { Adornos }
  object { Pincho }
}
//
// Include file contains 'Entremedias'
//
#include "tetrico.i28"
#declare Entremedias = object {
  Entremedias_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#declare Calabera_Ref = object {
  Calabera
  texture {
    Blanco
  }
  rotate <10.0, 15.0, -35.0>
  translate  <1.2, 0.9, 0.8>
}
#declare Lanza_y_calabera = union {
  object { Pincho_adornado }
  object { Entremedias }
  cylinder { // Palo
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  object { Calabera_Ref }
  torus { // Arandela
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    rotate -90.0*x
    translate  <-1.7, -0.2, -10.3>
  }
  rotate -5.0*y
  translate  <-1.8, 0.0, -0.9>
}
#declare Cuerda = union {
  torus { // Eslabon
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
  }
  torus { // Eslabon16
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, -0.7, 0.1>
  }
  torus { // Eslabon17
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, -2.2, 0.2>
  }
  torus { // Eslabon1
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, -1.5, 0.1>
  }
  torus { // Eslabon2
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, 2.8, 0.2>
  }
  torus { // Eslabon18
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, 2.1, 0.3>
  }
  torus { // Eslabon19
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, 0.6, 0.4>
  }
  torus { // Eslabon3
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    rotate 115.0*x
    translate  <0.0, 1.3, 0.3>
  }
  torus { // Eslabon4
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -5.133333, -1.0>
  }
  torus { // Eslabon20
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -4.433092, -0.916592>
  }
  torus { // Eslabon21
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.939151, 1.064791>
    rotate -72.276749*x
    translate  <0.0, -2.950421, -0.125914>
  }
  torus { // Eslabon5
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -3.636136, -0.707419>
  }
  torus { // Eslabon6
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -7.916868, -1.931347>
  }
  torus { // Eslabon22
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -7.216627, -1.84794>
  }
  torus { // Eslabon23
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -5.719429, -1.555358>
  }
  torus { // Eslabon7
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.909915, 1.099004>
    rotate -60.552319*x
    translate  <0.0, -6.419671, -1.638766>
  }
  torus { // Eslabon24
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.796395, 1.255658>
    rotate <69.764977, 0.0, -180.0>
    translate  <0.0, 4.062979, 1.165007>
  }
  torus { // Eslabon11
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.868961, 1.1508>
    rotate <77.000076, 0.0, -180.0>
    translate  <0.0, 4.660997, 1.498735>
  }
  torus { // Eslabon25
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.026033, 0.974628>
    rotate <88.231018, 0.0, 180.0>
    translate  <0.0, 5.424152, 2.225614>
  }
  torus { // Eslabon10
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 0.796395, 1.255658>
    rotate <69.764977, 0.0, 180.0>
    translate  <0.0, 3.160252, 0.711398>
  }
  torus { // Eslabon13
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 9.387, 5.369231>
  }
  torus { // Eslabon14
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 13.549108, 8.611404>
  }
  torus { // Eslabon26
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 12.881587, 7.971291>
  }
  torus { // Eslabon27
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 11.441326, 6.710013>
  }
  torus { // Eslabon15
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, -180.0>
    translate  <0.0, 12.108847, 7.350126>
  }
  torus { // Eslabon28
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.318436, 0.758474>
    rotate <102.876152, 0.0, 180.0>
    translate  <0.0, 6.535883, 3.115303>
  }
  torus { // Eslabon8
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.318436, 0.758474>
    rotate <102.876152, 0.0, 180.0>
    translate  <0.0, 5.889499, 2.303091>
  }
  torus { // Eslabon29
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.318436, 0.758474>
    rotate <102.876152, 0.0, 180.0>
    translate  <0.0, 7.934021, 4.748363>
  }
  torus { // Eslabon30
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.146157, 0.872481>
    rotate <-81.638779, 0.0, 180.0>
    translate  <0.0, 8.676342, 5.212081>
  }
  torus { // Eslabon9
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.318436, 0.758474>
    rotate <102.876152, 0.0, 180.0>
    translate  <0.0, 7.287637, 3.936151>
  }
  torus { // Eslabon12
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, 180.0>
    translate  <0.0, 10.827261, 6.630509>
  }
  torus { // Eslabon31
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.247999, 0.801283>
    rotate <-74.665985, 0.0, 180.0>
    translate  <0.0, 10.15974, 5.990396>
  }
  scale <0.5, 4.0, 0.5>
  rotate <175.0, 0.0, -180.0>
  translate  <-2.9, -4.2, -11.8>
}
union { // Trio
  object { Lanza_y_calab1 }
  object { Lanza_y_calab2 }
  object { Lanza_y_calabera }
  object { Cuerda }
}


box { // Fondo
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Apocalypse
  scale 0.2
  }
  scale <150.0, 150.0, 100.0>
  translate  <0.0, 1.0, 12.5>
  hollow
}
