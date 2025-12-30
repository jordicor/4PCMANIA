#include "colors.inc"
#include "atmos.inc"

atmosphere { Atmosphere2 }

camera {  //  Camera Camera01
  location  <59.900, 222.000, 75.000>
  direction <0.0,     0.0,  2.4880>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <5.900, 12.800, 14.300>
}

//    Other cameras are commented out.
/*
camera {  //  Camera SpotCam001
  location  <0.000, 47.700, 44.700> // Attached to SpotL001
  direction <0.0,     0.0,  1.5122>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 46.934, 44.057> // Following SpotL001
}

*/

// *******  L U C E S *******
light_source {   <0.000, 41.500, 74.100> White * 2 atmosphere off
}

light_source {   <0.000, 47.700, 44.700> White * 5
  spotlight
    point_at  <0.000, 46.934, 44.057>
    falloff   18.3  // outer radius (in deg)
    radius    18.3  // inner radius
    tightness 1
    atmospheric_attenuation on
}


// ********  T E X T U R A S  *******
//

#include "light.inc"


// ********  O B J E T O S  *******



union { // BzPtch002
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-5.000000, -5.000000, 0.000000>, <-4.000000, -5.000000, 0.000000>, <-3.000000, -5.000000, 0.000000>, <-2.000000, -5.000000, 0.000000>,
      <-5.000000, -4.000000, 0.000000>, <-4.000000, -4.000000, 0.000000>, <-3.000000, -4.000000, 0.000000>, <-2.000000, -4.000000, 0.000000>,
      <-5.000000, -3.000000, 0.000000>, <-4.000000, -3.000000, 0.000000>, <-2.549327, -0.617872, 6.599137>, <-1.774664, -1.808936, 3.299569>,
      <-5.000000, -2.000000, 0.000000>, <-4.000000, -2.000000, 0.000000>, <-2.774664, -0.808936, 3.299569>, <-2.308565, -1.241376, 1.649784>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-5.000000, -2.000000, 0.000000>, <-4.000000, -2.000000, 0.000000>, <-2.774664, -0.808936, 3.299569>, <-2.308565, -1.241376, 1.649784>,
      <-5.000000, -1.000000, 0.000000>, <-4.000000, -1.000000, 0.000000>, <-3.000000, -1.000000, 0.000000>, <-2.883726, -0.715078, 0.000000>,
      <-5.000000, 0.000000, 0.000000>, <-5.609546, -0.032191, 2.349937>, <-3.000000, 0.000000, 0.000000>, <-2.000000, 0.000000, 0.000000>,
      <-5.000000, 1.000000, 0.000000>, <-4.804773, 0.983905, 1.174968>, <-3.724778, 1.000000, 1.270988>, <-2.368888, 0.381087, 1.355020>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-5.000000, 1.000000, 0.000000>, <-4.804773, 0.983905, 1.174968>, <-3.724778, 1.000000, 1.270988>, <-2.368888, 0.381087, 1.355020>,
      <-5.000000, 2.000000, 0.000000>, <-4.000000, 2.000000, 0.000000>, <-4.449556, 2.000000, 2.541976>, <-2.737777, 0.762174, 2.710040>,
      <-5.000000, 3.000000, 0.000000>, <-3.768911, 3.000000, 2.352903>, <-2.390766, 3.000000, 1.407540>, <-2.210081, 3.556714, 1.995766>,
      <-5.000000, 4.000000, 0.000000>, <-4.788077, 3.957984, 0.152579>, <-4.254553, 4.612163, -0.026774>, <-3.056832, 4.306082, 0.423979>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.000000, -5.000000, 0.000000>, <-1.000000, -5.000000, 0.000000>, <0.000000, -5.000000, 0.000000>, <1.000000, -5.000000, 0.000000>,
      <-2.000000, -4.000000, 0.000000>, <-1.000000, -4.000000, 0.000000>, <0.000000, -4.000000, 0.000000>, <1.000000, -4.000000, 0.000000>,
      <-1.774664, -1.808936, 3.299569>, <-1.000000, -3.000000, 0.000000>, <0.000000, -4.827702, 3.634395>, <1.000000, -4.365524, 2.846593>,
      <-2.308565, -1.241376, 1.649784>, <-1.883726, -1.715078, 0.000000>, <0.000000, -2.913851, 1.817198>, <0.959761, -2.110292, 2.394741>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.308565, -1.241376, 1.649784>, <-1.883726, -1.715078, 0.000000>, <0.000000, -2.913851, 1.817198>, <0.959761, -2.110292, 2.394741>,
      <-2.883726, -0.715078, 0.000000>, <-2.767453, -0.430155, 0.000000>, <0.000000, -1.000000, 0.000000>, <0.919523, 0.144939, 1.942889>,
      <-2.000000, 0.000000, 0.000000>, <-1.000000, 0.000000, 0.000000>, <-0.588226, 0.000000, 3.802460>, <1.735996, 1.260849, 2.581364>,
      <-2.368888, 0.381087, 1.355020>, <-1.012998, -0.237826, 1.439052>, <-0.294113, 0.401270, 2.583992>, <1.367998, 1.241775, 2.115249>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <-2.368888, 0.381087, 1.355020>, <-1.012998, -0.237826, 1.439052>, <-0.294113, 0.401270, 2.583992>, <1.367998, 1.241775, 2.115249>,
      <-2.737777, 0.762174, 2.710040>, <-1.025997, -0.475653, 2.878105>, <0.000000, 0.802540, 1.365524>, <1.000000, 1.222702, 1.649133>,
      <-2.210081, 3.556714, 1.995766>, <-2.029395, 4.113427, 2.583992>, <0.296784, 3.000000, 2.530475>, <0.171517, 3.304617, 2.746306>,
      <-3.056832, 4.306082, 0.423979>, <-1.859112, 4.000000, 0.874732>, <-0.903347, 3.012621, 1.130089>, <0.485302, 2.729012, 1.857040>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <1.000000, -5.000000, 0.000000>, <2.000000, -5.000000, 0.000000>, <3.000000, -5.000000, 0.000000>, <4.000000, -5.000000, 0.000000>,
      <1.000000, -4.000000, 0.000000>, <2.000000, -4.000000, 0.000000>, <3.000000, -4.000000, 0.000000>, <4.000000, -4.651250, 1.638629>,
      <1.000000, -4.365524, 2.846593>, <2.000000, -3.903347, 2.058790>, <3.000000, -2.285726, 1.785685>, <5.029395, -2.453790, 0.126048>,
      <0.959761, -2.110292, 2.394741>, <1.919523, -1.306734, 2.972284>, <3.000000, -1.653367, 1.291996>, <4.514698, -2.136552, 0.094536>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <0.959761, -2.110292, 2.394741>, <1.919523, -1.306734, 2.972284>, <3.000000, -1.653367, 1.291996>, <4.514698, -2.136552, 0.094536>,
      <0.919523, 0.144939, 1.942889>, <1.839045, 1.289879, 3.885778>, <3.000000, -1.021008, 0.798306>, <4.000000, -1.819314, 0.063024>,
      <1.735996, 1.260849, 2.581364>, <4.060219, 2.521698, 1.360269>, <3.000000, 0.021008, 1.008387>, <4.000000, -0.378145, 0.273105>,
      <1.367998, 1.241775, 2.115249>, <3.030109, 2.082280, 1.646505>, <3.000000, 0.306734, 1.029395>, <3.926472, 0.369758, 0.147056>
    }
  }
  object {
    bicubic_patch { type 1 flatness 0.0100 u_steps 3 v_steps 3,
      <1.367998, 1.241775, 2.115249>, <3.030109, 2.082280, 1.646505>, <3.000000, 0.306734, 1.029395>, <3.926472, 0.369758, 0.147056>,
      <1.000000, 1.222702, 1.649133>, <2.000000, 1.642863, 1.932742>, <3.000000, 0.592460, 1.050403>, <3.852944, 1.117661, 0.021008>,
      <0.171517, 3.304617, 2.746306>, <0.046250, 3.609234, 2.962137>, <3.280427, 3.000000, 3.184044>, <3.075645, 1.949597, 1.722661>,
      <0.485302, 2.729012, 1.857040>, <1.873952, 2.445403, 2.583992>, <4.140276, 4.000000, 1.624502>, <4.000000, 4.000000, 0.000000>
    }
  }
  texture {
    Texture02
  }
  scale <30.0, 30.0, 10.0>
  translate  <3.0, 0.0, -28.8>
}




//
// Include file contains 'Cara'
//
#include "light.in1"
#declare Cara = object {
  Cara_Raw
  texture {
    Carne
  }
  rotate 180.0*x
  translate  <0.0, 0.2, 3.4>
}
//
// Include file contains 'Oreja1'
//
#include "light.in2"
#declare Oreja1 = object {
  Oreja1_Raw
  texture {
    Carne
  }
  scale 0.3
  rotate <105.0, 0.0, -85.0>
  translate  <-2.3, 0.2, 1.7>
}
//
// Include file contains 'Oreja2'
//
#include "light.in3"
#declare Oreja2 = object {
  Oreja2_Raw
  texture {
    Carne
  }
  scale 0.3
  rotate <105.0, 0.0, 85.0>
  translate  <2.3, 0.2, 1.7>
}
//
// Include file contains 'Pelo'
//
#include "light.in4"
#declare Pelo = object {
  Pelo_Raw
  texture {
    Marron
  }
  translate  <0.0, 0.2, 2.6>
}
//
// Include file contains 'Ceja1'
//
#include "light.in5"
#declare Ceja1 = object {
  Ceja1_Raw
  texture {
    Negro
  }
  scale 0.2
  rotate <3.350663, 13.758894, -4.576482>
  translate  <-1.3, 2.2, 2.5>
}
//
// Include file contains 'Ceja2'
//
#include "light.in6"
#declare Ceja2 = object {
  Ceja2_Raw
  texture {
    Negro
  }
  scale 0.2
  rotate <-2.872589, -8.993174, 3.537104>
  translate  <1.0, 2.2, 2.5>
}
//
// Include file contains 'Nariz'
//
#include "light.in7"
#declare Nariz = object {
  Nariz_Raw
  texture {
    Carne
  }
  scale 0.3
  rotate -5.0*x
  translate  <0.0, 2.1, 0.8>
}
#declare Ojos = union {
  plane { // Ojo
    z,0
    texture {
      Carne1
      scale <2.0, 2.0, 1.0>
      rotate 90.0*z
  translate <1.000000, -1.000000, 0.000000>
    }
    no_shadow
    scale <0.07, 0.12, 0.15>
    rotate <10.0, 80.0, 170.0>
    translate  <3.457, -2.35, 2.05>
  }
  plane { // Ojo1
    z,0
    texture {
      Carne1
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
  rotate 90.0*z
  translate  <-6.1, -8.0, -4.2>
}
// Include contains 'Boca'
#include "light.in8"

#declare Boca = object {
  Boca_Raw
  texture {
    para_Boca
  }
  scale <0.5, 0.5, 0.25>
  rotate <50.629944, -5.078546, -14.132723>
  translate  <0.2, 1.6, -0.1>
}
// Include contains 'Boca1'
#include "light.in9"

#declare Boca1 = object {
  Boca1_Raw
  texture {
    Negro
  }
  scale <0.47, 0.4, 0.3>
  rotate <50.629944, -5.078546, -14.132723>
  translate  <0.2, 1.7, -0.1>
}
// Include contains 'Boca2'
#include "light.i10"

#declare Boca2 = object {
  Boca2_Raw
  texture {
    para_Boca1
  }
  scale <0.47, 0.4, 0.3>
  rotate <50.629944, -5.078546, -14.132723>
  translate  <0.2, 1.7, -0.1>
}
//
// Include file contains 'Cuello'
//
#include "light.i11"
#declare Cuello = object {
  Cuello_Raw
  texture {
    Carne
  }
  scale <0.5, 0.5, 0.7>
  rotate <-9.370057, -5.078546, -14.132723>
  translate  <-0.8156, -0.603104, -1.794732>
}
#declare Cabeza = union {
  object { Cara }
  object { Oreja1 }
  object { Oreja2 }
  object { Pelo }
  object { Ceja1 }
  object { Ceja2 }
  object { Nariz }
  object { Ojos }
  object { Boca }
  object { Boca1 }
  object { Boca2 }
  object { Cuello }
  rotate <24.83045, -1.292563, 14.945479>
  translate  <0.0, -0.5, 0.1>
}
//
// Include file contains 'Tronco'
//
#include "light.i12"
#declare Tronco = object {
  Tronco_Raw
  texture {
    Verde
  }
  rotate 15.0*x
  translate  <0.0, -0.2, -2.8>
}
//
// Include file contains 'Hacia_brazo3'
//
#include "light.i13"
#declare Hacia_brazo3 = object {
  Hacia_brazo3_Raw
  texture {
    Carne
  }
  scale <0.35, 0.3, 0.3>
  rotate <-51.320881, -11.2472, 17.666414>
  translate  <3.5, 2.1, -0.6>
}
//
// Include file contains 'Hacia_brazo'
//
#include "light.i14"
#declare Hacia_brazo = object {
  Hacia_brazo_Raw
  texture {
    Verde
  }
  scale 0.4
  rotate <139.952621, 25.30728, 7.659406>
  translate  <3.2, 1.1, -1.8>
}
//
// Include file contains 'AnteBrazo1'
//
#include "light.i15"
#declare AnteBrazo1 = object {
  AnteBrazo1_Raw
  texture {
    Carne
  }
  scale <0.4, 0.4, 0.5>
  rotate <126.597893, -4.845376, 50.421272>
  translate  <2.2, 3.8, 1.2>
}
//
// Include file contains 'Ddo_chiqui'
//
#include "light.i16"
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
#include "light.i17"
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
#include "light.i18"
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
#include "light.i19"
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
#include "light.i20"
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
#include "light.i21"
#declare Hacia_dedos1 = object {
  Hacia_dedos1_Raw
  texture {
    Carne
  }
  scale <0.3, 0.3, 0.5>
  translate  <4.8, 0.0, -9.4>
}
#declare Mano = union {
  object { Ddo_chiqui }
  object { Mediano }
  object { Ddo_gordo }
  object { Ddo_indice }
  object { Ddo_largo }
  object { Hacia_dedos1 }
  rotate <-180.0, -60.0, -15.0>
  translate  <6.0, 3.5, -6.3>
}
#declare Brazo = union {
  object { Hacia_brazo3 }
  object { Hacia_brazo }
  object { AnteBrazo1 }
  object { Mano }
}
//
// Include file contains 'Hacia_brazo4'
//
#include "light.i22"
#declare Hacia_brazo4 = object {
  Hacia_brazo4_Raw
  texture {
    Carne
  }
  scale <0.35, 0.3, 0.3>
  rotate <-50.0, 0.0, 0.0>
  translate  <-3.4, 2.1, -0.5>
}
//
// Include file contains 'Hacia_brazo2'
//
#include "light.i23"
#declare Hacia_brazo2 = object {
  Hacia_brazo2_Raw
  texture {
    Verde
  }
  scale 0.4
  rotate <136.841904, -3.100295, 17.414019>
  translate  <-2.8, 1.1, -1.8>
}
//
// Include file contains 'AnteBrazo'
//
#include "light.i24"
#declare AnteBrazo = object {
  AnteBrazo_Raw
  texture {
    Carne
  }
  scale <0.4, 0.4, 0.5>
  rotate <128.013321, 45.774666, -20.843611>
  translate  <-3.0, 3.8, 1.0>
}
//
// Include file contains 'Ddo_chiqui1'
//
#include "light.i25"
#declare Ddo_chiqui1 = object {
  Ddo_chiqui1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.65, 0.0, -9.7>
}
//
// Include file contains 'Mediano1'
//
#include "light.i26"
#declare Mediano1 = object {
  Mediano1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.4, 0.0, -9.72>
}
//
// Include file contains 'Ddo_largo1'
//
#include "light.i27"
#declare Ddo_largo1 = object {
  Ddo_largo1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <-4.16, 0.0, -9.74>
}
//
// Include file contains 'Ddo_indice1'
//
#include "light.i28"
#declare Ddo_indice1 = object {
  Ddo_indice1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <-3.94, 0.0, -9.69>
}
//
// Include file contains 'Ddo_gordo1'
//
#include "light.i29"
#declare Ddo_gordo1 = object {
  Ddo_gordo1_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <180.0, 25.0, 180.0>
  translate  <-3.7, 0.0, -9.3>
}
//
// Include file contains 'Hacia_dedos2'
//
#include "light.i30"
#declare Hacia_dedos2 = object {
  Hacia_dedos2_Raw
  texture {
    Carne
  }
  scale <0.3, 0.3, 0.5>
  translate  <-4.3, 0.0, -9.3>
}
#declare Mano1 = union {
  object { Ddo_chiqui1 }
  object { Mediano1 }
  object { Ddo_largo1 }
  object { Ddo_indice1 }
  object { Ddo_gordo1 }
  object { Hacia_dedos2 }
  rotate <180.0, -80.0, -160.0>
  translate  <-10.4, 1.8, 4.6>
}
#declare Brazo2 = union {
  object { Hacia_brazo4 }
  object { Hacia_brazo2 }
  object { AnteBrazo }
  object { Mano1 }
}
#declare Cuerpo = union {
  object { Tronco }
  object { Brazo }
  object { Brazo2 }
}
//
// Include file contains 'Antepierna'
//
#include "light.i31"
#declare Antepierna = object {
  Antepierna_Raw
  texture {
    Tejanos
  }
  scale <0.8, 0.9, 0.8>
  translate  <1.8, 0.2, -11.4>
}
//
// Include file contains 'Pierna1'
//
#include "light.i32"
#declare Pierna1 = object {
  Pierna1_Raw
  texture {
    Tejanos
  }
  scale <0.5, 0.5, 0.4>
  translate  <1.8, 0.2, -12.8>
}
//
// Include file contains 'Pierna2'
//
#include "light.i33"
#declare Pierna2 = object {
  Pierna2_Raw
  texture {
    Tejanos
  }
  scale <0.4, 0.4, 0.9>
  translate  <1.8, 0.2, -15.3>
}
//
// Include file contains 'Pie1'
//
#include "light.i34"
#declare Pie1 = object {
  Pie1_Raw
  texture {
    Carne
  }
  scale <0.06, 0.06, 0.12>
  rotate <0.0, -30.0, 0.0>
  translate  <4.68, -1.49, -0.98>
}
//
// Include file contains 'Pie3'
//
#include "light.i35"
#declare Pie3 = object {
  Pie3_Raw
  texture {
    Carne
  }
  scale <0.06, 0.06, 0.123>
  rotate <0.0, -30.0, 0.0>
  translate  <4.8, -1.49, -0.89>
}
//
// Include file contains 'Ddo_gordo5'
//
#include "light.i36"
#declare Ddo_gordo5 = object {
  Ddo_gordo5_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.0, -0.1, -9.8>
}
//
// Include file contains 'Ddo_indice8'
//
#include "light.i37"
#declare Ddo_indice8 = object {
  Ddo_indice8_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.6, -0.3, -9.8>
}
//
// Include file contains 'Ddo_indice9'
//
#include "light.i38"
#declare Ddo_indice9 = object {
  Ddo_indice9_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.3, -0.2, -9.8>
}
//
// Include file contains 'Ddo_indice10'
//
#include "light.i39"
#declare Ddo_indice10 = object {
  Ddo_indice10_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.21>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.9, -0.3, -9.8>
}
//
// Include file contains 'Ddo_indice11'
//
#include "light.i40"
#declare Ddo_indice11 = object {
  Ddo_indice11_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-60.0, 0.0, -180.0>
  translate  <5.2, -0.3, -9.8>
}
#declare Dedos_pies1 = union {
  object { Ddo_gordo5 }
  object { Ddo_indice8 }
  object { Ddo_indice9 }
  object { Ddo_indice10 }
  object { Ddo_indice11 }
  scale 0.3
  rotate <-10.0, 0.0, 90.0>
  translate  <4.5, -2.9, 2.2>
}
#declare Pie_entero1 = union {
  object { Pie1 }
  object { Pie3 }
  object { Dedos_pies1 }
  scale 3.333333
  rotate <0.0, 45.0, 90.0>
  translate  <-3.2, -8.8, -5.7>
}
#declare Pierna = union {
  object { Antepierna }
  object { Pierna1 }
  object { Pierna2 }
  object { Pie_entero1 }
  translate  <0.0, 1.1, -0.5>
}
//
// Include file contains 'Hacia_antepierna'
//
#include "light.i41"
#declare Hacia_antepierna = object {
  Hacia_antepierna_Raw
  texture {
    Tejanos
  }
  scale <1.1, 1.1, 1.0>
  rotate 15.0*x
  translate  <0.0, 1.0, -8.0>
}
//
// Include file contains 'Pierna3'
//
#include "light.i42"
#declare Pierna3 = object {
  Pierna3_Raw
  texture {
    Tejanos
  }
  scale <0.4, 0.4, 0.9>
  translate  <-1.6, 0.0, -15.5>
}
//
// Include file contains 'Pierna4'
//
#include "light.i43"
#declare Pierna4 = object {
  Pierna4_Raw
  texture {
    Tejanos
  }
  scale <0.5, 0.5, 0.4>
  translate  <-1.6, 0.0, -13.0>
}
//
// Include file contains 'Antepierna1'
//
#include "light.i44"
#declare Antepierna1 = object {
  Antepierna1_Raw
  texture {
    Tejanos
  }
  scale <0.8, 0.9, 0.8>
  translate  <-1.7, 0.0, -11.6>
}
//
// Include file contains 'Pie2'
//
#include "light.i45"
#declare Pie2 = object {
  Pie2_Raw
  texture {
    Carne
  }
  scale <0.06, 0.06, 0.12>
  rotate <0.0, -30.0, 0.0>
  translate  <4.68, -1.49, -0.98>
}
//
// Include file contains 'Pie4'
//
#include "light.i46"
#declare Pie4 = object {
  Pie4_Raw
  texture {
    Carne
  }
  scale <0.06, 0.06, 0.123>
  rotate <0.0, -30.0, 0.0>
  translate  <4.8, -1.49, -0.89>
}
//
// Include file contains 'Ddo_gordo6'
//
#include "light.i47"
#declare Ddo_gordo6 = object {
  Ddo_gordo6_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.15>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.0, -0.1, -9.8>
}
//
// Include file contains 'Ddo_indice12'
//
#include "light.i48"
#declare Ddo_indice12 = object {
  Ddo_indice12_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.22>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.6, -0.3, -9.8>
}
//
// Include file contains 'Ddo_indice13'
//
#include "light.i49"
#declare Ddo_indice13 = object {
  Ddo_indice13_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.3, -0.2, -9.8>
}
//
// Include file contains 'Ddo_indice14'
//
#include "light.i50"
#declare Ddo_indice14 = object {
  Ddo_indice14_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.21>
  rotate <-60.0, 0.0, -180.0>
  translate  <4.9, -0.3, -9.8>
}
//
// Include file contains 'Ddo_indice15'
//
#include "light.i51"
#declare Ddo_indice15 = object {
  Ddo_indice15_Raw
  texture {
    Carne
  }
  scale <0.1, 0.1, 0.2>
  rotate <-60.0, 0.0, -180.0>
  translate  <5.2, -0.3, -9.8>
}
#declare Dedos_pies2 = union {
  object { Ddo_gordo6 }
  object { Ddo_indice12 }
  object { Ddo_indice13 }
  object { Ddo_indice14 }
  object { Ddo_indice15 }
  scale 0.3
  rotate <-10.0, 0.0, 90.0>
  translate  <4.5, -2.9, 2.2>
}
#declare Pie_entero2 = union {
  object { Pie2 }
  object { Pie4 }
  object { Dedos_pies2 }
  scale 3.333333
  rotate <0.0, 30.0, 90.0>
  translate  <-6.6, -12.0, -9.0>
}
#declare Pierna01 = union {
  object { Pierna3 }
  object { Pierna4 }
  object { Antepierna1 }
  object { Pie_entero2 }
  translate  <0.0, 1.3, -0.3>
}
union { // Persona
  object { Cabeza }
  object { Cuerpo }
  object { Pierna }
  object { Hacia_antepierna }
  object { Pierna01 }
  sphere { // Boton
    <0,0,0>,1
    texture {
      Chrome_Metal3
    }
    scale 0.3
    translate  <0.0, 2.4, -7.9>
  }
  translate  <0.7, 8.5, 12.1>
  hollow
}


union { // Ovni
  sphere { // Centro_de_ovni
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    no_shadow
    scale <3.6, 3.6, 1.4>
    rotate <-0.536802, -9.976617, 5.065043>
  }
  torus { // Circulo_medio
    1.5, 0.5  rotate -x*90
    texture {
      Peel1
    }
    no_shadow
    scale <2.2, 1.9, 1.0>
    rotate <0.348668, -9.578864, 3.112406>
  }
  torus { // Circulo_abajo
    1.5, 0.5  rotate -x*90
    texture {
      Peel1
    }
    scale <1.48215, 1.282199, 0.196094>
    rotate <0.348668, -9.578864, 3.112406>
    translate  <0.11321, -0.060227, -1.061948>
  }
  torus { // Circulo_arriba
    1.5, 0.5  rotate -x*90
    texture {
      Peel1
    }
    scale <1.482872, 1.281202, 0.132832>
    rotate <0.348668, -9.578864, 3.112406>
    translate  <-0.077076, -0.060227, 1.057687>
  }
  no_shadow
  scale 10.0
  rotate 10.247171*y
  translate  <0.0, 48.400001, 49.400001>
}


plane { // City
  z,0
  texture {
    Ciudad
    scale <2.0, 2.0, 1.0>
    rotate <0.0, 0.0, -180.0>
  translate <1.000000, 1.000000, 0.000000>
  }
  scale <183.199997, 139.699997, 0.00001>
  rotate <-90.0, 0.0, -180.0>
  translate  <-1.5, -148.600002, 78.200001>
}


