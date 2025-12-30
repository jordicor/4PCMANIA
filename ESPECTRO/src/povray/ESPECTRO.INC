#declare Oro_viejo =    texture {
     pigment {
       agate
       agate_turb 0.7000
       color_map {
         [ 0.000  color rgbf<0.300, 0.300, 0.300, 0.451> ]
         [ 1.000  color rgbf<0.750, 0.750, 0.750, 0.698> ]
       }
       octaves 7
     }
     finish {
       diffuse 0.450
       ambient 0.200
       phong 0.750
       phong_size 80.000
       reflection 0.100
       refraction 1
       brilliance 2.000
       metallic
     }

   }

   texture {
     pigment {
       color rgb<0.850, 0.850, 0.100>
     }
     finish {
       diffuse 0.450
       ambient 0.200
       phong 0.750
       phong_size 80.000
       reflection 0.100
       refraction 1
       brilliance 1.998
       metallic
     }

   }


#declare Cristal_blanco = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 0.800>
   }
   finish {
     diffuse 0.000
     ambient 0.000
     reflection 0.100
     refraction 1
     ior 1.500
     specular 1.000
     roughness 0.0010
   }

}

#declare Color_cortinas = texture {
   pigment {
     color rgbt<0.290, 0.460, 0.430, 0.150>
   }
   normal {
     waves 7.0000
     turbulence 3.700
     octaves 12
     omega 2.000
     lambda 0.500
   }
   finish {
     diffuse 0.400
     ambient 0.300
     specular 0.200
     roughness 0.3000
   }

}

#declare Paredes = texture {
   pigment {
     color rgb<0.420, 0.137, 0.557>
   }
   normal {
     bumps 1.0000
     turbulence 0.300
     octaves 7
     omega 2.000
     lambda 0.500
   }
   finish {
     diffuse 0.370
     ambient 0.200
     specular 0.090
     roughness 0.0100
   }

}

#declare Madera_muy_vieja = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.334, 0.111, 0.056> ]
       [ 0.100  color rgb<0.334, 0.111, 0.056> ]
       [ 0.900  color rgb<0.250, 0.070, 0.038> ]
       [ 1.000  color rgb<0.250, 0.070, 0.038> ]
     }
     turbulence 0.050
     scale     <0.0750, 0.0750, 1.0000>
   }
   finish {
     diffuse 0.450
     ambient 0.300
   }

}

#declare Apastelado = texture {
   pigment {
     color rgb<0.920, 0.780, 0.620>
   }
   normal {
     dents 2.3000
     turbulence 3.200
   }
   finish {
     diffuse 0.450
     ambient 0.250
     brilliance 1.004
   }

}

#declare Color_espectro = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 0.847>
   }
   normal {
     waves 7.0000
     turbulence 5.000
     octaves 12
     omega 2.000
     lambda 0.500
   }
   finish {
     diffuse 0.400
     ambient 0.300
     phong 0.400
     phong_size 30.300
     ior 1.510
     specular 0.070
     roughness 0.2200
     brilliance 3.750
   }

}

#declare Madera =    texture {
     pigment {
       wood
       color_map {
         [ 0.000  color rgb<0.580, 0.450, 0.230> ]
         [ 0.340  color rgb<0.650, 0.450, 0.250> ]
         [ 0.400  color rgb<0.330, 0.230, 0.130> ]
         [ 0.470  color rgb<0.600, 0.400, 0.200> ]
         [ 1.000  color rgb<0.250, 0.150, 0.050> ]
       }
       turbulence 0.050
     }
     normal {
       bumps 0.0500
     }
     finish {
       diffuse 0.630
       ambient 0.320
       phong 0.200
       phong_size 10.000
       crand 0.020
     }

   }

   texture {
     pigment {
       bozo
       color_map {
         [ 0.000  color rgbf<1.000, 1.000, 1.000, 1.000> ]
         [ 0.800  color rgbf<1.000, 0.900, 0.800, 0.800> ]
         [ 1.000  color rgbf<0.300, 0.200, 0.100, 0.400> ]
       }
       scale     <0.2500, 0.2500, 0.2500>
     }

   }


#declare Corcho = texture {
   pigment {
     granite
     color_map {
       [ 0.000  color rgb<0.930, 0.710, 0.532> ]
       [ 0.600  color rgb<0.980, 0.810, 0.600> ]
       [ 0.600  color rgb<0.500, 0.300, 0.200> ]
       [ 0.650  color rgb<0.500, 0.300, 0.200> ]
       [ 0.650  color rgb<0.800, 0.530, 0.460> ]
       [ 1.000  color rgb<0.850, 0.750, 0.350> ]
     }
     scale     <0.2500, 0.2500, 0.2500>
   }
   finish {
     ambient 0.500
     specular 0.100
     roughness 0.5000
   }

}

#declare Color_marmol = texture {
   pigment {
     marble
     color_map {
       [ 0.000  color rgb<0.900, 0.900, 0.900> ]
       [ 0.800  color rgb<0.500, 0.500, 0.500> ]
       [ 1.000  color rgb<0.402, 0.398, 0.398> ]
     }
     turbulence 1.000
   }
   finish {
     ambient 0.250
   }

}

#declare Ojos_rojos = texture {
   pigment {
     color rgbf<1.000, 0.000, 0.000, 0.847>
   }
   finish {
     diffuse 0.500
     ambient 0.200
     refraction 1
     brilliance 4.997
   }

}

#declare Color_alfombra = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\ESPECTRO.GIF"
       map_type 0
       interpolate 2
     }
   }
   finish {
     diffuse 0.500
     ambient 0.200
     specular 0.070
     roughness 0.0100
   }

}

#declare Halo = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      colour_map {
         [ 0 color rgbft <1, 1, 1, 1, 1> ]
         [ 1 color rgbft <1, 1, 1, 1, 0> ]
      }
      samples 20
      frequency 2
   }
}

#declare Halo2 = texture {
   pigment { colour rgbt 1 }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 2.5
      colour_map {
         [ 0.0 color rgbt <1, 0, 0, 1.0> ]
         [ 0.5 color rgbt <1, 1, 0,-1.0> ]
         [ 1.0 color rgbt <1, 0, 0, 1.0> ]

      }
      frequency 2
      samples 20
      scale 0.5
   }
}
