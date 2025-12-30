#declare Rocas =    texture { // RocasL1
     pigment {
       color rgb<0.526, 0.292, 0.186>
     }
     normal {
       bumps 7.0000
       turbulence 3.000
       octaves 12
       omega 3.000
       lambda 1.200
     }
     finish {
       diffuse 0.300
       ambient 0.300
       phong 0.500
       phong_size 17.000
     }

   }

   texture { // RocasL2
     pigment {
       granite
       color_map {
         [ 0.000  color rgbf<1.000, 0.430, 0.780, 0.246> ]
         [ 0.500  color rgbf<0.868, 0.495, 0.671, 0.451> ]
         [ 1.000  color rgbf<0.737, 0.561, 0.561, 0.896> ]
       }
       turbulence 3.700
       octaves 8
       omega 0.700
       lambda 2.300
       frequency 1.300
       phase 0.200
     }
     normal {
       bumps 7.0000
       turbulence 3.000
       octaves 12
       omega 3.000
       lambda 1.200
     }
     finish {
       diffuse 0.400
       ambient 0.400
       phong 0.500
       phong_size 17.000
     }

   }

#declare Oro = texture {
   pigment {
     color rgb<0.900, 0.694, 0.000>
   }
   finish {
     diffuse 0.870
     ambient 0.870
     refraction 1
     brilliance 3.753
   }

}

#declare Marron = texture {
   pigment {
     color rgb<0.647, 0.398, 0.165>
   }
   finish {
     diffuse 0.550
     ambient 0.500
   }

}


#declare Amarillo_pico = texture {
   pigment {
     color rgb<0.902, 0.642, 0.048>
   }
   finish {
     diffuse 0.650
     ambient 0.650
     brilliance 2.098
   }

}

#declare Cesped = texture {
   pigment {
     color rgb<0.000, 0.753, 0.300>
   }
   normal {
     bumps 3.3000
     turbulence 1.700
     octaves 9
     scale     3.0000
   }
   finish {
     ambient 0.370
     specular 0.100
     roughness 0.1000
   }

}

#declare Halo = texture {
   pigment { colour Clear }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 3
      colour_map {
         [ 0.0 color rgbt <1, 0.43, 0.78, 0.9> ]
         [ 0.5 color rgbt <1, 0.43, 0.78, -1>  ]
         [ 1.0 color rgbt <1, 0.43, 0.78, 0.9> ]

      }
      frequency 10
      samples 20
//    scale 0.3
   }
}

#declare Halo2 = texture {
   pigment { colour Clear }
   halo {
      attenuating
      spherical_mapping
      linear
      colour_map {
         [ 0.0 color rgbt<1, 0.43, 0.78, 1> ]
         [ 1.0 color rgbt<0.737255, 0.560784, 0.560784, 0> ]
      }
      samples 15
   }
}

#declare Pupila = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\CHOCO.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     diffuse 0.590
     ambient 0.590
     specular 0.200
   }

}
