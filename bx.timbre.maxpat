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
   700.0,
   538.0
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
     "text": "TIMBRE",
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
     "text": "Your bars, one for each partial. When all bars are at 0 the sound goes past, untouched.",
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
     "comment": "left",
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      188,
      90,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 2,
     "comment": "right",
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pfft~ bx.curve 4096 4 args #1.curve",
     "patching_rect": [
      20,
      195,
      230,
      22.0
     ],
     "numinlets": 2,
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
     "text": "r #1.mute",
     "patching_rect": [
      356,
      90,
      90,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "mute $1",
     "patching_rect": [
      356,
      142,
      70,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ #1.curve @samps 2048",
     "patching_rect": [
      356,
      195,
      200,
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
     "text": "r #1.on",
     "patching_rect": [
      476,
      90,
      80,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line~",
     "patching_rect": [
      476,
      292,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "!-~ 1.",
     "patching_rect": [
      560,
      292,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~",
     "patching_rect": [
      20,
      345,
      40,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~",
     "patching_rect": [
      273,
      345,
      40,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~",
     "patching_rect": [
      104,
      345,
      40,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~",
     "patching_rect": [
      357,
      345,
      40,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      20,
      450,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 1,
     "comment": "left",
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      273,
      450,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 2,
     "comment": "right",
     "id": "obj-17"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      0
     ],
     "destination": [
      "obj-5",
      0
     ],
     "midpoints": [
      365.5,
      165,
      365.5,
      175,
      40,
      175,
      40,
      185,
      29.5,
      185,
      29.5,
      190
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      0
     ],
     "destination": [
      "obj-5",
      1
     ],
     "midpoints": [
      197.5,
      120,
      197.5,
      185,
      240.5,
      185,
      240.5,
      190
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
      "obj-10",
      0
     ],
     "midpoints": [
      485.5,
      115,
      485.5,
      190,
      560,
      190,
      560,
      275,
      485.5,
      275,
      485.5,
      290
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-11",
      0
     ],
     "midpoints": [
      485.5,
      315,
      485.5,
      320,
      555,
      320,
      555,
      285,
      569.5,
      285,
      569.5,
      290
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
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
      "obj-5",
      1
     ],
     "destination": [
      "obj-13",
      0
     ],
     "midpoints": [
      240.5,
      220,
      240.5,
      335,
      282.5,
      335,
      282.5,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-14",
      0
     ],
     "midpoints": [
      29.5,
      120,
      29.5,
      190,
      15,
      190,
      15,
      335,
      113.5,
      335,
      113.5,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      0
     ],
     "destination": [
      "obj-15",
      0
     ],
     "midpoints": [
      197.5,
      120,
      197.5,
      185,
      350,
      185,
      350,
      325,
      366.5,
      325,
      366.5,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-12",
      1
     ],
     "midpoints": [
      485.5,
      315,
      485.5,
      335,
      285,
      335,
      285,
      325,
      50.5,
      325,
      50.5,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-13",
      1
     ],
     "midpoints": [
      485.5,
      315,
      485.5,
      335,
      303.5,
      335,
      303.5,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-14",
      1
     ],
     "midpoints": [
      569.5,
      315,
      569.5,
      330,
      490,
      330,
      490,
      325,
      370,
      325,
      370,
      315,
      134.5,
      315,
      134.5,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-15",
      1
     ],
     "midpoints": [
      569.5,
      315,
      569.5,
      330,
      490,
      330,
      490,
      325,
      387.5,
      325,
      387.5,
      340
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
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      0
     ],
     "destination": [
      "obj-16",
      0
     ],
     "midpoints": [
      113.5,
      370,
      113.5,
      440,
      29.5,
      440,
      29.5,
      445
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-17",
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
      "obj-17",
      0
     ],
     "midpoints": [
      366.5,
      370,
      366.5,
      440,
      282.5,
      440,
      282.5,
      445
     ]
    }
   }
  ]
 }
}