//  Persistance of Vision Raytracer V2.2
//  Texture include file for HABITA2.MDL scene.
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Blue_Agate1'
#declare Blue_Agate1 = texture {
   pigment {
     agate
     color_map {
       [ 0.000  color rgb<0.300, 0.300, 0.500> ]
       [ 0.500  color rgb<0.700, 0.000, 0.000> ]
       [ 0.550  color rgb<0.200, 0.200, 0.300> ]
       [ 0.600  color rgb<0.250, 0.250, 0.350> ]
       [ 0.700  color rgb<0.150, 0.150, 0.260> ]
       [ 0.800  color rgb<0.100, 0.100, 0.200> ]
       [ 0.900  color rgb<0.300, 0.300, 0.500> ]
       [ 1.000  color rgb<0.100, 0.100, 0.200> ]
     }
   }
   finish {
     ambient 0.800
     roughness 0.0500
   }

}



//  $MRY$: 'DMFWood4'
#declare DMFWood4 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.400, 0.133, 0.066> ]
       [ 0.100  color rgb<0.400, 0.133, 0.066> ]
       [ 0.900  color rgb<0.200, 0.065, 0.033> ]
       [ 1.000  color rgb<0.200, 0.065, 0.033> ]
     }
     turbulence 0.050
     octaves 2
     scale     <0.0500, 0.0500, 1.0000>
   }
   finish {
     ambient 0.350
     roughness 0.0500
   }

}



//  $MRY$: 'Candy_Cane1'
#declare Candy_Cane1 = texture {
   pigment {
     gradient x
     color_map {
       [ 0.000  color rgbf<0.000, 0.000, 1.000, 0.196> ]
       [ 0.250  color rgbf<0.000, 0.000, 1.000, 0.197> ]
       [ 0.250  color rgbf<0.500, 0.500, 1.000, 0.199> ]
       [ 0.250  color rgbf<1.000, 1.000, 1.000, 0.202> ]
       [ 0.750  color rgbf<1.000, 1.000, 1.000, 0.196> ]
       [ 0.750  color rgbf<0.500, 0.500, 1.000, 0.199> ]
       [ 0.750  color rgbf<0.000, 0.000, 1.000, 0.203> ]
       [ 1.000  color rgbf<0.000, 0.000, 1.000, 0.196> ]
     }
   }
   finish {
     ambient 0.500
     refraction 1
     roughness 0.0500
   }

}



//  $MRY$: 'Carne'
#declare Carne = texture {
   pigment {
     color rgb<0.712, 0.504, 0.423>
   }
   finish {
     ambient 0.600
     phong_size 20.000
     specular 0.300
     roughness 0.0200
   }

}



//  $MRY$: 'Negro'
#declare Negro = texture {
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



//  $MRY$: 'Blanco'
#declare Blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.400
     ambient 0.250
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'para Boca'
#declare para_Boca = texture {
   pigment {
     color rgb<0.611, 0.228, 0.083>
   }
   finish {
     diffuse 0.400
     ambient 0.250
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Cherry_Wood1'
#declare Cherry_Wood1 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.666, 0.312, 0.200> ]
       [ 0.800  color rgb<0.666, 0.312, 0.200> ]
       [ 0.800  color rgb<0.400, 0.133, 0.066> ]
       [ 1.000  color rgb<0.200, 0.065, 0.033> ]
     }
     turbulence 0.300
   }
   finish {
     ambient 0.500
     roughness 0.0500
   }

}



//  $MRY$: 'Amarillo'
#declare Amarillo = texture {
   pigment {
     color rgb<0.743, 0.743, 0.247>
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Candy_Cane2'
#declare Candy_Cane2 = texture {
   pigment {
     gradient z
     color_map {
       [ 0.000  color rgb<0.000, 0.000, 1.000> ]
       [ 0.250  color rgb<0.000, 0.000, 1.000> ]
       [ 0.250  color rgb<0.500, 0.500, 1.000> ]
       [ 0.250  color rgb<1.000, 1.000, 1.000> ]
       [ 0.750  color rgb<1.000, 1.000, 1.000> ]
       [ 0.750  color rgb<0.500, 0.500, 1.000> ]
       [ 0.750  color rgb<0.000, 0.000, 1.000> ]
       [ 1.000  color rgb<0.000, 0.000, 1.000> ]
     }
   }
   finish {
     ambient 0.500
     roughness 0.0500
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
     ambient 0.400
     roughness 0.0500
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



//  $MRY$: 'DMFWood2'
#declare DMFWood2 = texture {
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
     ambient 0.200
     roughness 0.0500
   }

}



//  $MRY$: 'DMFWood3'
#declare DMFWood3 = texture {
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
     ambient 0.200
     roughness 0.0500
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



//  $MRY$: 'Glass4'
#declare Glass4 = texture {
   pigment {
     color rgbf<0.980, 0.980, 0.980, 0.900>
   }
   finish {
     diffuse 0.100
     phong 1.000
     phong_size 400.000
     reflection 0.100
     ior 1.450
     specular 0.800
     roughness 0.0003
   }

}



//  $MRY$: 'Water1'
#declare Water1 = texture {
   pigment {
     color rgbf<0.000, 1.000, 1.000, 0.900>
   }
   normal {
     ripples 0.7500
     frequency 10.000
   }
   finish {
     reflection 0.300
     ior 1.330
     specular 1.000
     roughness 0.0500
   }

}



//  $MRY$: 'White_Marble1'
#declare White_Marble1 = texture {
   pigment {
     marble
     color_map {
       [ 0.000  color rgb<0.900, 0.900, 0.900> ]
       [ 0.400  color rgb<0.800, 0.700, 0.503> ]
       [ 0.600  color rgb<0.600, 0.507, 0.600> ]
       [ 0.700  color rgb<0.550, 0.503, 0.550> ]
       [ 0.800  color rgb<0.500, 0.500, 0.500> ]
       [ 0.900  color rgb<0.350, 0.350, 0.504> ]
       [ 0.950  color rgb<0.275, 0.275, 0.275> ]
       [ 1.000  color rgb<0.200, 0.200, 0.200> ]
     }
     turbulence 1.000
     scale     <0.0900, 0.0900, 0.0900>
   }
   finish {
     ambient 0.450
     reflection 0.350
     roughness 0.0500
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



//  $MRY$: 'Carne1'
#declare Carne1 = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\HABITA2.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     ambient 0.400
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}

