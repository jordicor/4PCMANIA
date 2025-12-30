#declare Blanco = texture {
   pigment {
     granite
     color_map {
       [ 0.000  color rgbf<0.390, 0.200, 0.000, 0.7> ]
       [ 0.500  color rgbf<1.000, 1.000, 1.000, 0.8> ]
       [ 1.000  color rgbf<1.000, 1.000, 1.000, 0.8> ]
     }
   }
   normal {
     bumps 1.5000
     turbulence 0.900
     octaves 9
     omega 2.800
     lambda 1.000
   }
   finish {
     diffuse 0.450
     ambient 0.300
     phong 1.000
     phong_size 70.000
     specular 0.900
     roughness 0.3000
   }

}
