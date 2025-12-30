//  Persistance of Vision Raytracer V3.0
//  Texture include file for manga.mdl scene.
//
//  This file was generated for POV-Ray V3.0 by
//  MORAY.EXE V2.5a.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//        To make Moray not re-export the texture, change
//        the '$MRY$' to '$MRX$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Madera vieja'
#declare Madera_vieja =    texture { // DMFWood2L1
     pigment {
       image_map {
         gif "C:\PARED.GIF"
         map_type 0  // Planar
         interpolate 2  // Bilinear (2)
       }
     }

   }

   texture { // DMFWood2L2
     pigment {
       gradient z
       color_map {
         [ 0.000  color rgbf<0.600, 0.300, 0.180, 0.699> ]
         [ 0.100  color rgbf<0.600, 0.300, 0.180, 0.703> ]
         [ 0.900  color rgbf<0.300, 0.150, 0.090, 0.703> ]
         [ 1.000  color rgbf<0.300, 0.150, 0.090, 0.699> ]
       }
       turbulence 0.040
       octaves 3
       scale     <0.0500, 0.0500, 1.0000>
     }
     normal {
       bumps 0.3000
       turbulence 0.250
     }
     finish {
       ambient 0.160
     }

   }



//  $MRY$: 'DMFDarkOak1'
#declare DMFDarkOak1 =    texture { // DMFDarkOak1L2
     pigment {
       image_map {
         gif "C:\MADERA.GIF"
         map_type 0  // Planar
         interpolate 2  // Bilinear (2)
       }
     }
     finish {
       phong 0.100
     }

   }

   texture { // DMFDarkOak1L1
     pigment {
       gradient x
       color_map {
         [ 0.000  color rgbf<0.600, 0.300, 0.180, 0.702> ]
         [ 0.100  color rgbf<0.600, 0.300, 0.180, 0.702> ]
         [ 0.900  color rgbf<0.300, 0.150, 0.090, 0.698> ]
         [ 1.000  color rgbf<0.300, 0.150, 0.090, 0.702> ]
       }
       turbulence 0.040
       octaves 3
       scale     <0.2000, 0.2000, 1.0000>
     }
     normal {
       bumps 0.3000
       turbulence 0.200
     }
     finish {
       phong 0.100
     }

   }



//  $MRY$: 'Manga piedra'
#declare Manga_piedra = texture {
   pigment {
     image_map {
       gif "C:\MANGA.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     diffuse 0.500
     ambient 0.200
     phong 1.000
     phong_size 100.000
     metallic
   }

}



//  $MRY$: 'Negro'
#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     ambient 0.350
     phong 0.800
     reflection 0.200
     refraction 1
     specular 0.300
     roughness 0.0500
     metallic
   }

}



//  $MRY$: 'Rojo'
#declare Rojo = texture {
   pigment {
     color rgb<1.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.250
     phong 0.900
     phong_size 79.800
     reflection 0.100
     refraction 1
     specular 0.350
     roughness 0.0100
     metallic
   }

}



//  $MRY$: 'Gris'
#declare Gris = texture {
   pigment {
     color rgb<0.350, 0.350, 0.350>
   }
   finish {
     diffuse 0.500
     ambient 0.250
     phong 1.000
     phong_size 100.000
     reflection 0.300
     refraction 1
     specular 0.400
     roughness 0.0100
     metallic
   }

}

