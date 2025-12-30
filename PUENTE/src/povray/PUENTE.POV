camera {  //  Camera StdCam
  location  <-224.500, -423.700, -17.500>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <-162.600, -236.500, -12.900>
}

// *******  L U C E S *******
light_source {   // Light1
  <-643.600, -813.300, 1879.300>
  color rgb <1.000, 1.000, 1.000>
}


// ********  T E X T U R A S  *******
//

#include "puente.inc"


// ********  O B J E T O S  *******

// Include contains 'Adorno3'
#include "puente.in1"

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
#include "puente.in2"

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
#include "puente.in3"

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
#include "puente.in4"
#declare Entremedias1 = object {
  Entremedias1_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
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
  torus { // Arandela2
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    scale <3.5, 2.0, 2.0>
    rotate -90.0*x
    translate  <-5.1, -0.6, -10.5>
  }
  translate  <-5.8, 158.300002, -0.9>
}
// Include contains 'Adorno5'
#include "puente.in5"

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
#include "puente.in6"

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
#include "puente.in7"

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
#include "puente.in8"
#declare Entremedias2 = object {
  Entremedias2_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#include "calabera.inc"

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
    scale <3.5, 2.0, 2.0>
    rotate <-90.0, 0.0, 20.0>
    translate  <-4.4, -2.6, -10.5>
  }
  rotate -20.0*z
  translate  <-5.9, 14.0, -2.6>
}
// Include contains 'Adorno1'
#include "puente.in9"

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
#include "puente.i10"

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
#include "puente.i11"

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
#include "puente.i12"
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
    scale <3.5, 2.0, 2.0>
    rotate -90.0*x
    translate  <-6.5, -0.9, -11.5>
  }
  rotate -5.0*y
  translate  <-5.6, -72.800001, -0.9>
}
// Include contains 'Adorno13'
#include "puente.i13"

#declare Adorno13 = object {
  Adorno13_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno14'
#include "puente.i14"

#declare Adorno14 = object {
  Adorno14_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos6 = union {
  object { Adorno13 }
  object { Adorno14 }
  scale <0.3, 1.0, 1.5>
  translate  <0.2, 2.5, -14.0>
}
// Include contains 'Pincho6'
#include "puente.i15"

#declare Pincho6 = object {
  Pincho6_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adorna6 = union {
  object { Adornos6 }
  object { Pincho6 }
}
//
// Include file contains 'Entremedias6'
//
#include "puente.i16"
#declare Entremedias6 = object {
  Entremedias6_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#declare Lanza_y_calab6 = union {
  object { Pincho_adorna6 }
  object { Entremedias6 }
  cylinder { // Palo6
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  torus { // Arandela6
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    scale <3.5, 2.0, 2.0>
    rotate -90.0*x
    translate  <-5.1, -0.6, -10.5>
  }
  translate  <-5.2, 60.900001, -0.9>
}
// Include contains 'Adorno15'
#include "puente.i17"

#declare Adorno15 = object {
  Adorno15_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno16'
#include "puente.i18"

#declare Adorno16 = object {
  Adorno16_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos7 = union {
  object { Adorno15 }
  object { Adorno16 }
  scale <0.3, 1.0, 1.5>
  translate  <0.2, 2.5, -14.0>
}
// Include contains 'Pincho7'
#include "puente.i19"

#declare Pincho7 = object {
  Pincho7_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adorna7 = union {
  object { Adornos7 }
  object { Pincho7 }
}
//
// Include file contains 'Entremedias7'
//
#include "puente.i20"
#declare Entremedias7 = object {
  Entremedias7_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
#declare Lanza_y_calab7 = union {
  object { Pincho_adorna7 }
  object { Entremedias7 }
  cylinder { // Palo7
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  torus { // Arandela7
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    scale <3.5, 2.0, 2.0>
    rotate -90.0*x
    translate  <-5.1, -0.6, -10.5>
  }
  rotate 180.0*z
  translate  <-80.400001, 115.000002, -0.9>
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
  torus { // Eslabon30
    1.5, 0.5  rotate -x*90
    texture {
      DMFLightOak1
    }
    scale <1.0, 1.146157, 0.872481>
    rotate <-81.638779, 0.0, 180.0>
    translate  <0.0, 8.676342, 5.212081>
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
  scale <2.0, 15.942928, 0.50179>
  rotate <178.747009, 0.0, -180.0>
  translate  <-11.6, 15.84, -11.8>
}
#declare Trio = union {
  object { Lanza_y_calab1 }
  object { Lanza_y_calab2 }
  object { Lanza_y_calabera }
  object { Lanza_y_calab6 }
  object { Lanza_y_calab7 }
  object { Cuerda }
}
// Include contains 'Adorno7'
#include "puente.i21"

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
#include "puente.i22"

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
#include "puente.i23"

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
#include "puente.i24"
#declare Entremedias3 = object {
  Entremedias3_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
}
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
    scale <3.5, 2.0, 2.0>
    rotate -90.0*x
    translate  <-6.0, -0.6, -10.6>
  }
  translate  <58.500001, 77.000001, -0.3>
}
// Include contains 'Adorno9'
#include "puente.i25"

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
#include "puente.i26"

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
#include "puente.i27"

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
#include "puente.i28"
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
    scale <3.5, 2.0, 2.0>
    rotate <-90.0, 0.0, 20.0>
    translate  <-4.4, -2.1, -11.0>
  }
  rotate -20.0*z
  translate  <57.600001, -157.800002, -2.6>
}
// Include contains 'Adorno11'
#include "puente.i29"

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
#include "puente.i30"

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
#include "puente.i31"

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
#include "puente.i32"
#declare Entremedias5 = object {
  Entremedias5_Raw
  texture {
    Brass_Metal
  }
  translate  <0.1, 1.7, -9.5>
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
  torus { // Arandela5
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    scale <3.5, 2.0, 2.0>
    rotate -90.0*x
    translate  <-5.5, -0.5, -10.0>
  }
  rotate -5.0*y
  translate  <57.400001, -8.9, -0.9>
}
// Include contains 'Adorno17'
#include "puente.i33"

#declare Adorno17 = object {
  Adorno17_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <90.0, 85.0, 0.0>
  translate  <-1.5, -1.0, 5.7>
}
// Include contains 'Adorno18'
#include "puente.i34"

#declare Adorno18 = object {
  Adorno18_Raw
  texture {
    Spun_Brass
  }
  scale <1.0, 1.0, 0.2>
  rotate <-90.0, -80.0, 0.0>
  translate  <-0.3, -1.2, 5.4>
}
#declare Adornos8 = union {
  object { Adorno17 }
  object { Adorno18 }
  scale <0.3, 1.0, 1.5>
  translate  <0.3, 3.2, -14.0>
}
// Include contains 'Pincho8'
#include "puente.i35"

#declare Pincho8 = object {
  Pincho8_Raw
  texture {
    Polished_Brass
  }
  scale <1.0, 2.5, 0.5>
  rotate 90.0*x
  translate  <0.0, 2.0, -3.7>
}
#declare Pincho_adorna8 = union {
  object { Adornos8 }
  object { Pincho8 }
}
//
// Include file contains 'Entremedias8'
//
#include "puente.i36"
#declare Entremedias8 = object {
  Entremedias8_Raw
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
  rotate <4.099181, -2.865438, -110.10257>
  translate  <0.5, 1.3, 1.4>
}
#declare Lanza_y_calab8 = union {
  object { Pincho_adorna8 }
  object { Entremedias8 }
  cylinder { // Palo8
    <0,0,1>, <0,0,0>, 1
    texture {
      Spun_Brass
    }
    scale <0.7, 0.7, 15.0>
    translate  <0.1, 1.7, -25.2>
  }
  object { Calabera5_Ref }
  torus { // Arandela8
    1.5, 0.5  rotate -x*90
    texture {
      Polished_Brass
    }
    scale <3.5, 2.0, 2.0>
    rotate <-90.0, 0.0, 20.0>
    translate  <-4.4, -2.1, -11.0>
  }
  rotate -20.0*z
  translate  <57.600001, 118.500002, -1.3>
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
  scale <2.0, 15.942928, 0.50179>
  rotate <178.747009, 0.0, 180.0>
  translate  <52.300001, -71.640001, -11.8>
}
#declare Trio1 = union {
  object { Lanza_y_calab3 }
  object { Lanza_y_calab4 }
  object { Lanza_y_calab5 }
  object { Lanza_y_calab8 }
  object { Cuerda1 }
  rotate 180.0*z
  translate  <-21.3, 7.4, -2.2>
}
#declare Madera_rota = difference {
  box { // Madera7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <0.049409, 5.036649, 0.415533>
    translate  <-9.9, -5.8, -26.9>
  }
  box { // Madera8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <0.7, 7.8, 0.9>
    rotate <-3.111689, 3.598675, -49.710049>
    translate  <-2.1, -7.6, -26.9>
  }
  texture {
    Dark_Wood1
  }
}
#declare Madera_rota1 = difference {
  box { // Madera16
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <0.049409, 5.036649, 0.415533>
    translate  <-9.9, -5.8, -26.9>
  }
  box { // Madera17
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <2.7, 2.4, 0.8>
    rotate <-3.111689, 3.598675, -49.710049>
    translate  <1.6, -6.4, -26.9>
  }
  texture {
    Dark_Wood1
  }
  translate  <-0.1, -25.0, 0.0>
}
#declare Maderas = union {
  box { // Madera10
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood2
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.171912, -4.878132, -4.528604>
    translate  <-9.6, -20.8, -27.5>
  }
  box { // Madera9
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <-1.164305, -4.922428, 0.325408>
    translate  <-10.3, -25.6, -27.0>
  }
  object { Madera_rota }
  box { // Madera6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <0.049409, 5.036649, 0.415533>
    translate  <-9.6, -2.2, -26.9>
  }
  box { // Madera5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood2
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.976008, -4.857405, 5.507542>
    translate  <-10.4, 21.1, -27.5>
  }
  box { // Madera4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.166516, -4.950564, -4.52873>
    translate  <-10.7, 31.5, -26.2>
  }
  box { // Madera1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.36758, 5.047139, -4.603888>
    translate  <-10.2, 26.2, -26.9>
  }
  box { // Madera2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <11.0, 1.5, 0.7>
    rotate <0.036597, 0.05368, 0.415588>
    translate  <-10.9, 16.1, -26.9>
  }
  box { // Madera3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <11.0, 1.5, 0.7>
    rotate <0.169855, 5.048826, 5.411333>
    translate  <-10.5, 1.7, -27.6>
  }
  box { // Madera
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.959857, -4.868953, 5.043791>
    translate  <-10.8, 6.4, -26.9>
  }
  box { // Madera11
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.36758, 5.047139, -4.603888>
    translate  <-10.0, 11.6, -26.9>
  }
  box { // Madera12
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <11.0, 1.5, 0.7>
    rotate <0.036597, 0.05368, 0.415588>
    translate  <-9.9, -10.3, -26.9>
  }
  box { // Madera13
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood1
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.36758, 5.047139, -4.603888>
    translate  <-9.7, -15.3, -26.9>
  }
  box { // Madera15
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood2
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.97003, -4.792263, 5.506708>
    translate  <-10.1, -36.400001, -27.5>
  }
  object { Madera_rota1 }
  box { // Madera18
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Dark_Wood2
    }
    scale <12.0, 1.5, 0.7>
    rotate <-0.97003, -4.792263, 5.506708>
    translate  <-10.1, -41.900001, -25.1>
  }
  scale <4.0, 4.0, 1.0>
  rotate 0.0*x
  translate  <0.0, 32.64, 0.0>
}
#declare Une_maderas = union {
  cylinder { // Une_madera9
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.2, 0.2, 20.0>
    rotate <-94.833221, 1.287872, -0.164365>
    translate  <-20.5, -41.400001, -24.2>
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
  cylinder { // Une_madera5
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.2, 0.2, 20.0>
    rotate <-94.833221, 1.287854, -0.164784>
    translate  <0.4, 22.8, -27.0>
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
  cylinder { // Une_madera1
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.2, 0.2, 15.0>
    rotate <-79.962906, -0.850924, -4.743823>
    translate  <0.8, -30.6, -29.3>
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
  cylinder { // Une_madera3
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.2, 0.2, 17.0>
    rotate <-84.830681, 1.287627, 0.05842>
    translate  <0.4, 0.4, -29.6>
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
  cylinder { // Une_madera
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.2, 0.2, 10.0>
    rotate <-99.963432, -0.849822, -4.927433>
    translate  <0.0, -40.200001, -27.6>
  }
  cylinder { // Une_madera10
    <0,0,1>, <0,0,0>, 1
    texture {
      EMBWood2
    }
    scale <0.2, 0.2, 20.0>
    rotate <-94.833221, 1.287872, -0.164365>
    translate  <-20.3, -61.000001, -22.7>
  }
  scale <4.0, 4.0, 1.0>
  rotate 0.0*x
  translate  <0.0, 32.64, 0.0>
}
#declare Monticulos3 = union {
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, -3.000000, 0.000000>, <-2.000000, -3.000000, 0.000000>, <0.314006, -2.933032, 0.000000>, <0.657003, -2.966516, 0.000000>,
      <-3.000000, -2.000000, 0.000000>, <-3.463103, -4.238601, 0.102908>, <0.692956, -2.370735, -0.036989>, <1.275805, -2.686249, -0.018494>,
      <-3.000000, -1.000000, 0.000000>, <-3.523305, -1.806751, 0.000000>, <-1.711048, -1.561715, -0.022259>, <-1.036938, -0.884610, 0.322870>,
      <-3.000000, 0.000000, 0.000000>, <-3.527376, -1.140337, 1.474539>, <-1.521972, -0.262363, -0.103601>, <-0.601693, 0.242202, 0.138847>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, 0.000000, 0.000000>, <-3.527376, -1.140337, 1.474539>, <-1.521972, -0.262363, -0.103601>, <-0.601693, 0.242202, 0.138847>,
      <-3.000000, 1.000000, 0.000000>, <-3.531446, -0.473923, 2.949079>, <-1.332897, 1.036989, -0.184943>, <-0.166448, 1.369014, -0.045177>,
      <-3.000000, 2.000000, 0.000000>, <-2.983026, 0.807859, 2.034447>, <-4.717030, 4.789367, 0.009147>, <-1.290894, 3.789824, 0.708754>,
      <-3.018494, 3.998690, -0.055483>, <-1.371195, 4.350081, 0.000000>, <-0.793148, 4.091162, -0.028908>, <-0.192482, 3.628805, -0.023701>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.657003, -2.966516, 0.000000>, <1.000000, -3.000000, 0.000000>, <2.000000, -3.000000, 0.000000>, <3.000000, -3.000000, 0.000000>,
      <1.275805, -2.686249, -0.018494>, <1.858654, -3.001763, 0.000000>, <3.530612, -2.850340, -0.129460>, <3.000000, -2.000000, 0.000000>,
      <-1.036938, -0.884610, 0.322870>, <-0.362827, -0.207505, 0.668000>, <3.448683, -3.140648, -0.035970>, <3.010413, -0.666769, 0.000000>,
      <-0.601693, 0.242202, 0.138847>, <0.318586, 0.746768, 0.381294>, <3.404154, -1.099785, 0.010223>, <3.103594, 0.847462, 0.022938>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-0.601693, 0.242202, 0.138847>, <0.318586, 0.746768, 0.381294>, <3.404154, -1.099785, 0.010223>, <3.103594, 0.847462, 0.022938>,
      <-0.166448, 1.369014, -0.045177>, <1.000000, 1.701040, 0.094589>, <3.359624, 0.941078, 0.056415>, <3.196775, 2.361692, 0.045876>,
      <-1.290894, 3.789824, 0.708754>, <2.135242, 2.790280, 1.408361>, <3.116540, 2.644932, -0.055483>, <3.653075, 3.129251, -0.050235>,
      <-0.192482, 3.628805, -0.023701>, <0.408184, 3.166448, -0.018494>, <1.382294, 3.092147, -0.003504>, <3.392044, 3.819697, 0.112625>
    }
  }
  texture {
    Texture02
  }
  scale <133.333328, 750.0, 280.0>
  rotate <90.0, 90.0, 0.0>
  translate  <-192.750003, 419.400006, -437.600007>
}
#declare Monticulos5 = union {
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, -3.000000, 0.000000>, <-2.000000, -3.000000, 0.000000>, <0.314006, -2.933032, 0.000000>, <0.657003, -2.966516, 0.000000>,
      <-3.000000, -2.000000, 0.000000>, <-3.463103, -4.238601, 0.102908>, <0.692956, -2.370735, -0.036989>, <1.275805, -2.686249, -0.018494>,
      <-3.000000, -1.000000, 0.000000>, <-3.523305, -1.806751, 0.000000>, <-1.711048, -1.561715, -0.022259>, <0.333155, -1.250835, 3.689306>,
      <-3.000000, 0.000000, 0.000000>, <-3.054294, -1.140337, 0.000000>, <-1.521972, -0.262363, -0.103601>, <0.083353, 0.110839, 2.112656>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, 0.000000, 0.000000>, <-3.054294, -1.140337, 0.000000>, <-1.521972, -0.262363, -0.103601>, <0.083353, 0.110839, 2.112656>,
      <-3.000000, 1.000000, 0.000000>, <-2.585284, -0.473923, 0.000000>, <-1.332897, 1.036989, -0.184943>, <-0.166448, 1.472513, 0.536007>,
      <-3.000000, 2.000000, 0.000000>, <-2.000000, -0.848117, 8.803270>, <-4.717030, 4.789367, 0.009147>, <-0.092830, 3.789824, 2.029695>,
      <-3.018494, 3.998690, -0.055483>, <-1.371195, 4.350081, 0.000000>, <-0.793148, 4.091162, -0.028908>, <-0.192482, 3.628805, -0.023701>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.657003, -2.966516, 0.000000>, <1.000000, -3.000000, 0.000000>, <2.000000, -3.000000, 0.000000>, <3.000000, -3.000000, 0.000000>,
      <1.275805, -2.686249, -0.018494>, <1.858654, -3.001763, 0.000000>, <3.530612, -2.850340, -0.129460>, <3.000000, -2.000000, 0.000000>,
      <0.333155, -1.250835, 3.689306>, <2.377359, -0.939956, 7.400870>, <3.448683, -3.140648, -0.035970>, <3.010413, -0.666769, 0.000000>,
      <0.083353, 0.110839, 2.112656>, <1.688679, 0.484041, 4.328914>, <3.404154, -1.099785, 0.010223>, <3.103594, 0.847462, 0.022938>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.083353, 0.110839, 2.112656>, <1.688679, 0.484041, 4.328914>, <3.404154, -1.099785, 0.010223>, <3.103594, 0.847462, 0.022938>,
      <-0.166448, 1.472513, 0.536007>, <1.000000, 1.908037, 1.256957>, <3.359624, 0.941078, 0.056415>, <3.196775, 2.361692, 0.045876>,
      <-0.092830, 3.789824, 2.029695>, <4.531369, 2.790280, 4.050244>, <3.116540, 2.644932, -0.055483>, <3.653075, 3.129251, -0.050235>,
      <-0.192482, 3.628805, -0.023701>, <0.408184, 3.166448, -0.018494>, <1.382294, 3.092147, -0.003504>, <3.392044, 3.819697, 0.112625>
    }
  }
  texture {
    Texture02
  }
  scale <123.885109, 145.295914, 200.0>
  rotate <0.0, 0.0, 65.536232>
  translate  <148.900002, 892.680013, -103.200002>
}
#declare Monticulos4 = union {
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, -3.000000, 0.000000>, <-2.000000, -3.000000, 0.000000>, <0.314006, -2.933032, 0.000000>, <0.445523, -2.672284, 0.000000>,
      <-3.000000, -2.000000, 0.000000>, <-2.341343, -2.309837, 0.054928>, <0.692956, -2.370735, -0.036989>, <1.275805, -2.686249, -0.018494>,
      <-3.000000, -1.000000, 0.000000>, <-2.180872, -0.979224, 0.000000>, <-1.490374, -1.359430, -0.022259>, <-0.252584, -0.912194, 0.172933>,
      <-3.000000, 0.000000, 0.000000>, <-2.224918, -0.026916, 0.167089>, <-1.411635, -0.161221, -0.103601>, <-0.078846, 0.228410, 0.052757>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, 0.000000, 0.000000>, <-2.224918, -0.026916, 0.167089>, <-1.411635, -0.161221, -0.103601>, <-0.078846, 0.228410, 0.052757>,
      <-3.000000, 1.000000, 0.000000>, <-2.268965, 0.925391, 0.334179>, <-1.332897, 1.036989, -0.184943>, <0.094893, 1.369014, -0.067418>,
      <-3.000000, 2.000000, 0.000000>, <-2.202684, 1.913695, 0.235203>, <-2.274357, 3.115923, -0.113183>, <-0.051565, 2.953101, 0.299735>,
      <-3.018494, 3.998690, -0.055483>, <-1.959659, 3.780007, 0.000000>, <-0.793148, 4.091162, -0.028908>, <0.101750, 4.125322, -0.023701>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.445523, -2.672284, 0.000000>, <0.577041, -2.411536, 0.000000>, <2.000000, -3.000000, 0.000000>, <3.000000, -3.000000, 0.000000>,
      <1.275805, -2.686249, -0.018494>, <1.858654, -3.001763, 0.000000>, <3.530612, -2.850340, -0.129460>, <3.000000, -2.000000, 0.000000>,
      <-0.252584, -0.912194, 0.172933>, <0.985207, -0.464958, 0.368126>, <2.621156, -2.037278, -0.035970>, <3.010413, -0.666769, 0.000000>,
      <-0.078846, 0.228410, 0.052757>, <1.253944, 0.618041, 0.209116>, <2.990390, -0.548100, 0.010223>, <3.103594, 0.847462, 0.022938>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-0.078846, 0.228410, 0.052757>, <1.253944, 0.618041, 0.209116>, <2.990390, -0.548100, 0.010223>, <3.103594, 0.847462, 0.022938>,
      <0.094893, 1.369014, -0.067418>, <1.522682, 1.701040, 0.050106>, <3.359624, 0.941078, 0.056415>, <3.196775, 2.361692, 0.045876>,
      <-0.051565, 2.953101, 0.299735>, <2.171227, 2.790280, 0.712653>, <3.116540, 2.644932, -0.055483>, <3.653075, 3.129251, -0.050235>,
      <0.101750, 4.125322, -0.023701>, <0.996648, 4.159482, -0.018494>, <2.409704, 4.011622, 0.029858>, <3.373655, 4.040372, 0.112625>
    }
  }
  texture {
    Texture02
  }
  scale <130.0, 750.0, 466.666656>
  rotate <0.0, 0.0, -90.0>
  translate  <-192.750003, 847.880013, -61.933334>
}
union { // Todo
  object { Trio }
  object { Trio1 }
  object { Maderas }
  object { Une_maderas }
  object { Monticulos3 }
  sphere { // Nubes_raras3
    <0,0,0>,1
    hollow texture {
      Halo
    }
    scale <45.0, 36.0, 60.0>
    rotate 0.0*x
    translate  <-40.000001, 1393.300021, 348.300005>
  }
  sphere { // Nubes_raras2
    <0,0,0>,1
    hollow texture {
      Halo1
    }
    scale <175.0, 140.0, 233.333328>
    rotate 0.0*x
    translate  <301.700004, 1547.300023, 783.600012>
  }
  sphere { // Nubes_raras1
    <0,0,0>,1
    hollow texture {
      Halo1
    }
    scale <175.0, 140.0, 233.333328>
    rotate 0.0*x
    translate  <733.150011, 1071.360016, 361.800005>
  }
  sphere { // Nubes_raras
    <0,0,0>,1
    hollow texture {
      Halo
    }
    scale <45.0, 36.0, 60.0>
    rotate 0.0*x
    translate  <995.150015, 1136.160017, 183.800003>
  }
  object { Monticulos5 }
  object { Monticulos4 }
  scale <2.0, 2.5, 1.5>
  translate  <0.0, 27.2, 4.0>
}


box { // Fondo
  <-1, -1, -1>, <1, 1, 1>
  texture {
    Apocalypse
  }
  hollow
  scale <4000.0, 3000.0, 2000.0>
  translate  <0.0, 1031.500015, 41.500001>
}




union { // Monticulos2
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, -3.000000, 0.000000>, <-2.000000, -3.000000, 0.000000>, <0.314006, -2.933032, 0.000000>, <0.657003, -2.966516, 0.000000>,
      <-3.000000, -2.000000, 0.000000>, <-3.463103, -4.238601, 0.102908>, <0.692956, -2.370735, -0.036989>, <1.275805, -2.686249, -0.018494>,
      <-3.000000, -1.000000, 0.000000>, <-3.523305, -1.806751, 0.000000>, <-1.711048, -1.561715, -0.022259>, <0.333155, -1.250835, 3.689306>,
      <-3.000000, 0.000000, 0.000000>, <-3.054294, -1.140337, 0.000000>, <-1.521972, -0.262363, -0.103601>, <0.083353, 0.110839, 2.112656>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-3.000000, 0.000000, 0.000000>, <-3.054294, -1.140337, 0.000000>, <-1.521972, -0.262363, -0.103601>, <0.083353, 0.110839, 2.112656>,
      <-3.000000, 1.000000, 0.000000>, <-2.585284, -0.473923, 0.000000>, <-1.332897, 1.036989, -0.184943>, <-0.166448, 1.472513, 0.536007>,
      <-3.000000, 2.000000, 0.000000>, <-2.000000, -0.848117, 8.803270>, <-4.717030, 4.789367, 0.009147>, <-0.092830, 3.789824, 2.029695>,
      <-3.018494, 3.998690, -0.055483>, <-1.371195, 4.350081, 0.000000>, <-0.793148, 4.091162, -0.028908>, <-0.192482, 3.628805, -0.023701>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.657003, -2.966516, 0.000000>, <1.000000, -3.000000, 0.000000>, <2.000000, -3.000000, 0.000000>, <3.000000, -3.000000, 0.000000>,
      <1.275805, -2.686249, -0.018494>, <1.858654, -3.001763, 0.000000>, <3.530612, -2.850340, -0.129460>, <3.000000, -2.000000, 0.000000>,
      <0.333155, -1.250835, 3.689306>, <2.377359, -0.939956, 7.400870>, <3.448683, -3.140648, -0.035970>, <3.010413, -0.666769, 0.000000>,
      <0.083353, 0.110839, 2.112656>, <1.688679, 0.484041, 4.328914>, <3.404154, -1.099785, 0.010223>, <3.103594, 0.847462, 0.022938>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.083353, 0.110839, 2.112656>, <1.688679, 0.484041, 4.328914>, <3.404154, -1.099785, 0.010223>, <3.103594, 0.847462, 0.022938>,
      <-0.166448, 1.472513, 0.536007>, <1.000000, 1.908037, 1.256957>, <3.359624, 0.941078, 0.056415>, <3.196775, 2.361692, 0.045876>,
      <-0.092830, 3.789824, 2.029695>, <4.531369, 2.790280, 4.050244>, <3.116540, 2.644932, -0.055483>, <3.653075, 3.129251, -0.050235>,
      <-0.192482, 3.628805, -0.023701>, <0.408184, 3.166448, -0.018494>, <1.382294, 3.092147, -0.003504>, <3.392044, 3.819697, 0.112625>
    }
  }
  texture {
    Texture02
  }
  scale <100.0, 100.0, 70.0>
  rotate 90.0*z
  translate  <-130.300002, 782.500012, -67.400001>
}


//
// Include file contains 'Parte_inferior'
//
#include "puente.i37"
#declare Parte_inferior = object {
  Parte_inferior_Raw
  texture {
    Chrome_Metal1
  }
  scale <100.0, 100.0, 50.0>
  rotate <180.0, 0.0, 180.0>
  translate  <1.2, 0.0, 3.3>
}
//
// Include file contains 'Parte_superior'
//
#include "puente.i38"
#declare Parte_superior = object {
  Parte_superior_Raw
  texture {
    Chrome_Metal1
  }
  scale <100.0, 100.0, 50.0>
  translate  <1.9, 0.0, 30.6>
}
union { // Ovni
  object { Parte_inferior }
  torus { // Medio
    1.5, 0.5  rotate -x*90
    texture {
      Chrome_Metal2
    }
    scale <110.0, 110.0, 15.0>
    translate  <-0.5, 0.0, 19.1>
  }
  object { Parte_superior }
  sphere { // Bola
    <0,0,0>,1
    texture {
      Blue
    }
    scale <120.0, 120.0, 30.0>
    rotate <0.0, 0.0, 0.0>
    translate  <2.0, -0.2, 52.700001>
  }
  sphere { // Bola1
    <0,0,0>,1
    hollow texture {
      Halo2
    }
    scale <160.0, 160.0, 40.0>
    rotate <0.0, 0.0, 0.0>
    translate  <2.6, -0.3, 52.700001>
  }
  no_shadow
  scale 2.0
  translate  <152.900002, 3389.600051, 709.200011>
}
