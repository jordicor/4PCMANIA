#declare DMFDarkOak1 =    texture { // DMFDarkOak1L1
     pigment {
       image_map {
         gif "C:\MADERA.GIF"
         once
         map_type 0  // Planar
         interpolate 2  // Bilinear (2)
       }
     }

   }

   texture { // DMFDarkOak1L2
     pigment {
       wood
       color_map {
         [ 0.000  color rgbf<0.600, 0.300, 0.180, 0.451> ]
         [ 0.100  color rgbf<0.600, 0.300, 0.180, 0.453> ]
         [ 0.900  color rgbf<0.300, 0.150, 0.090, 0.453> ]
         [ 1.000  color rgbf<0.300, 0.150, 0.090, 0.451> ]
       }
       turbulence 0.040
       octaves 3
       scale     <0.2000, 0.2000, 1.0000>
     }

   }

#declare Gris = texture {
   pigment {
     color rgb<0.397, 0.397, 0.397>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong 1.000
     phong_size 100.000
     reflection 0.100
     refraction 1
     specular 0.350
     roughness 0.0100
     metallic
   }

}

#declare negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.500
     phong 1.000
     phong_size 100.000
     reflection 0.100
     refraction 1
     specular 0.500
     roughness 0.0100
     metallic
   }

}


#declare Rojo = texture {
   pigment {
     color rgb<1.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.400
     phong 1.000
     phong_size 100.000
     reflection 0.130
     refraction 1
     specular 0.400
     roughness 0.0100
     metallic
   }

}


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
     refraction 1
     brilliance 6.000
     metallic
   }

}


#declare Chrome_Metal1 = texture {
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


#declare Blue_Sky3 = texture {
   pigment {
     agate
     color_map {
       [ 0.000  color rgb<0.000, 0.000, 1.000> ]
       [ 0.300  color rgb<0.000, 0.000, 1.000> ]
       [ 1.000  color rgb<1.000, 1.000, 1.000> ]
     }
     scale     <0.2000, 0.2000, 0.2000>
   }

}


#declare Chrome_Metal2 = texture {
   pigment {
     color rgb<0.503, 0.503, 0.503>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     phong 0.750
     phong_size 70.400
     reflection 0.150
     specular 0.500
     roughness 0.1000
     brilliance 8.000
   }

}

#declare Rojo1 = texture {
   pigment {
     color rgb<1.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.530
     ambient 0.530
     ior 2.470
     specular 0.300
     roughness 0.0100
   }

}
