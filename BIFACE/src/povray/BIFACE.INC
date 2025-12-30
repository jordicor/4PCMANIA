#declare Cristal_azul = texture {
   pigment {
     color rgb<0.000, 0.000, 1.000>
   }
   finish {
     ambient 0.500
     reflection 0.15
     refraction 1
     ior 1.510
     specular 0.300
     roughness 0.0500
   }

}

#declare Oro = texture {
   pigment {
     color rgb<0.850, 0.850, 0.100>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.150
     brilliance 5.000
     metallic
   }

}

#declare Cromado = texture {
   pigment {
     color rgb<0.659, 0.659, 0.659>
   }
   finish {
     diffuse 0.700
     ambient 0.400
     reflection 0.100
     specular 0.800
     roughness 0.1000
     brilliance 7.000
     metallic
   }

}

#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.350
     phong 0.900
     phong_size 70.900
     reflection 0.100
     specular 0.400
     roughness 0.0100
     metallic
   }

}

#declare Tierra = texture {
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
     specular 0.700
     refraction 1
     roughness 0.0200
   }

}

#declare Agua_azul = texture {
   pigment {
     color rgb<0.000, 0.000, 1.000>
   }
   normal {
     ripples 3.5000
     frequency 20.000
     turbulence 0.700
     octaves 8
     scale     0.0050
   }
   finish {
     ambient 0.700
     diffuse 0.700
     reflection 0.200
     ior 1.330
   }

}
