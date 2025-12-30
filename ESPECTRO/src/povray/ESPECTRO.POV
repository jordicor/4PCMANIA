#include "espectro.inc"

background { color <0.000,0.000,0.500> }

atmosphere {
  type 1    // Isotropic
  distance     200.0
  scattering   0.7
  samples      50
  jitter       0.2
  aa_threshold 0.1
  aa_level     4.0
}

camera {  //  Camara StdCam
  location  <40.100, -133.100, 22.000>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>
  up        <0.0,     0.0,  1.0>
  right     <1.33333, 0.0,  0.0>
  look_at   <13.650, 12.900, 13.900>
}

light_source {   // Alumbra4
  <5.000, 37.150, 16.300>
  color  rgb 1
  spotlight
    point_at  <5.000, 37.650, 17.166>
    falloff   25.0
    radius    25.0
  atmospheric_attenuation on
}

light_source {   // Alumbra5
  <25.000, 37.150, 16.300>
  color  rgb 1
  spotlight
    point_at  <25.000, 37.650, 17.166>
    falloff   25.0
    radius    25.0
  atmospheric_attenuation on
}

light_source {   // Luz
  <29.250, -23.450, 26.350>
  color rgb 1
  atmosphere off
}

light_source {   // Spotlight Luz_exterior
  <-55.550, -13.300, 47.600>
  color  rgb 1
  spotlight
    point_at  <-55.050, -13.300, 46.734>
    falloff   29.7
    radius    29.7
  atmospheric_attenuation on
}

light_source {   // Alumbra
  <-18.650, 17.500, 16.300>
  color  rgb 1
  spotlight
    point_at  <-19.150, 17.500, 17.166>
    falloff   25.0
    radius    25.0
  atmospheric_attenuation on
}

light_source {   // Alumbra2
  <48.650, 18.150, 16.300>
  color  rgb 1
  spotlight
    point_at  <49.150, 18.150, 17.166>
    falloff   25.0
    radius    25.0
  atmospheric_attenuation on
}

light_source {   // Alumbra3
  <39.300, 80.650, 16.300>
  color  rgb 1
  spotlight
    point_at  <39.300, 81.150, 17.166>
    falloff   25.0
    radius    25.0
  atmospheric_attenuation on
}

light_source {   // Spotlight Alumbra1
  <-18.650, 67.500, 16.300>
  color  rgb <2.004, 2.004, 2.004>
  spotlight
    point_at  <-19.150, 67.500, 17.166>
    falloff   25.0
    radius    25.0
  atmospheric_attenuation on
}

sphere { // Aura3
  <0,0,0>,1
  texture {
    Halo2
  }
  hollow
  scale <8.0, 8.0, 16.0>
  rotate <-180.0, 0.0, -45.0>
  translate  <22.65, -42.2, 14.95>
}


sphere { // Aura2
  <0,0,0>,1
  texture {
    Halo2
  }
  hollow
  scale <8.0, 8.0, 16.0>
  rotate <-180.0, 0.0, -90.0>
  translate  <22.65, -42.2, 14.95>
}


sphere { // Aura1
  <0,0,0>,1
  texture {
    Halo2
  }
  hollow
  scale <8.0, 8.0, 16.0>
  rotate -90.0*z
  translate  <22.65, -42.2, 14.95>
}


sphere { // Aura
  <0,0,0>,1
  texture {
    Halo
  }
  hollow
  scale <7.0, 7.0, 15.0>
  translate  <22.65, -42.2, 14.95>
}
//
// Include file contains 'Espectro'
//
#include "espectro.in1"
#declare Espectro = object {
  Espectro_Raw
  texture {
    Color_espectro
  }
  scale <2.0, 1.5, 2.5>
  translate  <22.7, -42.0, 18.4>
}
union { // Espectro_ve
  object { Espectro }
  sphere { // vista
    <0,0,0>,1
    texture {
      Ojos_rojos
    }
    scale <1.0, 0.1, 0.3>
    rotate <0.0, 25.0, 0.0>
    translate  <21.75, -43.9, 26.1>
  }
  sphere { // vista1
    <0,0,0>,1
    texture {
      Ojos_rojos
    }
    scale <1.0, 0.1, 0.3>
    rotate -25.0*y
    translate  <23.75, -43.9, 26.1>
  }
}


#declare Suelo_mesa = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  25  // control points
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>,
  <-1.000107, -0.890831>,
  <-1.000687, -0.979606>,
  <-0.993078, -0.998955>,
  <-0.946605, -0.998607>,
  <-0.139888, -0.99407>,
  <0.189445, -0.992093>,
  <0.877123, -0.994019>,
  <1.135569, -0.983055>,
  <1.658077, -0.991192>,
  <1.598881, -0.754447>,
  <1.390724, -0.538698>,
  <0.207675, -0.418862>,
  <0.274415, 0.010599>,
  <0.271075, 0.587411>,
  <0.06777, 0.943775>,
  <-0.055864, 1.00733>,
  <-0.70975, 1.016705>,
  <-0.974339, 1.000317>,
  <-1.002565, 0.991875>,
  <-0.997508, 0.809853>,
  <-0.99766, 0.49642>,
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>
  rotate -x*90
  texture {
    Madera
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, 135.0>
  translate  <6.42863, 22.37598, -18.904915>
}
#declare Suelo_mesa1 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  25  // control points
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>,
  <-1.000107, -0.890831>,
  <-1.000687, -0.979606>,
  <-0.993078, -0.998955>,
  <-0.946605, -0.998607>,
  <-0.139888, -0.99407>,
  <0.189445, -0.992093>,
  <0.877123, -0.994019>,
  <1.135569, -0.983055>,
  <1.658077, -0.991192>,
  <1.598881, -0.754447>,
  <1.390724, -0.538698>,
  <0.207675, -0.418862>,
  <0.274415, 0.010599>,
  <0.271075, 0.587411>,
  <0.06777, 0.943775>,
  <-0.055864, 1.00733>,
  <-0.70975, 1.016705>,
  <-0.974339, 1.000317>,
  <-1.002565, 0.991875>,
  <-0.997508, 0.809853>,
  <-0.99766, 0.49642>,
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>
  rotate -x*90
  texture {
    Madera
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, -135.0>
  translate  <6.948455, 17.059876, -18.904915>
}
#declare Suelo_mesa2 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  25  // control points
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>,
  <-1.000107, -0.890831>,
  <-1.000687, -0.979606>,
  <-0.993078, -0.998955>,
  <-0.946605, -0.998607>,
  <-0.139888, -0.99407>,
  <0.189445, -0.992093>,
  <0.877123, -0.994019>,
  <1.135569, -0.983055>,
  <1.658077, -0.991192>,
  <1.598881, -0.754447>,
  <1.390724, -0.538698>,
  <0.207675, -0.418862>,
  <0.274415, 0.010599>,
  <0.271075, 0.587411>,
  <0.06777, 0.943775>,
  <-0.055864, 1.00733>,
  <-0.70975, 1.016705>,
  <-0.974339, 1.000317>,
  <-1.002565, 0.991875>,
  <-0.997508, 0.809853>,
  <-0.99766, 0.49642>,
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>
  rotate -x*90
  texture {
    Madera
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, -45.0>
  translate  <12.133123, 17.589592, -18.904915>
}
#declare Suelo_mesa3 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  25  // control points
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>,
  <-1.000107, -0.890831>,
  <-1.000687, -0.979606>,
  <-0.993078, -0.998955>,
  <-0.946605, -0.998607>,
  <-0.139888, -0.99407>,
  <0.189445, -0.992093>,
  <0.877123, -0.994019>,
  <1.135569, -0.983055>,
  <1.658077, -0.991192>,
  <1.598881, -0.754447>,
  <1.390724, -0.538698>,
  <0.207675, -0.418862>,
  <0.274415, 0.010599>,
  <0.271075, 0.587411>,
  <0.06777, 0.943775>,
  <-0.055864, 1.00733>,
  <-0.70975, 1.016705>,
  <-0.974339, 1.000317>,
  <-1.002565, 0.991875>,
  <-0.997508, 0.809853>,
  <-0.99766, 0.49642>,
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>
  rotate -x*90
  texture {
    Madera
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, 45.0>
  translate  <11.690003, 22.77485, -18.904915>
}
#declare Pata_entera = union {
  cylinder { // Centro
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <1.0, 1.0, 11.0>
    translate  <9.267117, 19.938315, -19.878675>
  }
  box { // Tabla1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <2.0, 0.2, 5.5>
    rotate -44.678963*z
    translate  <7.862827, 21.362113, -14.377611>
  }
  box { // Tabla2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <2.0, 0.2, 5.5>
    rotate 45.0*z
    translate  <7.85099, 18.509952, -14.377611>
  }
  box { // Tabla3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <2.0, 0.2, 5.5>
    rotate 135.0*z
    translate  <10.69082, 18.506755, -14.377611>
  }
  box { // Tabla4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <2.0, 0.2, 5.5>
    rotate -135.0*z
    translate  <10.707279, 21.322381, -14.377611>
  }
  cylinder { // Lado_tabla
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <0.4, 0.4, 9.0>
    translate  <11.972114, 22.582592, -17.867717>
  }
  cylinder { // Lado_tabla1
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <0.4, 0.4, 9.0>
    translate  <6.584432, 22.601608, -17.893172>
  }
  cylinder { // Lado_tabla2
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <0.4, 0.4, 9.0>
    translate  <11.964523, 17.231347, -17.867717>
  }
  cylinder { // Lado_tabla3
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <0.4, 0.4, 9.0>
    translate  <6.578216, 17.237018, -17.893172>
  }
  object { Suelo_mesa }
  object { Suelo_mesa1 }
  object { Suelo_mesa2 }
  object { Suelo_mesa3 }
  translate  <2.7, -39.45, 20.0>
}
#declare Suelo_mesa4 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  25  // control points
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>,
  <-1.000107, -0.890831>,
  <-1.000687, -0.979606>,
  <-0.993078, -0.998955>,
  <-0.946605, -0.998607>,
  <-0.139888, -0.99407>,
  <0.189445, -0.992093>,
  <0.877123, -0.994019>,
  <1.135569, -0.983055>,
  <1.658077, -0.991192>,
  <1.598881, -0.754447>,
  <1.390724, -0.538698>,
  <0.207675, -0.418862>,
  <0.274415, 0.010599>,
  <0.271075, 0.587411>,
  <0.06777, 0.943775>,
  <-0.055864, 1.00733>,
  <-0.70975, 1.016705>,
  <-0.974339, 1.000317>,
  <-1.002565, 0.991875>,
  <-0.997508, 0.809853>,
  <-0.99766, 0.49642>,
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>
  rotate -x*90
  texture {
    Madera
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, 135.0>
  translate  <6.42863, 22.37598, -18.904915>
}
#declare Suelo_mesa5 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  25  // control points
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>,
  <-1.000107, -0.890831>,
  <-1.000687, -0.979606>,
  <-0.993078, -0.998955>,
  <-0.946605, -0.998607>,
  <-0.139888, -0.99407>,
  <0.189445, -0.992093>,
  <0.877123, -0.994019>,
  <1.135569, -0.983055>,
  <1.658077, -0.991192>,
  <1.598881, -0.754447>,
  <1.390724, -0.538698>,
  <0.207675, -0.418862>,
  <0.274415, 0.010599>,
  <0.271075, 0.587411>,
  <0.06777, 0.943775>,
  <-0.055864, 1.00733>,
  <-0.70975, 1.016705>,
  <-0.974339, 1.000317>,
  <-1.002565, 0.991875>,
  <-0.997508, 0.809853>,
  <-0.99766, 0.49642>,
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>
  rotate -x*90
  texture {
    Madera
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, -135.0>
  translate  <6.948455, 17.059876, -18.904915>
}
#declare Suelo_mesa6 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  25  // control points
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>,
  <-1.000107, -0.890831>,
  <-1.000687, -0.979606>,
  <-0.993078, -0.998955>,
  <-0.946605, -0.998607>,
  <-0.139888, -0.99407>,
  <0.189445, -0.992093>,
  <0.877123, -0.994019>,
  <1.135569, -0.983055>,
  <1.658077, -0.991192>,
  <1.598881, -0.754447>,
  <1.390724, -0.538698>,
  <0.207675, -0.418862>,
  <0.274415, 0.010599>,
  <0.271075, 0.587411>,
  <0.06777, 0.943775>,
  <-0.055864, 1.00733>,
  <-0.70975, 1.016705>,
  <-0.974339, 1.000317>,
  <-1.002565, 0.991875>,
  <-0.997508, 0.809853>,
  <-0.99766, 0.49642>,
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>
  rotate -x*90
  texture {
    Madera
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, -45.0>
  translate  <12.133123, 17.589592, -18.904915>
}
#declare Suelo_mesa7 = prism {
  linear_sweep
  quadratic_spline
  -1.0,0.0
  25  // control points
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>,
  <-1.000107, -0.890831>,
  <-1.000687, -0.979606>,
  <-0.993078, -0.998955>,
  <-0.946605, -0.998607>,
  <-0.139888, -0.99407>,
  <0.189445, -0.992093>,
  <0.877123, -0.994019>,
  <1.135569, -0.983055>,
  <1.658077, -0.991192>,
  <1.598881, -0.754447>,
  <1.390724, -0.538698>,
  <0.207675, -0.418862>,
  <0.274415, 0.010599>,
  <0.271075, 0.587411>,
  <0.06777, 0.943775>,
  <-0.055864, 1.00733>,
  <-0.70975, 1.016705>,
  <-0.974339, 1.000317>,
  <-1.002565, 0.991875>,
  <-0.997508, 0.809853>,
  <-0.99766, 0.49642>,
  <-0.992032, 0.004376>,
  <-0.999517, -0.685218>
  rotate -x*90
  texture {
    Madera
  }
  scale <2.6, 1.0, 0.7>
  rotate <90.0, 0.0, 45.0>
  translate  <11.690003, 22.77485, -18.904915>
}
#declare Pata_entera2 = union {
  cylinder { // Centro1
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <1.0, 1.0, 11.0>
    translate  <9.267117, 19.938315, -19.878675>
  }
  box { // Tabla5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <2.0, 0.2, 5.5>
    rotate -44.678963*z
    translate  <7.862827, 21.362113, -14.377611>
  }
  box { // Tabla6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <2.0, 0.2, 5.5>
    rotate 45.0*z
    translate  <7.85099, 18.509952, -14.377611>
  }
  box { // Tabla7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <2.0, 0.2, 5.5>
    rotate 135.0*z
    translate  <10.69082, 18.506755, -14.377611>
  }
  box { // Tabla8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <2.0, 0.2, 5.5>
    rotate -135.0*z
    translate  <10.707279, 21.322381, -14.377611>
  }
  cylinder { // Lado_tabla4
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <0.4, 0.4, 9.0>
    translate  <11.972114, 22.582592, -17.867717>
  }
  cylinder { // Lado_tabla5
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <0.4, 0.4, 9.0>
    translate  <6.584432, 22.601608, -17.893172>
  }
  cylinder { // Lado_tabla6
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <0.4, 0.4, 9.0>
    translate  <11.964523, 17.231347, -17.867717>
  }
  cylinder { // Lado_tabla7
    <0,0,1>, <0,0,0>, 1
    texture {
      Madera
    }
    scale <0.4, 0.4, 9.0>
    translate  <6.578216, 17.237018, -17.893172>
  }
  object { Suelo_mesa4 }
  object { Suelo_mesa5 }
  object { Suelo_mesa6 }
  object { Suelo_mesa7 }
  translate  <2.7, -2.0, 20.0>
}
#declare Posador = lathe {
  quadratic_spline
  5  // control points
  <0.762442, 0.108603>,
  <0.004514, -0.009047>,
  <1.556559, -0.022627>,
  <1.690328, 0.42053>,
  <0.018094, 0.509047>
  rotate <90,0,90>
  texture {
    Madera
  }
  scale <15.0, 20.0, 2.0>
  rotate <0.0, 0.0, 0.0>
  translate  <12.45, -2.35, 10.7>
}
#declare Plato = lathe {
  linear_spline
  4  // control points
  <0.040067, -1.211185>,
  <1.00167, -0.960768>,
  <2.211185, -0.152754>,
  <0.00167, -0.785475>
  rotate <90,0,90>
  texture {
    Color_marmol
  }
  rotate <0.0, 0.0, 0.0>
  translate  <7.978835, -26.505042, 12.978292>
}
#declare Mesa_grande = union {
  object { Pata_entera }
  object { Pata_entera2 }
  object { Posador }
  object { Plato }
  scale 0.7
  rotate <-8.281019, -1.1106, 18.750891>
  translate  <7.25, -6.3, 3.9>
}
#declare Reposa_culos = object {
  #include "espectro.in2"
  texture {
    Corcho
  }
  scale <2.1, 2.1, 1.0>
  rotate 180.0*x
  translate  <-3.4, 3.0, 0.5>
}
#declare Silla = union {
  box { // Principal
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 7.0>
    translate  -0.1*z
  }
  box { // Principal2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 7.0>
    translate  <-6.7, 0.0, -0.1>
  }
  box { // Respaldo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate 90.0*y
    translate  <-3.4, 0.0, 5.8>
  }
  box { // Respaldo2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate 90.0*y
    translate  <-3.4, 0.0, 4.1>
  }
  box { // Sentarse
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*y
    translate  <-3.4, 0.0, -0.6>
  }
  box { // Sentarse2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate <-90.0, 0.0, -90.0>
    translate  <-3.4, 6.0, -0.6>
  }
  box { // Sentarse3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*x
    translate  <-6.7, 3.0, -0.6>
  }
  box { // Sentarse4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*x
    translate  <0.0, 3.0, -0.6>
  }
  box { // Pata1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    translate  <-6.7, 6.0, -3.6>
  }
  box { // Pata2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    translate  <0.0, 6.0, -3.6>
  }
  object { Reposa_culos }
  rotate <-5.175476, -14.941584, 1.337821>
  translate  <8.15, -37.800001, 13.8>
}
#declare Reposa_culos1 = object {
  #include "espectro.in2"
  texture {
    Corcho
  }
  scale <2.1, 2.1, 1.0>
  rotate 180.0*x
  translate  <-3.4, 3.0, 0.5>
}
#declare Silla1 = union {
  box { // Principal1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 7.0>
    translate  -0.1*z
  }
  box { // Principal3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 7.0>
    translate  <-6.7, 0.0, -0.1>
  }
  box { // Respaldo1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate 90.0*y
    translate  <-3.4, 0.0, 5.8>
  }
  box { // Respaldo3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate 90.0*y
    translate  <-3.4, 0.0, 4.1>
  }
  box { // Sentarse1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*y
    translate  <-3.4, 0.0, -0.6>
  }
  box { // Sentarse5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate <-90.0, 0.0, -90.0>
    translate  <-3.4, 6.0, -0.6>
  }
  box { // Sentarse6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*x
    translate  <-6.7, 3.0, -0.6>
  }
  box { // Sentarse7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*x
    translate  <0.0, 3.0, -0.6>
  }
  box { // Pata3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    translate  <-6.7, 6.0, -3.6>
  }
  box { // Pata4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    translate  <0.0, 6.0, -3.6>
  }
  object { Reposa_culos1 }
  rotate <-39.322693, -42.145073, -39.322689>
  translate  <41.950001, -42.850001, 18.4>
}
#declare Reposa_culos2 = object {
  #include "espectro.in2"
  texture {
    Corcho
  }
  scale <2.1, 2.1, 1.0>
  rotate 180.0*x
  translate  <-3.4, 3.0, 0.5>
}
#declare Silla2 = union {
  box { // Principal4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 7.0>
    translate  -0.1*z
  }
  box { // Principal5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 7.0>
    translate  <-6.7, 0.0, -0.1>
  }
  box { // Respaldo4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate 90.0*y
    translate  <-3.4, 0.0, 5.8>
  }
  box { // Respaldo5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate 90.0*y
    translate  <-3.4, 0.0, 4.1>
  }
  box { // Sentarse8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*y
    translate  <-3.4, 0.0, -0.6>
  }
  box { // Sentarse9
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate <-90.0, 0.0, -90.0>
    translate  <-3.4, 6.0, -0.6>
  }
  box { // Sentarse10
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*x
    translate  <-6.7, 3.0, -0.6>
  }
  box { // Sentarse11
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*x
    translate  <0.0, 3.0, -0.6>
  }
  box { // Pata5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    translate  <-6.7, 6.0, -3.6>
  }
  box { // Pata6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    translate  <0.0, 6.0, -3.6>
  }
  object { Reposa_culos2 }
  rotate 75.0*x
  translate  <44.0, 9.35, 7.15>
}
#declare Reposa_culos3 = object {
  #include "espectro.in2"
  texture {
    Corcho
  }
  scale <2.1, 2.1, 1.0>
  rotate 180.0*x
  translate  <-3.4, 3.0, 0.5>
}
#declare Silla3 = union {
  box { // Principal6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 7.0>
    translate  -0.1*z
  }
  box { // Principal7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 7.0>
    translate  <-6.7, 0.0, -0.1>
  }
  box { // Respaldo6
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate 90.0*y
    translate  <-3.4, 0.0, 5.8>
  }
  box { // Respaldo7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate 90.0*y
    translate  <-3.4, 0.0, 4.1>
  }
  box { // Sentarse12
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*y
    translate  <-3.4, 0.0, -0.6>
  }
  box { // Sentarse13
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate <-90.0, 0.0, -90.0>
    translate  <-3.4, 6.0, -0.6>
  }
  box { // Sentarse14
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*x
    translate  <-6.7, 3.0, -0.6>
  }
  box { // Sentarse15
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    rotate -90.0*x
    translate  <0.0, 3.0, -0.6>
  }
  box { // Pata7
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    translate  <-6.7, 6.0, -3.6>
  }
  box { // Pata8
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera
    }
    scale <0.5, 0.5, 3.5>
    translate  <0.0, 6.0, -3.6>
  }
  object { Reposa_culos3 }
  rotate <29.650978, 31.321304, 66.484566>
  translate  <-2.4, 25.6, 13.4>
}
union { // Volando
  object { Mesa_grande }
  object { Silla }
  object { Silla1 }
  object { Silla2 }
  object { Silla3 }
}


#declare Foquito4 = object {
  #include "espectro.in3"
  texture {
    Oro_viejo
  }
  scale 1.5
  rotate -90.0*z
  translate  <39.3, 81.55, 15.0>
}
#declare Adorno = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  17  // control points
  <-0.503148, -0.543985>,
  <0.481666, -1.136124>,
  <-0.173813, -0.387443>,
  <0.251319, -0.530373>,
  <-0.259389, -0.028833>,
  <-0.304546, 0.440176>,
  <-0.085253, 0.821767>,
  <0.341943, 1.365068>,
  <0.024672, 1.162489>,
  <0.207759, 1.422767>,
  <0.367024, 1.585333>,
  <0.14555, 1.524077>,
  <-0.217288, 1.442403>,
  <-0.433725, 1.270989>,
  <-0.938472, 0.574497>,
  <-0.750798, -0.05723>,
  <-0.503148, -0.543985>
  rotate -x*90
  texture {
    Oro_viejo
  }
  scale <2.5, 2.5, 0.1>
  rotate 90.0*x
  translate  <8.5, 38.0, 15.0>
}
#declare Adorno1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  17  // control points
  <-0.503148, -0.543985>,
  <0.481666, -1.136124>,
  <-0.173813, -0.387443>,
  <0.251319, -0.530373>,
  <-0.259389, -0.028833>,
  <-0.304546, 0.440176>,
  <-0.085253, 0.821767>,
  <0.341943, 1.365068>,
  <0.024672, 1.162489>,
  <0.207759, 1.422767>,
  <0.367024, 1.585333>,
  <0.14555, 1.524077>,
  <-0.217288, 1.442403>,
  <-0.433725, 1.270989>,
  <-0.938472, 0.574497>,
  <-0.750798, -0.05723>,
  <-0.503148, -0.543985>
  rotate -x*90
  texture {
    Oro_viejo
  }
  scale <2.5, 2.5, 0.1>
  rotate <90.0, 0.0, 180.0>
  translate  <1.5, 37.9, 15.0>
}
#declare Adornos = union {
  object { Adorno }
  object { Adorno1 }
  translate  <34.3, 43.5, 0.0>
}
#declare Luces1 = union {
  object { Foquito4 }
  object { Adornos }
  translate  <-34.3, -43.5, 0.0>
}
#declare Foquito5 = object {
  #include "espectro.in3"
  texture {
    Oro_viejo
  }
  scale 1.5
  rotate -90.0*z
  translate  <39.3, 81.55, 15.0>
}
#declare Adorno2 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  17  // control points
  <-0.503148, -0.543985>,
  <0.481666, -1.136124>,
  <-0.173813, -0.387443>,
  <0.251319, -0.530373>,
  <-0.259389, -0.028833>,
  <-0.304546, 0.440176>,
  <-0.085253, 0.821767>,
  <0.341943, 1.365068>,
  <0.024672, 1.162489>,
  <0.207759, 1.422767>,
  <0.367024, 1.585333>,
  <0.14555, 1.524077>,
  <-0.217288, 1.442403>,
  <-0.433725, 1.270989>,
  <-0.938472, 0.574497>,
  <-0.750798, -0.05723>,
  <-0.503148, -0.543985>
  rotate -x*90
  texture {
    Oro_viejo
  }
  scale <2.5, 2.5, 0.1>
  rotate 90.0*x
  translate  <8.5, 38.0, 15.0>
}
#declare Adorno3 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  17  // control points
  <-0.503148, -0.543985>,
  <0.481666, -1.136124>,
  <-0.173813, -0.387443>,
  <0.251319, -0.530373>,
  <-0.259389, -0.028833>,
  <-0.304546, 0.440176>,
  <-0.085253, 0.821767>,
  <0.341943, 1.365068>,
  <0.024672, 1.162489>,
  <0.207759, 1.422767>,
  <0.367024, 1.585333>,
  <0.14555, 1.524077>,
  <-0.217288, 1.442403>,
  <-0.433725, 1.270989>,
  <-0.938472, 0.574497>,
  <-0.750798, -0.05723>,
  <-0.503148, -0.543985>
  rotate -x*90
  texture {
    Oro_viejo
  }
  scale <2.5, 2.5, 0.1>
  rotate <90.0, 0.0, 180.0>
  translate  <1.5, 37.9, 15.0>
}
#declare Adornos1 = union {
  object { Adorno2 }
  object { Adorno3 }
  translate  <34.3, 43.5, 0.0>
}
#declare Luces2 = union {
  object { Foquito5 }
  object { Adornos1 }
  translate  <-14.3, -43.5, 0.0>
}
union { // Luces
  object { Luces1 }
  object { Luces2 }
}






#declare Foquito = object {
  #include "espectro.in3"
  texture {
    Oro_viejo
  }
  scale 1.5
  translate  <-19.55, 17.5, 15.0>
}
#declare Foquito2 = object {
  #include "espectro.in3"
  texture {
    Oro_viejo
  }
  scale 1.5
  rotate -180.0*z
  translate  <49.550001, 18.15, 15.0>
}
#declare Foquito3 = object {
  #include "espectro.in3"
  texture {
    Oro_viejo
  }
  scale 1.5
  rotate -90.0*z
  translate  <39.3, 81.55, 15.0>
}
union { // Luces_y_focos
  object { Foquito }
  object { Foquito2 }
  object { Foquito3 }
}


#declare Cut_windows = difference {
  box { // Pared
    <-1, -1, -1>, <1, 1, 1>
    scale <0.3, 20.0, 10.0>
    translate  <-20.0, 18.0, 9.8>
  }
  box { // Cutter
    <-1, -1, -1>, <1, 1, 1>
    scale <2.0, 3.5, 5.0>
    translate  <-20.0, 9.0, 12.0>
  }
  box { // Cutter1
    <-1, -1, -1>, <1, 1, 1>
    scale <2.0, 3.5, 5.0>
    translate  <-20.0, 27.0, 12.0>
  }
  texture {
    Paredes
  }
  scale <1.0, 1.0, 1.5>
  translate  0.2*z
}
#declare Ventana_cortina = union {
  box { // Cristal
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco
    }
    scale <0.3, 3.5, 5.0>
    translate  <-20.0, 9.0, 12.2>
  }
  box { // Cortina
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_cortinas
    }
    scale <0.1, 5.0, 10.0>
    translate  <-19.6, 9.0, 10.0>
  }
  scale <1.0, 1.0, 1.5>
}
#declare Ventana_cortin2 = union {
  box { // Cristal1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco
    }
    scale <0.3, 3.5, 5.0>
    translate  <-20.0, 27.0, 12.2>
  }
  box { // Cortina1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_cortinas
    }
    scale <0.1, 5.0, 10.0>
    translate  <-19.6, 27.0, 10.0>
  }
  scale <1.0, 1.0, 1.5>
}
#declare Pared_entera = union {
  object { Cut_windows }
  object { Ventana_cortina }
  object { Ventana_cortin2 }
}
#declare Foquito1 = object {
  #include "espectro.in3"
  texture {
    Oro_viejo
  }
  scale 1.5
  translate  <-19.55, 67.5, 15.0>
}
#declare Pasillo = union {
  box { // Pared_pasillo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Paredes
    }
    scale <0.3, 30.0, 15.0>
    translate  <-20.0, 68.0, 15.0>
  }
  object { Foquito1 }
}
#declare Cut_windows1 = difference {
  box { // Pared1
    <-1, -1, -1>, <1, 1, 1>
    scale <0.3, 20.0, 10.0>
    translate  <-20.0, 18.0, 9.8>
  }
  box { // Cutter2
    <-1, -1, -1>, <1, 1, 1>
    scale <2.0, 3.5, 5.0>
    translate  <-20.0, 9.0, 12.0>
  }
  box { // Cutter3
    <-1, -1, -1>, <1, 1, 1>
    scale <2.0, 3.5, 5.0>
    translate  <-20.0, 27.0, 12.0>
  }
  texture {
    Paredes
  }
  scale <1.0, 1.0, 1.5>
  translate  0.2*z
}
#declare Ventana_corti1 = union {
  box { // Cristal2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco
    }
    scale <0.3, 3.5, 5.0>
    translate  <-20.0, 9.0, 12.2>
  }
  box { // Cortina2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_cortinas
    }
    scale <0.1, 5.0, 10.0>
    translate  <-19.6, 9.0, 10.0>
  }
  scale <1.0, 1.0, 1.5>
}
#declare Ventana_corti3 = union {
  box { // Cristal3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco
    }
    scale <0.3, 3.5, 5.0>
    translate  <-20.0, 27.0, 12.2>
  }
  box { // Cortina3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_cortinas
    }
    scale <0.1, 5.0, 10.0>
    translate  <-19.6, 27.0, 10.0>
  }
  scale <1.0, 1.0, 1.5>
}
#declare Pared_entera1 = union {
  object { Cut_windows1 }
  object { Ventana_corti1 }
  object { Ventana_corti3 }
  translate  -40.0*y
}
#declare Cut_windows2 = difference {
  box { // Pared2
    <-1, -1, -1>, <1, 1, 1>
    scale <0.3, 20.0, 10.0>
    translate  <-20.0, 18.0, 9.8>
  }
  box { // Cutter4
    <-1, -1, -1>, <1, 1, 1>
    scale <2.0, 3.5, 5.0>
    translate  <-20.0, 9.0, 12.0>
  }
  box { // Cutter5
    <-1, -1, -1>, <1, 1, 1>
    scale <2.0, 3.5, 5.0>
    translate  <-20.0, 27.0, 12.0>
  }
  texture {
    Paredes
  }
  scale <1.0, 1.0, 1.5>
  translate  0.2*z
}
#declare Ventana_corti2 = union {
  box { // Cristal4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco
    }
    scale <0.3, 3.5, 5.0>
    translate  <-20.0, 9.0, 12.2>
  }
  box { // Cortina4
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_cortinas
    }
    scale <0.1, 5.0, 10.0>
    translate  <-19.6, 9.0, 10.0>
  }
  scale <1.0, 1.0, 1.5>
}
#declare Ventana_corti4 = union {
  box { // Cristal5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Cristal_blanco
    }
    scale <0.3, 3.5, 5.0>
    translate  <-20.0, 27.0, 12.2>
  }
  box { // Cortina5
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_cortinas
    }
    scale <0.1, 5.0, 10.0>
    translate  <-19.6, 27.0, 10.0>
  }
  scale <1.0, 1.0, 1.5>
}
#declare Pared_entera2 = union {
  object { Cut_windows2 }
  object { Ventana_corti2 }
  object { Ventana_corti4 }
  translate  -80.0*y
}
#declare Escalera = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  103  // control points
  <-1.000535, -1.001912>,
  <-1.00138, -0.9397>,
  <-1.00138, -0.9397>,
  <-1.00138, -0.9397>,
  <-1.00138, -0.9397>,
  <-1.00138, -0.9397>,
  <-0.948485, -0.94035>,
  <-0.948485, -0.94035>,
  <-0.949377, -0.901448>,
  <-0.949377, -0.901448>,
  <-0.888724, -0.901479>,
  <-0.888961, -0.855419>,
  <-0.888961, -0.855419>,
  <-0.888961, -0.855419>,
  <-0.888961, -0.855419>,
  <-0.834713, -0.855633>,
  <-0.834713, -0.855633>,
  <-0.836019, -0.810026>,
  <-0.783932, -0.81039>,
  <-0.783679, -0.767046>,
  <-0.744039, -0.767485>,
  <-0.743793, -0.72281>,
  <-0.694427, -0.721993>,
  <-0.695026, -0.682966>,
  <-0.64798, -0.682871>,
  <-0.647776, -0.649943>,
  <-0.602034, -0.65044>,
  <-0.602008, -0.613838>,
  <-0.563851, -0.612962>,
  <-0.563616, -0.576115>,
  <-0.516785, -0.576067>,
  <-0.517671, -0.54352>,
  <-0.477797, -0.542808>,
  <-0.478005, -0.510611>,
  <-0.444054, -0.510231>,
  <-0.443322, -0.475722>,
  <-0.403226, -0.475774>,
  <-0.403222, -0.437734>,
  <-0.369071, -0.438372>,
  <-0.369461, -0.403516>,
  <-0.327804, -0.403237>,
  <-0.328945, -0.360945>,
  <-0.293254, -0.360168>,
  <-0.293495, -0.320029>,
  <-0.247756, -0.319984>,
  <-0.247842, -0.279228>,
  <-0.204386, -0.278597>,
  <-0.20513, -0.234656>,
  <-0.166436, -0.23494>,
  <-0.166452, -0.191868>,
  <-0.117871, -0.192978>,
  <-0.117753, -0.149378>,
  <-0.074234, -0.148673>,
  <-0.07492, -0.107288>,
  <-0.026976, -0.107373>,
  <-0.027818, -0.062881>,
  <0.017391, -0.06224>,
  <0.017365, -0.020948>,
  <0.061997, -0.02056>,
  <0.061976, 0.024445>,
  <0.104773, 0.024234>,
  <0.105203, 0.071326>,
  <0.146304, 0.071681>,
  <0.145207, 0.115341>,
  <0.196755, 0.115234>,
  <0.197393, 0.161715>,
  <0.242409, 0.162225>,
  <0.243522, 0.204711>,
  <0.297059, 0.204861>,
  <0.296516, 0.244397>,
  <0.344754, 0.244519>,
  <0.343513, 0.289283>,
  <0.390433, 0.289956>,
  <0.390635, 0.332309>,
  <0.430199, 0.332043>,
  <0.430689, 0.380701>,
  <0.472875, 0.38089>,
  <0.472283, 0.424979>,
  <0.520315, 0.425098>,
  <0.52069, 0.469455>,
  <0.567615, 0.469714>,
  <0.567462, 0.510922>,
  <0.613294, 0.509922>,
  <0.613827, 0.557616>,
  <0.660276, 0.557199>,
  <0.660051, 0.596226>,
  <0.710868, 0.595551>,
  <0.710838, 0.642563>,
  <0.754152, 0.642845>,
  <0.753734, 0.690381>,
  <0.795197, 0.690855>,
  <0.794979, 0.737227>,
  <0.837759, 0.737237>,
  <0.838588, 0.777969>,
  <0.887846, 0.77772>,
  <0.887851, 0.824803>,
  <0.930869, 0.823947>,
  <0.93176, 0.868883>,
  <0.965115, 0.868827>,
  <0.999508, 0.868662>,
  <0.998903, -1.001001>,
  <-1.000535, -1.001912>,
  <-1.000535, -1.001912>
  rotate -x*90
  texture {
    Madera_muy_vieja
  }
  scale <3.43, 6.0, 1.4>
  rotate <-90.0, 90.0, 0.0>
  translate  <-6.8, 0.0, 0.4>
}
#declare Escalera3 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  103  // control points
  <-1.000535, -1.001912>,
  <-1.00138, -0.9397>,
  <-1.00138, -0.9397>,
  <-1.00138, -0.9397>,
  <-1.00138, -0.9397>,
  <-1.00138, -0.9397>,
  <-0.948485, -0.94035>,
  <-0.948485, -0.94035>,
  <-0.949377, -0.901448>,
  <-0.949377, -0.901448>,
  <-0.888724, -0.901479>,
  <-0.888961, -0.855419>,
  <-0.888961, -0.855419>,
  <-0.888961, -0.855419>,
  <-0.888961, -0.855419>,
  <-0.834713, -0.855633>,
  <-0.834713, -0.855633>,
  <-0.836019, -0.810026>,
  <-0.783932, -0.81039>,
  <-0.783679, -0.767046>,
  <-0.744039, -0.767485>,
  <-0.743793, -0.72281>,
  <-0.694427, -0.721993>,
  <-0.695026, -0.682966>,
  <-0.64798, -0.682871>,
  <-0.647776, -0.649943>,
  <-0.602034, -0.65044>,
  <-0.602008, -0.613838>,
  <-0.563851, -0.612962>,
  <-0.563616, -0.576115>,
  <-0.516785, -0.576067>,
  <-0.517671, -0.54352>,
  <-0.477797, -0.542808>,
  <-0.478005, -0.510611>,
  <-0.444054, -0.510231>,
  <-0.443322, -0.475722>,
  <-0.403226, -0.475774>,
  <-0.403222, -0.437734>,
  <-0.369071, -0.438372>,
  <-0.369461, -0.403516>,
  <-0.327804, -0.403237>,
  <-0.328945, -0.360945>,
  <-0.293254, -0.360168>,
  <-0.293495, -0.320029>,
  <-0.247756, -0.319984>,
  <-0.247842, -0.279228>,
  <-0.204386, -0.278597>,
  <-0.20513, -0.234656>,
  <-0.166436, -0.23494>,
  <-0.166452, -0.191868>,
  <-0.117871, -0.192978>,
  <-0.117753, -0.149378>,
  <-0.074234, -0.148673>,
  <-0.07492, -0.107288>,
  <-0.026976, -0.107373>,
  <-0.027818, -0.062881>,
  <0.017391, -0.06224>,
  <0.017365, -0.020948>,
  <0.061997, -0.02056>,
  <0.061976, 0.024445>,
  <0.104773, 0.024234>,
  <0.105203, 0.071326>,
  <0.146304, 0.071681>,
  <0.145207, 0.115341>,
  <0.196755, 0.115234>,
  <0.197393, 0.161715>,
  <0.242409, 0.162225>,
  <0.243522, 0.204711>,
  <0.297059, 0.204861>,
  <0.296516, 0.244397>,
  <0.344754, 0.244519>,
  <0.343513, 0.289283>,
  <0.390433, 0.289956>,
  <0.390635, 0.332309>,
  <0.430199, 0.332043>,
  <0.430689, 0.380701>,
  <0.472875, 0.38089>,
  <0.472283, 0.424979>,
  <0.520315, 0.425098>,
  <0.52069, 0.469455>,
  <0.567615, 0.469714>,
  <0.567462, 0.510922>,
  <0.613294, 0.509922>,
  <0.613827, 0.557616>,
  <0.660276, 0.557199>,
  <0.660051, 0.596226>,
  <0.710868, 0.595551>,
  <0.710838, 0.642563>,
  <0.754152, 0.642845>,
  <0.753734, 0.690381>,
  <0.795197, 0.690855>,
  <0.794979, 0.737227>,
  <0.837759, 0.737237>,
  <0.838588, 0.777969>,
  <0.887846, 0.77772>,
  <0.887851, 0.824803>,
  <0.930869, 0.823947>,
  <0.93176, 0.868883>,
  <0.965115, 0.868827>,
  <0.999508, 0.868662>,
  <0.998903, -1.001001>,
  <-1.000535, -1.001912>,
  <-1.000535, -1.001912>
  rotate -x*90
  texture {
    Paredes
  }
  scale <3.43, 6.0, 0.2>
  rotate <-90.0, 90.0, 0.0>
  translate  <-6.8, 1.4, 0.4>
}
#declare Escalera_entera = union {
  object { Escalera }
  object { Escalera3 }
  scale <3.0, 10.0, 4.4>
  rotate 180.0*z
  translate  <27.6, 97.550001, 13.25>
}
#declare Corta_techo = difference {
  box { // Techo
    <-1, -1, -1>, <1, 1, 1>
    scale <50.0, 120.0, 0.5>
    translate  <29.65, 7.65, 30.0>
  }
  box { // Arriba
    <-1, -1, -1>, <1, 1, 1>
    scale <20.0, 10.0, 5.0>
    translate  <44.500001, 86.200001, 30.9>
  }
  texture {
    Paredes
  }
}
union { // Casa
  box { // Suelo
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Madera_muy_vieja
  translate <0.800000, -0.800000, 0.000000>
    }
    scale <50.0, 90.0, 0.1>
    translate  <29.65, 7.65, 0.0>
  }
  object { Pared_entera }
  object { Pasillo }
  box { // Tabique_lateral
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Paredes
    }
    scale <15.0, 40.0, 15.0>
    translate  <64.5, 9.85, 15.0>
  }
  box { // Tabique_central
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Paredes
    }
    scale <15.0, 30.0, 15.0>
    translate  <15.0, 68.0, 15.0>
  }
  object { Pared_entera1 }
  object { Pared_entera2 }
  box { // Lateral
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Paredes
    }
    scale <0.3, 90.0, 30.0>
    translate  <79.300001, 7.5, 30.1>
  }
  object { Escalera_entera }
  box { // Trasero
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Paredes
    }
    scale <0.3, 50.0, 30.0>
    rotate -90.0*z
    translate  <29.85, 97.35, 30.0>
  }
  object { Corta_techo }
  box { // Techo2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Apastelado
    }
    scale <50.0, 90.0, 0.1>
    translate  <29.85, 7.65, 59.700001>
  }
  box { // Lateral1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Paredes
    }
    scale <0.3, 90.0, 15.0>
    translate  <-19.9, 7.5, 44.950001>
  }
  box { // Alfombra
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Color_alfombra
  translate <0.000000, -1.000000, 0.000000>
    }
    scale <30.0, 50.0, 0.1>
    translate  <16.15, -15.5, 0.1>
  }
}
