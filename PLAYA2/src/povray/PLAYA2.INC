#declare Arena = texture {
   pigment {
     color rgb<0.675, 0.440, 0.283>
   }
   normal {
     ripples 2.1750
     turbulence 0.300
     octaves 7
     omega 2.000
     lambda 0.500
     scale     0.1000
   }
   finish {
     diffuse 0.500
     ambient 0.350
     specular 0.050
     roughness 0.0100
   }

}

#declare Agua_clara = texture {
   pigment {
     color rgbf<0.300, 0.548, 1.000, 0.501>
   }
   normal {
     ripples 3.7500
     frequency 10.000
     turbulence 0.300
     octaves 7
     scale     0.3000
   }
   finish {
     ambient 0.400
     reflection 0.200
     refraction 1
     ior 1.330
     specular 0.300
     roughness 0.0590
   }

}

#declare Plantas = texture {
   pigment {
     color rgb<0.016, 0.520, 0.000>
   }
   normal {
     ripples 2.2000
     turbulence 0.400
     octaves 7
     omega 2.000
     lambda 0.500
     scale     0.1000
   }
   finish {
     diffuse 0.500
     ambient 0.290
   }

}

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
     specular 0.400
     roughness 0.0200
   }

}

#declare Texture04 = texture {
   pigment {
     gradient x
     color_map {
       [ 0.000  color rgb<0.174, 0.451, 0.216> ]
       [ 1.000  color rgb<0.465, 0.328, 0.187> ]
     }
   }
   finish {
     diffuse 0.400
     ambient 0.200
     specular 0.400
     roughness 0.0200
   }

}
