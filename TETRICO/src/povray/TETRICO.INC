//  Persistance of Vision Raytracer V2.2
//  Texture include file for tetrico.mdl scene.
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
     phong 0.100
     phong_size 20.000
     roughness 0.0200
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

