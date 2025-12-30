#declare Gold_Metal2 = texture {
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

#declare Azul = texture {
   pigment {
     color rgb<0.000, 0.495, 1.000>
   }
   normal {
     waves 1.1000
     frequency 2.000
     phase 0.100
     turbulence 2.400
     octaves 9
     omega 2.100
     lambda 0.350
     scale     0.2000
   }
   finish {
     diffuse 0.500
     ambient 0.300
     ior 1.330
     specular 0.570
     roughness 0.3280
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



#declare Azul_delfin = texture {
   pigment {
     color rgb<0.000, 0.504, 1.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong 0.550
     phong_size 50.500
     specular 0.100
     roughness 0.900
   }

}
