#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong 0.700
     phong_size 69.900
     specular 0.400
     roughness 0.0200
   }

}

#declare Blanco = texture {
   pigment {
     color rgb<0.804, 1.000, 0.804>
   }
   finish {
     diffuse 0.450
     ambient 0.270
     phong 0.570
     phong_size 28.300
     metallic
   }

}

#declare Gris = texture {
   pigment {
     color rgb<0.350, 0.350, 0.350>
   }
   normal {
     bumps 0.8000
     turbulence 0.700
     octaves 7
   }
   finish {
     diffuse 0.700
     ambient 0.400
     phong 1.000
     phong_size 120.000
     reflection 0.020
     specular 0.200
     roughness 0.0500
     brilliance 2.748
     metallic
   }

}

#declare Negro_componentes = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.200
     ambient 0.200
     phong 0.200
     phong_size 20.000
     reflection 0.050
     specular 0.100
     roughness 0.0100
     metallic
   }

}

#declare Medio_Gris = texture {
   pigment {
     color rgb<0.500, 0.500, 0.500>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     phong 0.200
     reflection 0.050
     specular 0.300
     roughness 0.1000
     brilliance 1.199
     metallic
   }

}

#declare Bombilla_verde = texture {
   pigment {
     color rgb<0.000, 1.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     reflection 0.050
     ior 1.510
     specular 0.300
     roughness 0.0100
     brilliance 1.399
   }

}

#declare Bombilla_amarilla = texture {
   pigment {
     color rgb<1.000, 1.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     reflection 0.050
     ior 1.510
     specular 0.300
     roughness 0.0100
     brilliance 1.398
   }

}

#declare Bombilla_roja = texture {
   pigment {
     color rgb<1.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     reflection 0.050
     ior 1.510
     specular 0.300
     roughness 0.0100
     brilliance 1.399
   }

}

#declare Bombilla_azul = texture {
   pigment {
     color rgb<0.000, 0.000, 1.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     reflection 0.050
     ior 1.510
     specular 0.300
     roughness 0.0100
     brilliance 1.404
   }

}

#declare Bombilla_morada = texture {
   pigment {
     color rgb<1.000, 0.000, 1.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     reflection 0.050
     ior 1.510
     specular 0.300
     roughness 0.0100
     brilliance 1.400
   }

}

#declare Bombilla_blanca = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     reflection 0.050
     ior 1.510
     specular 0.300
     roughness 0.0100
     brilliance 1.399
   }

}

#declare Transcristal = texture {
   pigment {
     color rgbf<0.504, 0.504, 0.980, 0.300>
   }
   finish {
     diffuse 0.150
     ambient 0.150
     phong 1.000
     phong_size 400.000
     reflection 0.100
     ior 1.450
     specular 0.800
     roughness 0.0003
   }

}

#declare Metal_cromado = texture {
   pigment {
     color rgb<0.705, 0.705, 0.705>
   }
   finish {
     diffuse 0.700
     ambient 0.500
     reflection 0.150
     specular 0.750
     roughness 0.1000
     brilliance 5.497
     metallic
   }

}

#declare Color_Generador_ = texture {
   pigment {
     color rgb<0.725, 0.500, 0.275>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong 0.700
     phong_size 69.900
     specular 0.400
     roughness 0.0200
   }

}

#declare Reluce = texture {
   pigment {
     color rgb<0.850, 0.850, 0.100>
   }
   finish {
     diffuse 0.700
     ambient 0.250
     phong 0.750
     phong_size 80.000
     reflection 0.250
     specular 0.050
     roughness 0.0500
     brilliance 7.001
     metallic
   }

}
