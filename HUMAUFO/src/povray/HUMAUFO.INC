//  Persistance of Vision Raytracer V2.2
//  Texture include file for humaufo.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Cambiar por ladrillo'
#declare Cambiar_por_ladrillo = texture {
            pigment {
                    brick
                    pigment {color rgb <.47, .26, 0>}, pigment {color rgb <.8, 0.45, 0>}
                    brick_size <1, 0.7, 0.8>
                    mortar 0.07
    //      turbulence <0.08, 0.08, 0.08>
            rotate y*75
            }
            normal {
                    brick
                    normal {bumps 0.3 }, normal {granite 0.2}
                    brick_size <1, 0.7, 0.8>
                    mortar 0.07
            }
            finish {ambient 0.12 diffuse 0.8}
            scale 0.07
    }


//  $MRY$: 'Chrome_Textur1'
#declare Chrome_Textur1 = texture {
   pigment {
     color rgb<0.659, 0.659, 0.659>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     phong 0.700
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 8.000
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
     phong 0.400
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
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



//  $MRY$: 'Blue_Sky3'
#declare Blue_Sky3 = texture {
   pigment {
     agate
     color_map {
       [ 0.000  color rgb<0.000, 0.000, 1.000> ]
       [ 0.300  color rgb<0.094, 0.094, 1.000> ]
       [ 1.000  color rgb<1.000, 1.000, 1.000> ]
     }
     scale     <0.5000, 0.5000, 0.5000>
   }
   finish {
     ambient 0.200
     roughness 0.0500
   }

}



//  $MRY$: 'Chrome_Metal2'
#declare Chrome_Metal2 =    texture { // Chrome_Metal1L1
     pigment {
       radial
       color_map {
         [ 0.000  color rgbf<0.666, 0.666, 0.671, 0.504> ]
         [ 1.000  color rgbf<0.349, 0.349, 0.349, 0.497> ]
       }
       rotate -90*x
     }
     finish {
       diffuse 0.700
       ambient 0.300
       phong 1.000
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
         gif "C:\MORAY\TEXTURA.GIF"
         map_type 1  // Spherical
         filter 1, 0.500
         interpolate 2  // Bilinear (2)
       }
       scale <-1,1,1> rotate 90*x // align properly along +Z
     }
     finish {
       diffuse 0.700
       ambient 0.300
       phong 1.000
       reflection 0.100
       specular 0.750
       roughness 0.1000
       brilliance 8.000
       metallic
     }

   }



//  $MRY$: 'Blue'
#declare Blue = texture {
   pigment {
     color rgb<0.000, 0.200, 1.000>
   }
   finish {
     diffuse 0.500
     ambient 0.500
     phong 1.000
     phong_size 100.000
     reflection 0.100
     specular 0.500
     brilliance 8.000
     roughness 0.0200
     metallic
   }

}



//  $MRY$: 'Halo2'
#declare Halo2 = texture {
   pigment { color rgbt 1 }
   halo {
      emitting
      spherical_mapping
      linear
      colour_map {
         [ 0 color rgbt <0, 0.5, 1, 0.6> ]
         [ 1 color rgbt <1, 1, 1, 0.3> ]
      }
      samples 15
      scale 0.2
   }
}


//  $MRY$: 'Halo_fuego'
#declare Halo_fuego = texture {
   pigment { color rgbt 1 }
   halo {
      emitting
      spherical_mapping
      linear
      colour_map {
         [ 0.0 color rgbt <1, 0, 0,0.7> ]
         [ 0.5 color rgbt <1, 1, 0, -1> ]
         [ 1.0 color rgbt <1, 0, 0,0.7> ]
         [ 1.5 color rgbt <1, 1, 0, -1> ]
      }
      samples 15
      scale 0.003
   }
}
