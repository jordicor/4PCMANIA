#declare Textura_agua = texture {
   pigment {
     color rgb<0.000, 0.196, 1.000>
   }
   normal {
     ripples 1.0000
     frequency 10.000
     turbulence 0.300
     scale     0.7000
   }
   finish {
     reflection 0.200
     ior 1.330
   }

}

#declare Cristal = texture {
   pigment {
     color rgbf<0.800, 0.948, 0.995, 0.500>
   }
   finish {
     diffuse 0.100
     phong 1.000
     phong_size 400.000
     reflection 0.130
     ior 1.450
     specular 0.800
     roughness 0.0003
   }

}

#declare Textura_jupiter = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\JUPITER.GIF"
       once
       map_type 1  // Spherical
       interpolate 2  // Bilinear (2)
     }
     scale <-1,1,1> rotate 90*x // align properly along +Z
   }
   finish {
     diffuse 0.500
     ambient 0.400
     roughness 0.0100
   }

}


#declare Textura_tierra = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\TIERRA.GIF"
       once
       map_type 1  // Spherical
       interpolate 2  // Bilinear (2)
     }
     scale <-1,1,1> rotate 90*x // align properly along +Z
   }
   finish {
     diffuse 0.500
     ambient 0.400
   }

}
