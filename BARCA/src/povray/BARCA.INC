#declare Marron = texture {
   pigment {
     color rgb<0.371, 0.203, 0.203>
   }
   normal {
     dents 2.3000
     turbulence 2.300
     octaves 9
     omega 2.800
     lambda 1.300
     scale     0.0500
   }
   finish {
     diffuse 0.900
     ambient 0.750
     specular 0.100
     roughness 0.3000
   }

}


#declare Madera = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.420, 0.260, 0.150> ]
       [ 0.100  color rgb<0.420, 0.260, 0.150> ]
       [ 0.900  color rgb<0.520, 0.370, 0.260> ]
       [ 1.000  color rgb<0.520, 0.370, 0.260> ]
     }
     turbulence 0.050
     scale     <0.2000, 0.2000, 1.0000>
   }
   finish {
     ambient 0.400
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

#declare Metal = texture {
   pigment {
     color rgb<0.437, 0.437, 0.437>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     phong 0.250
     reflection 0.050
     specular 0.800
     roughness 0.1000
     brilliance 4.847
     metallic
   }

}

#declare Nombres = texture {
   pigment {
     image_map {
       tga "C:\MTOOLS\3DLOGO\JMF.TGA"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   normal {
     waves 1.0000
     turbulence 0.500
     octaves 7
     omega 2.000
     lambda 0.500
   }
   finish {
     diffuse 0.500
     ambient 0.700
     specular 0.350
     roughness 0.0100
   }

}

