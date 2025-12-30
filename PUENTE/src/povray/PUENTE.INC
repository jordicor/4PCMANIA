//  Persistance of Vision Raytracer V2.2
//  Texture include file for puente.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Blanco'
#declare Blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.400
     ambient 0.250
     phong 0.650
     phong_size 20.000
     roughness 0.0200
   }

}



//  $MRY$: 'Polished_Brass'
#declare Polished_Brass = texture {
   pigment {
     color rgb<0.518, 0.443, 0.132>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.050
     roughness 0.0500
     brilliance 2.998
     metallic
   }

}



//  $MRY$: 'Spun_Brass'
#declare Spun_Brass = texture {
   pigment {
     granite
     color_map {
       [ 0.000  color rgb<0.820, 0.570, 0.460> ]
       [ 0.300  color rgb<0.820, 0.570, 0.460> ]
       [ 0.300  color rgb<0.000, 0.000, 0.000> ]
       [ 0.600  color rgb<0.850, 0.850, 0.950> ]
       [ 0.600  color rgb<0.820, 0.570, 0.460> ]
       [ 1.000  color rgb<0.850, 0.850, 0.950> ]
     }
   }
   finish {
     phong 0.750
     reflection 0.250
     roughness 0.0500
     brilliance 6.000
     metallic
   }

}



//  $MRY$: 'Apocalypse'
#declare Apocalypse = texture {
   pigment {
     bozo
     color_map {
       [ 0.000  color rgb<0.800, 0.000, 0.000> ]
       [ 0.400  color rgb<0.400, 0.000, 0.400> ]
       [ 0.600  color rgb<0.000, 0.000, 0.200> ]
       [ 1.000  color rgb<0.000, 0.000, 0.000> ]
     }
   }
   finish {
     roughness 0.0500
   }

}



//  $MRY$: 'Brass_Metal'
#declare Brass_Metal = texture {
   pigment {
     color rgb<0.710, 0.650, 0.260>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.250
     roughness 0.0500
     brilliance 6.000
   }

}



//  $MRY$: 'DMFLightOak1'
#declare DMFLightOak1 = texture {
   pigment {
     radial
     color_map {
       [ 0.000  color rgb<0.420, 0.260, 0.150> ]
       [ 0.100  color rgb<0.458, 0.271, 0.142> ]
       [ 1.000  color rgb<0.507, 0.361, 0.253> ]
     }
     turbulence 0.050
     scale     <0.2000, 0.2000, 1.0000>
     rotate -90*x
   }
   finish {
     ambient 0.200
     phong 0.200
     roughness 0.0500
   }

}



//  $MRY$: 'Dark_Wood1'
#declare Dark_Wood1 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.429, 0.238, 0.048> ]
       [ 0.800  color rgb<0.429, 0.238, 0.048> ]
       [ 0.800  color rgb<0.400, 0.333, 0.066> ]
       [ 1.000  color rgb<0.200, 0.033, 0.033> ]
     }
     turbulence 0.300
     scale     <0.7000, 0.7000, 0.7000>
   }
   finish {
     roughness 0.0500
   }

}



//  $MRY$: 'Dark_Wood2'
#declare Dark_Wood2 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.429, 0.238, 0.048> ]
       [ 0.800  color rgb<0.429, 0.238, 0.048> ]
       [ 0.800  color rgb<0.400, 0.333, 0.066> ]
       [ 1.000  color rgb<0.200, 0.033, 0.033> ]
     }
     turbulence 0.300
     scale     <0.4000, 0.4000, 0.4000>
   }
   finish {
     ambient 0.200
     roughness 0.0500
   }

}



//  $MRY$: 'EMBWood2'
#declare EMBWood2 =    texture { // texture35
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
       diffuse 0.340
       ambient 0.120
       phong 0.200
       phong_size 10.000
       roughness 0.0500
       crand 0.020
     }

   }

   texture { // texture36
     pigment {
       bozo
       color_map {
         [ 0.000  color rgbf<1.000, 1.000, 1.000, 1.000> ]
         [ 0.800  color rgbf<1.000, 0.900, 0.800, 0.800> ]
         [ 1.000  color rgbf<0.300, 0.200, 0.100, 0.400> ]
       }
       scale     <0.2500, 0.2500, 0.2500>
     }
     finish {
       diffuse 0.510
       roughness 0.0500
     }

   }



//  $MRY$: 'Texture02'
#declare Texture02 = texture {
   pigment {
     color rgb<0.465, 0.368, 0.259>
   }
   normal {
     bumps 1.5000
     turbulence 2.000
     octaves 9
     omega 0.700
   }
   finish {
     diffuse 0.400
     ambient 0.400
     phong_size 20.000
     specular 1.000
     roughness 0.0200
   }

}



//  $MRY$: 'Halo'
#declare Halo = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 1
      colour_map {
         [ 0 color rgbt <1, 0, 0, 1> ]
         [ 1 color rgbt <1, 1, 0, -1> ]
      }
      samples 15
      scale 0.5
   }
}

//  $MRY$: 'Halo1'
#declare Halo1 = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 1.5
      colour_map {
         [ 0 color rgbt <1, 0, 1, 1> ]
         [ 1 color rgbt <1, 1, 1, -1> ]
      }
      samples 15
      scale 0.7
   }
}

//  $MRY$: 'Chrome_Metal1'
#declare Chrome_Metal1 =    texture { // Chrome_Metal1L1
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



//  $MRY$: 'Chrome_Metal2'
#declare Chrome_Metal2 = texture {
   pigment {
     image_map {
       gif "C:\MORAY\TEXTURA2.GIF"
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
     scale     <0.2000, 0.2000, 0.2000>
   }
   finish {
     diffuse 0.450
     ambient 0.300
     phong 1.000
     phong_size 90.200
     reflection 0.050
     specular 0.750
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'Negro'
#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong_size 20.000
     reflection 0.020
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Polished_Chro1'
#declare Polished_Chro1 = texture {
   pigment {
     color rgb<0.300, 0.300, 0.300>
   }
   finish {
     diffuse 0.700
     phong 1.000
     phong_size 120.000
     reflection 0.070
     roughness 0.0500
     brilliance 6.000
     metallic
   }

}



//  $MRY$: 'Blue'
#declare Blue = texture {
   pigment {
     color rgbf<0.000, 1.000, 1.000, 0.703>
   }
   finish {
     diffuse 0.400
     ambient 0.400
     phong 1.000
     phong_size 100.000
     reflection 0.150
     roughness 0.0200
   }

}



//  $MRY$: 'Halo2'
#declare Halo2 = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      colour_map {
         [ 0 color rgbt <0, 0.5, 1, 1> ]
         [ 1 color rgbt <1, 1, 1, 0.5> ]
      }
      samples 10
   }
}
