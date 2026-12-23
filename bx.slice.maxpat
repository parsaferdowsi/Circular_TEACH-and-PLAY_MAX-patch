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
   936.0,
   742.0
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
     "text": "ONE SLICE",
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
     "text": "One of the twelve voices of [poly~]. play: from, to, duration (ms), level, fade in, hold, fade out (ms).   grain: from, rate, pitch, level, fade in, hold, fade out: with time-stretch.   stop: 0 and ms.",
     "patching_rect": [
      20,
      36,
      620,
      33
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
     "maxclass": "newobj",
     "text": "in 1",
     "patching_rect": [
      20,
      90,
      40,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route play grain stop",
     "patching_rect": [
      20,
      142,
      300,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack f f f f f f f",
     "patching_rect": [
      20,
      210,
      200,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack f f f f f f f",
     "patching_rect": [
      500,
      210,
      200,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack f f f f",
     "patching_rect": [
      356,
      368,
      150,
      22.0
     ],
     "numinlets": 4,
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
     "text": "t b f",
     "patching_rect": [
      20,
      270,
      60,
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
     "text": "pack f f f",
     "patching_rect": [
      20,
      330,
      110,
      22.0
     ],
     "numinlets": 3,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "start $1 $2 $3",
     "patching_rect": [
      20,
      382,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "play~ bx.frag 2",
     "patching_rect": [
      20,
      510,
      120,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t f b",
     "patching_rect": [
      500,
      270,
      60,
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
     "maxclass": "message",
     "text": "stop",
     "patching_rect": [
      284,
      458,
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
     "text": "t b",
     "patching_rect": [
      284,
      270,
      40,
      22.0
     ],
     "numinlets": 1,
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
     "text": "prepend pitchshift",
     "patching_rect": [
      668,
      330,
      120,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sig~ 1.",
     "patching_rect": [
      584,
      330,
      55,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "groove~ bx.frag 2 @loop 0 @timestretch 1",
     "patching_rect": [
      500,
      510,
      270,
      22.0
     ],
     "numinlets": 3,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "stop",
     "patching_rect": [
      836,
      458,
      40,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0 \\, $1 $2 $1 $3 0 $4",
     "patching_rect": [
      356,
      420,
      150,
      22.0
     ],
     "numinlets": 2,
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
     "text": "line~",
     "patching_rect": [
      356,
      510,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~",
     "patching_rect": [
      20,
      600,
      40,
      22.0
     ],
     "numinlets": 2,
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
     "text": "*~",
     "patching_rect": [
      176,
      600,
      40,
      22.0
     ],
     "numinlets": 2,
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
     "text": "out~ 1",
     "patching_rect": [
      20,
      660,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "out~ 2",
     "patching_rect": [
      176,
      660,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-24"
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
      "obj-4",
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
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      1
     ],
     "destination": [
      "obj-6",
      0
     ],
     "midpoints": [
      123.16666666666667,
      165,
      123.16666666666667,
      200,
      509.5,
      200,
      509.5,
      205
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      2
     ],
     "destination": [
      "obj-20",
      0
     ],
     "midpoints": [
      216.83333333333334,
      165,
      216.83333333333334,
      190,
      345,
      190,
      345,
      500,
      365.5,
      500,
      365.5,
      505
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
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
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
      "obj-8",
      1
     ],
     "destination": [
      "obj-9",
      0
     ],
     "midpoints": [
      70.5,
      295,
      70.5,
      320,
      29.5,
      320,
      29.5,
      325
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
      "obj-9",
      1
     ],
     "midpoints": [
      59.66666666666667,
      235,
      59.66666666666667,
      265,
      85,
      265,
      85,
      320,
      75.0,
      320,
      75.0,
      325
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      2
     ],
     "destination": [
      "obj-9",
      2
     ],
     "midpoints": [
      89.83333333333334,
      235,
      89.83333333333334,
      260,
      120.5,
      260,
      120.5,
      325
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      3
     ],
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      120.0,
      235,
      120.0,
      250,
      355,
      250,
      355,
      360,
      365.5,
      360,
      365.5,
      365
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      4
     ],
     "destination": [
      "obj-7",
      1
     ],
     "midpoints": [
      150.16666666666669,
      235,
      150.16666666666669,
      240,
      400,
      240,
      400,
      360,
      409.1666666666667,
      360,
      409.1666666666667,
      365
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      5
     ],
     "destination": [
      "obj-7",
      2
     ],
     "midpoints": [
      180.33333333333334,
      235,
      180.33333333333334,
      350,
      445,
      350,
      445,
      360,
      452.8333333333333,
      360,
      452.8333333333333,
      365
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      6
     ],
     "destination": [
      "obj-7",
      3
     ],
     "midpoints": [
      210.5,
      235,
      210.5,
      340,
      485,
      340,
      485,
      360,
      496.5,
      360,
      496.5,
      365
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
      "obj-20",
      0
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
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      1
     ],
     "destination": [
      "obj-22",
      0
     ],
     "midpoints": [
      80.0,
      535,
      80.0,
      590,
      185.5,
      590,
      185.5,
      595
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
      "obj-21",
      1
     ],
     "midpoints": [
      365.5,
      535,
      365.5,
      580,
      50.5,
      580,
      50.5,
      595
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
      "obj-22",
      1
     ],
     "midpoints": [
      365.5,
      535,
      365.5,
      590,
      206.5,
      590,
      206.5,
      595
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
      "obj-23",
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
      "obj-24",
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
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      1
     ],
     "destination": [
      "obj-14",
      0
     ],
     "midpoints": [
      550.5,
      295,
      550.5,
      300,
      330,
      300,
      330,
      260,
      293.5,
      260,
      293.5,
      265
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
      "obj-13",
      0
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
      "obj-11",
      0
     ],
     "midpoints": [
      293.5,
      485,
      293.5,
      500,
      29.5,
      500,
      29.5,
      505
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      1
     ],
     "destination": [
      "obj-16",
      0
     ],
     "midpoints": [
      539.6666666666666,
      235,
      539.6666666666666,
      265,
      593.5,
      265,
      593.5,
      325
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      0
     ],
     "destination": [
      "obj-17",
      0
     ],
     "midpoints": [
      593.5,
      355,
      593.5,
      500,
      509.5,
      500,
      509.5,
      505
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      2
     ],
     "destination": [
      "obj-15",
      0
     ],
     "midpoints": [
      569.8333333333334,
      235,
      569.8333333333334,
      255,
      677.5,
      255,
      677.5,
      325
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
      677.5,
      355,
      677.5,
      490,
      509.5,
      490,
      509.5,
      505
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      3
     ],
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      600.0,
      235,
      600.0,
      240,
      560,
      240,
      560,
      255,
      365.5,
      255,
      365.5,
      365
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      4
     ],
     "destination": [
      "obj-7",
      1
     ],
     "midpoints": [
      630.1666666666666,
      235,
      630.1666666666666,
      245,
      409.1666666666667,
      245,
      409.1666666666667,
      365
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      5
     ],
     "destination": [
      "obj-7",
      2
     ],
     "midpoints": [
      660.3333333333334,
      235,
      660.3333333333334,
      315,
      452.8333333333333,
      315,
      452.8333333333333,
      365
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      6
     ],
     "destination": [
      "obj-7",
      3
     ],
     "midpoints": [
      690.5,
      235,
      690.5,
      325,
      496.5,
      325,
      496.5,
      365
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-18",
      0
     ],
     "midpoints": [
      29.5,
      295,
      29.5,
      310,
      170,
      310,
      170,
      450,
      845.5,
      450,
      845.5,
      455
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-17",
      0
     ],
     "midpoints": [
      845.5,
      485,
      845.5,
      540,
      495,
      540,
      495,
      500,
      509.5,
      500,
      509.5,
      505
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      0
     ],
     "destination": [
      "obj-21",
      0
     ],
     "midpoints": [
      509.5,
      535,
      509.5,
      560,
      40,
      560,
      40,
      590,
      29.5,
      590,
      29.5,
      595
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      1
     ],
     "destination": [
      "obj-22",
      0
     ],
     "midpoints": [
      635.0,
      535,
      635.0,
      570,
      185.5,
      570,
      185.5,
      595
     ]
    }
   }
  ]
 }
}