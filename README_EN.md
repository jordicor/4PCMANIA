# 4PCMANIA: 1998 Renders from a 486DX2

🇪🇸 *[Leer en español](README.md)*

> *"With a 'bad' computer you can make 'good' images"*
> — Jordi Corrales Jiménez, 17 years old, Córdoba (Spain), 1998

---

## The story

In March 1998, a 17-year-old kid from Córdoba, Spain, decided to submit 51 rendered images to **PCMania** magazine's contest. He didn't have a powerful computer. He didn't have 3D Studio. What he had was an **IBM VALUE POINT 486DX2 at 50 MHz with 4 MB of RAM** and a 270 MB hard drive (115 MB of which was eaten up by Windows 95).

What he did have was **MORAY**, **POV-Ray**, a lot of patience, and a virtual memory program by José Luis Álvarez that let him simulate 16 MB of RAM so MORAY wouldn't crash.

This repository is that collection of images. As is. Untouched. A time capsule of what it was like to do 3D renders in the 90s with limited hardware and unlimited ambition.

---

## The images

### BARLAURA - The masterpiece
*3 weeks of work. 13,383 objects. 87 hours, 20 minutes and 57 seconds of render time.*

![BARLAURA](BARLAURA/BARLAURA.JPG)

A friend's bar, recreated with obsessive precision. Every bottle is a surface of revolution. Every glass, a cylinder. The curtain is dozens of cylinders (he counted the strips one by one). By the end, moving the mouse in MORAY took 2-3 minutes to respond.

---

### OSNI - The absolute record
*289 hours, 27 minutes and 47 seconds of render time.*

![OSNI](OSNI/OSNI.JPG)

Almost **12 days** rendering non-stop. The computer running while he went to school, hung out with friends, slept. The electricity bill came in "somewhat outrageous."

---

### CHOCOBO - Final Fantasy VII tribute
*27 hours of render time.*

![CHOCOBO](CHOCOBO/CHOCOBO.JPG)

> *"Undoubtedly, this image is inspired by the one and only, fantastic, wonderful, unbeatable, unsurpassable, ingenious, magical, impressive, mind-blowing and addictive FINAL FANTASY VII"*

To model it correctly, he went to Choco-Billy's farm in the game and, when trying to feed a chocobo that wasn't there, he could see the transparent model and copy it better.

---

### FADAO - The invincible mecha
*28 hours of render time.*

![FADAO](FADAO/FADAO.JPG)

A 200-250 meter tall mecha with complete lore: night vision, thrusters, high-voltage spikes, and a main weapon that disintegrates everything within 700 km. But it has a weakness: after firing, it must rest for 30 minutes.

*"If anyone has enough arguments and imagination, challenge me."*

---

### HUMA - The ziggurat
*14 hours of render time.*

![HUMA](HUMA/HUMA.JPG)

Sketched during Humanities class while the teacher talked about ziggurats. When another ziggurat by another author appeared in Rendermanía issue #12, he decided to submit his own to prove it wasn't a copy: *"I think I came up with it first."*

---

### ESPECTRO - The last image
*30 hours of render time.*

![ESPECTRO](ESPECTRO/ESPECTRO.JPG)

The evolution from MUÑECO1.JPG to this. An abandoned house with a ghost levitating the furniture. The chairs are the same ones from BARLAURA, reused.

---

### BASTA - March 1998
*1 hour of render time.*

![BASTA](BASTA/BASTA.JPG)

> *"When Miguel Ángel Blanco was killed, I also wanted to contribute my part"*

The historical context of Spain at the time. He also made an animation. [Miguel Ángel Blanco was a young Spanish politician who was kidnapped and murdered by the terrorist group ETA in July 1997, sparking massive protests across Spain.]

---

### MUÑECO1 - The first image
*Render time unknown. Source files lost.*

![MUÑECO1](MIOS/MUÑECO1.JPG)

The very first image. Back then, he didn't know you had to keep the source files. Once it rendered, he deleted them to free up space on the 270 MB hard drive.

*"Man, I was such an idiot...!"*

---

## The code

This is what programming in POV-Ray looked like. Here's a snippet from the Chocobo:

```povray
#declare Dedo_y_unya = union {
  cylinder { // Finger
    <0,0,1>, <0,0,0>, 1
    texture {
      Marron
    }
    scale <0.5, 0.5, 3.0>
    rotate -90.0*x
    translate  0.5*z
  }
  cone { // Claw
    <0,0,0>, 0.0, <0,0,1>, 1.0
    texture {
      Oro
    }
    scale <0.5, 0.5, 2.0>
    rotate 75.0*x
    translate  4.8*y
  }
}

#declare Pata_entera = union {
  cylinder { // Lower leg
    <0,0,1>, <0,0,0>, 1
    texture { Marron }
    scale <0.5, 0.5, 5.0>
    rotate 20.0*x
    translate  <0.0, 3.6, 8.0>
  }
  object { Dedo_y_unya1 }
  object { Dedo_y_unya2 }
  object { Dedo_y_unya }
  object { Muslo }
}
```

Every object was built by combining primitives: spheres, cylinders, cones, boxes. Complex shapes were made with **surfaces of revolution** (`rotat_sweep` in MORAY) or **extrusions** (`trans_sweep`). All of this consumed memory like there was no tomorrow.

---

## Most extreme render times

| Image | Time | Note |
|-------|------|------|
| OSNI.JPG | **289h 27m 47s** | Almost 12 days |
| BARLAURA.JPG | 87h 20m 57s | 13,383 objects |
| OSNI2.JPG | 53h 12m 09s | Fisheye version |
| MARS.JPG | 42h | Very fragmented hard drive |
| PUENTE.JPG | 31h | Halos and fog |
| ESPECTRO.JPG | 30h | Dense atmosphere |
| FADAO.JPG | 28h | Fog + many surfaces of revolution |
| CHOCOBO.JPG | 27h | Meteorite halos |

*Note: Renders couldn't be paused. If stopped with +C and continued, parsing (code interpretation) took up to 3 additional hours. So the computer was left running for days on end.*

---

## The hardware

```
IBM VALUE POINT
├── CPU: Intel 486DX2 @ 50 MHz
├── RAM: 4 MB (parity memory, crazy expensive)
├── HDD: 270 MB (115 MB taken by Windows 95)
└── Software:
    ├── MORAY 3.0 (3D editor)
    ├── POV-Ray 3.0 (raytracing engine)
    ├── PhotoFinish 3.0 (JPG compression)
    └── Virtual memory by José Luis Álvarez (THANK YOU!)
```

MORAY required at least 8 MB of RAM. With 4 MB physical and virtual memory simulating 16 MB, it worked. Slow, but it worked.

---

## 1998 tips and optimizations

1. **Virtual memory**: Without it, MORAY wouldn't even start
2. **Reduce edited object definition**: From high to 2, so parsing wouldn't take half an hour
3. **Delete duplicate MORAY files**: It generated a file for each `rotat_sweep`. Delete them and use includes instead
4. **Avoid atmospheric effects**: *"ALL ATMOSPHERIC EFFECTS IN POV 3.0 ARE UNIMAGINABLY SLOW"*
5. **Don't pause renders**: The continuation parsing took longer than just letting it run

---

## Repository structure

```
4PCMANIA/
├── [53 project folders]/
│   ├── PROJECT.JPG           # Final rendered image
│   └── src/
│       ├── moray/
│       │   └── PROJECT.MDL   # MORAY file (editable)
│       └── povray/
│           ├── PROJECT.POV   # Main scene
│           ├── PROJECT.INC   # Textures and materials
│           └── PROJECT.I*    # Additional includes
├── MIOS/                     # First images (no source files)
├── CARTA/
│   └── CARTA.TXT             # Original letter to PCMania (Spanish)
└── README.md
```

---

## The original letter

In the `CARTA/` folder you'll find `CARTA.TXT`: the letter I sent to PCMania on March 31, 1998. 699 lines explaining every image, render times, how I made them, and why.

It's a document from another era. There are references to Final Fantasy VII, Stargate, Resident Evil, Evangelion, Project A-KO, the Hale-Bopp comet, and Miguel Ángel Blanco. It's the 17-year-old me, with all my typos, enthusiasm, and way of writing.

> *"I don't mind if other people use the .ZIP and .MDL files, but say that the files are from GEHNI."*

"GEHNI" was my alias. It comes from my full name: **J**ordi **J**uan **D**aniel → **G**eorge **J**ohn **D**ennis → **GE**orge jo**HN** denn**I**s → **GEHNI**.

---

## License

All files in this repository (.pov, .inc, .mdl, textures, images) are released under **CC BY 4.0**.

You can use them, modify them, adapt them for whatever you want. Just mention the original authorship.

---

## Acknowledgments

- **José Luis Álvarez Fernández**: For the virtual memory program. Without it, none of this would have existed.
- **PCMania**: For being the magazine that taught a whole generation.
- **The POV-Ray community**: For creating tools that worked on a 486.

---

## About the author

**Jordi Corrales Jiménez**
Córdoba, Spain, 1998

*"I've decided to submit these 51 images that reflect all the work I've done as a computer graphics artist. Actually, I wasn't planning to submit the images since I make them for personal enjoyment, but several reasons made me change my mind..."*

27 years later, here they are. For anyone to see, use, or simply remember what making renders in the 90s was like.

---

*Released in 2025. Created in 1996-1998.*
