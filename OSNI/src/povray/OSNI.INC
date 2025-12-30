//  Persistance of Vision Raytracer V2.2
//  Texture include file for OSNI.MDL scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Texture01'
#declare Texture01 =    texture { // Texture01L1
     pigment {
       agate
       color_map {
         [ 0.000  color rgbf<0.800, 0.000, 0.000, 0.358> ]
         [ 0.400  color rgbf<0.953, 0.000, 0.000, 0.564> ]
         [ 0.600  color rgbf<0.717, 0.000, 0.000, 0.698> ]
         [ 1.000  color rgbf<0.679, 0.000, 0.000, 0.319> ]
       }
     }
     finish {
       diffuse 0.300
       ambient 0.600
       phong 1
       specular 0.400
       roughness 0.0200
       brilliance 0.059
     }

   }

   texture { // Texture01L2
     pigment {
       agate
       color_map {
         [ 0.000  color rgb<0.456, 0.000, 0.000> ]
         [ 0.400  color rgb<0.472, 0.000, 0.000> ]
         [ 0.600  color rgb<0.625, 0.000, 0.000> ]
         [ 1.000  color rgb<0.541, 0.000, 0.000> ]
       }
     }
     finish {
       diffuse 0.270
       ambient 0.480
       phong 1
       specular 0.400
       roughness 0.0200
       brilliance 0.040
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
     ambient 0.650
     refraction 1
     phong 1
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
       [ 0.250  color rgbf<0.000, 0.508, 1.000, 1.000> ]
       [ 0.750  color rgbf<0.000, 0.000, 1.000, 1.000> ]
       [ 0.750  color rgbf<1.000, 1.000, 0.000, 0.703> ]
       [ 1.000  color rgbf<0.000, 1.000, 0.000, 0.703> ]
     }
   }
   finish {
     diffuse 0.650
     ambient 0.300
     refraction 1
     roughness 0.0500
     phong 1
     metallic
   }

}



//  $MRY$: 'Cork1'
#declare Cork1 = texture {
   pigment {
     granite
     color_map {
       [ 0.000  color rgb<0.000, 0.000, 0.000> ]
       [ 0.650  color rgb<0.000, 0.000, 0.000> ]
       [ 0.825  color rgb<0.000, 0.002, 0.138> ]
       [ 0.913  color rgb<1.000, 1.000, 1.000> ]
       [ 0.956  color rgb<0.000, 0.004, 0.241> ]
       [ 1.000  color rgb<0.000, 0.005, 0.275> ]
     }
     scale     <0.2500, 0.2500, 0.2500>
   }
   finish {
     ambient 0.500
     specular 0.100
     roughness 0.5000
     phong 1
     brilliance 0.000
   }

}



//  $MRY$: 'Chrome_Metal2'
#declare Chrome_Metal2 = texture {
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
     ambient 0.650
     phong 1
     refraction 1
     specular 0.800
     roughness 0.1000
     brilliance 8.000
     metallic
   }

}



//  $MRY$: 'Peel2'
#declare Peel2 = texture {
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
     phong 1
     reflection 0.010
     refraction 1
     roughness 0.0500
     metallic
   }

}
