#declare Rojo = texture {
   pigment {
     color rgbf<1.000, 0.000, 0.000, 0.200>
   }
   finish {
     diffuse 0.500
     ambient 0.400
     phong 0.550
     phong_size 69.900
     reflection 0.100
     refraction 1
     specular 0.300
     roughness 0.0100
     metallic
   }

}



#declare Verde = texture {
   pigment {
     color rgb<0.000, 1.000, 0.000>
   }
   normal {
     bumps 1.3000
     turbulence 0.500
     octaves 7
     omega 2.000
     lambda 0.500
   }
   finish {
     diffuse 0.500
     ambient 0.250
     specular 0.150
     roughness 0.0100
   }

}


#declare AzulAmarillo = texture {
   pigment {
     gradient y
     color_map {
       [ 0.000  color rgb<1.000, 1.000, 0.000> ]
       [ 1.000  color rgb<0.000, 0.000, 1.000> ]
     }
   }
   finish {
     diffuse 0.500
     ambient 0.400
     phong 0.550
     phong_size 69.900
     reflection 0.100
     refraction 1
     specular 0.300
     roughness 0.0100
     metallic
   }

}


#declare Water = texture {
   pigment {
     color rgb<0.000, 0.000, 0.800>
   }
   normal {
     ripples 1.4500
     frequency 9.000
     turbulence 0.500
     octaves 9
     scale     0.2000
   }
   finish {
     ambient 0.350
     reflection 0.250
     refraction 1
     ior 1.330
     specular 0.300
     roughness 0.3500
   }

}

#declare Rosa = texture {
   pigment {
     color rgb<1.000, 0.000, 1.000>
   }
   normal {
     bumps 1.3000
     turbulence 0.500
     octaves 7
     omega 2.000
     lambda 0.500
   }
   finish {
     diffuse 0.500
     ambient 0.250
     specular 0.150
     roughness 0.0100
   }

}
