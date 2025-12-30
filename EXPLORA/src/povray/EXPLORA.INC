#declare Chrome_Metal1 =    texture { // Chrome_Metal1L2
     pigment {
       granite
       color_map {
         [ 0.000  color rgb<0.260, 0.260, 0.260> ]
         [ 0.500  color rgb<0.500, 0.500, 0.500> ]
         [ 0.625  color rgb<1.000, 1.000, 1.000> ]
         [ 0.750  color rgb<0.000, 0.000, 0.000> ]
         [ 0.875  color rgb<0.452, 0.452, 0.452> ]
         [ 0.938  color rgb<0.246, 0.246, 0.246> ]
         [ 1.000  color rgb<1.000, 1.000, 1.000> ]
       }
       turbulence 0.800
       frequency 1.200
     }
     normal {
       bumps 1.2000
       turbulence 0.300
       octaves 8
       omega 0.700
       lambda 2.800
     }
     finish {
       diffuse 0.500
       ambient 0.300
       phong 1.000
       phong_size 100.000
       reflection 0.100
       specular 0.570
       roughness 0.0500
       brilliance 8.000
       metallic
     }

   }

   texture { // Chrome_Metal1L1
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


#declare Chrome_Metal2 = texture {
   pigment {
     radial
     color_map {
       [ 0.000  color rgb<0.670, 0.670, 0.670> ]
       [ 0.500  color rgb<0.515, 0.515, 0.515> ]
       [ 1.000  color rgb<0.345, 0.345, 0.345> ]
     }
     rotate -90*x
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


#declare Bluer = texture {
   pigment {
     color rgb<0.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.400
     ambient 0.400
     phong 1.000
     phong_size 100.000
     reflection 0.150
     specular 0.700
     roughness 0.0200
   }

}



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


#declare Superficie =    texture { // SuperficieL1
     pigment {
       agate
       color_map {
         [ 0.000  color rgb<0.726, 0.000, 0.000> ]
         [ 0.500  color rgb<0.500, 0.000, 0.819> ]
         [ 1.000  color rgb<0.451, 0.000, 0.000> ]
       }
     }
     normal {
       bumps 2.0000
       turbulence 0.100
       octaves 9
       omega 3.000
       lambda 1.000
     }
     finish {
       diffuse 0.500
       ambient 0.200
       specular 0.150
       roughness 0.1730
     }

   }

   texture { // SuperficieL2
     pigment {
       agate
       agate_turb 0.8000
       color_map {
         [ 0.000  color rgbf<0.451, 0.451, 0.000, 0.546> ]
         [ 0.500  color rgbf<0.726, 0.833, 0.819, 0.546> ]
         [ 1.000  color rgbf<0.451, 0.451, 0.000, 0.546> ]
       }
     }
     finish {
       diffuse 0.500
       ambient 0.200
     }

   }


#declare Superficie3 =    texture { // SuperficieL1
     pigment {
       agate
       color_map {
         [ 0.000  color rgb<0.726, 0.504, 0.000> ]
         [ 0.500  color rgb<0.500, 0.000, 0.819> ]
         [ 1.000  color rgb<0.684, 0.381, 0.000> ]
       }
     }
     normal {
       bumps 2.0000
       turbulence 0.100
       octaves 9
       omega 3.000
       lambda 1.000
     }
     finish {
       diffuse 0.500
       ambient 0.200
       specular 0.150
       roughness 0.1730
     }

   }

   texture { // SuperficieL2
     pigment {
       agate
       agate_turb 0.8000
       color_map {
         [ 0.000  color rgbf<0.451, 0.451, 0.000, 0.546> ]
         [ 0.500  color rgbf<0.726, 0.833, 0.819, 0.546> ]
         [ 1.000  color rgbf<0.451, 0.451, 0.000, 0.546> ]
       }
     }
     finish {
       diffuse 0.500
       ambient 0.200
     }

   }
