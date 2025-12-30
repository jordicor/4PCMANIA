// *******  T E X T U R E S  *******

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
      samples 10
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
      samples 10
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
      samples 10
      scale 0.5
   }
}

#declare Tierra_textura = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\planeth.gif"
       once
       map_type 1
       interpolate 4
     }
   }
   finish {
     ambient 1
     specular 0.100
     phong 0.500
     phong_size 20.000
     roughness 0.0200
   }

}
