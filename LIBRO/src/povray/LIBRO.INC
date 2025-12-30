// *******  T E X T U R E S  *******



//  $MRY$: 'Blanco'
#declare Blanco = texture {
   pigment {
     color rgb<1.000, 1.000, 1.000>
   }
   finish {
     diffuse 0.400
     ambient 0.250
     phong 1.000
     phong_size 66.800
     specular 1.000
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

//  $MRY$: 'letras menu'
#declare letras_menu = texture {
   pigment {
     image_map {
       gif "C:\MORAY\POVSCN\MENU.GIF"
       once
       map_type 0  // Planar
       interpolate 2  // Bilinear (2)
     }
   }
   finish {
     diffuse 0.300
     ambient 0.150
     phong 0.500
     roughness 0.0500
   }

}
