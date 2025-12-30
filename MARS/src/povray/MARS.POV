#include "colors.inc"
#include "skies.inc"
#include "mars.inc"

camera {  //  Camera StdCam
  location  <-449.200, -522.600, -2.250>
  direction <0.0,     0.0,  1.9067>
  sky       <0.0,     0.0,  1.0>  // Use right handed-system!
  up        <0.0,     0.0,  1.0>  // Where Z is up
  right     <1.33333, 0.0,  0.0>
  look_at   <-40.000, -59.550, -44.100>
}

light_source {   <-423.950, -177.200, 373.450> White }

sky_sphere { S_Cloud3 }

sphere { // aura
  <0,0,0>,1
  texture {
    Halo
  }
  hollow
  scale 150.0
  rotate <180.0, 0.0, 180.0>
  translate  <-50.050001, 10.5, -62.600001>
}


sphere { // aura1
  <0,0,0>,1
  texture {
    Halo1
  }
  hollow
  scale <225.0, 225.0, 150.0>
  translate  <-51.0, 9.95, -60.9>
}


#include "mars.in1"
#declare tronco = object {
  tronco_Raw
  texture {
    Gris
  }
  scale <112.0, 80.900002, 91.199997>
  translate  <-43.100001, -4.8, 30.25>
}
#include "mars.in2"
#declare tronco2 = object {
  tronco2_Raw
  texture {
    Gris
  }
  scale <84.0, 60.0, 91.199997>
  translate  <-43.100001, -4.8, 22.25>
}
#declare cuerpo = union {
  object { tronco }
  object { tronco2 }
  scale <1.8, 1.3, 0.7>
  translate  <28.45, 5.3, -69.500001>
}
#include "mars.in3"
#declare Hacia_antepierna = object {
  Hacia_antepierna_Raw
  texture {
    Rojo
  }
  scale <13.5, 7.0, 11.0>
  translate  <-49.000001, -1.15, -68.100001>
}
#declare Trozo_pie = object {
#include "mars.in4"
  texture {
    Gris_oscuro
  }
  scale <0.075, 0.06, 0.125>
  rotate <0.0, -30.0, 0.0>
  translate  <4.751842, -1.5, -0.980432>
}
#declare Trozo_pie2 = object {
#include "mars.in5"
  texture {
    Gris_oscuro
  }
  scale <0.075, 0.06, 0.15>
  rotate <0.0, -30.0, 0.0>
  translate  <4.881746, -1.475, -0.905432>
}
#declare Pie = union {
  object { Trozo_pie }
  object { Trozo_pie2 }
  scale <3.8, 3.8, 4.0>
  rotate <0.0, 30.0, 90.0>
  translate  <-3.0, -12.0, -9.75>
}
#declare Antepierna1 = object {
#include "mars.in9"
  texture {
    Negro
  }
  scale <0.8, 0.8, 0.7>
  rotate <0.0, -5.0, 0.0>
  translate  <2.7, 1.7, -17.0>
}
#declare Pierna = union {
  object { Pie }
  object { Antepierna1 }
  superellipsoid { // Espinilla
    <1.0, 0.1>
    texture {
      Gris
    }
    scale <1.307692, 1.538462, 1.923077>
    rotate <0.0, 0.0, -180.0>
    translate  <2.688462, 1.692308, -18.78077>
  }
  cylinder { // Hacia_pie
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.384615, 0.538462, 0.384615>
    rotate <-0.000001, 0.0, 0.0>
    translate  <2.688461, 1.673077, -21.073077>
  }
  scale 13.0
  rotate -180.0*z
  translate  <-34.7, 22.05, 89.75>
}
#declare Trozo_pie1 = object {
#include "mars.in4"
  texture {
    Gris_oscuro
  }
  scale <0.075, 0.06, 0.125>
  rotate <0.0, -30.0, 0.0>
  translate  <4.751842, -1.5, -0.980432>
}
#declare Trozo_pie3 = object {
#include "mars.in5"
  texture {
    Gris_oscuro
  }
  scale <0.075, 0.06, 0.15>
  rotate <0.0, -30.0, 0.0>
  translate  <4.881746, -1.475, -0.905432>
}
#declare Pie1 = union {
  object { Trozo_pie1 }
  object { Trozo_pie3 }
  scale <3.8, 3.8, 4.0>
  rotate <0.0, 30.0, 90.0>
  translate  <-3.0, -12.0, -9.75>
}
#declare Antepierna2 = object {
#include "mars.in9"
  texture {
    Negro
  }
  scale <0.8, 0.8, 0.7>
  rotate <0.0, -5.0, -180.0>
  translate  <2.7, 1.7, -17.0>
}
#declare Pierna1 = union {
  object { Pie1 }
  object { Antepierna2 }
  superellipsoid { // Espinilla1
    <1.0, 0.1>
    texture {
      Gris
    }
    scale <1.307692, 1.538462, 1.923077>
    rotate <0.0, 0.0, -180.0>
    translate  <2.688462, 1.692308, -18.78077>
  }
  cylinder { // Hacia_pie1
    <0,0,1>, <0,0,0>, 1
    texture {
      Negro
    }
    scale <0.384615, 0.538462, 0.384615>
    rotate <-0.000001, 0.0, 0.0>
    translate  <2.688462, 1.673077, -21.073077>
  }
  scale 13.0
  rotate -180.0*z
  translate  <7.0, 21.5, 89.75>
}
#declare hombro = object {
#include "mars.i10"
  scale <30.0, 25.0, 40.0>
  rotate <0.0, 0.0, 0.0>
  translate  <10.889005, -54.750001, -39.685731>
}
#declare antebrazo = difference {
  object { hombro }
  superellipsoid { // cortando
    <1.0, 1.0>
    scale <50.0, 70.0, 20.0>
    rotate <0.0, 20.0, 0.0>
    translate  <-26.0, -55.000001, 4.75>
  }
  texture {
    Rojo
  }
  rotate <0.0, -20.0, -180.0>
  translate  <-80.150001, -56.150001, 19.6>
}
#declare munyequera1 = object {
#include "mars.i13"
  texture {
    Negro
  }
  scale <7.5, 7.5, 10.0>
  translate  <6.3, -2.0, 0.2>
}
#declare Ddo_chiqui1 = lathe {
  linear_spline
  8  // control points
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.875694, 1.853046>,
  <0.450058, 2.101883>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <5.2, 0.0, -9.7>
}
#declare Mediano1 = lathe {
  linear_spline
  8  // control points
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.898096, 1.83995>,
  <0.539665, 2.049496>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.93, 0.0, -9.72>
}
#declare Ddo_gordo1 = lathe {
  linear_spline
  8  // control points
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.930725, 1.650034>,
  <0.898096, 1.83995>,
  <0.539665, 2.049496>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.15>
  rotate <-180.0, -25.0, -180.0>
  translate  <4.2, 0.0, -9.3>
}
#declare Ddo_indice1 = lathe {
  linear_spline
  7  // control points
  <0.746083, -1.808351>,
  <1.04534, -0.552782>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.763684, 1.918529>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.4, 0.0, -9.69>
}
#declare Ddo_largo1 = lathe {
  linear_spline
  8  // control points
  <0.746083, -1.808351>,
  <1.04534, -0.552782>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.898096, 1.83995>,
  <0.584469, 2.023303>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.66, 0.0, -9.74>
}
#declare Hacia_dedos2 = lathe {
  linear_spline
  3  // control points
  <1.515991, 0.009442>,
  <1.996063, 1.005364>,
  <1.267047, 2.153863>
  rotate <90,0,90>
  texture {
    Negro
  }
  scale <0.3, 0.05, 0.5>
  translate  <4.8, 0.05, -9.45>
}
#declare Hacia_dedos3 = lathe {
  linear_spline
  3  // control points
  <1.515991, 0.009442>,
  <1.996063, 1.005364>,
  <1.035881, 2.132191>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.3, 0.05, 0.5>
  translate  <4.8, 0.0, -9.45>
}
#declare Mano1 = union {
  object { Ddo_chiqui1 }
  object { Mediano1 }
  object { Ddo_gordo1 }
  object { Ddo_indice1 }
  object { Ddo_largo1 }
  object { Hacia_dedos2 }
  object { Hacia_dedos3 }
  scale 13.0
  translate  <-55.900001, -2.0, 115.000002>
}
#declare mano_entera = union {
  object { munyequera1 }
  object { Mano1 }
  rotate 180.0*z
  translate  <-96.550001, -3.0, -72.100001>
}
#declare brazo_entero = union {
  object { antebrazo }
  superellipsoid { // brazo
    <1.0, 0.1>
    texture {
      Gris
    }
    scale <13.0, 15.0, 23.0>
    translate  <-104.050002, 0.0, -38.950001>
  }
  object { mano_entera }
  translate  2.3*y
}
#declare hombro1 = object {
#include "mars.i10"
  scale <30.0, 25.0, 40.0>
  rotate <0.0, 0.0, 0.0>
  translate  <10.889005, -54.750001, -39.685731>
}
#declare antebrazo1 = difference {
  object { hombro1 }
  superellipsoid { // cortando1
    <1.0, 1.0>
    scale <50.0, 70.0, 20.0>
    rotate <0.0, 20.0, 0.0>
    translate  <-26.0, -55.000001, 4.75>
  }
  texture {
    Rojo
  }
  rotate <0.0, -20.0, -180.0>
  translate  <-80.150001, -56.150001, 19.6>
}
#declare munyequera2 = object {
#include "mars.i13"
  texture {
    Negro
  }
  scale <7.5, 7.5, 10.0>
  translate  <6.3, -2.0, 0.2>
}
#declare Ddo_chiqui2 = lathe {
  linear_spline
  8  // control points
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.875694, 1.853046>,
  <0.450058, 2.101883>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.2>
  rotate <-180.0, 0.0, -180.0>
  translate  <5.2, 0.0, -9.7>
}
#declare Mediano2 = lathe {
  linear_spline
  8  // control points
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.898096, 1.83995>,
  <0.539665, 2.049496>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.22>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.93, 0.0, -9.72>
}
#declare Ddo_gordo2 = lathe {
  linear_spline
  8  // control points
  <0.746083, -1.808351>,
  <1.078591, -0.413274>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.930725, 1.650034>,
  <0.898096, 1.83995>,
  <0.539665, 2.049496>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.15>
  rotate <-180.0, -25.0, -180.0>
  translate  <4.2, 0.0, -9.3>
}
#declare Ddo_indice2 = lathe {
  linear_spline
  7  // control points
  <0.746083, -1.808351>,
  <1.04534, -0.552782>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.763684, 1.918529>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.19>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.4, 0.0, -9.69>
}
#declare Ddo_largo2 = lathe {
  linear_spline
  8  // control points
  <0.746083, -1.808351>,
  <1.04534, -0.552782>,
  <1.078591, -0.413274>,
  <1.061241, 0.890371>,
  <0.898096, 1.83995>,
  <0.898096, 1.83995>,
  <0.584469, 2.023303>,
  <0.002019, 2.363816>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.1, 0.1, 0.24>
  rotate <-180.0, 0.0, -180.0>
  translate  <4.66, 0.0, -9.74>
}
#declare Hacia_dedos4 = lathe {
  linear_spline
  3  // control points
  <1.515991, 0.009442>,
  <1.996063, 1.005364>,
  <1.267047, 2.153863>
  rotate <90,0,90>
  texture {
    Negro
  }
  scale <0.3, 0.05, 0.5>
  translate  <4.8, 0.05, -9.45>
}
#declare Hacia_dedos5 = lathe {
  linear_spline
  3  // control points
  <1.515991, 0.009442>,
  <1.996063, 1.005364>,
  <1.035881, 2.132191>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <0.3, 0.05, 0.5>
  translate  <4.8, 0.0, -9.45>
}
#declare Mano2 = union {
  object { Ddo_chiqui2 }
  object { Mediano2 }
  object { Ddo_gordo2 }
  object { Ddo_indice2 }
  object { Ddo_largo2 }
  object { Hacia_dedos4 }
  object { Hacia_dedos5 }
  scale 13.0
  translate  <-55.900001, -2.0, 115.000002>
}
#declare mano_entera1 = union {
  object { munyequera2 }
  object { Mano2 }
  rotate 180.0*z
  translate  <-96.550001, -3.0, -72.100001>
}
#declare brazo_entero1 = union {
  object { antebrazo1 }
  superellipsoid { // brazo1
    <1.0, 0.1>
    texture {
      Gris
    }
    scale <13.0, 15.0, 23.0>
    translate  <-104.050002, 0.0, -38.950001>
  }
  object { mano_entera1 }
  rotate 180.0*z
  translate  -98.0*x
}
#declare Cuello = lathe {
  linear_spline
  3  // control points
  <2.189199, -0.646829>,
  <1.974435, 0.397739>,
  <1.523301, 2.218715>
  rotate <90,0,90>
  texture {
    Piel_mars
  }
  scale <5.0, 5.0, 3.0>
  rotate -180.0*z
  translate  <-49.4, -1.1, 10.3>
}
#declare Pelo = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  35  // control points
  <-0.923094, -0.827438>,
  <-0.840888, -0.832347>,
  <-0.76337, -0.861449>,
  <-0.687526, -0.890453>,
  <-0.625034, -0.931204>,
  <-0.5549, -0.991269>,
  <-0.497685, -1.094837>,
  <-0.479643, -1.220233>,
  <-0.486223, -1.247825>,
  <-0.14932, -1.434603>,
  <-0.44643, -1.216075>,
  <-0.238153, -1.322634>,
  <-0.460318, -1.169993>,
  <-0.308082, -1.239171>,
  <-0.456849, -1.129227>,
  <-0.284818, -1.148702>,
  <-0.461763, -1.072444>,
  <-0.295124, -1.054745>,
  <-0.490113, -1.028093>,
  <-0.392228, -1.013752>,
  <-0.503673, -0.996108>,
  <-0.342005, -0.972535>,
  <-0.560689, -0.94194>,
  <-0.342864, -0.903021>,
  <-0.587413, -0.903648>,
  <-0.444718, -0.82666>,
  <-0.649523, -0.871441>,
  <-0.575788, -0.786381>,
  <-0.667473, -0.825436>,
  <-0.496977, -0.685504>,
  <-0.788858, -0.808178>,
  <-0.629571, -0.593576>,
  <-0.817254, -0.742386>,
  <-0.545878, -0.449027>,
  <-0.923094, -0.827438>
  rotate -x*90
  texture {
    Verde
  }
  scale <55.0, 70.0, 1.0>
  rotate <90.0, 10.0, 90.0>
  translate  <-50.0, 58.55, 111.95>
}
#declare corta_parpado = difference {
  sphere { // parpado
    <0,0,0>,1
    scale <8.0, 9.0, 4.0>
    rotate <-15.0, 0.0, 0.0>
    translate  <-40.950001, -12.05, 57.400001>
  }
  sphere { // corta_ojo
    <0,0,0>,1
    scale <9.0, 10.0, 10.0>
    rotate <-15.0, 0.0, 0.0>
    translate  <-40.95, -13.9, 51.05>
  }
  texture {
    Piel_mars
  }
  rotate 15.0*x
  translate  <0.0, 13.15, 6.0>
}
#declare Ojo_y_parpado = union {
  sphere { // Ojo
    <0,0,0>,1
    texture {
      Blanco
    }
    scale <9.0, 10.0, 10.0>
    rotate <-15.0, 0.0, 0.0>
    translate  <-40.95, -13.9, 51.05>
  }
  object { corta_parpado }
  sphere { // Pupila
    <0,0,0>,1
    texture {
      Negro
    }
    rotate <0.0, 0.0, 0.0>
    translate  <-40.950001, -23.4, 54.650001>
  }
  translate  1.0*x
}
#declare corta_parpado1 = difference {
  sphere { // parpado1
    <0,0,0>,1
    texture {
      Piel_mars
    }
    scale <8.0, 9.0, 4.0>
    rotate <-15.0, 0.0, 0.0>
    translate  <-40.950001, -12.05, 57.400001>
  }
  sphere { // corta_ojo1
    <0,0,0>,1
    scale <9.0, 10.0, 10.0>
    rotate <-15.0, 0.0, 0.0>
    translate  <-40.95, -13.9, 51.05>
  }
  texture {
    Piel_mars
  }
  rotate 15.0*x
  translate  <0.0, 13.15, 6.0>
}
#declare Ojo_y_parpado1 = union {
  sphere { // Ojo1
    <0,0,0>,1
    texture {
      Blanco
    }
    scale <9.0, 10.0, 10.0>
    rotate <-15.0, 0.0, 0.0>
    translate  <-40.95, -13.9, 51.05>
  }
  object { corta_parpado1 }
  sphere { // Pupila1
    <0,0,0>,1
    texture {
      Negro
    }
    rotate <0.0, 0.0, 0.0>
    translate  <-40.950001, -23.4, 54.650001>
  }
  translate  -17.2*x
}
#declare sonrisa = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  16  // control points
  <-1.948132, 0.558384>,
  <-1.730848, 0.461046>,
  <-1.438998, 0.435435>,
  <0.283558, 0.574805>,
  <0.541071, 0.737321>,
  <0.685655, 1.002508>,
  <0.58444, 1.108001>,
  <0.417916, 0.871531>,
  <0.17169, 0.783558>,
  <-0.33477, 0.72824>,
  <-0.953776, 0.660629>,
  <-1.522256, 0.628089>,
  <-1.680577, 0.664955>,
  <-1.828583, 0.748069>,
  <-1.966044, 0.848798>,
  <-1.948132, 0.558384>
  rotate -x*90
  texture {
    Muy_negro
  }
  scale <7.0, 7.0, 1.0>
  rotate 90.0*x
  translate  <-44.25, -28.25, 27.5>
}
#declare Boca_y_morro = union {
  superellipsoid { // Boca
    <1.0, 0.1>
    texture {
      Color_boca
    }
    scale <15.3, 8.3, 1.0>
    rotate 90.0*x
    translate  <-49.15, -27.95, 33.15>
  }
  superellipsoid { // Morro
    <1.0, 0.1>
    texture {
      Piel_morro
    }
    scale <15.0, 8.0, 8.0>
    rotate 90.0*x
    translate  <-49.15, -20.1, 33.2>
  }
  object { sonrisa }
}
#declare Cabeza = union {
  sphere { // Craneo
    <0,0,0>,1
    texture {
      Piel_mars
    }
    scale <20.0, 20.0, 25.0>
    translate  <-49.3, -0.8, 39.45>
  }
  object { Pelo }
  object { Ojo_y_parpado }
  object { Ojo_y_parpado1 }
  object { Boca_y_morro }
  translate  <0.25, 0.0, -2.1>
}
union { // persona_entera
  object { cuerpo }
  object { Hacia_antepierna }
  object { Pierna }
  object { Pierna1 }
  object { brazo_entero }
  object { brazo_entero1 }
  object { Cuello }
  object { Cabeza }
}
