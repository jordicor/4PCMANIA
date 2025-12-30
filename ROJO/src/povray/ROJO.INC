#declare Textura_planeta = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\JUPITER.GIF"
       once
       map_type 1  // Spherical
       interpolate 2  // Bilinear (2)
     }
     scale <-1,1,1>  
   }
   finish {
     diffuse 0.500
     ambient 0.400
   }

}

