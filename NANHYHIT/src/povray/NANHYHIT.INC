#declare Metal = texture {
   pigment {
     color rgb<0.675, 0.675, 0.675>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     phong 0.240
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 7.201
   }

}

#declare Rojo = texture {
   pigment {
     color rgb<1.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.400
     phong 0.700
     phong_size 50.200
     specular 0.050
     roughness 0.0100
   }

}
