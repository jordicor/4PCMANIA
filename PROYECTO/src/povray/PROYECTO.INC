//  Persistance of Vision Raytracer V2.2
//  Texture include file for proyecto.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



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



//  $MRY$: 'Blanco'
#declare Blanco = texture {
   pigment {
     color rgb<0.804, 1.000, 0.804>
   }
   finish {
     diffuse 0.750
     ambient 0.750
     phong_size 20.000
     roughness 0.0200
   }

}



//  $MRY$: 'Polished_Chro1'
#declare Polished_Chro1 = texture {
   pigment {
     color rgb<0.200, 0.200, 0.200>
   }
   finish {
     diffuse 0.700
     phong 0.800
     phong_size 120.000
     reflection 0.050
     roughness 0.0500
     brilliance 6.000
   }

}



//  $MRY$: 'Chrome_Metal1'
#declare Chrome_Metal1 =    texture { // Chrome_Metal1L1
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



//  $MRY$: 'Peel1'
#declare Peel1 =    texture { // Peel1L1
     pigment {
       gradient x
       color_map {
         [ 0.000  color rgbf<0.990, 0.000, 0.000, 0.698> ]
         [ 0.250  color rgbf<1.000, 0.402, 0.086, 0.698> ]
         [ 0.250  color rgbf<0.820, 0.820, 0.820, 0.546> ]
         [ 0.750  color rgbf<0.000, 0.000, 1.000, 1.000> ]
         [ 0.750  color rgbf<0.800, 0.800, 0.800, 0.601> ]
         [ 0.750  color rgbf<1.000, 1.000, 0.000, 0.703> ]
         [ 0.875  color rgbf<0.500, 1.000, 0.000, 0.703> ]
         [ 1.000  color rgbf<0.000, 1.000, 0.000, 0.703> ]
       }
     }
     normal {
       bumps 0.3000
       turbulence 0.500
       scale     2.0000
     }
     finish {
       diffuse 0.650
       ambient 0.500
       phong 0.750
       reflection 0.010
       refraction 1
       roughness 0.0500
       metallic
     }

   }

   texture { // Peel1L2
     pigment {
       image_map {
         gif "C:\MORAY\TEXTURA.GIF"
         map_type 5  // Toroidal
         filter 1, 0.500
         interpolate 2  // Bilinear (2)
       }
     }
     normal {
       bumps 0.3000
       turbulence 0.500
       scale     2.0000
     }
     finish {
       diffuse 0.650
       ambient 0.500
       phong 0.750
       reflection 0.010
       refraction 1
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
     ambient 0.200
     phong 1.000
     phong_size 20.000
     specular 0.250
     roughness 0.0200
     metallic
   }

}



//  $MRY$: 'Azul'
#declare Azul = texture {
   pigment {
     color rgb<0.000, 0.000, 1.000>
   }
   finish {
     ambient 0.200
     phong 1.000
     phong_size 20.000
     specular 0.250
     roughness 0.0200
     metallic
   }

}



//  $MRY$: 'Verde1'
#declare Verde1 = texture {
   pigment {
     color rgb<0.000, 1.000, 0.000>
   }
   finish {
     ambient 0.200
     phong 1.000
     phong_size 20.000
     specular 0.250
     roughness 0.0200
     metallic
   }

}



//  $MRY$: 'Amarillo'
#declare Amarillo = texture {
   pigment {
     color rgb<1.000, 1.000, 0.000>
   }
   finish {
     diffuse 0.550
     ambient 0.400
     phong 0.600
     phong_size 20.000
     reflection 0.100
     refraction 1
     specular 0.600
     roughness 0.0200
     metallic
   }

}


//  $MRY$: 'Para espejos'
#declare Para_espejos = texture {
   pigment {
     color rgbf<0.980, 0.980, 0.980, 0.450>
   }
   finish {
     diffuse 0.100
     phong 1.000
     phong_size 400.000
     reflection 0.950
     ior 1.450
     specular 0.800
     roughness 0.0003
   }

}



//  $MRY$: 'Amarillo1'
#declare Amarillo1 = texture {
   pigment {
     color rgb<1.000, 1.000, 0.000>
   }
   finish {
     diffuse 1.000
     ambient 1.000
     phong 1.000
     phong_size 100.000
     reflection 0.050
     refraction 1
     specular 1.000
     roughness 0.0200
     brilliance 20.000
     metallic
   }

}



//  $MRY$: 'Tubo'
#declare Tubo = texture {
   pigment {
     color rgbf<0.000, 1.000, 1.000, 0.698>
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong 0.300
     phong_size 20.000
     roughness 0.0200
   }

}



//  $MRY$: 'Negro1'
#declare Negro1 = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.200
     ambient 0.200
     phong_size 20.000
     roughness 0.0100
   }

}

