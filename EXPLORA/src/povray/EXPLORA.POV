#include "colors.inc"
#include "textures.v2"
#include "explora.inc"

camera {  //  Camera StdCam
  location  <-296.300, 637.400, 173.500>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <0.000, 61.900, 123.900>
}

light_source {   <-1867.000, 2222.000, 2290.000> White
}

sphere { // Estrella23
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <4188.0, -4328.0, -720.0>
}


sphere { // Estrella22
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1894.0, -2368.0, -410.0>
}


sphere { // Estrella21
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <2686.0, -2285.0, -572.0>
}


sphere { // Estrella20
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <2414.0, -2315.0, 260.0>
}


sphere { // Estrella19
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <750.0, -3858.0, 220.0>
}


sphere { // Estrella18
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <783.0, -6493.0, 330.0>
}


sphere { // Estrella17
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <2397.0, -3116.0, 938.0>
}


#declare Parte_inferior = lathe {
  quadratic_spline
  5  // control points
  <1.325829, -0.091823>,
  <0.006883, -0.124595>,
  <2.262934, -0.137342>,
  <1.952007, 0.148369>,
  <0.007943, 0.282518>
  rotate <90,0,90>
  texture {
    Chrome_Metal1
  }
  scale <100.0, 100.0, 50.0>
  rotate <180.0, 0.0, 180.0>
  translate  <1.2, 0.0, 3.3>
}
#declare Parte_superior = lathe {
  quadratic_spline
  8  // control points
  <1.363904, -0.258401>,
  <0.006883, -0.124595>,
  <2.262934, -0.137342>,
  <1.937729, 0.134091>,
  <1.918772, 0.200009>,
  <1.888187, 0.283049>,
  <1.630411, 0.413913>,
  <0.017462, 0.439578>
  rotate <90,0,90>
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
      Bluer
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
  scale 1.5
  translate  <186.0, -320.0, 85.0>
}


sphere { // Estrella16
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <3145.0, 8335.0, 937.0>
}


sphere { // Estrella15
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <3202.0, -4438.0, -808.0>
}


sphere { // Estrella14
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <2292.0, -3540.0, 937.0>
}


sphere { // Estrella13
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1723.0, -8191.0, 938.0>
}


sphere { // Estrella12
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <4515.0, -4808.0, 937.0>
}


union { // Nebulosa
  sphere { // Estrella11
    <0,0,0>,1
  hollow texture {
      Halo_nebulosa
    }
    scale 120.0
    translate  <4065.700061, -7340.300109, 1150.900017>
  }
  sphere { // Estrella10
    <0,0,0>,1
  hollow texture {
      Halo_nebulosa2
    }
    scale 180.0
    translate  <4072.800061, -7340.300109, 1144.000017>
  }
  sphere { // Estrella9
    <0,0,0>,1
  hollow texture {
      Halo_nebulosa3
    }
    scale 160.0
    translate  <4126.200061, -7340.300109, 1078.900016>
  }
  scale 10.0
  translate  <-36338.0, 68105.0, -11404.0>
}


sphere { // Estrella8
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <3180.0, -4644.0, 998.0>
}


sphere { // Estrella7
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1717.0, -6048.0, 938.0>
}


sphere { // Estrella6
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <4251.0, -3857.0, 997.0>
}


sphere { // Estrella3
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 50.0
  translate  <733.0, -4872.0, 872.0>
}


sphere { // Estrella2
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 100.0
  translate  <2734.0, -2800.0, 862.0>
}


sphere { // Estrella1
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 100.0
  translate  <3037.0, -6048.0, 1048.0>
}


sphere { // Estrella
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 20.0
  translate  <4251.0, -3858.0, 185.0>
}


sphere { // Universo
  <0,0,0>,1
  texture {
    Starfield
  }
  no_shadow
  hollow
  scale 250000.0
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
    translate  <-62.934498, -19.774755, -13.970607>
  }
  scale 500.0
  rotate -25.0*z
  translate  <36673.0, -29588.0, 3437.0>
}
