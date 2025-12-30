//  Persistance of Vision Raytracer V2.2
//  Texture include file for PIEDRAS.MDL scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Yellow_Pine1'
#declare Yellow_Pine1 =    texture { // Yellow_Pine1L1
     pigment {
       granite
       color_map {
         [ 0.000  color rgb<0.876, 0.840, 0.346> ]
         [ 0.222  color rgb<0.885, 0.852, 0.395> ]
         [ 0.342  color rgb<0.530, 0.341, 0.110> ]
         [ 0.343  color rgb<0.978, 0.810, 0.190> ]
         [ 0.709  color rgb<0.978, 0.784, 0.190> ]
         [ 0.821  color rgb<0.576, 0.320, 0.024> ]
         [ 1.000  color rgb<0.845, 0.690, 0.214> ]
       }
       turbulence 0.020
       scale     <0.1000, 0.1000, 0.1000>
       translate <10.0000, 0.0000, 0.0000>
     }
     normal {
       bumps 2.0000
       turbulence 2.000
       octaves 9
       omega 1.000
     }
     finish {
       ambient 0.550
       roughness 0.0500
     }

   }



//  $MRY$: 'White_Marble1'
#declare White_Marble1 = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 0.503>
   }
   finish {
     diffuse 0.700
     ambient 0.700
     reflection 0.010
     ior 1.499
     roughness 0.0500
     brilliance 2.598
   }

}



//  $MRY$: 'Chrome_Textur1'
#declare Chrome_Textur1 = texture {
   pigment {
     color rgb<0.659, 0.659, 0.659>
   }
   finish {
     diffuse 0.700
     ambient 0.650
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}

