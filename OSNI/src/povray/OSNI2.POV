//  Persistance of Vision Raytracer V2.2
//  World definition file.
//
//  Contains 7 lights, 6 textures and 16 primitives.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  Date : 09/01/1996    (01.09.1996)
//

//
//  This is the standard include file for POV-Ray. It is included with
//  every scene that Moray V2.0 exports for POV-Ray.
//

#include "colors.inc"
#include "textures.inc"
#include "atmos.inc"

atmosphere { Atmosphere2 }

camera {  //  Camera StdCam
  omnimax
  location  <15.400, 8.100, 11.400>
  direction <0.0,     0.0,  1.8316>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 0.000, 0.000>
}

//    Other cameras are commented out.
/*
camera {  //  Camera SpotCam001
  location  <0.000, -0.100, 0.000>
  direction <0.0,     0.0,  1.0254>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <0.000, 0.000, 0.000>
}

*/

/*
camera {  //  Camera SpotCam002
  location  <9.400, 0.000, -1.900> // Attached to SpotL001
  direction <0.0,     0.0,  1.2568>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.3333,  0.0,  0.0>
  look_at   <8.634, 0.000, -1.257> // Following SpotL001
}

*/

// *******  L I G H T S *******
light_source {   <9.400, 0.000, -1.900> Yellow * 6
  spotlight
    point_at  <7.327, -0.044, -0.133>
    falloff   25.6  // outer radius (in deg)
    radius    25.6  // inner radius
    tightness 1
    atmospheric_attenuation on

}

light_source {   <-0.400, -11.600, 21.500> White * 9 atmosphere off
}

light_source {   <3.039, 3.156, 2.574> Green * 7
  spotlight
    point_at  <3.018, 3.202, 2.530>
    falloff    8.0  // outer radius (in deg)
    radius     4.0  // inner radius
    tightness 1
    atmospheric_attenuation on
}

light_source {   <3.025, -2.626, 0.430> Blue * 7
  spotlight
    point_at  <3.005, -2.633, 0.366>
    falloff    8.0  // outer radius (in deg)
    radius     4.0  // inner radius
    tightness 1
    atmospheric_attenuation on
}

light_source {   <6.087, 0.679, 0.568> Red * 7
  spotlight
    point_at  <6.110, 0.701, 0.509>
    falloff    8.0  // outer radius (in deg)
    radius     4.0  // inner radius
    tightness 1
    atmospheric_attenuation on
}

light_source {   <-0.054, -0.301, 2.520> Aquamarine * 7
  spotlight
    point_at  <-0.112, -0.290, 2.489>
    falloff    8.0  // outer radius (in deg)
    radius     4.0  // inner radius
    tightness 1
    atmospheric_attenuation on
}


light_source {   <2.812, 0.577, 0.984> White * 19
  spotlight
    point_at  <2.778, 0.597, 0.929>
    falloff  10.0  // outer radius (in deg)
    radius   10.0  // inner radius
    tightness 1
    atmospheric_attenuation on
}



// ********  TEXTURES  *******
//

#include "osni.inc"



// ********  REFERENCED OBJECTS  *******



// ********  OBJECTS  *******



sphere { // Planeta
  <0,0,0>,1
  texture {
    Texture01
  }
  no_shadow
  scale 6.0
  translate  <-5.4, 4.4, -9.7>
}


plane { // Cielo4
  z,0
  texture {
    Cork1
  }
  scale <28.800001, 30.700001, 1.3>
  rotate -180.0*x
  translate  <-0.2, 0.0, 28.594916>
}


plane { // Cielo3
  z,0
  texture {
    Cork1
  }
  scale <28.800001, 30.700001, 1.3>
  rotate <-180.0, 90.0, 0.0>
  translate  28.298233*x
}


plane { // Cielo2
  z,0
  texture {
    Cork1
  }
  scale <28.800001, 30.700001, 1.3>
  rotate <0.0, 90.0, 0.0>
  translate  <-29.240838, 0.0, -0.010651>
}


plane { // Cielo1
  z,0
  texture {
    Cork1
  }
  scale <28.800001, 30.700001, 1.3>
  translate  <0.1, 0.0, -28.871496>
}




union { // Ovni
  sphere { // Centro_de_ovni
    <0,0,0>,1
    texture {
      Chrome_Metal1
    }
    scale <3.6, 3.6, 1.4>
    rotate <-0.536802, -9.976617, 5.065043>
  }
  torus { // Circulo_medio
    1.5, 0.5  rotate -x*90
    texture {
      Peel1
    }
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
  rotate <22.795877, 28.024323, 11.17023>
  translate  <3.3, 0.0, 2.2>
}


