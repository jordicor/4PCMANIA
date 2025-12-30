//  Persistance of Vision Raytracer V2.2
//  Texture include file for fighter3.mdl scene.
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



//  $MRY$: 'Tejanos1'
#declare Tejanos1 = texture {
   pigment {
     spotted
     color_map {
       [ 0.000  color rgb<0.428, 0.496, 0.888> ]
       [ 1.000  color rgb<1.000, 1.000, 1.000> ]
     }
   }
   finish {
     diffuse 0.400
     ambient 0.500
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



//  $MRY$: 'Aluminio a lo dural'
#declare Aluminio_a_lo_dural = texture {
   pigment {
     color rgb<0.667, 0.667, 0.667>
   }
   finish {
     diffuse 0.650
     ambient 0.450
     phong 1.000
     phong_size 100.000
     reflection 0.150
     ior 0.900
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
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
     phong 0.700
     reflection 0.100
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'Suelo'
#declare Suelo = texture {
   pigment {
     image_map {
       gif "C:\MORAY\CMURO.GIF"
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}



//  $MRY$: 'Bocar'
#declare Bocar = texture {
   pigment {
     image_map {
       gif "C:\WINDOWS\BOCA.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     diffuse 0.400
     ambient 0.400
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}



//  $MRY$: 'Blue_Sky1'
#declare Blue_Sky1 = texture {
   pigment {
     bozo
     color_map {
       [ 0.000  color rgb<0.250, 0.250, 0.500> ]
       [ 0.500  color rgb<0.223, 0.223, 0.447> ]
       [ 0.600  color rgb<0.700, 0.700, 0.700> ]
       [ 1.000  color rgb<0.300, 0.300, 0.300> ]
     }
     turbulence 0.300
   }
   finish {
     roughness 0.0500
   }

}

