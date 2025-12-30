//  Persistance of Vision Raytracer V3.0
//  Texture include file for nachocar.mdl scene.
//
//  This file was generated for POV-Ray V3.0 by
//  MORAY.EXE V2.5a.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//        To make Moray not re-export the texture, change
//        the '$MRY$' to '$MRX$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'colour ingles'
#declare colour_ingles = texture {
   pigment {
     color rgb<1.000, 0.202, 0.231>
   }
   finish {
     diffuse 0.500
     ambient 0.450
     phong 0.400
     phong_size 15.000
     reflection 0.050
     specular 0.400
     roughness 0.0100
     metallic
   }

}



//  $MRY$: 'color huevo'
#declare color_huevo = texture {
   pigment {
     color rgb<0.000, 0.574, 0.397>
   }
   finish {
     diffuse 0.500
     ambient 0.600
     phong 0.100
     phong_size 1.000
     reflection 0.080
     specular 0.400
     roughness 0.0080
     metallic
   }

}



//  $MRY$: 'faros'
#declare faros = texture {
   pigment {
     color rgb<0.800, 0.800, 0.000>
   }
   finish {
     diffuse 0.500
     phong 0.570
     phong_size 36.800
     ior 1.510
     specular 0.300
     roughness 0.0100
   }

}



//  $MRY$: 'ruedas negras'
#declare ruedas_negras = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.400
     phong 1.000
     phong_size 100.000
     specular 0.450
     roughness 0.0100
   }

}



//  $MRY$: 'Gold_Metal1'
#declare Gold_Metal1 = texture {
   pigment {
     color rgb<0.850, 0.850, 0.100>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.250
     brilliance 6.000
     metallic
   }

}



//  $MRY$: 'Chrome_Textur1'
#declare Chrome_Textur1 = texture {
   pigment {
     color rgb<0.667, 0.667, 0.667>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'suelo'
#declare suelo = texture {
   pigment {
     agate
     color_map {
       [ 0.000  color rgb<0.187, 0.300, 0.202> ]
       [ 0.500  color rgb<0.368, 0.187, 0.000> ]
       [ 0.750  color rgb<0.300, 0.164, 0.000> ]
       [ 0.875  color rgb<0.356, 0.300, 0.000> ]
       [ 1.000  color rgb<0.000, 0.356, 0.000> ]
     }
   }
   finish {
     diffuse 0.650
     ambient 0.440
     specular 0.400
     roughness 0.0100
   }

}

