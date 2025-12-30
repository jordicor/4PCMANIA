#declare Piel_mars = texture {
   pigment {
     color rgb<0.601, 0.504, 0.451>
   }
   finish {
     diffuse 0.500
     ambient 0.450
     phong 0.300
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}


#declare Gris_oscuro = texture {
   pigment {
     color rgb<0.250, 0.250, 0.250>
   }
   finish {
     diffuse 0.700
     ambient 0.400
     reflection 0.100
     specular 0.450
     roughness 0.1000
     brilliance 0.999
   }

}

#declare Halo = texture {
   pigment { colour rgbt 1 }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 1.5
      colour_map {
         [ 0.0 color rgbt <0, 1, 0, 1.0> ]
         [ 0.5 color rgbt <0.3,0.5, 0, 0.0> ]
         [ 1.0 color rgbt <0, 1, 0.3, 1.0> ]

      }
      frequency 2
      samples 30
      scale 0.5
   }
}

#declare Halo1 = texture {
   pigment { colour rgbt 1 }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 2.5
      colour_map {
         [ 0.0 color rgbt <0.3, 1, 0, 1.0> ]
         [ 0.5 color rgbt <0, 1, 0, 0.0> ]
         [ 1.0 color rgbt <0, 1,0.2, 1.0> ]

      }
      frequency 2
      samples 20
      scale 0.5
   }
}

#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     ambient 0.350
     phong 0.800
     reflection 0.150
     refraction 1
     specular 0.400
     roughness 0.0500
     metallic
   }

}


#declare Rojo = texture {
   pigment {
     color rgb<1.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.250
     phong 0.900
     phong_size 79.800
     reflection 0.100
     refraction 1
     specular 0.350
     roughness 0.0100
     metallic
   }

}


#declare Gris = texture {
   pigment {
     color rgb<0.400, 0.400, 0.400>
   }
   finish {
     diffuse 0.450
     ambient 0.300
     phong 1.000
     phong_size 100.000
     reflection 0.300
     refraction 1
     specular 0.400
     roughness 0.0100
     metallic
   }

}


#declare Piel_morro = texture {
   pigment {
     color rgb<0.601, 0.699, 0.451>
   }
   finish {
     diffuse 0.500
     ambient 0.450
     phong 0.400
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}

#declare Color_boca = texture {
   pigment {
     color rgb<0.445, 0.698, 0.368>
   }
   finish {
     diffuse 0.500
     ambient 0.500
     phong 0.400
     phong_size 20.000
     specular 0.100
     roughness 0.0200
   }

}


#declare Verde = texture {
   pigment {
     color rgbf<0.000, 1.000, 0.000, 0.754>
   }
   finish {
     ambient 0.600
     specular 0.400
     roughness 0.0100
   }

}


#declare Blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.700
     ambient 0.700
     phong 0.500
     phong_size 40.200
     refraction 1
     specular 0.350
     roughness 0.0100
   }

}

#declare Muy_negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.200
     specular 0.400
     roughness 0.0100
   }

}
