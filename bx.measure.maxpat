{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 2,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   60.0,
   60.0,
   888.0,
   860.0
  ],
  "openinpresentation": 0,
  "default_fontsize": 12.0,
  "default_fontname": "Arial",
  "gridsize": [
   10.0,
   10.0
  ],
  "editing_bgcolor": [
   0.2,
   0.2,
   0.21,
   1.0
  ],
  "locked_bgcolor": [
   0.2,
   0.2,
   0.21,
   1.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "MEASURE",
     "patching_rect": [
      20,
      10,
      620,
      23
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 15,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-1"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FluCoMa cuts the sound in buffer~ #1 into strokes and measures it. One after the other; then a bang goes out.",
     "patching_rect": [
      20,
      36,
      620,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 2,
     "id": "obj-2"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      20,
      90,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 1,
     "comment": "bang: begin",
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ #1 100 1",
     "patching_rect": [
      668,
      82,
      150,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ #1.flat 100 1",
     "patching_rect": [
      668,
      128,
      150,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.bufonsetslice~ @source #1.flat @blocking 0 @indices #1.on @metric 1 @threshold 25 @minslicelength 10 @fftsettings 1024 256 1024",
     "patching_rect": [
      20,
      180,
      700,
      35.5
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "where every stroke begins",
     "patching_rect": [
      80,
      225,
      144,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.72,
      0.72,
      0.72,
      1.0
     ],
     "linecount": 1,
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ #1.on",
     "patching_rect": [
      668,
      225,
      160,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.bufloudness~ @source #1 @blocking 0 @features #1.loud @select loudness @windowsize 1024 @hopsize 512",
     "patching_rect": [
      20,
      322,
      700,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "how loud",
     "patching_rect": [
      80,
      368,
      60,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.72,
      0.72,
      0.72,
      1.0
     ],
     "linecount": 1,
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ #1.loud",
     "patching_rect": [
      668,
      368,
      160,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.bufpitch~ @source #1 @blocking 0 @features #1.pitch @unit 1 @minfreq 80 @maxfreq 3000 @fftsettings 2048 512 2048",
     "patching_rect": [
      20,
      465,
      700,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pitch, and how sure it is",
     "patching_rect": [
      80,
      510,
      130,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.72,
      0.72,
      0.72,
      1.0
     ],
     "linecount": 1,
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ #1.pitch",
     "patching_rect": [
      668,
      510,
      160,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "fluid.bufspectralshape~ @source #1 @blocking 0 @features #1.shape @select centroid @unit 1 @power 0 @fftsettings 1024 512 1024",
     "patching_rect": [
      20,
      608,
      700,
      35.5
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "how bright",
     "patching_rect": [
      80,
      652,
      66,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.72,
      0.72,
      0.72,
      1.0
     ],
     "linecount": 1,
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ #1.shape",
     "patching_rect": [
      668,
      652,
      160,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      20,
      780,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 1,
     "comment": "done",
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "patching_rect": [
      20,
      135,
      35,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "patching_rect": [
      20,
      262,
      35,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "patching_rect": [
      20,
      405,
      35,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "patching_rect": [
      20,
      548,
      35,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "patching_rect": [
      20,
      690,
      35,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-23"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      0
     ],
     "destination": [
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-22",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      0
     ],
     "destination": [
      "obj-18",
      0
     ]
    }
   }
  ]
 }
}