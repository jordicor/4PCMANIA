//  Persistance of Vision Raytracer V3.0
//  Texture include file for mecha2.mdl scene.
//
//  This file was generated for POV-Ray V3.0 by
//  MORAY.EXE V2.5a.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//        To make Moray not re-export the texture, change
//        the '$MRY$' to '$MRX$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Cromado arma'
#declare Cromado_arma = texture {
   pigment {
     color rgb<0.698, 0.698, 0.698>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     phong 0.300
     reflection 0.100
     refraction 1
     specular 0.450
     roughness 0.1000
     brilliance 3.448
     metallic
   }

}



//  $MRY$: 'Cristal visera'
#declare Cristal_visera = texture {
   pigment {
     color rgbf<0.000, 0.000, 0.000, 0.052>
   }
   finish {
     diffuse 0.270
     ambient 0.250
     phong 0.300
     phong_size 60.000
     reflection 0.200
     refraction 1
     ior 1.500
   }

}



//  $MRY$: 'Rojo'
#declare Rojo = texture {
   pigment {
     color rgb<0.694, 0.000, 0.000>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     phong 0.150
     reflection 0.150
     specular 0.700
     roughness 0.1000
     brilliance 7.000
     metallic
   }

}



//  $MRY$: 'Cromado oscuro'
#declare Cromado_oscuro = texture {
   pigment {
     color rgb<0.400, 0.400, 0.400>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 7.000
     metallic
   }

}



//  $MRY$: 'Cromado'
#declare Cromado = texture {
   pigment {
     color rgb<0.602, 0.602, 0.602>
   }
   finish {
     diffuse 0.700
     ambient 0.400
     phong 0.250
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 7.000
     metallic
   }

}



//  $MRY$: 'Negro'
#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.500
     phong 0.300
     phong_size 40.200
     reflection 0.030
     specular 0.300
     roughness 0.0100
     metallic
   }

}



//  $MRY$: 'Blanco'
#declare Blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.500
     ambient 0.200
     phong 0.200
     phong_size 30.000
     reflection 0.050
     specular 0.200
     roughness 0.0100
     metallic
   }

}



//  $MRY$: 'Arena'
#declare Arena = texture {
   pigment {
     color rgb<0.465, 0.303, 0.195>
   }
   normal {
     ripples 2.0000
     turbulence 0.300
     octaves 7
     omega 2.000
     lambda 0.500
     scale     0.5000
   }
   finish {
     diffuse 0.500
     ambient 0.350
     specular 0.400
     roughness 0.0100
   }

}



//  $MRY$: 'Agua clara'
#declare Agua_clara = texture {
   pigment {
     color rgbf<0.300, 0.548, 1.000, 0.698>
   }
   normal {
     ripples 0.7500
     frequency 10.000
     turbulence 0.300
     octaves 7
   }
   finish {
     ambient 0.350
     reflection 0.150
     ior 1.330
   }

}



//  $MRY$: 'Agua oscura'
#declare Agua_oscura = texture {
   pigment {
     color rgbf<0.184, 0.310, 0.397, 0.101>
   }
   normal {
     ripples 0.7500
     frequency 10.000
     turbulence 0.300
     octaves 7
   }
   finish {
     ambient 0.300
     reflection 0.010
     ior 1.330
   }

}



//  $MRY$: 'Amarillo'
#declare Amarillo = texture {
   pigment {
     color rgb<1.000, 1.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.450
     reflection 0.050
     refraction 1
     specular 0.400
     roughness 0.0100
   }

}



//  $MRY$: 'Verde'
#declare Verde = texture {
   pigment {
     color rgb<0.000, 1.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.450
     reflection 0.050
     refraction 1
     specular 0.400
     roughness 0.0100
   }

}

