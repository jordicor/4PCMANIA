#declare Color_reja = texture {
   pigment {
     marble
     color_map {
       [ 0.000  color rgb<0.900, 0.900, 0.900> ]
       [ 0.800  color rgb<0.500, 0.500, 0.500> ]
       [ 1.000  color rgb<0.200, 0.200, 0.200> ]
     }
     turbulence 1.000
   }
   scale 0.1
}
