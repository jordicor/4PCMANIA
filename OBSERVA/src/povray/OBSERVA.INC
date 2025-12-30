//  Persistance of Vision Raytracer V2.2
//  Texture include file for observa.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Chrome_Metal1'
#declare Chrome_Metal1 =    texture { // Chrome_Metal1L1
     pigment {
       radial
       color_map {
         [ 0.000  color rgbf<0.666, 0.666, 0.671, 0.504> ]
         [ 0.500  color rgbf<0.507, 0.507, 0.510, 0.501> ]
         [ 1.000  color rgbf<0.349, 0.349, 0.349, 0.497> ]
       }
       rotate -90*x
     }
     finish {
       diffuse 0.700
       ambient 0.300
       phong 1.000
       phong_size 100.000
       reflection 0.100
       refraction 1
       specular 0.750
       roughness 0.1000
       brilliance 8.000
       metallic
     }

   }

   texture { // Chrome_Metal1L2
     pigment {
       image_map {
         gif "C:\MORAY\TEXTURA2.GIF"
         map_type 5  // Toroidal
         filter 1, 0.500
         interpolate 2  // Bilinear (2)
       }
       scale     <0.5000, 0.5000, 0.5000>
     }
     finish {
       diffuse 0.700
       ambient 0.300
       phong 1.000
       phong_size 100.000
       reflection 0.100
       specular 0.750
       roughness 0.1000
       brilliance 8.000
       metallic
     }

   }



//  $MRY$: 'Chrome_Metal2'
#declare Chrome_Metal2 = texture {
   pigment {
     image_map {
       gif "C:\MORAY\TEXTURA2.GIF"
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
     scale     <0.2000, 0.2000, 0.2000>
   }
   finish {
     diffuse 0.450
     ambient 0.300
     phong 1.000
     phong_size 90.200
     reflection 0.050
     specular 0.750
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}


//  $MRY$: 'Tierra textura'
#declare Tierra_textura = texture {
   pigment {
     image_map {
       gif "C:\MORAY\TIERRA.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
     scale     <3.0000, 3.0000, 3.0000>
   }
   finish {
     ambient 0.500
     phong 1.000
     phong_size 20.000
     roughness 0.0200
   }

}


//  $MRY$: 'Negro'
#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong_size 20.000
     reflection 0.020
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Blanco'
#declare Blanco = texture {
   pigment {
     color rgb<0.804, 1.000, 0.804>
   }
   finish {
     diffuse 0.750
     ambient 0.750
     phong_size 20.000
     roughness 0.0200
   }

}



//  $MRY$: 'Polished_Chro1'
#declare Polished_Chro1 = texture {
   pigment {
     color rgb<0.300, 0.300, 0.300>
   }
   finish {
     diffuse 0.700
     phong 1.000
     phong_size 120.000
     reflection 0.070
     roughness 0.0500
     brilliance 6.000
     metallic
   }

}



//  $MRY$: 'Negro1'
#declare Negro1 = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.200
     ambient 0.200
     phong_size 20.000
     roughness 0.0100
   }

}

//  $MRY$: 'Blue'
#declare Blue = texture {
   pigment {
     color rgbf<0.000, 1.000, 1.000, 0.753>
   }
   finish {
     diffuse 0.400
     ambient 0.400
     phong 1.000
     phong_size 100.000
     reflection 0.150
     roughness 0.0200
   }

}

//  $MRY$: 'Negro2'
#declare Negro2 = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.500
     ambient 0.300
     phong_size 20.000
     reflection 0.020
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Blanco1'
#declare Blanco1 = texture {
   pigment {
     color rgb<0.804, 1.000, 0.804>
   }
   finish {
     diffuse 0.750
     ambient 0.750
     phong_size 20.000
     roughness 0.0200
   }

}



//  $MRY$: 'Polished_Chro2'
#declare Polished_Chro2 = texture {
   pigment {
     color rgb<0.300, 0.300, 0.300>
   }
   finish {
     diffuse 0.700
     phong 1.000
     phong_size 120.000
     reflection 0.070
     roughness 0.0500
     brilliance 6.000
     metallic
   }

}



//  $MRY$: 'Negro3'
#declare Negro3 = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.200
     ambient 0.200
     phong_size 20.000
     roughness 0.0100
   }

}

//  $MRY$: 'Halo'
#declare Halo = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      colour_map {
         [ 0 color rgbt <0, 0.5, 1, 1> ]
         [ 1 color rgbt <1, 1, 1, 0.5> ]
      }
      samples 10
   }
}

//  $MRY$: 'Halo2'
#declare Halo2 = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      colour_map {
         [ 0 color rgbt <0, 0.5, 1, 0.6> ]
         [ 1 color rgbt <1, 1, 1, 0.3> ]
      }
      samples 10
      scale 0.2
   }
}

//  $MRY$: 'Halo_nebulosa'
#declare Halo_nebulosa = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 1
      colour_map {
         [ 0 color rgbt <1, 0, 0, 1> ]
         [ 1 color rgbt <1, 1, 0, -1> ]
      }
      samples 15
      scale 0.5
   }
}

//  $MRY$: 'Halo_nebulosa2'
#declare Halo_nebulosa2 = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 1.5
      colour_map {
         [ 0 color rgbt <1, 0, 1, 1> ]
         [ 1 color rgbt <1, 1, 1, -1> ]
      }
      samples 15
      scale 0.7
   }
}

//  $MRY$: 'Halo_nebulosa3'
#declare Halo_nebulosa3 = texture {
   pigment { colour rgbf 1 }
   halo {
      emitting
      spherical_mapping
      linear
      turbulence 0.9
      colour_map {
         [ 0 color rgbt <1, 1, 0, 1> ]
         [ 1 color rgbt <0, 1, 1, -1> ]
      }
      samples 15
      scale 0.5
   }
}
