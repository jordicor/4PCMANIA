//  Persistance of Vision Raytracer V2.2
//  Texture include file for lightr.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Chrome_Metal1'
#declare Chrome_Metal1 =    texture { // Chrome_Metal1L1
     pigment {
       radial
       color_map {
         [ 0.000  color rgbf<0.656, 0.657, 0.663, 0.504> ]
         [ 1.000  color rgbf<0.349, 0.349, 0.349, 0.497> ]
       }
       rotate -90*x
     }
     finish {
       diffuse 0.700
       ambient 0.300
       reflection 0.150
       refraction 1
       specular 0.800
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
       reflection 0.150
       refraction 1
       specular 0.800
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



//  $MRY$: 'Carne'
#declare Carne = texture {
   pigment {
     color rgb<0.712, 0.504, 0.423>
   }
   finish {
     diffuse 0.400
     ambient 0.450
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}



//  $MRY$: 'Verde'
#declare Verde = texture {
   pigment {
     color rgb<0.000, 0.699, 0.000>
   }
   finish {
     ambient 0.550
     specular 0.100
     roughness 0.0500
   }

}



//  $MRY$: 'Tejanos'
#declare Tejanos = texture {
   pigment {
     color rgb<0.287, 0.314, 0.601>
   }
   finish {
     diffuse 0.400
     ambient 0.500
     phong_size 20.000
     specular 0.100
     roughness 0.0200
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
     specular 0.500
     roughness 0.0200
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



//  $MRY$: 'Carne2'
#declare Carne2 = texture {
   pigment {
     color rgb<0.820, 0.570, 0.460>
   }
   finish {
     diffuse 0.400
     ambient 0.450
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}



//  $MRY$: 'Marron1'
#declare Marron1 = texture {
   pigment {
     color rgb<0.450, 0.312, 0.250>
   }
   finish {
     diffuse 0.400
     ambient 0.350
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}



//  $MRY$: 'cambiar por militar'
#declare cambiar_por_militar = texture {
   pigment {
     color rgb<0.659, 0.659, 0.659>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 8.000
   }

}



//  $MRY$: 'Blue_Sky1'
#declare Blue_Sky1 = texture {
   pigment {
     agate
     agate_turb 0.3000
     color_map {
       [ 0.000  color rgb<0.303, 0.503, 0.296> ]
       [ 0.300  color rgb<0.360, 0.250, 0.200> ]
       [ 0.600  color rgb<0.013, 0.300, 0.000> ]
       [ 0.800  color rgb<0.360, 0.250, 0.200> ]
       [ 0.900  color rgb<0.184, 0.310, 0.184> ]
       [ 1.000  color rgb<0.360, 0.250, 0.200> ]
     }
   }
   finish {
     roughness 0.0500
   }

}



//  $MRY$: 'Textura'
#declare Textura = texture {
   pigment {
     color rgb<0.300, 0.300, 0.300>
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong_size 20.000
     specular 0.400
     roughness 0.0200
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
     phong 1.000
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}

