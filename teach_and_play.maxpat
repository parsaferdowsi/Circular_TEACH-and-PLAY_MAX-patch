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
   20.0,
   60.0,
   1236.0,
   660.0
  ],
  "openinpresentation": 1,
  "default_fontsize": 12.0,
  "default_fontname": "Arial",
  "gridsize": [
   10.0,
   10.0
  ],
  "editing_bgcolor": [
   0.15,
   0.15,
   0.16,
   1.0
  ],
  "locked_bgcolor": [
   0.15,
   0.15,
   0.16,
   1.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "TEACH AND PLAY",
     "patching_rect": [
      20,
      10,
      700,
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
     "text": "First you teach the boxes, then you play them; the patch recognises the box and lets its recording sound with you. Every control goes to the brain: [s bx.set].",
     "patching_rect": [
      20,
      36,
      700,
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
     "maxclass": "comment",
     "text": "THE SOUND",
     "patching_rect": [
      20,
      105,
      85,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "bx.input",
     "patching_rect": [
      20,
      150,
      110,
      22.0
     ],
     "numinlets": 0,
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
     "text": "bx.voices",
     "patching_rect": [
      176,
      150,
      90,
      22.0
     ],
     "numinlets": 0,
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
     "text": "bx.answer",
     "patching_rect": [
      308,
      150,
      90,
      22.0
     ],
     "numinlets": 0,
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
     "maxclass": "bpatcher",
     "name": "bx.shaping.maxpat",
     "args": [],
     "varname": "shaping",
     "patching_rect": [
      1796,
      165,
      150.0,
      60.0
     ],
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-7",
     "presentation": 1,
     "presentation_rect": [
      8.0,
      930.0,
      1204.0,
      610.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "bx.placing.maxpat",
     "args": [],
     "varname": "placing",
     "patching_rect": [
      1796,
      300,
      150.0,
      60.0
     ],
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-8",
     "presentation": 1,
     "presentation_rect": [
      492.0,
      290.0,
      260.0,
      490.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "PROCESSING and PLACES: parts of this window",
     "patching_rect": [
      1796,
      128,
      259,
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
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "live.gain~",
     "patching_rect": [
      20,
      255,
      121,
      48
     ],
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "varname": "level",
     "channels": 2,
     "orientation": 1,
     "showname": 0,
     "shownumber": 1,
     "interp": 30.0,
     "lastchannelcount": 0,
     "parameter_enable": 1,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "bx_level",
       "parameter_shortname": "level",
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_type": 0,
       "parameter_unitstyle": 4,
       "parameter_modmode": 0
      }
     },
     "id": "obj-10",
     "presentation": 1,
     "presentation_rect": [
      1110.0,
      4.0,
      106.0,
      46.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "bx.drone",
     "patching_rect": [
      428,
      150,
      70,
      22.0
     ],
     "numinlets": 0,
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
     "text": "bx.trying",
     "patching_rect": [
      606,
      125,
      70,
      22.0
     ],
     "numinlets": 0,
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
     "maxclass": "newobj",
     "text": "bx.hearing",
     "patching_rect": [
      644,
      100,
      80,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dac~ 1 2",
     "patching_rect": [
      20,
      540,
      121,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r bx.audio",
     "patching_rect": [
      188,
      488,
      82,
      22.0
     ],
     "numinlets": 0,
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
     "text": "bx.memory",
     "patching_rect": [
      200,
      255,
      110,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "all sounds are here",
     "patching_rect": [
      200,
      294,
      109,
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
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "bx.deleting",
     "patching_rect": [
      356,
      255,
      110,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "deletes the file of a take",
     "patching_rect": [
      356,
      294,
      132,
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
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE BRAIN",
     "patching_rect": [
      20,
      630,
      80,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r bx.set",
     "patching_rect": [
      20,
      675,
      68,
      22.0
     ],
     "numinlets": 0,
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
     "text": "v8 bx.brain.js",
     "patching_rect": [
      20,
      728,
      130,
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
     "text": "forward bx.nowhere",
     "patching_rect": [
      20,
      780,
      130,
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
     "maxclass": "comment",
     "text": "[forward] passes its messages to [r name]",
     "patching_rect": [
      194,
      782,
      200,
      31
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
     "linecount": 2,
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dspstate~",
     "patching_rect": [
      20,
      870,
      75,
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
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sounding",
     "patching_rect": [
      20,
      922,
      110,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      20,
      975,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "patching_rect": [
      176,
      870,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "is the sound of Max on?",
     "patching_rect": [
      152,
      924,
      132,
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
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "BUTTONS",
     "patching_rect": [
      524,
      105,
      72,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TEACH AND PLAY",
     "patching_rect": [
      2105,
      100,
      173,
      27
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 18,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-31",
     "presentation": 1,
     "presentation_rect": [
      8.0,
      12.0,
      178.0,
      28.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      524,
      150,
      90,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "TEACH",
     "texton": "TEACH",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "teach",
     "id": "obj-32",
     "presentation": 1,
     "presentation_rect": [
      192.0,
      10.0,
      90.0,
      32.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend teach",
     "patching_rect": [
      524,
      201,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      524,
      246,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      692,
      150,
      90,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "PLAY",
     "texton": "PLAY",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "play",
     "id": "obj-35",
     "presentation": 1,
     "presentation_rect": [
      288.0,
      10.0,
      90.0,
      32.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend play",
     "patching_rect": [
      692,
      201,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      692,
      246,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      860,
      150,
      80,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "STOP",
     "texton": "STOP",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-38",
     "presentation": 1,
     "presentation_rect": [
      384.0,
      10.0,
      80.0,
      32.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "halt",
     "patching_rect": [
      860,
      201,
      39,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      860,
      246,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "patching_rect": [
      1004,
      150,
      50,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 1,
     "varname": "mic",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-41",
     "presentation": 1,
     "presentation_rect": [
      304.0,
      92.0,
      44.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.adc",
     "patching_rect": [
      1004,
      201,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "you play:",
     "patching_rect": [
      2105,
      131,
      58,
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
     "textjustification": 0,
     "id": "obj-43",
     "presentation": 1,
     "presentation_rect": [
      16.0,
      94.0,
      60.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "input",
     "patching_rect": [
      2105,
      154,
      40,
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
     "textjustification": 0,
     "id": "obj-44",
     "presentation": 1,
     "presentation_rect": [
      268.0,
      94.0,
      36.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1124,
      150,
      80,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "SOUND",
     "texton": "SOUND",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "audio",
     "id": "obj-45",
     "presentation": 1,
     "presentation_rect": [
      1022.0,
      10.0,
      80.0,
      32.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.audio",
     "patching_rect": [
      1124,
      201,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-46"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "PICTURES",
     "patching_rect": [
      524,
      345,
      75,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "1  INPUT AND RECORDING",
     "patching_rect": [
      2105,
      177,
      234,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 17,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-48",
     "presentation": 1,
     "presentation_rect": [
      16.0,
      62.0,
      300.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "no file",
     "patching_rect": [
      1496,
      276,
      160,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "textjustification": 0,
     "id": "obj-49",
     "presentation": 1,
     "presentation_rect": [
      460.0,
      94.0,
      174.0,
      20.0
     ],
     "varname": "songname"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1196,
      548,
      80,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "LOOP",
     "texton": "LOOP",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "loop",
     "id": "obj-50",
     "presentation": 1,
     "presentation_rect": [
      640.0,
      91.0,
      70.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend loop",
     "patching_rect": [
      1196,
      598,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1196,
      644,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "click: start here. drag, or click a\nletter: only this part plays",
     "patching_rect": [
      2105,
      207,
      260,
      31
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
     "textjustification": 0,
     "id": "obj-53",
     "presentation": 1,
     "presentation_rect": [
      644.0,
      196.0,
      186.0,
      32.0
     ],
     "presentation_linecount": 2
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1004,
      548,
      110,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "find the phrases",
     "texton": "find the phrases",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-54",
     "presentation": 1,
     "presentation_rect": [
      716.0,
      91.0,
      110.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "findphrases",
     "patching_rect": [
      1004,
      598,
      84,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1004,
      644,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      860,
      548,
      90,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "open file",
     "texton": "open file",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-57",
     "presentation": 1,
     "presentation_rect": [
      364.0,
      91.0,
      90.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "opendialog sound",
     "patching_rect": [
      860,
      598,
      110,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend file",
     "patching_rect": [
      860,
      650,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      860,
      700,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      524,
      435,
      220,
      28
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "bx.strip.js",
     "varname": "strip",
     "parameter_enable": 0,
     "border": 0,
     "id": "obj-61",
     "presentation": 1,
     "presentation_rect": [
      16.0,
      120.0,
      810.0,
      66.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r bx.strip",
     "patching_rect": [
      524,
      390,
      82,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      524,
      495,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "patching_rect": [
      1496,
      342,
      160,
      29
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 20,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "textjustification": 0,
     "id": "obj-64",
     "presentation": 1,
     "presentation_rect": [
      480.0,
      4.0,
      440.0,
      30.0
     ],
     "varname": "state"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "patching_rect": [
      1496,
      408,
      160,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.72,
      0.72,
      0.72,
      1.0
     ],
     "linecount": 1,
     "textjustification": 0,
     "id": "obj-65",
     "presentation": 1,
     "presentation_rect": [
      922.0,
      16.0,
      96.0,
      22.0
     ],
     "varname": "loudness"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "2  SOUNDS",
     "patching_rect": [
      2105,
      242,
      106,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 17,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-66",
     "presentation": 1,
     "presentation_rect": [
      16.0,
      252.0,
      300.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "BOXES",
     "patching_rect": [
      2105,
      272,
      63,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 14,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-67",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      290.0,
      70.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1292,
      780,
      124,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "TURN ON",
     "texton": "ON",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "knowbox",
     "id": "obj-68",
     "presentation": 1,
     "presentation_rect": [
      102.0,
      290.0,
      124.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend knowbox",
     "patching_rect": [
      1292,
      831,
      115,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1292,
      876,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "takes",
     "patching_rect": [
      2105,
      298,
      40,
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
     "textjustification": 0,
     "id": "obj-71",
     "presentation": 1,
     "presentation_rect": [
      56.0,
      318.0,
      40.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "recordings",
     "patching_rect": [
      2105,
      321,
      65,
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
     "textjustification": 0,
     "id": "obj-72",
     "presentation": 1,
     "presentation_rect": [
      146.0,
      318.0,
      80.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "place",
     "patching_rect": [
      2105,
      344,
      40,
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
     "textjustification": 0,
     "id": "obj-73",
     "presentation": 1,
     "presentation_rect": [
      268.0,
      318.0,
      60.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "what it hears",
     "patching_rect": [
      2105,
      367,
      76,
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
     "textjustification": 0,
     "id": "obj-74",
     "presentation": 1,
     "presentation_rect": [
      368.0,
      318.0,
      90.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      860,
      435,
      220,
      28
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "bx.slots.js",
     "varname": "slots",
     "parameter_enable": 0,
     "border": 0,
     "id": "obj-75",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      338.0,
      452.0,
      252.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r bx.slots",
     "patching_rect": [
      860,
      390,
      82,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      860,
      495,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TAKES OF BOX 1",
     "patching_rect": [
      1496,
      474,
      160,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-78",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      632.0,
      150.0,
      18.0
     ],
     "varname": "listname"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "click one to hear it, its cross to delete it",
     "patching_rect": [
      2105,
      390,
      203,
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
     "textjustification": 0,
     "id": "obj-79",
     "presentation": 1,
     "presentation_rect": [
      182.0,
      632.0,
      290.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      1148,
      435,
      180,
      28
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "bx.takes.js",
     "varname": "takes",
     "parameter_enable": 0,
     "border": 0,
     "id": "obj-80",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      652.0,
      452.0,
      100.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r bx.list",
     "patching_rect": [
      1148,
      390,
      75,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1148,
      495,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE CHOSEN BOX",
     "patching_rect": [
      20,
      2550,
      122,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "BOX 1",
     "patching_rect": [
      1496,
      540,
      160,
      23
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 15,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-84",
     "presentation": 1,
     "presentation_rect": [
      950.0,
      70.0,
      100.0,
      24.0
     ],
     "varname": "boxname"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      20,
      2595,
      128,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "RECORD A TAKE",
     "texton": "RECORD A TAKE",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "record",
     "id": "obj-85",
     "presentation": 1,
     "presentation_rect": [
      852.0,
      96.0,
      128.0,
      32.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend record",
     "patching_rect": [
      20,
      2646,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      20,
      2691,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      200,
      2595,
      136,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "throw away the last take",
     "texton": "throw away the last take",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-88",
     "presentation": 1,
     "presentation_rect": [
      1064.0,
      96.0,
      136.0,
      32.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "away",
     "patching_rect": [
      200,
      2646,
      42,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      200,
      2691,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      392,
      2595,
      80,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "next box",
     "texton": "next box",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-91",
     "presentation": 1,
     "presentation_rect": [
      984.0,
      96.0,
      76.0,
      32.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "next",
     "patching_rect": [
      392,
      2646,
      39,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      392,
      2691,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-93"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      20,
      2775,
      130,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "load a recording",
     "texton": "load a recording",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-94",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      597.0,
      120.0,
      26.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "opendialog sound",
     "patching_rect": [
      20,
      2826,
      110,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-95"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend load",
     "patching_rect": [
      20,
      2877,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-96"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      20,
      2928,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "its place",
     "patching_rect": [
      2105,
      413,
      54,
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
     "textjustification": 0,
     "id": "obj-98",
     "presentation": 1,
     "presentation_rect": [
      148.0,
      600.0,
      54.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "patching_rect": [
      224,
      2775,
      130,
      21
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "no place"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "varname": "place",
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "id": "obj-99",
     "presentation": 1,
     "presentation_rect": [
      202.0,
      599.0,
      150.0,
      22.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend place",
     "patching_rect": [
      224,
      2826,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      224,
      2877,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-101"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      428,
      2775,
      110,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "clear this box",
     "texton": "clear this box",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-102",
     "presentation": 1,
     "presentation_rect": [
      362.0,
      597.0,
      110.0,
      26.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "clearbox",
     "patching_rect": [
      428,
      2826,
      65,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      428,
      2871,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-104"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE STAGE",
     "patching_rect": [
      668,
      2550,
      83,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "how many",
     "patching_rect": [
      2105,
      436,
      64,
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
     "textjustification": 0,
     "id": "obj-106",
     "presentation": 1,
     "presentation_rect": [
      358.0,
      292.0,
      70.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "number",
     "patching_rect": [
      668,
      2595,
      50,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 1,
     "maximum": 12,
     "varname": "boxes",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-107",
     "presentation": 1,
     "presentation_rect": [
      428.0,
      290.0,
      44.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend boxes",
     "patching_rect": [
      668,
      2646,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-108"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      668,
      2697,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-109"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pedal 1",
     "patching_rect": [
      2105,
      459,
      50,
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
     "textjustification": 0,
     "id": "obj-110",
     "presentation": 1,
     "presentation_rect": [
      852.0,
      138.0,
      48.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "number",
     "patching_rect": [
      812,
      2595,
      50,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 0,
     "maximum": 127,
     "varname": "pedal1",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-111",
     "presentation": 1,
     "presentation_rect": [
      900.0,
      136.0,
      44.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend pedal1",
     "patching_rect": [
      812,
      2646,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-112"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      812,
      2697,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-113"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pedal 2",
     "patching_rect": [
      2105,
      482,
      50,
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
     "textjustification": 0,
     "id": "obj-114",
     "presentation": 1,
     "presentation_rect": [
      956.0,
      138.0,
      48.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "number",
     "patching_rect": [
      956,
      2595,
      50,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 0,
     "maximum": 127,
     "varname": "pedal2",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-115",
     "presentation": 1,
     "presentation_rect": [
      1004.0,
      136.0,
      44.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend pedal2",
     "patching_rect": [
      956,
      2646,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-116"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      956,
      2697,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-117"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1100,
      2595,
      136,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "clear all takes",
     "texton": "clear all takes",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-118",
     "presentation": 1,
     "presentation_rect": [
      1064.0,
      198.0,
      136.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "cleartakes",
     "patching_rect": [
      1100,
      2646,
      78,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1100,
      2691,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-120"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RECORDING",
     "patching_rect": [
      2105,
      505,
      100,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 14,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-121",
     "presentation": 1,
     "presentation_rect": [
      852.0,
      70.0,
      96.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pedal 1 or R: record, stop (twice: throw away)",
     "patching_rect": [
      2105,
      531,
      235,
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
     "textjustification": 0,
     "id": "obj-122",
     "presentation": 1,
     "presentation_rect": [
      852.0,
      162.0,
      340.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pedal 2 or N: next box",
     "patching_rect": [
      2105,
      554,
      122,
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
     "textjustification": 0,
     "id": "obj-123",
     "presentation": 1,
     "presentation_rect": [
      852.0,
      182.0,
      200.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "patching_rect": [
      1496,
      606,
      160,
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
     "textjustification": 0,
     "id": "obj-124",
     "presentation": 1,
     "presentation_rect": [
      1064.0,
      138.0,
      136.0,
      20.0
     ],
     "varname": "lastpedal"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "ctlin",
     "patching_rect": [
      668,
      2775,
      120,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "patching_rect": [
      668,
      2826,
      79,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-126"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend pedal",
     "patching_rect": [
      668,
      2877,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-127"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      668,
      2928,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-128"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIDI pedals",
     "patching_rect": [
      824,
      2776,
      74,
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
     "id": "obj-129"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "active",
     "patching_rect": [
      956,
      2775,
      50,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-130"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "key",
     "patching_rect": [
      1076,
      2775,
      50,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-131"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "keyup",
     "patching_rect": [
      1196,
      2775,
      50,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-132"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "patching_rect": [
      1076,
      2835,
      60,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-133"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "patching_rect": [
      1196,
      2835,
      60,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-134"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend key",
     "patching_rect": [
      1076,
      2888,
      80,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-135"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend keyup",
     "patching_rect": [
      1196,
      2888,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-136"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1076,
      2940,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1196,
      2940,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-138"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "keys R and N, only while this window is in front",
     "patching_rect": [
      1268,
      2776,
      180,
      31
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
     "linecount": 2,
     "id": "obj-139"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SETTINGS",
     "patching_rect": [
      524,
      780,
      74,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-140"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HOW THE BOXES SOUND",
     "patching_rect": [
      2105,
      577,
      150,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-141",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      758.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      524,
      825,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "threshold",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_threshold",
       "parameter_shortname": "you play above",
       "parameter_mmin": -70.0,
       "parameter_mmax": 0.0,
       "parameter_initial": [
        -45
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-142",
     "presentation": 1,
     "presentation_rect": [
      16.0,
      192.0,
      190.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend threshold",
     "patching_rect": [
      524,
      894,
      128,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-143"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      524,
      939,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-144"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      728,
      825,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "alike",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_alike",
       "parameter_shortname": "the same box: from",
       "parameter_mmin": 90.0,
       "parameter_mmax": 99.0,
       "parameter_initial": [
        95.5
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-145",
     "presentation": 1,
     "presentation_rect": [
      226.0,
      192.0,
      190.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend alike",
     "patching_rect": [
      728,
      894,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-146"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      728,
      939,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-147"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      932,
      825,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "reclevel",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_reclevel",
       "parameter_shortname": "level of the takes",
       "parameter_mmin": -70.0,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-148",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      778.0,
      220.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend reclevel",
     "patching_rect": [
      932,
      894,
      121,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-149"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      932,
      939,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-150"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1136,
      825,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "placelevel",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_placelevel",
       "parameter_shortname": "level of the place",
       "parameter_mmin": -70.0,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-151",
     "presentation": 1,
     "presentation_rect": [
      252.0,
      778.0,
      220.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend placelevel",
     "patching_rect": [
      1136,
      894,
      134,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-152"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1136,
      939,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-153"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      524,
      1020,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "praclevel",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_praclevel",
       "parameter_shortname": "level of the file",
       "parameter_mmin": -70.0,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-154",
     "presentation": 1,
     "presentation_rect": [
      436.0,
      192.0,
      190.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend praclevel",
     "patching_rect": [
      524,
      1089,
      128,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-155"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      524,
      1134,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-156"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      728,
      1020,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "dronelevel",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_dronelevel",
       "parameter_shortname": "level",
       "parameter_mmin": -70.0,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-157",
     "presentation": 1,
     "presentation_rect": [
      772.0,
      374.0,
      124.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dronelevel",
     "patching_rect": [
      728,
      1089,
      134,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-158"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      728,
      1134,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-159"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      932,
      1020,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "fades",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_fades",
       "parameter_shortname": "a take fades out in",
       "parameter_mmin": 0.2,
       "parameter_mmax": 15.0,
       "parameter_initial": [
        2.5
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f s",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-160",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      828.0,
      220.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fades",
     "patching_rect": [
      932,
      1089,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-161"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      932,
      1134,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-162"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1136,
      1020,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "stays",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_stays",
       "parameter_shortname": "place stays",
       "parameter_mmin": 0.0,
       "parameter_mmax": 30.0,
       "parameter_initial": [
        4
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f s",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-163",
     "presentation": 1,
     "presentation_rect": [
      252.0,
      828.0,
      220.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend stays",
     "patching_rect": [
      1136,
      1089,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-164"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1136,
      1134,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-165"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      524,
      1215,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "dronetones",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_dronetones",
       "parameter_shortname": "new tones a phrase",
       "parameter_mmin": 1.0,
       "parameter_mmax": 6.0,
       "parameter_initial": [
        2
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-166",
     "presentation": 1,
     "presentation_rect": [
      772.0,
      424.0,
      124.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dronetones",
     "patching_rect": [
      524,
      1284,
      134,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-167"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      524,
      1329,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-168"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      728,
      1215,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "dronemost",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_dronemost",
       "parameter_shortname": "tones at most",
       "parameter_mmin": 2.0,
       "parameter_mmax": 24.0,
       "parameter_initial": [
        16
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-169",
     "presentation": 1,
     "presentation_rect": [
      772.0,
      474.0,
      124.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dronemost",
     "patching_rect": [
      728,
      1284,
      128,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-170"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      728,
      1329,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-171"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      932,
      1215,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "droneenter",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_droneenter",
       "parameter_shortname": "a tone enters in",
       "parameter_mmin": 1.0,
       "parameter_mmax": 30.0,
       "parameter_initial": [
        9
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f s",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-172",
     "presentation": 1,
     "presentation_rect": [
      772.0,
      524.0,
      124.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend droneenter",
     "patching_rect": [
      932,
      1284,
      134,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-173"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      932,
      1329,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-174"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1136,
      1215,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "droneend",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_droneend",
       "parameter_shortname": "the ending lasts",
       "parameter_mmin": 5.0,
       "parameter_mmax": 180.0,
       "parameter_initial": [
        60
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f s",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-175",
     "presentation": 1,
     "presentation_rect": [
      772.0,
      574.0,
      124.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend droneend",
     "patching_rect": [
      1136,
      1284,
      121,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-176"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1136,
      1329,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-177"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DRONE",
     "patching_rect": [
      2105,
      600,
      65,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 14,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-178",
     "presentation": 1,
     "presentation_rect": [
      772.0,
      290.0,
      120.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1292,
      255,
      124,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "TURN ON",
     "texton": "ON",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "dronebutton",
     "id": "obj-179",
     "presentation": 1,
     "presentation_rect": [
      772.0,
      316.0,
      124.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend dronebutton",
     "patching_rect": [
      1292,
      306,
      141,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-180"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1292,
      351,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-181"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "patching_rect": [
      1496,
      672,
      160,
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
     "textjustification": 0,
     "id": "obj-182",
     "presentation": 1,
     "presentation_rect": [
      772.0,
      344.0,
      124.0,
      20.0
     ],
     "varname": "dronecount"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FRAGMENTS: THE SLICES",
     "patching_rect": [
      20,
      1260,
      171,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-183"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FRAGMENTS",
     "patching_rect": [
      2105,
      626,
      103,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 14,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-184",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      290.0,
      108.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      20,
      1305,
      168,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "TURN ON",
     "texton": "ON",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "section",
     "id": "obj-185",
     "presentation": 1,
     "presentation_rect": [
      1032.0,
      290.0,
      168.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend section",
     "patching_rect": [
      20,
      1356,
      115,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-186"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      20,
      1401,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-187"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "bx.measure bx.live",
     "patching_rect": [
      392,
      1407,
      125,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-188"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r bx.measure",
     "patching_rect": [
      392,
      1356,
      95,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-189"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "measured",
     "patching_rect": [
      392,
      1458,
      70,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-190"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      392,
      1509,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-191"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FluCoMa measures your playing",
     "patching_rect": [
      392,
      1560,
      174,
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
     "id": "obj-192"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "slices play in your silences",
     "patching_rect": [
      2105,
      652,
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
     "textjustification": 0,
     "id": "obj-193",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      318.0,
      160.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "patching_rect": [
      1496,
      738,
      160,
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
     "textjustification": 0,
     "id": "obj-194",
     "presentation": 1,
     "presentation_rect": [
      1082.0,
      318.0,
      118.0,
      20.0
     ],
     "varname": "slicesready"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      1292,
      150,
      150,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "varname": "input",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "textoffcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "microphone",
        "a file"
       ],
       "parameter_longname": "bx_input",
       "parameter_shortname": "input",
       "parameter_mmax": 1,
       "parameter_type": 2,
       "parameter_unitstyle": 9,
       "parameter_modmode": 0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-195",
     "presentation": 1,
     "presentation_rect": [
      76.0,
      93.0,
      180.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend input",
     "patching_rect": [
      1292,
      201,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-196"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1292,
      231,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-197"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE SLICES AND YOU",
     "patching_rect": [
      2105,
      675,
      133,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-198",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      342.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "loudness",
     "patching_rect": [
      2105,
      698,
      58,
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
     "textjustification": 0,
     "id": "obj-199",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      362.0,
      70.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      20,
      1650,
      150,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "varname": "relloud",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "textoffcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "free",
        "the same",
        "the reverse"
       ],
       "parameter_longname": "bx_relloud",
       "parameter_shortname": "relloud",
       "parameter_mmax": 2,
       "parameter_type": 2,
       "parameter_unitstyle": 9,
       "parameter_modmode": 0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-200",
     "presentation": 1,
     "presentation_rect": [
      992.0,
      361.0,
      208.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend relloud",
     "patching_rect": [
      20,
      1701,
      115,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-201"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      20,
      1746,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-202"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pitch",
     "patching_rect": [
      2105,
      721,
      40,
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
     "textjustification": 0,
     "id": "obj-203",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      387.0,
      70.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      224,
      1650,
      150,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "varname": "relpitch",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "textoffcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "free",
        "the same",
        "the reverse"
       ],
       "parameter_longname": "bx_relpitch",
       "parameter_shortname": "relpitch",
       "parameter_mmax": 2,
       "parameter_type": 2,
       "parameter_unitstyle": 9,
       "parameter_modmode": 0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-204",
     "presentation": 1,
     "presentation_rect": [
      992.0,
      386.0,
      208.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend relpitch",
     "patching_rect": [
      224,
      1701,
      121,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-205"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      224,
      1746,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-206"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "brightness",
     "patching_rect": [
      2105,
      744,
      65,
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
     "textjustification": 0,
     "id": "obj-207",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      412.0,
      70.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      428,
      1650,
      150,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "varname": "relbright",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "textoffcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "free",
        "the same",
        "the reverse"
       ],
       "parameter_longname": "bx_relbright",
       "parameter_shortname": "relbright",
       "parameter_mmax": 2,
       "parameter_type": 2,
       "parameter_unitstyle": 9,
       "parameter_modmode": 0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-208",
     "presentation": 1,
     "presentation_rect": [
      992.0,
      411.0,
      208.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend relbright",
     "patching_rect": [
      428,
      1701,
      128,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-209"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      428,
      1746,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-210"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "speed",
     "patching_rect": [
      2105,
      767,
      44,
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
     "textjustification": 0,
     "id": "obj-211",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      437.0,
      70.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      632,
      1650,
      150,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "varname": "relspeed",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "textoffcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "free",
        "the same",
        "the reverse"
       ],
       "parameter_longname": "bx_relspeed",
       "parameter_shortname": "relspeed",
       "parameter_mmax": 2,
       "parameter_type": 2,
       "parameter_unitstyle": 9,
       "parameter_modmode": 0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-212",
     "presentation": 1,
     "presentation_rect": [
      992.0,
      436.0,
      208.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend relspeed",
     "patching_rect": [
      632,
      1701,
      121,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-213"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      632,
      1746,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-214"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ENVELOPE FOLLOWS YOUR ...",
     "patching_rect": [
      2105,
      790,
      179,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-215",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      466.0,
      186.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "from (s)",
     "patching_rect": [
      2105,
      813,
      52,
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
     "textjustification": 0,
     "id": "obj-216",
     "presentation": 1,
     "presentation_rect": [
      1109.0,
      466.0,
      48.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to (s)",
     "patching_rect": [
      2105,
      836,
      40,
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
     "textjustification": 0,
     "id": "obj-217",
     "presentation": 1,
     "presentation_rect": [
      1157.0,
      466.0,
      40.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "fade in",
     "patching_rect": [
      2105,
      859,
      47,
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
     "textjustification": 0,
     "id": "obj-218",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      487.0,
      55.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "patching_rect": [
      20,
      1845,
      120,
      21
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "nothing",
      ",",
      "loudness",
      ",",
      "pitch",
      ",",
      "brightness",
      ",",
      "speed"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "varname": "insrc",
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "id": "obj-219",
     "presentation": 1,
     "presentation_rect": [
      976.0,
      486.0,
      130.0,
      22.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend insrc",
     "patching_rect": [
      20,
      1896,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-220"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      20,
      1941,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-221"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      224,
      1845,
      150,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "varname": "indir",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "textoffcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "the same",
        "the reverse"
       ],
       "parameter_longname": "bx_indir",
       "parameter_shortname": "indir",
       "parameter_mmax": 1,
       "parameter_type": 2,
       "parameter_unitstyle": 9,
       "parameter_modmode": 0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-222",
     "presentation": 1,
     "presentation_rect": [
      976.0,
      510.0,
      130.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend indir",
     "patching_rect": [
      224,
      1896,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-223"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      224,
      1941,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-224"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "patching_rect": [
      428,
      1845,
      60,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 0.002,
     "maximum": 5,
     "format": 6,
     "numdecimalplaces": 3,
     "varname": "inlo",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-225",
     "presentation": 1,
     "presentation_rect": [
      1111.0,
      486.0,
      43.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend inlo",
     "patching_rect": [
      428,
      1896,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-226"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      428,
      1941,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-227"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "patching_rect": [
      608,
      1845,
      60,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 0.002,
     "maximum": 5,
     "format": 6,
     "numdecimalplaces": 3,
     "varname": "inhi",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-228",
     "presentation": 1,
     "presentation_rect": [
      1157.0,
      486.0,
      43.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend inhi",
     "patching_rect": [
      608,
      1896,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-229"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      608,
      1941,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-230"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "length",
     "patching_rect": [
      2105,
      882,
      44,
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
     "textjustification": 0,
     "id": "obj-231",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      537.0,
      55.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "patching_rect": [
      20,
      2040,
      120,
      21
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "nothing",
      ",",
      "loudness",
      ",",
      "pitch",
      ",",
      "brightness",
      ",",
      "speed"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "varname": "lensrc",
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "id": "obj-232",
     "presentation": 1,
     "presentation_rect": [
      976.0,
      536.0,
      130.0,
      22.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lensrc",
     "patching_rect": [
      20,
      2091,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-233"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      20,
      2136,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-234"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      224,
      2040,
      150,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "varname": "lendir",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "textoffcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "the same",
        "the reverse"
       ],
       "parameter_longname": "bx_lendir",
       "parameter_shortname": "lendir",
       "parameter_mmax": 1,
       "parameter_type": 2,
       "parameter_unitstyle": 9,
       "parameter_modmode": 0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-235",
     "presentation": 1,
     "presentation_rect": [
      976.0,
      560.0,
      130.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lendir",
     "patching_rect": [
      224,
      2091,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-236"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      224,
      2136,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-237"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "patching_rect": [
      428,
      2040,
      60,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 0.002,
     "maximum": 5,
     "format": 6,
     "numdecimalplaces": 3,
     "varname": "lenlo",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-238",
     "presentation": 1,
     "presentation_rect": [
      1111.0,
      536.0,
      43.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lenlo",
     "patching_rect": [
      428,
      2091,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-239"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      428,
      2136,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-240"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "patching_rect": [
      608,
      2040,
      60,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 0.002,
     "maximum": 5,
     "format": 6,
     "numdecimalplaces": 3,
     "varname": "lenhi",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-241",
     "presentation": 1,
     "presentation_rect": [
      1157.0,
      536.0,
      43.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lenhi",
     "patching_rect": [
      608,
      2091,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-242"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      608,
      2136,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-243"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "fade out",
     "patching_rect": [
      2105,
      905,
      54,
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
     "textjustification": 0,
     "id": "obj-244",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      587.0,
      55.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "patching_rect": [
      20,
      2235,
      120,
      21
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "nothing",
      ",",
      "loudness",
      ",",
      "pitch",
      ",",
      "brightness",
      ",",
      "speed"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "varname": "outsrc",
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "id": "obj-245",
     "presentation": 1,
     "presentation_rect": [
      976.0,
      586.0,
      130.0,
      22.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend outsrc",
     "patching_rect": [
      20,
      2286,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-246"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      20,
      2331,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-247"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      224,
      2235,
      150,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "varname": "outdir",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "activebgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "textoffcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_enum": [
        "the same",
        "the reverse"
       ],
       "parameter_longname": "bx_outdir",
       "parameter_shortname": "outdir",
       "parameter_mmax": 1,
       "parameter_type": 2,
       "parameter_unitstyle": 9,
       "parameter_modmode": 0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-248",
     "presentation": 1,
     "presentation_rect": [
      976.0,
      610.0,
      130.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend outdir",
     "patching_rect": [
      224,
      2286,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-249"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      224,
      2331,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-250"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "patching_rect": [
      428,
      2235,
      60,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 0.002,
     "maximum": 5,
     "format": 6,
     "numdecimalplaces": 3,
     "varname": "outlo",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-251",
     "presentation": 1,
     "presentation_rect": [
      1111.0,
      586.0,
      43.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend outlo",
     "patching_rect": [
      428,
      2286,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-252"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      428,
      2331,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-253"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "patching_rect": [
      608,
      2235,
      60,
      21
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "minimum": 0.002,
     "maximum": 5,
     "format": 6,
     "numdecimalplaces": 3,
     "varname": "outhi",
     "bgcolor": [
      1,
      1,
      1,
      1
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "id": "obj-254",
     "presentation": 1,
     "presentation_rect": [
      1157.0,
      586.0,
      43.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend outhi",
     "patching_rect": [
      608,
      2286,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-255"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      608,
      2331,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-256"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE SILENCES",
     "patching_rect": [
      2105,
      928,
      94,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "textjustification": 0,
     "id": "obj-257",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      636.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      860,
      1650,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "gap",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_gap",
       "parameter_shortname": "softer than you by",
       "parameter_mmin": 4.0,
       "parameter_mmax": 40.0,
       "parameter_initial": [
        14
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-258",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      654.0,
      135.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend gap",
     "patching_rect": [
      860,
      1719,
      88,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-259"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      860,
      1764,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-260"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1088,
      1650,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "wait",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_wait",
       "parameter_shortname": "for at least",
       "parameter_mmin": 0.1,
       "parameter_mmax": 3.0,
       "parameter_initial": [
        0.3
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f s",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-261",
     "presentation": 1,
     "presentation_rect": [
      1065.0,
      654.0,
      135.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend wait",
     "patching_rect": [
      1088,
      1719,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-262"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1088,
      1764,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-263"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      860,
      1845,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "goon",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_goon",
       "parameter_shortname": "go on for",
       "parameter_mmin": 0.0,
       "parameter_mmax": 40.0,
       "parameter_initial": [
        12
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f s",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-264",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      698.0,
      135.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend goon",
     "patching_rect": [
      860,
      1914,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-265"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      860,
      1959,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-266"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1088,
      1845,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "slicelevel",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "slidercolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "tricolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "trioncolor": [
      1.0,
      0.55,
      0.42,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bx_slicelevel",
       "parameter_shortname": "level of the slices",
       "parameter_mmin": -70.0,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-267",
     "presentation": 1,
     "presentation_rect": [
      1065.0,
      698.0,
      135.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend slicelevel",
     "patching_rect": [
      1088,
      1914,
      134,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-268"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1088,
      1959,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-269"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      860,
      2055,
      280,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "the whole recorded phrase too",
     "texton": "the whole recorded phrase too",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.06,
      0.06,
      0.06,
      1
     ],
     "rounded": 4.0,
     "varname": "whole",
     "id": "obj-270",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      750.0,
      280.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend whole",
     "patching_rect": [
      860,
      2106,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-271"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      860,
      2151,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-272"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1076,
      2025,
      180,
      24
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 0,
     "text": "THE MAP: choose the slices",
     "texton": "THE MAP: choose the slices",
     "parameter_enable": 0,
     "fontsize": 11.0,
     "bgcolor": [
      0.36,
      0.36,
      0.385,
      1.0
     ],
     "usegradient": 0,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "bgoncolor": [
      0.86,
      0.62,
      0.2,
      1
     ],
     "usebgoncolor": 1,
     "usetextovercolor": 0,
     "textoncolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "rounded": 4.0,
     "id": "obj-273",
     "presentation": 1,
     "presentation_rect": [
      920.0,
      784.0,
      280.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "open",
     "patching_rect": [
      1076,
      2106,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-274"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pcontrol",
     "patching_rect": [
      1076,
      2151,
      65,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-275"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "bx.map",
     "patching_rect": [
      1076,
      2196,
      70,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-276"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "its own window",
     "patching_rect": [
      1172,
      2198,
      89,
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
     "id": "obj-277"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Ready",
     "patching_rect": [
      1496,
      804,
      160,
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
     "linecount": 1,
     "textjustification": 0,
     "id": "obj-278",
     "presentation": 1,
     "presentation_rect": [
      482.0,
      33.0,
      440.0,
      20.0
     ],
     "varname": "status"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LABELS of the presentation",
     "patching_rect": [
      2105,
      74,
      200,
      20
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
     "fontface": 1,
     "id": "obj-287"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      2089,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgcolor": [
      0.255,
      0.255,
      0.268,
      1.0
     ],
     "rounded": 6,
     "border": 0,
     "background": 1,
     "mode": 0,
     "angle": 270.0,
     "proportion": 0.5,
     "id": "obj-279",
     "presentation": 1,
     "presentation_rect": [
      842.0,
      66.0,
      364.0,
      166.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      1778,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgcolor": [
      0.255,
      0.255,
      0.268,
      1.0
     ],
     "rounded": 6,
     "border": 0,
     "background": 1,
     "mode": 0,
     "angle": 270.0,
     "proportion": 0.5,
     "id": "obj-280",
     "presentation": 1,
     "presentation_rect": [
      12.0,
      284.0,
      468.0,
      626.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      1956,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgcolor": [
      0.255,
      0.255,
      0.268,
      1.0
     ],
     "rounded": 6,
     "border": 0,
     "background": 1,
     "mode": 0,
     "angle": 270.0,
     "proportion": 0.5,
     "id": "obj-281",
     "presentation": 1,
     "presentation_rect": [
      488.0,
      284.0,
      268.0,
      626.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      2060,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgcolor": [
      0.255,
      0.255,
      0.268,
      1.0
     ],
     "rounded": 6,
     "border": 0,
     "background": 1,
     "mode": 0,
     "angle": 270.0,
     "proportion": 0.5,
     "id": "obj-282",
     "presentation": 1,
     "presentation_rect": [
      764.0,
      284.0,
      140.0,
      626.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      2115,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgcolor": [
      0.255,
      0.255,
      0.268,
      1.0
     ],
     "rounded": 6,
     "border": 0,
     "background": 1,
     "mode": 0,
     "angle": 270.0,
     "proportion": 0.5,
     "id": "obj-283",
     "presentation": 1,
     "presentation_rect": [
      912.0,
      284.0,
      296.0,
      626.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1868,
      1792,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgcolor": [
      0.205,
      0.205,
      0.215,
      1.0
     ],
     "rounded": 6,
     "border": 0,
     "background": 1,
     "mode": 0,
     "angle": 270.0,
     "proportion": 0.5,
     "id": "obj-284",
     "presentation": 1,
     "presentation_rect": [
      4.0,
      58.0,
      1212.0,
      182.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1868,
      1863,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgcolor": [
      0.205,
      0.205,
      0.215,
      1.0
     ],
     "rounded": 6,
     "border": 0,
     "background": 1,
     "mode": 0,
     "angle": 270.0,
     "proportion": 0.5,
     "id": "obj-285",
     "presentation": 1,
     "presentation_rect": [
      4.0,
      248.0,
      1212.0,
      670.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1868,
      2117,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgcolor": [
      0.205,
      0.205,
      0.215,
      1.0
     ],
     "rounded": 6,
     "border": 0,
     "background": 1,
     "mode": 0,
     "angle": 270.0,
     "proportion": 0.5,
     "id": "obj-286",
     "presentation": 1,
     "presentation_rect": [
      4.0,
      926.0,
      1212.0,
      618.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-4",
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
      "obj-4",
      1
     ],
     "destination": [
      "obj-10",
      1
     ],
     "midpoints": [
      120.5,
      175,
      120.5,
      245,
      131.5,
      245,
      131.5,
      250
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
      "obj-10",
      0
     ],
     "midpoints": [
      185.5,
      175,
      185.5,
      235,
      40,
      235,
      40,
      245,
      29.5,
      245,
      29.5,
      250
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
      "obj-10",
      1
     ],
     "midpoints": [
      256.5,
      175,
      256.5,
      245,
      131.5,
      245,
      131.5,
      250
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
      "obj-10",
      0
     ],
     "midpoints": [
      317.5,
      175,
      317.5,
      215,
      20,
      215,
      20,
      245,
      29.5,
      245,
      29.5,
      250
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
      "obj-10",
      1
     ],
     "midpoints": [
      388.5,
      175,
      388.5,
      225,
      131.5,
      225,
      131.5,
      250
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
      "obj-10",
      0
     ],
     "midpoints": [
      437.5,
      175,
      437.5,
      195,
      50,
      195,
      50,
      240,
      29.5,
      240,
      29.5,
      250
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
      "obj-10",
      1
     ],
     "midpoints": [
      488.5,
      175,
      488.5,
      205,
      140,
      205,
      140,
      240,
      131.5,
      240,
      131.5,
      250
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
      "obj-10",
      0
     ],
     "midpoints": [
      615.5,
      150,
      615.5,
      155,
      620,
      155,
      620,
      185,
      40,
      185,
      40,
      230,
      35,
      230,
      35,
      245,
      29.5,
      245,
      29.5,
      250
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
      "obj-10",
      1
     ],
     "midpoints": [
      666.5,
      150,
      666.5,
      285,
      145,
      285,
      145,
      250,
      135,
      250,
      135,
      245,
      131.5,
      245,
      131.5,
      250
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
      "obj-10",
      0
     ],
     "midpoints": [
      653.5,
      125,
      640,
      125,
      640,
      120,
      600,
      120,
      600,
      145,
      10,
      145,
      10,
      250,
      25,
      250,
      25,
      245,
      29.5,
      245,
      29.5,
      250
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      1
     ],
     "destination": [
      "obj-10",
      1
     ],
     "midpoints": [
      714.5,
      125,
      714.5,
      130,
      730,
      130,
      730,
      95,
      135,
      95,
      135,
      205,
      125,
      205,
      125,
      245,
      131.5,
      245,
      131.5,
      250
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
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      1
     ],
     "destination": [
      "obj-14",
      1
     ],
     "midpoints": [
      55.0,
      305,
      55.0,
      520,
      131.5,
      520,
      131.5,
      535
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
      "obj-14",
      0
     ],
     "midpoints": [
      197.5,
      515,
      197.5,
      530,
      29.5,
      530,
      29.5,
      535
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
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      0
     ],
     "destination": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      0
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-25",
      0
     ],
     "midpoints": [
      185.5,
      895,
      185.5,
      900,
      100,
      900,
      100,
      860,
      29.5,
      860,
      29.5,
      865
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      0
     ],
     "destination": [
      "obj-37",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      0
     ],
     "destination": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      0
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
      0
     ],
     "destination": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      0
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      0
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      0
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-75",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-77",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      0
     ],
     "destination": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      0
     ],
     "destination": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-89",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-89",
      0
     ],
     "destination": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      0
     ],
     "destination": [
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
      0
     ],
     "destination": [
      "obj-93",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-94",
      0
     ],
     "destination": [
      "obj-95",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-95",
      0
     ],
     "destination": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      0
     ],
     "destination": [
      "obj-97",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      0
     ],
     "destination": [
      "obj-100",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-101",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-102",
      0
     ],
     "destination": [
      "obj-103",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
      0
     ],
     "destination": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-108",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-109",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      0
     ],
     "destination": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      0
     ],
     "destination": [
      "obj-113",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
      0
     ],
     "destination": [
      "obj-116",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      0
     ],
     "destination": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-118",
      0
     ],
     "destination": [
      "obj-119",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-119",
      0
     ],
     "destination": [
      "obj-120",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
      0
     ],
     "destination": [
      "obj-126",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
      1
     ],
     "destination": [
      "obj-126",
      1
     ],
     "midpoints": [
      728.0,
      2800,
      728.0,
      2820,
      737.5,
      2820,
      737.5,
      2825
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      0
     ],
     "destination": [
      "obj-127",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-127",
      0
     ],
     "destination": [
      "obj-128",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-130",
      0
     ],
     "destination": [
      "obj-133",
      0
     ],
     "midpoints": [
      965.5,
      2800,
      965.5,
      2825,
      1085.5,
      2825,
      1085.5,
      2830
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-130",
      0
     ],
     "destination": [
      "obj-134",
      0
     ],
     "midpoints": [
      965.5,
      2800,
      965.5,
      2815,
      1195,
      2815,
      1195,
      2825,
      1205.5,
      2825,
      1205.5,
      2830
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      0
     ],
     "destination": [
      "obj-133",
      1
     ],
     "midpoints": [
      1085.5,
      2800,
      1085.5,
      2825,
      1126.5,
      2825,
      1126.5,
      2830
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-132",
      0
     ],
     "destination": [
      "obj-134",
      1
     ],
     "midpoints": [
      1205.5,
      2800,
      1205.5,
      2825,
      1246.5,
      2825,
      1246.5,
      2830
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-133",
      0
     ],
     "destination": [
      "obj-135",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-135",
      0
     ],
     "destination": [
      "obj-137",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-134",
      0
     ],
     "destination": [
      "obj-136",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      0
     ],
     "destination": [
      "obj-138",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-142",
      0
     ],
     "destination": [
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-143",
      0
     ],
     "destination": [
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-145",
      0
     ],
     "destination": [
      "obj-146",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-146",
      0
     ],
     "destination": [
      "obj-147",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-148",
      0
     ],
     "destination": [
      "obj-149",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-149",
      0
     ],
     "destination": [
      "obj-150",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      0
     ],
     "destination": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-152",
      0
     ],
     "destination": [
      "obj-153",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-154",
      0
     ],
     "destination": [
      "obj-155",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-155",
      0
     ],
     "destination": [
      "obj-156",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-157",
      0
     ],
     "destination": [
      "obj-158",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-158",
      0
     ],
     "destination": [
      "obj-159",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-160",
      0
     ],
     "destination": [
      "obj-161",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      0
     ],
     "destination": [
      "obj-162",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-163",
      0
     ],
     "destination": [
      "obj-164",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-164",
      0
     ],
     "destination": [
      "obj-165",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      0
     ],
     "destination": [
      "obj-167",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      0
     ],
     "destination": [
      "obj-168",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-169",
      0
     ],
     "destination": [
      "obj-170",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-170",
      0
     ],
     "destination": [
      "obj-171",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-172",
      0
     ],
     "destination": [
      "obj-173",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-173",
      0
     ],
     "destination": [
      "obj-174",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-175",
      0
     ],
     "destination": [
      "obj-176",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-176",
      0
     ],
     "destination": [
      "obj-177",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-179",
      0
     ],
     "destination": [
      "obj-180",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-180",
      0
     ],
     "destination": [
      "obj-181",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-185",
      0
     ],
     "destination": [
      "obj-186",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-186",
      0
     ],
     "destination": [
      "obj-187",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-189",
      0
     ],
     "destination": [
      "obj-188",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-188",
      0
     ],
     "destination": [
      "obj-190",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-190",
      0
     ],
     "destination": [
      "obj-191",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-195",
      0
     ],
     "destination": [
      "obj-196",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      0
     ],
     "destination": [
      "obj-197",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-200",
      0
     ],
     "destination": [
      "obj-201",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-201",
      0
     ],
     "destination": [
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-204",
      0
     ],
     "destination": [
      "obj-205",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-205",
      0
     ],
     "destination": [
      "obj-206",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      0
     ],
     "destination": [
      "obj-209",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-209",
      0
     ],
     "destination": [
      "obj-210",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-212",
      0
     ],
     "destination": [
      "obj-213",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-213",
      0
     ],
     "destination": [
      "obj-214",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-219",
      0
     ],
     "destination": [
      "obj-220",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-220",
      0
     ],
     "destination": [
      "obj-221",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-222",
      0
     ],
     "destination": [
      "obj-223",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-223",
      0
     ],
     "destination": [
      "obj-224",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      0
     ],
     "destination": [
      "obj-226",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-226",
      0
     ],
     "destination": [
      "obj-227",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-228",
      0
     ],
     "destination": [
      "obj-229",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-229",
      0
     ],
     "destination": [
      "obj-230",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-232",
      0
     ],
     "destination": [
      "obj-233",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      0
     ],
     "destination": [
      "obj-234",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-235",
      0
     ],
     "destination": [
      "obj-236",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-236",
      0
     ],
     "destination": [
      "obj-237",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-238",
      0
     ],
     "destination": [
      "obj-239",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-239",
      0
     ],
     "destination": [
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-241",
      0
     ],
     "destination": [
      "obj-242",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-242",
      0
     ],
     "destination": [
      "obj-243",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-245",
      0
     ],
     "destination": [
      "obj-246",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-246",
      0
     ],
     "destination": [
      "obj-247",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-248",
      0
     ],
     "destination": [
      "obj-249",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-249",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-251",
      0
     ],
     "destination": [
      "obj-252",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-252",
      0
     ],
     "destination": [
      "obj-253",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-254",
      0
     ],
     "destination": [
      "obj-255",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-255",
      0
     ],
     "destination": [
      "obj-256",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-258",
      0
     ],
     "destination": [
      "obj-259",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      0
     ],
     "destination": [
      "obj-260",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-261",
      0
     ],
     "destination": [
      "obj-262",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-262",
      0
     ],
     "destination": [
      "obj-263",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-264",
      0
     ],
     "destination": [
      "obj-265",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-265",
      0
     ],
     "destination": [
      "obj-266",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-267",
      0
     ],
     "destination": [
      "obj-268",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-268",
      0
     ],
     "destination": [
      "obj-269",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-270",
      0
     ],
     "destination": [
      "obj-271",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-271",
      0
     ],
     "destination": [
      "obj-272",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-273",
      0
     ],
     "destination": [
      "obj-274",
      0
     ],
     "midpoints": [
      1085.5,
      2050,
      855,
      2050,
      855,
      2100,
      1085.5,
      2100,
      1085.5,
      2105
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-274",
      0
     ],
     "destination": [
      "obj-275",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-275",
      0
     ],
     "destination": [
      "obj-276",
      0
     ]
    }
   }
  ]
 }
}