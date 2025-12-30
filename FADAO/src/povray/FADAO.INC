#declare Azul = texture {
   pigment {
     color rgb<0.000, 0.446, 1.000>
   }
   finish {
     diffuse 0.750
     ambient 0.750
     phong 0.800
     phong_size 79.800
     reflection 0.050
     brilliance 2.004
     metallic
   }

}

#declare Metal_oscuro = texture {
   pigment {
     color rgb<0.300, 0.300, 0.300>
   }
   finish {
     diffuse 0.700
     phong 1.000
     phong_size 120.000
     reflection 0.070
     brilliance 6.000
     metallic
   }

}

#declare Metalico = texture {
   pigment {
     color rgb<0.755, 0.755, 0.755>
   }
   finish {
     diffuse 0.590
     ambient 0.200
     phong 0.500
     reflection 0.100
     specular 0.800
     roughness 0.1000
     brilliance 7.001
     metallic
   }

}

#declare Color_cristal = texture {
   pigment {
     color rgb<0.000, 0.503, 1.000>
   }
   finish {
     diffuse 0.270
     ambient 0.250
     phong 1.000
     phong_size 400.000
     reflection 0.100
     ior 1.450
     specular 0.800
     roughness 0.0003
   }

}

#declare Rojo = texture {
   pigment {
     color rgb<1.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.700
     phong 1.000
     phong_size 120.000
     reflection 0.070
     specular 0.100
     roughness 0.0500
     brilliance 6.000
     metallic
   }

}

#declare Joya = texture {
   pigment {
     color rgbf<0.576, 1.000, 0.578, 0.397>
   }
   finish {
     diffuse 0.200
     ambient 0.200
     phong 0.800
     phong_size 57.300
     reflection 0.100
     refraction 1
     ior 2.470
     specular 1.000
     roughness 0.0010
     brilliance 1.724
   }

}

#declare Bronze = texture {
   pigment {
     color rgb<0.550, 0.470, 0.140>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.150
     brilliance 6.000
     metallic
   }

}

#declare Oro_motor = texture {
   pigment {
     color rgb<0.550, 0.470, 0.140>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.250
     brilliance 6.000
   }

}

#declare Verde = texture {
   pigment {
     color rgb<0.000, 1.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     specular 0.200
     roughness 0.0100
   }

}

#declare Oro = texture {
   pigment {
     color rgb<0.850, 0.850, 0.100>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.100
     brilliance 5.990
   }

}

#declare Color_cielo = texture {
   pigment {
     granite
     color_map {
       [ 0.000  color rgbf<0.000, 0.000, 1.000, 0.246> ]
       [ 0.150  color rgbf<1.000, 1.000, 1.000, 0.753> ]
       [ 0.300  color rgbf<0.000, 0.000, 1.000, 0.246> ]
       [ 1.000  color rgbf<1.000, 1.000, 1.000, 0.753> ]
     }
     turbulence 0.300
     octaves 7
     omega 0.700
     lambda 2.100
     frequency 2.000
     scale     <0.0050, 0.0050, 0.0050>
   }
   finish {
     ambient 0.200
   }

}

#declare Tubo = texture {
   pigment {
     color rgbf<0.898, 0.898, 1.000, 0.504>
   }
   finish {
     diffuse 0.250
     ambient 0.250
     phong 0.300
     phong_size 60.000
     reflection 0.150
     ior 1.510
     specular 0.050
     roughness 0.0500
   }

}

#declare Edificio_blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.500
     ambient 0.400
     phong 0.770
     phong_size 81.200
     specular 0.400
     roughness 0.0100
   }

}

#declare Azul_ventanas = texture {
   pigment {
     color rgb<0.000, 0.000, 1.000>
   }
   normal {
     ripples 0.7500
     frequency 10.000
   }
   finish {
     ambient 0.250
     phong 0.390
     reflection 0.100
   }

}

#declare Color_rascacielos = texture {
   pigment {
     color rgb<0.450, 0.450, 0.450>
   }
   finish {
     diffuse 0.500
     ambient 0.500
     phong 0.700
     phong_size 70.900
     specular 0.300
     roughness 0.0100
   }

}

#declare Edificio_cristal = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 0.050>
   }
   finish {
     diffuse 0.100
     phong 0.250
     refraction 1
     ior 1.710
     specular 0.700
     roughness 0.0010
   }

}

#declare Marron_arena = texture {
   pigment {
     color rgb<0.472, 0.328, 0.262>
   }
   normal {
     bumps 2.0000
     turbulence 0.700
     octaves 9
     omega 2.000
     lambda 0.500
     scale     0.0500
   }
   finish {
     diffuse 0.500
     ambient 0.430
     specular 0.500
     roughness 0.0100
   }

}
