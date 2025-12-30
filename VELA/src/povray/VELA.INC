//  Persistance of Vision Raytracer V2.2
//  Texture include file for vela.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Carne2'
#declare Carne2 = texture {
   pigment {
     color rgb<0.820, 0.570, 0.460>
   }
   finish {
     diffuse 0.400
     ambient 0.400
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}



//  $MRY$: 'Negro1'
#declare Negro1 = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.400
     ambient 0.200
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



//  $MRY$: 'Carne3'
#declare Carne3 = texture {
   pigment {
     image_map {
       gif "C:\WINDOWS\OJOS1.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     ambient 0.400
     phong_size 20.000
     specular 0.100
     roughness 0.0200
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
       diffuse 0.630
       ambient 0.320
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
       roughness 0.0500
     }

   }



//  $MRY$: 'Brass_Texture1'
#declare Brass_Texture1 = texture {
   pigment {
     color rgb<0.710, 0.650, 0.260>
   }
   finish {
     diffuse 0.650
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.200
     roughness 0.0500
     brilliance 6.000
   }

}



//  $MRY$: 'Blanco'
#declare Blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.400
     ambient 0.250
     phong 1.000
     phong_size 66.800
     specular 1.000
     roughness 0.0200
   }

}



//  $MRY$: 'DMFLightOak1'
#declare DMFLightOak1 = texture {
   pigment {
     radial
     color_map {
       [ 0.000  color rgb<0.347, 0.210, 0.115> ]
       [ 0.100  color rgb<0.336, 0.199, 0.104> ]
       [ 1.000  color rgb<0.258, 0.191, 0.142> ]
     }
     turbulence 0.050
     scale     <0.2000, 0.2000, 1.0000>
     rotate -90*x
   }
   finish {
     diffuse 0.500
     ambient 0.200
     phong 0.200
     roughness 0.0500
   }

}



//  $MRY$: 'Cambiar por halo'
#declare Cambiar_por_halo = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Chrome_Metal1'
#declare Chrome_Metal1 = texture {
   pigment {
     color rgb<0.659, 0.659, 0.659>
   }
   finish {
     diffuse 0.700
     ambient 0.400
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'Texture01'
#declare Texture01 = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   normal {
     bumps 1.0000
     turbulence 3.000
     octaves 9
     omega 1.500
     scale     0.0100
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Chrome_Metal2'
#declare Chrome_Metal2 = texture {
   pigment {
     color rgb<0.659, 0.659, 0.659>
   }
   finish {
     diffuse 0.700
     ambient 0.400
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'DMFWood6'
#declare DMFWood6 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.300, 0.100, 0.050> ]
       [ 0.100  color rgb<0.300, 0.100, 0.050> ]
       [ 0.900  color rgb<0.250, 0.070, 0.038> ]
       [ 1.000  color rgb<0.250, 0.070, 0.038> ]
     }
     turbulence 0.050
     scale     <0.0750, 0.0750, 1.0000>
   }
   finish {
     ambient 0.150
     roughness 0.0500
   }

}



//  $MRY$: 'DMFWood4'
#declare DMFWood4 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.600, 0.300, 0.180> ]
       [ 0.100  color rgb<0.600, 0.300, 0.180> ]
       [ 0.900  color rgb<0.300, 0.150, 0.090> ]
       [ 1.000  color rgb<0.300, 0.150, 0.090> ]
     }
     turbulence 0.040
     octaves 3
     scale     <0.0500, 0.0500, 1.0000>
   }
   finish {
     roughness 0.0500
   }

}



//  $MRY$: 'Texture02'
#declare Texture02 = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 0.148>
   }
   finish {
     diffuse 0.400
     ambient 0.500
     phong_size 20.000
     reflection 0.020
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Apocalypse1'
#declare Apocalypse1 = texture {
   pigment {
     gradient z
     color_map {
       [ 0.000  color rgb<0.800, 0.000, 0.000> ]
       [ 0.400  color rgb<0.544, 0.000, 0.544> ]
       [ 0.600  color rgb<0.010, 0.010, 1.000> ]
       [ 1.000  color rgb<0.221, 0.557, 0.322> ]
     }
   }
   finish {
     roughness 0.0500
   }

}



//  $MRY$: 'DMFWood7'
#declare DMFWood7 = texture {
   pigment {
     agate
     agate_turb 0.0500
     color_map {
       [ 0.000  color rgb<0.300, 0.100, 0.050> ]
       [ 0.100  color rgb<0.300, 0.100, 0.050> ]
       [ 0.900  color rgb<0.250, 0.070, 0.038> ]
       [ 1.000  color rgb<0.250, 0.070, 0.038> ]
     }
     scale     <0.0750, 0.0750, 1.0000>
   }
   finish {
     diffuse 0.300
     ambient 0.150
     phong 0.500
     roughness 0.0500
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



//  $MRY$: 'Para espejos'
#declare Para_espejos = texture {
   pigment {
     color rgb<0.980, 0.980, 0.980>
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

