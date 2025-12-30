//  Persistance of Vision Raytracer V2.2
//  Texture include file for libro3.mdl scene.
//
//  This file was generated for POV-Ray V2.2 by
//  MORAY.EXE V2.02.wat(c) 1991-1995 Lutz + Kretzschmar
//

//  NOTE: Do *NOT* remove the comment lines containing '$MRY$'.
//

// *******  T E X T U R E S  *******



//  $MRY$: 'Blanco'
#declare Blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.450
     ambient 0.450
     phong 0.750
     phong_size 69.800
     specular 0.540
     roughness 0.0200
   }

}



//  $MRY$: 'DMFWood7'
#declare DMFWood7 = texture {
   pigment {
     wood
     color_map {
       [ 0.000  color rgb<0.300, 0.000, 0.050> ]
       [ 0.100  color rgb<0.300, 0.100, 0.050> ]
       [ 0.900  color rgb<0.250, 0.070, 0.038> ]
       [ 1.000  color rgb<0.250, 0.070, 0.038> ]
     }
     turbulence 0.050
     scale     <0.0750, 0.0750, 1.0000>
   }
   finish {
     diffuse 0.300
     ambient 0.150
     phong 0.500
     roughness 0.0500
   }

}

//  $MRY$: 'cartel bar jesus'
#declare cartel_bar_jesus = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\JESUS.GIF"
       once
       map_type 0  // Planar
       interpolate 4  // Normalized (4)
     }
   }
   finish {
     diffuse 0.300
     ambient 0.400
     phong 0.500
     roughness 0.0200
   }

}



//  $MRY$: 'cartel direccion'
#declare cartel_direccion = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\ADDRESS.GIF"
       once
       map_type 0  // Planar
       interpolate 4  // Normalized (4)
     }
   }
   finish {
     diffuse 0.300
     ambient 0.400
     phong 0.500
     roughness 0.0200
   }

}

