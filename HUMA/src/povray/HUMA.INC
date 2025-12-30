//  Persistance of Vision Raytracer V2.2
//  Texture include file for huma.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Texture01'
#declare Texture01 = texture {
   pigment {
     color rgb<0.520, 0.396, 0.340>
   }
   finish {
     ambient 0.500
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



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

//  $MRY$: 'Jade1'
#declare Jade1 = texture {
   pigment {
     marble
     color_map {
       [ 0.000  color rgb<0.100, 0.600, 0.100> ]
       [ 0.800  color rgb<0.000, 0.300, 0.000> ]
       [ 0.800  color rgb<0.100, 0.600, 0.100> ]
       [ 1.000  color rgb<0.000, 0.200, 0.000> ]
     }
     turbulence 1.800
   }
   normal {
     bumps 2.0000
     turbulence 3.000
     octaves 9
     omega 1.300
     lambda 2.600
   }
   finish {
     ambient 0.500
     roughness 0.0500
   }

}



//  $MRY$: 'Bright_Blue_S1'
#declare Bright_Blue_S1 = texture {
   pigment {
     bozo
     color_map {
       [ 0.000  color rgb<0.500, 0.500, 1.000> ]
       [ 0.125  color rgb<0.680, 0.680, 1.000> ]
       [ 0.188  color rgb<0.580, 0.580, 1.000> ]
       [ 0.219  color rgb<0.740, 0.740, 0.740> ]
       [ 0.250  color rgb<0.500, 0.500, 1.000> ]
       [ 0.375  color rgb<0.574, 0.726, 1.000> ]
       [ 0.500  color rgb<0.500, 0.500, 1.000> ]
       [ 0.600  color rgb<1.000, 1.000, 1.000> ]
       [ 0.800  color rgb<0.750, 0.750, 0.750> ]
       [ 0.900  color rgb<0.725, 0.725, 0.725> ]
       [ 1.000  color rgb<0.500, 0.500, 0.500> ]
     }
     turbulence 0.560
     scale     <5.0000, 5.0000, 5.0000>
   }
   finish {
     ambient 0.400
     roughness 0.0500
   }

}



//  $MRY$: 'Texture03'
#declare Texture03 = texture {
   pigment {
     gradient z
     color_map {
       [ 0.000  color rgb<0.402, 0.324, 0.000> ]
       [ 0.100  color rgb<0.500, 0.500, 0.500> ]
       [ 1.000  color rgb<0.402, 0.324, 0.000> ]
     }
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Texture04'
#declare Texture04 = texture {
   pigment {
     color rgb<0.164, 0.451, 0.216>
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Chrome_Textur1'
#declare Chrome_Textur1 = texture {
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



//  $MRY$: 'Chrome_Metal1'
#declare Chrome_Metal1 = texture {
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



//  $MRY$: 'DMFLightOak1'
#declare DMFLightOak1 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.420, 0.260, 0.150> ]
       [ 0.100  color rgb<0.420, 0.260, 0.150> ]
       [ 0.900  color rgb<0.520, 0.370, 0.260> ]
       [ 1.000  color rgb<0.520, 0.370, 0.260> ]
     }
     turbulence 0.050
     scale     <0.2000, 0.2000, 1.0000>
   }
   finish {
     ambient 0.150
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



//  $MRY$: 'Blue_Sky3'
#declare Blue_Sky3 = texture {
   pigment {
     agate
     color_map {
       [ 0.000  color rgb<0.000, 0.000, 1.000> ]
       [ 0.300  color rgb<0.094, 0.094, 1.000> ]
       [ 1.000  color rgb<1.000, 1.000, 1.000> ]
     }
     scale     <0.7500, 0.7500, 0.7500>
   }
   finish {
     ambient 0.200
     roughness 0.0500
   }

}

