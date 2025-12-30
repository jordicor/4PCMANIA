#include "colors.inc"
#include "stars.inc"

camera {  //  Camera StdCam
  location  <-296.300, 637.400, 173.500>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 61.900, 123.900>
}

// *******  L U C E S *******
light_source {   <-1867.900, 2222.000, 2290.800> White
}


// ********  T E X T U R A S  *******
//

#include "espacio.inc"


// ********  O B J E T O S  *******

sphere { // Estrella30
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1894.600028, -1511.500023, 448.000007>
}


sphere { // Estrella29
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1894.600028, -4512.200067, 876.700013>
}


sphere { // Estrella28
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 45.0
  translate  <1894.600028, -2368.700035, -752.300011>
}


sphere { // Estrella27
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 45.0
  translate  <780.100012, -5197.900077, 190.800003>
}


sphere { // Estrella26
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1123.100017, -3568.900053, 190.800003>
}


sphere { // Estrella25
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1551.800023, -1768.400026, 190.800003>
}


sphere { // Estrella24
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <351.500005, -396.600006, 190.800003>
}


sphere { // Estrella23
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 20.0
  translate  <4188.700062, -4328.900065, -720.000011>
}


sphere { // Estrella22
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1894.800028, -2368.500035, -409.300006>
}


sphere { // Estrella21
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <2686.50004, -2285.800034, -572.500009>
}


sphere { // Estrella20
  <0,0,0>,1
  hollow texture {
    Halo_nebulosa3
  }
  scale 20.0
  translate  <2414.300036, -2315.800035, 259.700004>
}


sphere { // Estrella19
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 20.0
  translate  <749.100011, -3858.200057, 218.900003>
}


sphere { // Estrella18
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <783.400012, -6493.600097, 329.800005>
}


sphere { // Estrella17
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 45.0
  translate  <2396.800036, -3116.500046, 937.900014>
}


sphere { // Estrella16
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <3145.500047, -8335.000124, 937.900014>
}


sphere { // Estrella15
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <3202.400048, -4438.900066, -808.800012>
}


sphere { // Estrella14
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 45.0
  translate  <2292.700034, -3539.700053, 937.900014>
}


sphere { // Estrella13
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 45.0
  translate  <1723.700026, -8191.400122, 937.900014>
}


sphere { // Estrella12
  <0,0,0>,1
  hollow texture {
    Halo_nebulosa2
  }
  scale 45.0
  translate  <4515.600067, -4808.600072, 937.900014>
}


union { // Nebulosa
  sphere { // Estrella11
    <0,0,0>,1
    hollow texture {
      Halo_nebulosa
    }
    scale 120.0
    translate  <4057.00006, -7752.000116, 1073.700016>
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
      Halo_nebulosa
    }
    scale 160.0
    translate  <3757.500056, -7340.300109, 1138.900017>
  }
  scale 10.0
  translate  <-36338.500541, 68105.601015, -11424.40017>
}


sphere { // Estrella8
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 20.0
  translate  <3180.000047, -4644.200069, 997.300015>
}


sphere { // Estrella7
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 45.0
  translate  <1716.600026, -6048.60009, 937.900014>
}


sphere { // Estrella6
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 20.0
  translate  <4251.800063, -3858.200057, 997.300015>
}


sphere { // Estrella3
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 50.0
  translate  <733.500011, -4872.100073, 862.500013>
}


sphere { // Estrella2
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 100.0
  translate  <2734.100041, -2800.100042, 862.500013>
}


sphere { // Estrella1
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 100.0
  translate  <3037.200045, -6048.60009, 1048.000016>
}

sphere { // Universo
  <0,0,0>,1
  texture {
    Starfield5
  scale 0.5
  }
  hollow
  no_shadow
  scale 20000.0
}

sphere { // Tierra
  <0,0,0>,1
  hollow texture {
    Tierra_textura
  }
  scale 750.0
  translate  <156.0, -869.0,-864.0>
}

sphere { // Halo_tierra
  <0,0,0>,1
  hollow texture {
    Halo2
  }
  scale 780.0
  translate  <156.0, -869.0,-864.0>
}

sphere { // Halo_tierra
  <0,0,0>,1
  hollow texture {
    Halo
  }
  scale 785.0
  translate  <156.0, -869.0,-864.0>
}
