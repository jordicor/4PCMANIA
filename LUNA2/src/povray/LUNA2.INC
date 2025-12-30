#declare Textura_tierra = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\TIERRA.GIF"
       once
       map_type 1  
       interpolate 2  
     }
     scale <-1,1,1>  
   }
   finish {
     diffuse 0.500
     ambient 0.400
   }

}

