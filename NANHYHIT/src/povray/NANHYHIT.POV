#include "colors.inc"
#include "skies.inc"
#include "nanhyhit.inc"

#declare sky_vect = z

#declare cam_loc = <1.050, -6.250, -0.250>
#declare lookat =  <1.550, -0.050, 0.150>

#declare light_loc = <0.800, 2.700, -0.400>

camera {
  location  cam_loc
  direction <0.0,     0.0,  1.9067>
  sky       sky_vect
  up        <0.0,     0.0,  1.0>
  right     <1.33333, 0.0,  0.0>
  look_at   lookat
}

#declare flare_type = "SPORTS"

#include "lnsflare.inc"

light_source { light_loc color rgb .7 }
light_source { <0.800, 2.700, -0.400> color rgb .7 }
light_source { <-1.900, -12.050, 7.000> color rgb .5 }


background {color <0,0,1>}
sky_sphere {S_Cloud2 rotate -90*x}


#include "nanhyttf.inc"

#declare N_Ref = object {
  ttf_00000
  translate  -0.041016*x
}
#declare A_Ref = object {
  ttf_00001
  translate  0.500488*x
}
#declare N2_Ref = object {
  ttf_00002
  translate  1.008301*x
}
#declare H2_Ref = object {
  ttf_00003
  translate  1.549805*x
}
#declare Y_Ref = object {
  ttf_00004
  translate  2.10498*x
}
#declare NANHY = union {
  object { N_Ref }
  object { A_Ref }
  object { N2_Ref }
  object { H2_Ref }
  object { Y_Ref }
  texture {
    Metal
  }
  rotate 90.0*x
}
#include "nanh_ttf.inc"

#declare H_Ref = object {
  ttf_00000
  translate  -0.02002*x
}
#declare I_Ref = object {
  ttf_00001
  translate  0.574219*x
}
#declare T_Ref = object {
  ttf_00002
  translate  0.810059*x
}
#declare S_Ref = object {
  ttf_00003
  translate  1.234863*x
}
#declare Hits = union {
  object { H_Ref }
  object { I_Ref }
  object { T_Ref }
  object { S_Ref }
  texture {
    Rojo
  }
  rotate 90.0*x
  translate  <1.6, 0.0, -0.65>
}
union { // Nanhy_hits
  object { NANHY }
  object { Hits }
}
