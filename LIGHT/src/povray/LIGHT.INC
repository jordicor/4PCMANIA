//  Persistance of Vision Raytracer V2.2
//  Texture include file for light.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Carne'
#declare Carne = texture {
   pigment {
     color rgb<0.712, 0.504, 0.423>
   }
   finish {
     diffuse 0.400
     ambient 0.450
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Negro'
#declare Negro = texture {
   pigment {
     color rgb<0.000, 0.000, 0.000>
   }
   finish {
     diffuse 0.400
     ambient 0.200
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Marron'
#declare Marron = texture {
   pigment {
     color rgb<0.450, 0.312, 0.250>
   }
   finish {
     diffuse 0.400
     ambient 0.350
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'para Boca'
#declare para_Boca = texture {
   pigment {
     color rgb<0.611, 0.228, 0.083>
   }
   finish {
     diffuse 0.400
     ambient 0.250
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Verde'
#declare Verde = texture {
   pigment {
     color rgb<0.000, 0.699, 0.000>
   }
   finish {
     ambient 0.550
     roughness 0.0500
   }

}



//  $MRY$: 'Tejanos'
#declare Tejanos = texture {
   pigment {
     color rgb<0.287, 0.314, 0.601>
   }
   finish {
     diffuse 0.400
     ambient 0.500
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Chrome_Metal3'
#declare Chrome_Metal3 = texture {
   pigment {
     color rgb<0.659, 0.659, 0.659>
   }
   finish {
     diffuse 0.700
     ambient 0.300
     reflection 0.150
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'Carne1'
#declare Carne1 = texture {
   pigment {
     image_map {
       gif "C:\WINDOWS\OJOS1.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     ambient 0.400
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'para Boca1'
#declare para_Boca1 = texture {
   pigment {
     color rgb<0.754, 0.236, 0.040>
   }
   finish {
     diffuse 0.400
     ambient 0.300
     phong_size 20.000
     specular 0.400
     roughness 0.0200
   }

}



//  $MRY$: 'Texture02'
#declare Texture02 = texture {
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
     phong_size 20.000
     specular 1.000
     roughness 0.0200
   }

}



//  $MRY$: 'Ciudad'
#declare Ciudad = texture {
   pigment {
     image_map {
       gif "C:\ACC2XP\LAN009.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     ambient 0.200
     roughness 0.0500
   }

}



//  $MRY$: 'Chrome_Metal1'
#declare Chrome_Metal1 = texture {
   pigment {
     radial
     color_map {
       [ 0.000  color rgb<0.656, 0.657, 0.663> ]
       [ 1.000  color rgb<0.349, 0.349, 0.349> ]
     }
     rotate -90*x
   }
   finish {
     diffuse 0.700
     ambient 0.300
     reflection 0.150
     refraction 1
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'Peel1'
#declare Peel1 = texture {
   pigment {
     gradient x
     color_map {
       [ 0.000  color rgbf<0.990, 0.000, 0.000, 0.698> ]
       [ 0.250  color rgbf<1.000, 0.402, 0.086, 0.698> ]
       [ 0.250  color rgbf<0.820, 0.820, 0.820, 0.546> ]
       [ 0.750  color rgbf<0.000, 0.000, 1.000, 1.000> ]
       [ 0.750  color rgbf<0.800, 0.800, 0.800, 0.601> ]
       [ 0.750  color rgbf<1.000, 1.000, 0.000, 0.703> ]
       [ 0.875  color rgbf<0.500, 1.000, 0.000, 0.703> ]
       [ 1.000  color rgbf<0.000, 1.000, 0.000, 0.703> ]
     }
   }
   normal {
     bumps 0.3000
     turbulence 0.500
     scale     2.0000
   }
   finish {
     diffuse 0.650
     ambient 0.500
     phong 0.750
     reflection 0.010
     refraction 1
     roughness 0.0500
     metallic
   }

}



//  $MRY$: 'Ciudad1'
#declare Ciudad1 = texture {
   pigment {
     image_map {
       gif "C:\ACC2XP\LAN009.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     ambient 0.200
     roughness 0.0500
   }

}

