#include "colors.inc"
#include "skies.inc"
#include "plustiro.inc"

sky_sphere { S_Cloud4 rotate 90*x }

background { Blue }

camera {  //  Camara
  location  <-32.200, -47.000, 7.900>
  direction <0.0,     0.0,  1.8976>
  sky       <0.0,     0.0,  1.0>
  up        <0.0,     0.0,  1.0>
  right     <1.33333, 0.0,  0.0>
  look_at   <-9.250, -19.300, 2.200>
}

light_source {   <-25.950, -36.150, 26.600> White }

#declare Triangula = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <0.00051, 0.965969>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Medio_Gris
  }
  scale <0.7, 0.5, 2.0>
  rotate <-90.0, 90.0, 0.0>
  translate  <-2.35, -15.1, 0.0>
}
#declare Triangula1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <0.00051, 0.965969>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Medio_Gris
  }
  scale <0.7, 0.5, 2.0>
  rotate <-180.0, 0.0, -90.0>
  translate  <-2.35, 10.7, 1.25>
}
#declare Atornillado = union {
  box { // Conector
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <0.5, 1.0, 0.5>
    translate  <-1.6, -10.8, -3.6>
  }
  sphere { // Atornilla
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -10.3, -3.6>
  }
  sphere { // Atornilla1
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -11.4, -3.6>
  }
}
#declare Atornillado1 = union {
  box { // Conector1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <0.5, 1.0, 0.5>
    translate  <-1.6, -10.8, -3.6>
  }
  sphere { // Atornilla2
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -10.3, -3.6>
  }
  sphere { // Atornilla3
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -11.4, -3.6>
  }
  scale 2.0
  rotate 90.0*x
  translate  <1.45, 7.55, 18.7>
}
#declare Ante = union {
  object { Triangula }
  sphere { // Saliente1
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.8
    translate  <-1.95, -8.7, -1.7>
  }
  sphere { // Bombilla
    <0,0,0>,1
    texture {
      Bombilla_verde
    }
    scale 0.1
    translate  <-2.0, -11.3, -0.35>
  }
  sphere { // Bombilla1
    <0,0,0>,1
    texture {
      Bombilla_amarilla
    }
    scale 0.1
    translate  <-2.0, -12.55, -2.05>
  }
  sphere { // Bombilla2
    <0,0,0>,1
    texture {
      Bombilla_roja
    }
    scale 0.1
    translate  <-2.0, -10.55, -2.1>
  }
  sphere { // Bombilla3
    <0,0,0>,1
    texture {
      Bombilla_azul
    }
    scale 0.1
    translate  <-2.0, -12.9, 1.15>
  }
  sphere { // Bombilla4
    <0,0,0>,1
    texture {
      Bombilla_morada
    }
    scale 0.1
    translate  <-2.0, -14.45, 1.15>
  }
  sphere { // Bombilla5
    <0,0,0>,1
    texture {
      Bombilla_blanca
    }
    scale 0.1
    translate  <-2.0, -5.95, 0.15>
  }
  sphere { // Bombilla6
    <0,0,0>,1
    texture {
      Bombilla_amarilla
    }
    scale 0.1
    translate  <-2.0, -7.35, -1.75>
  }
  sphere { // Saliente
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.3
    translate  <-2.0, -11.1, -2.55>
  }
  sphere { // Bombilla7
    <0,0,0>,1
    texture {
      Bombilla_roja
    }
    scale 0.1
    translate  <-2.0, -5.85, 2.35>
  }
  cylinder { // Conecta
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 3.0>
    rotate 180.0*x
    translate  <-2.0, 5.05, 3.6>
  }
  sphere { // Saliente2
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.7
    translate  <-1.95, 7.2, 2.0>
  }
  cylinder { // Conecta1
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 2.0>
    rotate <-125.0, 0.0, 0.0>
    translate  <-2.0, 5.1, 3.4>
  }
  object { Triangula1 }
  sphere { // Saliente3
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.3
    translate  <-2.0, 9.5, -2.95>
  }
  sphere { // Saliente4
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.3
    translate  <-2.0, 8.5, -2.95>
  }
  sphere { // Saliente5
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.3
    translate  <-2.0, 7.5, -2.95>
  }
  box { // Indicador
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Bombilla_roja
    }
    scale <0.3, 0.3, 0.1>
    translate  <-2.0, 9.5, -2.3>
  }
  box { // Indicador1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Bombilla_amarilla
    }
    scale <0.3, 0.3, 0.1>
    translate  <-2.0, 8.5, -2.3>
  }
  box { // Indicador2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Bombilla_verde
    }
    scale <0.3, 0.3, 0.1>
    translate  <-2.0, 7.5, -2.3>
  }
  cylinder { // Conecta2
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 7.0>
    rotate <-160.0, 0.0, 0.0>
    translate  <-2.0, 0.25, 3.3>
  }
  cylinder { // Conecta3
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 3.0>
    rotate <160.0, 0.0, 0.0>
    translate  <-2.0, 2.3, 3.3>
  }
  cylinder { // Conecta4
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 2.0>
    rotate <-135.0, 0.0, 0.0>
    translate  <-2.0, 15.7, -1.85>
  }
  cylinder { // Conecta5
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 3.0>
    rotate <-180.0, 0.0, 0.0>
    translate  <-2.0, 18.25, 0.35>
  }
  sphere { // Bombilla8
    <0,0,0>,1
    texture {
      Medio_Gris
    }
    scale 0.1
    translate  <-2.0, 6.05, 1.55>
  }
  sphere { // Bombilla9
    <0,0,0>,1
    texture {
      Medio_Gris
    }
    scale 0.1
    translate  <-2.0, 3.15, -0.55>
  }
  sphere { // Bombilla10
    <0,0,0>,1
    texture {
      Medio_Gris
    }
    scale 0.1
    translate  <-2.0, 16.55, 1.55>
  }
  sphere { // Bombilla11
    <0,0,0>,1
    texture {
      Medio_Gris
    }
    scale 0.1
    translate  <-2.0, 12.3, -0.75>
  }
  torus { // Sale_lado
    1.5, 0.5  rotate -x*90
    texture {
      Blanco
    }
    scale <1.0, 0.5, 0.5>
    translate  <-0.75, 16.15, 0.0>
  }
  torus { // Sale_lado1
    1.5, 0.5  rotate -x*90
    texture {
      Blanco
    }
    scale <0.5, 1.0, 0.5>
    rotate <-90.0, 90.0, 0.0>
    translate  <-0.9, 13.1, 1.6>
  }
  sphere { // Saliente7
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.7
    translate  <-1.95, -13.45, -0.45>
  }
  box { // Transformador1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Transcristal
    }
    scale <0.5, 0.7, 0.3>
    translate  <-2.0, 5.1, 0.35>
  }
  object { Atornillado }
  object { Atornillado1 }
}
#declare TriangulaT2 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <0.00051, 0.965969>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Medio_Gris
  }
  scale <0.7, 0.5, 1.5>
  rotate <-180.0, 0.0, 90.0>
  translate  <2.4, -6.25, 2.05>
}
#declare TriangulaT = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <0.00051, 0.965969>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Medio_Gris
  }
  scale <0.7, 0.5, 1.5>
  rotate <-180.0, 0.0, 90.0>
  translate  <2.4, -14.55, -1.6>
}
#declare TriangulaT1 = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <1.0, -1.0>,
  <0.00051, 0.965969>,
  <-1.0, -1.0>
  rotate -x*90
  texture {
    Medio_Gris
  }
  scale <0.7, 0.5, 1.5>
  rotate <90.0, -90.0, 0.0>
  translate  <2.4, 5.7, -2.55>
}
#declare TAtornillado1 = union {
  box { // TConector1
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <0.5, 1.0, 0.5>
    translate  <-1.6, -10.8, -3.6>
  }
  sphere { // Tatornilla3
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -10.3, -3.6>
  }
  sphere { // TAtornilla1
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -11.4, -3.6>
  }
  rotate <90.0, 0.0, -180.0>
  translate  <0.25, 11.8, 10.35>
}
#declare TAtornillado2 = union {
  box { // TConector2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <0.5, 1.0, 0.5>
    translate  <-1.6, -10.8, -3.6>
  }
  sphere { // Tatornilla4
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -10.3, -3.6>
  }
  sphere { // TAtornilla2
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -11.4, -3.6>
  }
  rotate <90.0, 0.0, -180.0>
  translate  <0.25, 17.25, 9.0>
}
#declare TAtornillado = union {
  box { // TConector
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Negro
    }
    scale <0.5, 1.0, 0.5>
    translate  <-1.6, -10.8, -3.6>
  }
  sphere { // Tatornilla2
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -10.3, -3.6>
  }
  sphere { // TAtornilla
    <0,0,0>,1
    texture {
      Gris
    }
    scale 0.1
    translate  <-2.1, -11.4, -3.6>
  }
  rotate <-180.0, 0.0, -180.0>
  translate  <0.25, 0.0, -4.75>
}
#declare Tras = union {
  object { TriangulaT2 }
  torus { // SalT
    1.5, 0.5  rotate -x*90
    texture {
      Blanco
    }
    scale <0.5, 1.0, 0.5>
    rotate <-90.0, 90.0, 0.0>
    translate  <0.95, 15.6, 1.8>
  }
  torus { // SalT1
    1.5, 0.5  rotate -x*90
    texture {
      Blanco
    }
    scale <0.5, 1.0, 0.5>
    rotate <0.0, 0.0, 90.0>
    translate  <0.95, 9.95, -1.7>
  }
  cylinder { // ConectaT
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 3.0>
    rotate -150.0*x
    translate  <2.05, 3.4, 0.75>
  }
  cylinder { // ConectaT1
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 3.0>
    rotate <155.0, 0.0, 0.0>
    translate  <2.05, 3.4, 0.75>
  }
  cylinder { // ConectaT2
    <0,0,1>, <0,0,0>, 1
    texture {
      Medio_Gris
    }
    scale <0.1, 0.1, 3.0>
    rotate <155.0, 0.0, 0.0>
    translate  <2.05, 7.05, -0.15>
  }
  sphere { // TSaliente
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.3
    translate  <2.0, -13.0, -2.85>
  }
  object { TriangulaT }
  sphere { // TSaliente2
    <0,0,0>,1
    texture {
      Medio_Gris
    }
    scale 0.8
    translate  <1.8, -6.7, -0.6>
  }
  sphere { // TBombilla
    <0,0,0>,1
    texture {
      Bombilla_morada
    }
    scale 0.1
    translate  <2.0, -15.45, -1.45>
  }
  sphere { // TBombilla1
    <0,0,0>,1
    texture {
      Bombilla_amarilla
    }
    scale 0.1
    translate  <2.0, -8.5, 0.5>
  }
  sphere { // TBombilla2
    <0,0,0>,1
    texture {
      Bombilla_verde
    }
    scale 0.1
    translate  <2.0, -10.35, 0.7>
  }
  sphere { // TBombilla3
    <0,0,0>,1
    texture {
      Bombilla_azul
    }
    scale 0.1
    translate  <2.0, -16.5, -2.15>
  }
  sphere { // TBombilla4
    <0,0,0>,1
    texture {
      Bombilla_roja
    }
    scale 0.1
    translate  <2.0, -4.8, 3.1>
  }
  sphere { // TBombilla5
    <0,0,0>,1
    texture {
      Bombilla_blanca
    }
    scale 0.1
    translate  <2.0, 3.85, -2.3>
  }
  sphere { // TBombilla6
    <0,0,0>,1
    texture {
      Bombilla_verde
    }
    scale 0.1
    translate  <2.0, 12.6, -2.1>
  }
  sphere { // TBombilla7
    <0,0,0>,1
    texture {
      Bombilla_amarilla
    }
    scale 0.1
    translate  <2.0, 9.05, 1.8>
  }
  object { TriangulaT1 }
  sphere { // TSaliente3
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.8
    translate  <1.8, 3.4, 1.45>
  }
  sphere { // TSaliente4
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.8
    translate  <1.8, 16.8, -1.65>
  }
  object { TAtornillado1 }
  object { TAtornillado2 }
  sphere { // TSaliente1
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.3
    translate  <2.0, -11.8, 0.3>
  }
  torus { // SalT2
    1.5, 0.5  rotate -x*90
    texture {
      Blanco
    }
    scale <0.5, 1.0, 0.5>
    rotate <0.0, 0.0, 90.0>
    translate  <0.95, -13.65, 1.75>
  }
  sphere { // TBombilla8
    <0,0,0>,1
    texture {
      Bombilla_roja
    }
    scale 0.1
    translate  <2.0, 11.6, -2.25>
  }
  sphere { // TBombilla9
    <0,0,0>,1
    texture {
      Bombilla_verde
    }
    scale 0.1
    translate  <2.0, 14.25, 1.0>
  }
  sphere { // TSaliente5
    <0,0,0>,1
    texture {
      Negro_componentes
    }
    scale 0.8
    translate  <1.8, 10.8, 0.7>
  }
  object { TAtornillado }
}
#declare Apoyo = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  5  // control points
  <-1.482978, 0.007053>,
  <1.513935, 0.007053>,
  <0.485823, 1.0>,
  <-0.499229, 0.992526>,
  <-1.482978, 0.007053>
  rotate -x*90
  texture {
    Metal_cromado
  }
  scale <2.5, 2.5, 4.5>
  rotate <90.0, 0.0, -90.0>
  translate  <2.2, 4.55, 3.8>
}
#declare Disparo_menor = union {
  object { Apoyo }
  torus { // Punto_de_mira
    1.5, 0.5  rotate -x*90
    texture {
      Negro
    }
    scale <0.3, 0.7, 0.5>
    rotate 90.0*x
    translate  <0.0, 4.45, 6.6>
  }
  cylinder { // Menor
    <0,0,1>, <0,0,0>, 1 open
    texture {
      Negro
    }
    scale <0.5, 0.333333, 5.0>
    rotate -90.0*x
    translate  <0.0, -1.6, 5.9>
  }
  scale <1.0, 1.0, 1.5>
  translate  <0.0, 0.15, -1.8>
}
#declare Gatillo = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  4  // control points
  <-1.0, -1.0>,
  <0.013102, -1.0>,
  <-1.0, 1.0>,
  <-1.0, -1.0>
  rotate -x*90
  scale 1.5
  rotate <-90.0, 0.0, -90.0>
  translate  <-0.75, 7.3, -5.5>
}
#declare Coge = union {
  superellipsoid { // Mango
    <0.1, 0.1>
    scale <1.5, 1.5, 5.0>
    rotate 20.0*x
    translate  <0.0, 6.0, -7.85>
  }
  superellipsoid { // Mango1
    <0.1, 0.1>
    scale <1.5, 1.5, 3.5>
    rotate 90.0*x
    translate  <0.0, 9.7, -11.5>
  }
  superellipsoid { // Mango2
    <0.1, 0.1>
    scale <1.5, 1.5, 5.0>
    translate  <0.0, 11.75, -8.0>
  }
  box { // Activa_menor
    <-1, -1, -1>, <1, 1, 1>
    scale <0.5, 0.7, 0.3>
    rotate 90.0*x
    translate  <0.0, 9.95, -8.7>
  }
  object { Gatillo }
  texture {
    Gris
  }
}
#declare Generador = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  45  // control points
  <-1.997964, -0.010864>,
  <-0.796953, -0.012608>,
  <-0.800679, 1.0>,
  <-0.843411, 0.999721>,
  <-0.843411, 0.999721>,
  <-0.905375, 0.906636>,
  <-0.905375, 0.906636>,
  <-0.933146, 0.998508>,
  <-0.97405, 0.998368>,
  <-1.002206, 0.901433>,
  <-1.024395, 0.998061>,
  <-1.080035, 0.997959>,
  <-1.101353, 0.903486>,
  <-1.123068, 1.00017>,
  <-1.175402, 1.000189>,
  <-1.199726, 0.903588>,
  <-1.221754, 1.000264>,
  <-1.270223, 1.000213>,
  <-1.298249, 0.902324>,
  <-1.326462, 0.998948>,
  <-1.374202, 0.998831>,
  <-1.40126, 0.903446>,
  <-1.420725, 0.99884>,
  <-1.4735, 0.998711>,
  <-1.4735, 0.998711>,
  <-1.499993, 0.898676>,
  <-1.520948, 0.998144>,
  <-1.576733, 0.997938>,
  <-1.576733, 0.997938>,
  <-1.600271, 0.901762>,
  <-1.622137, 0.998482>,
  <-1.674265, 0.998402>,
  <-1.674265, 0.998402>,
  <-1.700025, 0.900794>,
  <-1.721669, 0.998283>,
  <-1.77108, 0.998193>,
  <-1.77108, 0.998193>,
  <-1.77108, 0.998193>,
  <-1.801196, 0.900618>,
  <-1.832107, 0.999187>,
  <-1.879519, 1.0>,
  <-1.90301, 0.897787>,
  <-1.977396, 0.998687>,
  <-1.998101, 0.998012>,
  <-1.997964, -0.010864>
  rotate -x*90
  texture {
    Color_Generador_
  }
  scale <4.0, 3.0, 4.1>
  rotate <90.0, 0.0, -90.0>
  translate  <2.05, -13.15, 1.4>
}
#declare Fusionador = union {
  box { // Transformador
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Transcristal
    }
    scale <2.1, 1.5, 1.0>
    translate  <0.0, -13.35, 3.25>
  }
  object { Generador }
  cylinder { // Conexiones
    <0,0,1>, <0,0,0>, 1
    texture {
      Gris
    }
    scale <0.1, 0.1, 2.0>
    rotate 90.0*x
    translate  <-2.0, -9.95, 3.2>
  }
  cylinder { // Conexiones1
    <0,0,1>, <0,0,0>, 1
    texture {
      Gris
    }
    scale <0.1, 0.1, 2.0>
    rotate 90.0*x
    translate  <-2.0, -9.95, 2.7>
  }
  cylinder { // Conexiones2
    <0,0,1>, <0,0,0>, 1
    texture {
      Gris
    }
    scale <0.1, 0.1, 2.0>
    rotate 90.0*x
    translate  <2.0, -9.95, 3.2>
  }
  cylinder { // Conexiones3
    <0,0,1>, <0,0,0>, 1
    texture {
      Gris
    }
    scale <0.1, 0.1, 2.0>
    rotate 90.0*x
    translate  <2.0, -9.95, 2.7>
  }
  translate  -2.5*y
}
#declare Dispara = lathe {
  linear_spline
  18  // control points
  <0.00291, -0.996185>,
  <1.371335, -0.997296>,
  <1.593317, -0.947485>,
  <1.674832, -0.825675>,
  <1.674832, 0.336174>,
  <1.634969, 0.402251>,
  <1.55252, 0.398957>,
  <1.531718, 0.328044>,
  <1.533393, -0.166562>,
  <1.46448, -0.277635>,
  <1.328116, -0.355878>,
  <0.489182, -0.356499>,
  <0.187048, -0.290016>,
  <0.261755, -0.186817>,
  <0.353064, -0.060686>,
  <0.311749, -0.032998>,
  <0.249777, 0.008535>,
  <0.008775, 0.17005>
  rotate <90,0,90>
  texture {
    Reluce
  }
  scale <2.0, 4.0, 3.0>
  rotate 90.0*x
  translate  <0.0, -21.25, -0.15>
}
#declare Impulsor = prism {
  linear_sweep
  linear_spline
  -1.0,0.0
  6  // control points
  <-0.997155, -1.196293>,
  <1.00569, -1.196293>,
  <0.006296, 0.877489>,
  <0.0, 1.0>,
  <-1.0, 1.0>,
  <-0.997155, -1.196293>
  rotate -x*90
  texture {
    Metal_cromado
  }
  scale <4.0, 4.0, 4.5>
  rotate <90.0, 0.0, -90.0>
  translate  <2.2, -3.5, 0.5>
}
union { // Plustiros
  object { Ante }
  object { Tras }
  object { Disparo_menor }
  object { Coge }
  object { Fusionador }
  object { Dispara }
  superellipsoid { // Tubo_base
    <0.1, 0.1>
    texture {
      Gris
    }
    scale <2.0, 20.0, 4.0>
  }
  object { Impulsor }
  sphere { // Arriba
    <0,0,0>,1
    texture {
      Negro
    }
    scale 1.5
    translate  <0.05, 10.4, 4.0>
  }
  box { // Transformador2
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Transcristal
    }
    scale <2.1, 1.5, 1.0>
    translate  <0.0, 18.45, -3.45>
  }
  box { // Transformador3
    <-1, -1, -1>, <1, 1, 1>
    texture {
      Transcristal
    }
    scale <2.1, 1.5, 1.0>
    translate  <0.0, 15.2, 3.85>
  }
  superellipsoid { // Atras
    <0.1, 0.1>
    texture {
      Negro
    }
    scale <2.0, 2.0, 5.0>
    translate  <0.0, 20.7, -0.15>
  }
}
