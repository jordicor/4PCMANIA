#declare White_Marble2 = texture {
   pigment {
     marble
     color_map {
       [ 0.000  color rgb<0.900, 0.900, 0.900> ]
       [ 0.800  color rgb<0.500, 0.500, 0.500> ]
       [ 1.000  color rgb<0.402, 0.398, 0.398> ]
     }
     turbulence 1.000
   }
   finish {
     ambient 0.250
     phong 1.000
     reflection 0.070
   }

}

#declare Cristal_blanco = texture {
   pigment {
     color rgbf<0.904, 0.904, 0.904, 0.150>
   }
   finish {
     diffuse 0.150
     ambient 0.200
     phong 1.000
     phong_size 400.000
     reflection 0.150
     refraction 1
     ior 1.450
     specular 0.590
     roughness 0.0003
   }

}

#declare Blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.400
     ambient 0.420
     phong 1.000
     phong_size 66.800
     specular 1.000
     roughness 0.0200
   }

}

#declare granito = texture {
   pigment {
     granite
     color_map {
       [ 0.000  color rgb<0.698, 0.342, 0.342> ]
       [ 0.375  color rgb<0.821, 0.627, 0.614> ]
       [ 0.750  color rgb<0.945, 0.911, 0.885> ]
       [ 0.875  color rgb<0.869, 0.615, 0.739> ]
       [ 1.000  color rgb<0.930, 0.888, 0.833> ]
     }
   }
   finish {
     diffuse 0.630
     ambient 0.440
     specular 0.400
     roughness 0.0200
   }

}

#declare granito1 = texture {
   pigment {
     granite
     color_map {
       [ 0.000  color rgb<0.000, 0.000, 0.000> ]
       [ 0.500  color rgb<0.808, 0.808, 0.808> ]
       [ 0.750  color rgb<0.272, 0.272, 0.272> ]
       [ 1.000  color rgb<1.000, 1.000, 1.000> ]
     }
   }
   finish {
     diffuse 0.400
     ambient 0.270
     specular 0.400
     roughness 0.0200
   }

}

#declare Pared_del_bar = texture {
   pigment {
     bozo
     color_map {
       [ 0.000  color rgb<0.000, 0.000, 1.000> ]
       [ 0.500  color rgb<0.000, 0.443, 0.725> ]
       [ 1.000  color rgb<0.000, 0.384, 0.451> ]
     }
   }
   finish {
     diffuse 0.300
     ambient 0.310
     phong 0.670
     phong_size 58.300
     reflection 0.150
     specular 0.210
     roughness 0.0150
   }

}

#declare Parte_blanca_de_pared = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   normal {
     bumps 1.0000
     turbulence 3.000
     octaves 9
     omega 1.500
     scale     0.4500
   }
   finish {
     diffuse 0.670
     ambient 0.500
     specular 0.100
     roughness 0.0100
   }

}

#declare poner_algun_glass_azulado = texture {
   pigment {
     color rgb<0.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.150
     ambient 0.200
     reflection 0.100
     ior 1.710
   }

}

#declare Color_grey_y_metal = texture {
   pigment {
     color rgb<0.670, 0.670, 0.670>
   }
   finish {
     ambient 0.300
     phong 0.300
     phong_size 20.000
     reflection 0.170
     specular 0.750
     roughness 0.0900
     brilliance 5.497
     metallic
   }

}

#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.400
     ambient 0.400
     phong 1.000
     phong_size 59.600
     specular 0.450
     roughness 0.0200
   }

}

#declare Negro1 = texture {
   pigment {
     color rgb<0.230, 0.230, 0.230>
   }
   finish {
     diffuse 0.410
     ambient 0.400
     phong 1.000
     phong_size 100.000
     reflection 0.050
     specular 0.450
     roughness 0.0200
     metallic
   }

}

#declare mirror = texture {
   pigment {
     color rgb<0.505, 0.505, 0.505>
   }
   finish {
     diffuse 0.000
     ambient 0.000
     reflection 1.000
   }

}

#declare Gold_Metal1 = texture {
   pigment {
     color rgb<0.848, 0.848, 0.102>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.050
     brilliance 6.000
     metallic
   }

}

#declare Gold_Metal2 = texture {
   pigment {
     color rgb<0.848, 0.848, 0.102>
   }
   finish {
     diffuse 0.700
     ambient 0.350
     phong 0.750
     phong_size 80.000
     reflection 0.080
     brilliance 6.000
     metallic
   }

}

#declare Cristal_blanco_con_filtro = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 0.587>
   }
   finish {
     diffuse 0.150
     ambient 0.150
     phong 0.120
     reflection 0.100
     refraction 1
     ior 1.500
     specular 0.500
     roughness 0.0100
   }

}

#declare transparente = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.000
     ambient 0.000
     specular 0.400
     roughness 0.0100
   }

}

#declare Color_grey_y_2 = texture {
   pigment {
     color rgb<0.700, 0.700, 0.700>
   }
   finish {
     diffuse 0.400
     ambient 0.200
     specular 0.400
     roughness 0.0200
     metallic
   }

}

#declare Marron = texture {
   pigment {
     color rgb<0.671, 0.409, 0.148>
   }
   finish {
     diffuse 0.500
     ambient 0.200
     specular 0.400
     roughness 0.0100
   }

}

#declare DMFWood3 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.520, 0.370, 0.260> ]
       [ 0.100  color rgb<0.520, 0.370, 0.260> ]
       [ 0.900  color rgb<0.420, 0.260, 0.150> ]
       [ 1.000  color rgb<0.420, 0.260, 0.150> ]
     }
     turbulence 0.030
     octaves 4
     scale     <0.0500, 0.0500, 1.0000>
   }

}

#declare Verde = texture {
   pigment {
     color rgb<0.000, 1.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.400
     specular 0.400
     roughness 0.0100
   }

}

#declare Chrome_Textur1 = texture {
   pigment {
     color rgb<0.667, 0.667, 0.667>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     reflection 0.150
     specular 0.700
     roughness 0.1000
     brilliance 3.800
   }

}

#declare Plastico = texture {
   pigment {
     color rgb<0.770, 0.770, 0.770>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong 0.700
     phong_size 30.400
     specular 0.400
     roughness 0.0100
   }

}

#declare Blanco_de_luz = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 0.698>
   }
   finish {
     diffuse 1.000
     ambient 1.000
     phong 0.300
     phong_size 19.600
     reflection 0.050
     refraction 1
     ior 1.510
     specular 0.150
     roughness 0.0100
     brilliance 1.999
   }

}

#declare Banyado_en_oro = texture {
   pigment {
     color rgb<0.850, 0.850, 0.100>
   }
   finish {
     ambient 0.200
     phong 0.750
     phong_size 80.000
     brilliance 1.998
   }

}

#declare Cristal_blanco_con_mas_filtro = texture {
   pigment {
     color rgbf<1.000, 1.000, 1.000, 0.700>
   }
   finish {
     diffuse 0.100
     phong 0.150
     reflection 0.100
     refraction 1
     ior 1.500
     specular 1.000
     roughness 0.0010
   }

}

#declare negro_flojo = texture {
   pigment {
     color rgb<0.250, 0.250, 0.250>
   }
   finish {
     diffuse 0.500
     ambient 0.250
     phong 0.590
     phong_size 50.500
     specular 0.400
     roughness 0.0100
   }

}

#declare Blanco_pastel = texture {
   pigment {
     color rgb<0.888, 0.833, 0.753>
   }
   finish {
     diffuse 0.500
     ambient 0.350
     phong 0.700
     phong_size 54.900
     specular 0.300
     roughness 0.0100
   }

}

#declare negro_fuerte = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.400
     phong 0.690
     phong_size 71.500
     reflection 0.050
     specular 0.550
     roughness 0.0100
   }

}
#declare gris = texture {
   pigment {
     color rgb<0.505, 0.505, 0.505>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong 0.450
     phong_size 50.500
     specular 0.400
     roughness 0.0100
   }

}
#declare boton_naranja = texture {
   pigment {
     color rgb<1.000, 0.503, 0.000>
   }
   finish {
     diffuse 0.450
     ambient 0.200
     phong 0.440
     phong_size 50.500
     specular 0.400
     roughness 0.0100
   }

}
#declare Amarillo = texture {
   pigment {
     color rgb<1.000, 1.000, 0.000>
   }
   finish {
     diffuse 0.450
     ambient 0.200
     phong 0.440
     phong_size 50.500
     specular 0.400
     roughness 0.0100
   }

}

#declare Azul = texture {
   pigment {
     color rgb<0.000, 0.000, 1.000>
   }
   finish {
     diffuse 0.450
     ambient 0.200
     phong 0.440
     phong_size 50.500
     specular 0.400
     roughness 0.0100
   }

}
#declare publicidad_heineken = texture {
   pigment {
     image_map {
       gif "C:\MORAY\GREEN.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     diffuse 1.000
     ambient 1.000
   }

}
#declare Gold_Texture1 = texture {
   pigment {
     color rgb<0.850, 0.850, 0.100>
   }
   finish {
     diffuse 0.590
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.100
     brilliance 1.204
   }

}
#declare San_Pancracio = texture {
   pigment {
     image_map {
       gif "C:\MORAY\SPCRACIO.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     diffuse 1.000
     ambient 1.000
   }

}
#declare Agua = texture {
   pigment {
     color rgbf<0.103, 0.501, 1.000, 0.753>
   }
   normal {
     ripples 0.7500
     frequency 10.000
     turbulence 0.050
   }
   finish {
     ambient 0.200
     reflection 0.250
     ior 1.330
     specular 0.100
     roughness 0.1150
   }

}
#declare verde_perejil = texture {
   pigment {
     color rgb<0.000, 0.804, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.250
   }

}

#declare Azul_metalico = texture {
   pigment {
     color rgb<0.000, 0.101, 0.702>
   }
   finish {
     diffuse 0.500
     ambient 0.200
     specular 0.270
     roughness 0.0100
     metallic
   }

}
#declare Chrome_Textur2 = texture {
   pigment {
     color rgb<0.667, 0.667, 0.667>
   }
   finish {
     diffuse 0.500
     ambient 0.250
     reflection 0.100
     specular 0.350
     roughness 0.1000
     brilliance 1.249
     metallic
   }

}
#declare Rojo = texture {
   pigment {
     color rgb<1.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong 0.310
     phong_size 31.700
     specular 0.200
     roughness 0.0100
   }

}
#declare Cristal_Verde = texture {
   pigment {
     color rgbf<0.320, 0.384, 0.020, 1.000>
   }
   finish {
     diffuse 0.300
     ambient 0.150
     phong 0.200
     reflection 0.200
     refraction 1
     ior 1.510
     specular 0.900
   }

}
#declare Cristal_negro = texture {
   pigment {
     color rgbf<0.203, 0.203, 0.203, 0.196>
   }
   finish {
     diffuse 0.150
     ambient 0.150
     phong 0.750
     phong_size 74.800
     reflection 0.150
     refraction 1
     ior 1.450
     specular 0.800
     roughness 0.0050
   }

}
#declare Dorado_cafe = texture {
   pigment {
     color rgb<0.850, 0.850, 0.100>
   }
   finish {
     diffuse 0.700
     ambient 0.200
     phong 0.750
     phong_size 80.000
     reflection 0.150
     brilliance 1.703
     metallic
   }

}
#declare Cafe = texture {
   pigment {
     color rgb<0.360, 0.250, 0.200>
   }
   normal {
     bumps 0.7000
     turbulence 0.550
     octaves 9
     omega 0.700
     lambda 2.900
     scale     0.8000
   }
   finish {
     diffuse 0.560
     ambient 0.250
     phong 0.300
     phong_size 24.800
     specular 0.030
     roughness 0.0600
     brilliance 1.004
     metallic
   }

}
#declare Plastico_cafe = texture {
   pigment {
     color rgbf<0.980, 0.980, 0.980, 0.753>
   }
   finish {
     diffuse 0.100
     phong 1.000
     phong_size 400.000
     reflection 0.040
     ior 1.450
     specular 0.800
     roughness 0.0003
   }

}
#declare Negro_cafe = texture {
   pigment {
     color rgb<0.100, 0.100, 0.100>
   }
   finish {
     ambient 0.400
     phong 0.750
     phong_size 45.300
     specular 0.600
     roughness 0.0100
   }

}
#declare Cristal_amarillo = texture {
   pigment {
     color rgbf<0.753, 0.753, 0.068, 0.150>
   }
   finish {
     diffuse 0.300
     ambient 0.250
     phong 0.850
     phong_size 55.300
     reflection 0.070
     refraction 1
     ior 1.450
     specular 0.440
     roughness 0.0003
   }

}
