#declare Brown_Agate1 = texture {
   pigment {
     agate
     color_map {
       [ 0.000  color rgb<0.423, 0.231, 0.000> ]
       [ 0.500  color rgb<0.753, 0.540, 0.274> ]
       [ 0.600  color rgb<0.900, 0.700, 0.400> ]
       [ 1.000  color rgb<0.700, 0.400, 0.200> ]
     }
   }
   normal {
     bumps 0.5000
     turbulence 0.300
     octaves 7
     scale     0.3000
   }
   finish {
     diffuse 0.570
   }

}



//  $MRY$: 'Blue'
#declare Blue = texture {
   pigment {
     color rgb<0.000, 0.000, 1.000>
   }
   finish {
     diffuse 0.570
     ambient 0.500
   }

}



//  $MRY$: 'Bandera gehni'
#declare Bandera_gehni = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\GEHNI.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   normal {
     waves 1.5000
     frequency 0.700
     turbulence 0.800
     omega 2.000
     lambda 0.500
   }
   finish {
     diffuse 0.500
     ambient 0.300
     specular 0.150
     roughness 0.2000
   }

}



//  $MRY$: 'Chrome_Metal1'
#declare Chrome_Metal1 = texture {
   pigment {
     color rgb<0.667, 0.667, 0.667>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     reflection 0.080
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'Chrome_Metal2'
#declare Chrome_Metal2 =    texture { // Chrome_Metal1L1
     pigment {
       radial
       color_map {
         [ 0.000  color rgbf<0.666, 0.666, 0.671, 0.504> ]
         [ 0.500  color rgbf<0.507, 0.507, 0.510, 0.501> ]
         [ 1.000  color rgbf<0.349, 0.349, 0.349, 0.497> ]
       }
       rotate -90*x
     }
     finish {
       diffuse 0.700
       ambient 0.300
       phong 1.000
       phong_size 100.000
       reflection 0.100
       refraction 1
       specular 0.750
       roughness 0.1000
       brilliance 8.000
       metallic
     }

   }

   texture { // Chrome_Metal1L2
     pigment {
       image_map {
         gif "C:\MORAY\TEXTURA2.GIF"
         map_type 5  // Toroidal
         filter 1, 0.500
         interpolate 2  // Bilinear (2)
       }
       scale     <0.5000, 0.5000, 0.5000>
     }
     finish {
       diffuse 0.700
       ambient 0.300
       phong 1.000
       phong_size 100.000
       reflection 0.100
       specular 0.750
       roughness 0.1000
       brilliance 8.000
       metallic
     }

   }



//  $MRY$: 'Azul claro'
#declare Azul_claro = texture {
   pigment {
     color rgbf<0.000, 1.000, 1.000, 0.703>
   }
   finish {
     diffuse 0.400
     ambient 0.400
     phong 1.000
     phong_size 100.000
     reflection 0.150
   }

}



#declare Halo2 = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      colour_map {
         [ 0 color rgbt <0, 0.5, 1, 0.6> ]
         [ 1 color rgbt <1, 1, 1, 0.3> ]
      }
      samples 10
      scale 0.2
   }
}
