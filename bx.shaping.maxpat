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
   80.0,
   1204.0,
   610.0
  ],
  "openinpresentation": 1,
  "default_fontsize": 12.0,
  "default_fontname": "Arial",
  "gridsize": [
   10.0,
   10.0
  ],
  "editing_bgcolor": [
   0.205,
   0.205,
   0.215,
   1.0
  ],
  "locked_bgcolor": [
   0.205,
   0.205,
   0.215,
   1.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "PROCESSING",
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
     "text": "EQ of the partials, reverb, stretch, speed, pitch and shimmer, in steps. Every control goes to bx.sound.js.",
     "patching_rect": [
      20,
      36,
      700,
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
     "maxclass": "comment",
     "text": "THE BRAIN OF THE SOUNDS",
     "patching_rect": [
      20,
      105,
      186,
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
     "text": "r bx.sound",
     "patching_rect": [
      20,
      150,
      82,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "v8 bx.sound.js",
     "patching_rect": [
      20,
      202,
      120,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "forward bx.nowhere",
     "patching_rect": [
      20,
      255,
      130,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "3  PROCESSING",
     "patching_rect": [
      2080,
      100,
      146,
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
     "id": "obj-7",
     "presentation": 1,
     "presentation_rect": [
      8.0,
      4.0,
      170.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "STEPS",
     "patching_rect": [
      356,
      105,
      53,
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
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      356,
      150,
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
     "mode": 1,
     "text": "STEPS MOVE",
     "texton": "STEPS MOVE",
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
     "varname": "moving",
     "id": "obj-9",
     "presentation": 1,
     "presentation_rect": [
      180.0,
      6.0,
      110.0,
      28.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend moving",
     "patching_rect": [
      356,
      219,
      108,
      22.0
     ],
     "numinlets": 1,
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
     "text": "s bx.sound",
     "patching_rect": [
      356,
      264,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      512,
      150,
      352,
      34
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "bx.steps.js",
     "varname": "steps",
     "parameter_enable": 0,
     "border": 0,
     "id": "obj-12",
     "presentation": 1,
     "presentation_rect": [
      300.0,
      6.0,
      352.0,
      34.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r bx.steps",
     "patching_rect": [
      512,
      105,
      82,
      22.0
     ],
     "numinlets": 0,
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
     "text": "s bx.sound",
     "patching_rect": [
      512,
      225,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "how many",
     "patching_rect": [
      2080,
      130,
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
     "id": "obj-15",
     "presentation": 1,
     "presentation_rect": [
      658.0,
      11.0,
      62.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "number",
     "patching_rect": [
      956,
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
     "maximum": 8,
     "varname": "count",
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
     "id": "obj-16",
     "presentation": 1,
     "presentation_rect": [
      720.0,
      9.0,
      44.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend count",
     "patching_rect": [
      956,
      219,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      956,
      264,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "patching_rect": [
      1496,
      276,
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
     "id": "obj-19",
     "presentation": 1,
     "presentation_rect": [
      776.0,
      10.0,
      240.0,
      22.0
     ],
     "varname": "heard"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "every dyad that you play goes one step on; click a step to change it",
     "patching_rect": [
      2080,
      153,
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
     "id": "obj-20",
     "presentation": 1,
     "presentation_rect": [
      300.0,
      72.0,
      420.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1076,
      150,
      120,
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
     "text": "make this step plain",
     "texton": "make this step plain",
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
     "id": "obj-21",
     "presentation": 1,
     "presentation_rect": [
      300.0,
      46.0,
      130.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "plainstep",
     "patching_rect": [
      1076,
      219,
      80,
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
     "text": "s bx.sound",
     "patching_rect": [
      1076,
      264,
      82,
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
     "maxclass": "textbutton",
     "patching_rect": [
      1256,
      150,
      120,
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
     "text": "reverb, stretch, speed, pitch to all steps",
     "texton": "reverb, stretch, speed, pitch to all steps",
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
     "id": "obj-24",
     "presentation": 1,
     "presentation_rect": [
      436.0,
      46.0,
      240.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "toall",
     "patching_rect": [
      1256,
      219,
      80,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1256,
      264,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      20,
      690,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "glide",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_glide",
       "parameter_shortname": "a step takes",
       "parameter_mmin": 0.03,
       "parameter_mmax": 10.0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": " %.1f s",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-27",
     "presentation": 1,
     "presentation_rect": [
      776.0,
      44.0,
      190.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend glide",
     "patching_rect": [
      20,
      759,
      101,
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
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      20,
      804,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      224,
      690,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "differ",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_differ",
       "parameter_shortname": "new dyad: how sure",
       "parameter_mmin": 30.0,
       "parameter_mmax": 90.0,
       "parameter_initial": [
        62
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-30",
     "presentation": 1,
     "presentation_rect": [
      986.0,
      44.0,
      190.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend differ",
     "patching_rect": [
      224,
      759,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      224,
      804,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SOUND 1",
     "patching_rect": [
      1496,
      342,
      160,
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
     "id": "obj-33",
     "presentation": 1,
     "presentation_rect": [
      8.0,
      44.0,
      170.0,
      24.0
     ],
     "varname": "stepname"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "YOU, OR THE FILE",
     "patching_rect": [
      20,
      930,
      133,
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
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "YOU, OR THE FILE",
     "patching_rect": [
      2080,
      188,
      139,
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
     "id": "obj-35",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      102.0,
      200.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "REVERB",
     "patching_rect": [
      2080,
      214,
      60,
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
     "id": "obj-36",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      294.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      20,
      975,
      240,
      110
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "bx.eq.js",
     "varname": "live_bars",
     "parameter_enable": 0,
     "border": 0,
     "id": "obj-37",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      146.0,
      274.0,
      130.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend live_bars",
     "patching_rect": [
      20,
      1155,
      128,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      20,
      1200,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EQ, FROM LOW TO HIGH PARTIALS",
     "patching_rect": [
      2080,
      237,
      204,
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
     "id": "obj-40",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      126.0,
      220.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      356,
      975,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "live_reverb",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_live_reverb",
       "parameter_shortname": "how much",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1,
       "parameter_modmode": 0
      }
     },
     "id": "obj-41",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      312.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend live_reverb",
     "patching_rect": [
      356,
      1044,
      141,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      356,
      1089,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      560,
      975,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "live_length",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_live_length",
       "parameter_shortname": "it lasts",
       "parameter_mmin": 0.3,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        3
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f s",
       "parameter_exponent": 2,
       "parameter_modmode": 0
      }
     },
     "id": "obj-44",
     "presentation": 1,
     "presentation_rect": [
      156.0,
      312.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend live_length",
     "patching_rect": [
      560,
      1044,
      141,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      560,
      1089,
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
     "text": "BOXES",
     "patching_rect": [
      20,
      1560,
      56,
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
     "text": "BOXES",
     "patching_rect": [
      2080,
      260,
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
     "id": "obj-48",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      102.0,
      200.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "REVERB",
     "patching_rect": [
      2080,
      286,
      60,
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
     "id": "obj-49",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      294.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      20,
      1605,
      240,
      110
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "bx.eq.js",
     "varname": "boxes_bars",
     "parameter_enable": 0,
     "border": 0,
     "id": "obj-50",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      146.0,
      274.0,
      130.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend boxes_bars",
     "patching_rect": [
      20,
      1785,
      134,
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
     "text": "s bx.sound",
     "patching_rect": [
      20,
      1830,
      82,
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
     "text": "EQ, FROM LOW TO HIGH PARTIALS",
     "patching_rect": [
      2080,
      309,
      204,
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
     "id": "obj-53",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      126.0,
      220.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TIME AND PITCH",
     "patching_rect": [
      2080,
      332,
      103,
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
     "id": "obj-54",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      360.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      356,
      1605,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "boxes_reverb",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_boxes_reverb",
       "parameter_shortname": "how much",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1,
       "parameter_modmode": 0
      }
     },
     "id": "obj-55",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      312.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend boxes_reverb",
     "patching_rect": [
      356,
      1674,
      148,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      356,
      1719,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      560,
      1605,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "boxes_length",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_boxes_length",
       "parameter_shortname": "it lasts",
       "parameter_mmin": 0.3,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        3
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f s",
       "parameter_exponent": 2,
       "parameter_modmode": 0
      }
     },
     "id": "obj-58",
     "presentation": 1,
     "presentation_rect": [
      456.0,
      312.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend boxes_length",
     "patching_rect": [
      560,
      1674,
      148,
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
     "text": "s bx.sound",
     "patching_rect": [
      560,
      1719,
      82,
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
     "maxclass": "live.slider",
     "patching_rect": [
      764,
      1605,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "boxes_stretch",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_boxes_stretch",
       "parameter_shortname": "time-stretch",
       "parameter_mmin": 0.25,
       "parameter_mmax": 8.0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "x %.2f",
       "parameter_exponent": 2.5,
       "parameter_modmode": 0
      }
     },
     "id": "obj-61",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend boxes_stretch",
     "patching_rect": [
      764,
      1674,
      154,
      22.0
     ],
     "numinlets": 1,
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
     "text": "s bx.sound",
     "patching_rect": [
      764,
      1719,
      82,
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
     "maxclass": "live.slider",
     "patching_rect": [
      968,
      1605,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "boxes_speed",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_boxes_speed",
       "parameter_shortname": "speed",
       "parameter_mmin": 0.25,
       "parameter_mmax": 4.0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "x %.2f",
       "parameter_exponent": 2,
       "parameter_modmode": 0
      }
     },
     "id": "obj-64",
     "presentation": 1,
     "presentation_rect": [
      408.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend boxes_speed",
     "patching_rect": [
      968,
      1674,
      141,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      968,
      1719,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1172,
      1605,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "boxes_pitch",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_boxes_pitch",
       "parameter_shortname": "pitch",
       "parameter_mmin": -24.0,
       "parameter_mmax": 24.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f semitones",
       "parameter_exponent": 1,
       "parameter_modmode": 0
      }
     },
     "id": "obj-67",
     "presentation": 1,
     "presentation_rect": [
      502.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend boxes_pitch",
     "patching_rect": [
      1172,
      1674,
      141,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1172,
      1719,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DRONE",
     "patching_rect": [
      20,
      2190,
      57,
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
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DRONE",
     "patching_rect": [
      2080,
      355,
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
     "id": "obj-71",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      102.0,
      200.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "REVERB",
     "patching_rect": [
      2080,
      381,
      60,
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
     "id": "obj-72",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      294.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      20,
      2235,
      240,
      110
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "bx.eq.js",
     "varname": "drone_bars",
     "parameter_enable": 0,
     "border": 0,
     "id": "obj-73",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      146.0,
      274.0,
      130.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend drone_bars",
     "patching_rect": [
      20,
      2415,
      134,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      20,
      2460,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EQ, FROM LOW TO HIGH PARTIALS",
     "patching_rect": [
      2080,
      404,
      204,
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
     "id": "obj-76",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      126.0,
      220.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TIME AND PITCH",
     "patching_rect": [
      2080,
      427,
      103,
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
     "id": "obj-77",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      360.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      356,
      2235,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "drone_reverb",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_drone_reverb",
       "parameter_shortname": "how much",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1,
       "parameter_modmode": 0
      }
     },
     "id": "obj-78",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      312.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend drone_reverb",
     "patching_rect": [
      356,
      2304,
      148,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      356,
      2349,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      560,
      2235,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "drone_length",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_drone_length",
       "parameter_shortname": "it lasts",
       "parameter_mmin": 0.3,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        6
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f s",
       "parameter_exponent": 2,
       "parameter_modmode": 0
      }
     },
     "id": "obj-81",
     "presentation": 1,
     "presentation_rect": [
      756.0,
      312.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend drone_length",
     "patching_rect": [
      560,
      2304,
      148,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      560,
      2349,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      764,
      2235,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "drone_stretch",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_drone_stretch",
       "parameter_shortname": "time-stretch",
       "parameter_mmin": 0.25,
       "parameter_mmax": 8.0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "x %.2f",
       "parameter_exponent": 2.5,
       "parameter_modmode": 0
      }
     },
     "id": "obj-84",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend drone_stretch",
     "patching_rect": [
      764,
      2304,
      154,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      764,
      2349,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      968,
      2235,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "drone_speed",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_drone_speed",
       "parameter_shortname": "speed",
       "parameter_mmin": 0.25,
       "parameter_mmax": 4.0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "x %.2f",
       "parameter_exponent": 2,
       "parameter_modmode": 0
      }
     },
     "id": "obj-87",
     "presentation": 1,
     "presentation_rect": [
      708.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend drone_speed",
     "patching_rect": [
      968,
      2304,
      141,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      968,
      2349,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1172,
      2235,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "drone_pitch",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_drone_pitch",
       "parameter_shortname": "pitch",
       "parameter_mmin": -24.0,
       "parameter_mmax": 24.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f semitones",
       "parameter_exponent": 1,
       "parameter_modmode": 0
      }
     },
     "id": "obj-90",
     "presentation": 1,
     "presentation_rect": [
      802.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend drone_pitch",
     "patching_rect": [
      1172,
      2304,
      141,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1172,
      2349,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FRAGMENTS",
     "patching_rect": [
      20,
      2820,
      90,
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
     "id": "obj-93"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FRAGMENTS",
     "patching_rect": [
      2080,
      450,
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
     "id": "obj-94",
     "presentation": 1,
     "presentation_rect": [
      914.0,
      102.0,
      200.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "REVERB",
     "patching_rect": [
      2080,
      476,
      60,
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
     "id": "obj-95",
     "presentation": 1,
     "presentation_rect": [
      914.0,
      294.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "The slices have no EQ.",
     "patching_rect": [
      2080,
      499,
      128,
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
     "id": "obj-96",
     "presentation": 1,
     "presentation_rect": [
      914.0,
      146.0,
      200.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TIME AND PITCH",
     "patching_rect": [
      2080,
      522,
      103,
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
     "id": "obj-97",
     "presentation": 1,
     "presentation_rect": [
      914.0,
      360.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      356,
      2865,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "fragments_reverb",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_fragments_reverb",
       "parameter_shortname": "how much",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1,
       "parameter_modmode": 0
      }
     },
     "id": "obj-98",
     "presentation": 1,
     "presentation_rect": [
      914.0,
      312.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fragments_reverb",
     "patching_rect": [
      356,
      2934,
      174,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-99"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      356,
      2979,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      560,
      2865,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "fragments_length",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_fragments_length",
       "parameter_shortname": "it lasts",
       "parameter_mmin": 0.3,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        3
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f s",
       "parameter_exponent": 2,
       "parameter_modmode": 0
      }
     },
     "id": "obj-101",
     "presentation": 1,
     "presentation_rect": [
      1056.0,
      312.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fragments_length",
     "patching_rect": [
      560,
      2934,
      174,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-102"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      560,
      2979,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      764,
      2865,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "fragments_stretch",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_fragments_stretch",
       "parameter_shortname": "time-stretch",
       "parameter_mmin": 0.25,
       "parameter_mmax": 8.0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "x %.2f",
       "parameter_exponent": 2.5,
       "parameter_modmode": 0
      }
     },
     "id": "obj-104",
     "presentation": 1,
     "presentation_rect": [
      914.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fragments_stretch",
     "patching_rect": [
      764,
      2934,
      181,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      764,
      2979,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-106"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      968,
      2865,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "fragments_speed",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_fragments_speed",
       "parameter_shortname": "speed",
       "parameter_mmin": 0.25,
       "parameter_mmax": 4.0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "x %.2f",
       "parameter_exponent": 2,
       "parameter_modmode": 0
      }
     },
     "id": "obj-107",
     "presentation": 1,
     "presentation_rect": [
      1008.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fragments_speed",
     "patching_rect": [
      968,
      2934,
      167,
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
     "text": "s bx.sound",
     "patching_rect": [
      968,
      2979,
      82,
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
     "maxclass": "live.slider",
     "patching_rect": [
      1172,
      2865,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "fragments_pitch",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_fragments_pitch",
       "parameter_shortname": "pitch",
       "parameter_mmin": -24.0,
       "parameter_mmax": 24.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f semitones",
       "parameter_exponent": 1,
       "parameter_modmode": 0
      }
     },
     "id": "obj-110",
     "presentation": 1,
     "presentation_rect": [
      1102.0,
      378.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fragments_pitch",
     "patching_rect": [
      1172,
      2934,
      167,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-111"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1172,
      2979,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-112"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MICROPHONE, DRY",
     "patching_rect": [
      2080,
      545,
      119,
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
     "id": "obj-113",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      360.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      20,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "miclevel",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_miclevel",
       "parameter_shortname": "level",
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_initial": [
        -70
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-114",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      378.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend miclevel",
     "patching_rect": [
      20,
      3579,
      121,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-115"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      20,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-116"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "at -70 dB only its reverb\nis heard",
     "patching_rect": [
      2080,
      568,
      172,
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
     "textjustification": 0,
     "id": "obj-117",
     "presentation": 1,
     "presentation_rect": [
      156.0,
      380.0,
      130.0,
      34.0
     ],
     "presentation_linecount": 2
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SHIMMER",
     "patching_rect": [
      2080,
      603,
      66,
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
     "id": "obj-118",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      426.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1268,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "live_shimmer",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_live_shimmer",
       "parameter_shortname": "how much",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-119",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      444.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend live_shimmer",
     "patching_rect": [
      1268,
      3579,
      148,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-120"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1268,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SHIMMER",
     "patching_rect": [
      2080,
      626,
      66,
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
     "id": "obj-122",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      426.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1472,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "boxes_shimmer",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_boxes_shimmer",
       "parameter_shortname": "how much",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-123",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      444.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend boxes_shimmer",
     "patching_rect": [
      1472,
      3579,
      154,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-124"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1472,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE SHIMMER OF YOU AND THE BOXES",
     "patching_rect": [
      2080,
      649,
      230,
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
     "id": "obj-126",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      492.0,
      260.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1676,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "twinkling",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_twinkling",
       "parameter_shortname": "spectral flux",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        50
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-127",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      510.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend twinkling",
     "patching_rect": [
      1676,
      3579,
      128,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-128"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1676,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-129"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1880,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "lasts",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_lasts",
       "parameter_shortname": "the halo lasts",
       "parameter_mmin": 1.0,
       "parameter_mmax": 30.0,
       "parameter_initial": [
        3.5
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.1f s",
       "parameter_exponent": 2.5,
       "parameter_modmode": 0
      }
     },
     "id": "obj-130",
     "presentation": 1,
     "presentation_rect": [
      156.0,
      510.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lasts",
     "patching_rect": [
      1880,
      3579,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-131"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1880,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-132"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1268,
      3720,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "interval",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_interval",
       "parameter_shortname": "tuned to",
       "parameter_mmin": -12.0,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        12
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f semitones",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-133",
     "presentation": 1,
     "presentation_rect": [
      14.0,
      558.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend interval",
     "patching_rect": [
      1268,
      3789,
      121,
      22.0
     ],
     "numinlets": 1,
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
     "text": "s bx.sound",
     "patching_rect": [
      1268,
      3834,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-135"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1472,
      3720,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "fine",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_fine",
       "parameter_shortname": "fine tuning",
       "parameter_mmin": -50.0,
       "parameter_mmax": 50.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f cents",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-136",
     "presentation": 1,
     "presentation_rect": [
      156.0,
      558.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fine",
     "patching_rect": [
      1472,
      3789,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1472,
      3834,
      82,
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
     "text": "OVERPRINTS (crayonn\u00e9s)",
     "patching_rect": [
      2080,
      672,
      151,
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
     "id": "obj-139",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      492.0,
      220.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      236,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "layers",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_layers",
       "parameter_shortname": "takes at once",
       "parameter_mmin": 1.0,
       "parameter_mmax": 4.0,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-140",
     "presentation": 1,
     "presentation_rect": [
      314.0,
      510.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend layers",
     "patching_rect": [
      236,
      3579,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-141"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      236,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-142"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      440,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "apart",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_apart",
       "parameter_shortname": "apart in time",
       "parameter_mmin": 0.0,
       "parameter_mmax": 1500.0,
       "parameter_initial": [
        80
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f ms",
       "parameter_exponent": 2.5,
       "parameter_modmode": 0
      }
     },
     "id": "obj-143",
     "presentation": 1,
     "presentation_rect": [
      408.0,
      510.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend apart",
     "patching_rect": [
      440,
      3579,
      101,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-144"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      440,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-145"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      644,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "detune",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_detune",
       "parameter_shortname": "apart in pitch",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        12
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f cents",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-146",
     "presentation": 1,
     "presentation_rect": [
      502.0,
      510.0,
      86.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend detune",
     "patching_rect": [
      644,
      3579,
      108,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-147"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      644,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-148"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OVERTONES",
     "patching_rect": [
      2080,
      695,
      83,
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
     "id": "obj-149",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      426.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      1076,
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "overtones",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_overtones",
       "parameter_shortname": "how much",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-150",
     "presentation": 1,
     "presentation_rect": [
      614.0,
      444.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend overtones",
     "patching_rect": [
      1076,
      3579,
      128,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-151"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1076,
      3624,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-152"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CUTS THAT CLICK",
     "patching_rect": [
      2080,
      718,
      113,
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
     "id": "obj-153",
     "presentation": 1,
     "presentation_rect": [
      914.0,
      426.0,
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
      3510,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "clicks",
     "orientation": 1,
     "parameter_enable": 1,
     "fontsize": 11.0,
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
       "parameter_longname": "bx_s_clicks",
       "parameter_shortname": "how many",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-154",
     "presentation": 1,
     "presentation_rect": [
      914.0,
      444.0,
      132.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend clicks",
     "patching_rect": [
      860,
      3579,
      108,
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
     "text": "s bx.sound",
     "patching_rect": [
      860,
      3624,
      82,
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
     "maxclass": "comment",
     "text": "a hard cut chops off the\nslice before it",
     "patching_rect": [
      2080,
      741,
      197,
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
     "textjustification": 0,
     "id": "obj-157",
     "presentation": 1,
     "presentation_rect": [
      1056.0,
      446.0,
      132.0,
      34.0
     ],
     "presentation_linecount": 2
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EQ: drag a point. shift: its neighbours too. double-click: 0",
     "patching_rect": [
      2080,
      776,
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
     "id": "obj-162",
     "presentation": 1,
     "presentation_rect": [
      8.0,
      72.0,
      290.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ON AND OFF",
     "patching_rect": [
      20,
      4050,
      89,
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
     "id": "obj-163"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      20,
      4095,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_live",
     "id": "obj-164",
     "presentation": 1,
     "presentation_rect": [
      244.0,
      101.0,
      44.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_live",
     "patching_rect": [
      20,
      4164,
      115,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-165"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      20,
      4209,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-166"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      224,
      4095,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_live_bars",
     "id": "obj-167",
     "presentation": 1,
     "presentation_rect": [
      256.0,
      126.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_live_bars",
     "patching_rect": [
      224,
      4164,
      148,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-168"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      224,
      4209,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-169"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      428,
      4095,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_live_reverb",
     "id": "obj-170",
     "presentation": 1,
     "presentation_rect": [
      256.0,
      294.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_live_reverb",
     "patching_rect": [
      428,
      4164,
      161,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-171"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      428,
      4209,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-172"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      632,
      4095,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_live_shimmer",
     "id": "obj-173",
     "presentation": 1,
     "presentation_rect": [
      256.0,
      426.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_live_shimmer",
     "patching_rect": [
      632,
      4164,
      167,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-174"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      632,
      4209,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-175"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      20,
      4305,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_boxes",
     "id": "obj-176",
     "presentation": 1,
     "presentation_rect": [
      544.0,
      101.0,
      44.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_boxes",
     "patching_rect": [
      20,
      4374,
      121,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-177"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      20,
      4419,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-178"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      224,
      4305,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_boxes_bars",
     "id": "obj-179",
     "presentation": 1,
     "presentation_rect": [
      556.0,
      126.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_boxes_bars",
     "patching_rect": [
      224,
      4374,
      154,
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
     "text": "s bx.sound",
     "patching_rect": [
      224,
      4419,
      82,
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
     "maxclass": "textbutton",
     "patching_rect": [
      428,
      4305,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_boxes_reverb",
     "id": "obj-182",
     "presentation": 1,
     "presentation_rect": [
      556.0,
      294.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_boxes_reverb",
     "patching_rect": [
      428,
      4374,
      167,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-183"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      428,
      4419,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-184"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      632,
      4305,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_boxes_time",
     "id": "obj-185",
     "presentation": 1,
     "presentation_rect": [
      556.0,
      360.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_boxes_time",
     "patching_rect": [
      632,
      4374,
      154,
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
     "text": "s bx.sound",
     "patching_rect": [
      632,
      4419,
      82,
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
     "maxclass": "textbutton",
     "patching_rect": [
      836,
      4305,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_boxes_shimmer",
     "id": "obj-188",
     "presentation": 1,
     "presentation_rect": [
      556.0,
      426.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_boxes_shimmer",
     "patching_rect": [
      836,
      4374,
      174,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-189"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      836,
      4419,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-190"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1040,
      4305,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_boxes_prints",
     "id": "obj-191",
     "presentation": 1,
     "presentation_rect": [
      556.0,
      492.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_boxes_prints",
     "patching_rect": [
      1040,
      4374,
      167,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-192"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      1040,
      4419,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-193"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      20,
      4515,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_drone",
     "id": "obj-194",
     "presentation": 1,
     "presentation_rect": [
      844.0,
      101.0,
      44.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_drone",
     "patching_rect": [
      20,
      4584,
      121,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-195"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      20,
      4629,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-196"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      224,
      4515,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_drone_bars",
     "id": "obj-197",
     "presentation": 1,
     "presentation_rect": [
      856.0,
      126.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_drone_bars",
     "patching_rect": [
      224,
      4584,
      154,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-198"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      224,
      4629,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-199"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      428,
      4515,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_drone_reverb",
     "id": "obj-200",
     "presentation": 1,
     "presentation_rect": [
      856.0,
      294.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_drone_reverb",
     "patching_rect": [
      428,
      4584,
      167,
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
     "text": "s bx.sound",
     "patching_rect": [
      428,
      4629,
      82,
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
     "maxclass": "textbutton",
     "patching_rect": [
      632,
      4515,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_drone_time",
     "id": "obj-203",
     "presentation": 1,
     "presentation_rect": [
      856.0,
      360.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_drone_time",
     "patching_rect": [
      632,
      4584,
      154,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-204"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      632,
      4629,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-205"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      836,
      4515,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_drone_overtones",
     "id": "obj-206",
     "presentation": 1,
     "presentation_rect": [
      856.0,
      426.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_drone_overtones",
     "patching_rect": [
      836,
      4584,
      187,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-207"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      836,
      4629,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-208"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      20,
      4725,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_fragments",
     "id": "obj-209",
     "presentation": 1,
     "presentation_rect": [
      1144.0,
      101.0,
      44.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_fragments",
     "patching_rect": [
      20,
      4794,
      148,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-210"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      20,
      4839,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-211"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      224,
      4725,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_fragments_reverb",
     "id": "obj-212",
     "presentation": 1,
     "presentation_rect": [
      1156.0,
      294.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_fragments_reverb",
     "patching_rect": [
      224,
      4794,
      194,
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
     "text": "s bx.sound",
     "patching_rect": [
      224,
      4839,
      82,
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
     "maxclass": "textbutton",
     "patching_rect": [
      428,
      4725,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_fragments_time",
     "id": "obj-215",
     "presentation": 1,
     "presentation_rect": [
      1156.0,
      360.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_fragments_time",
     "patching_rect": [
      428,
      4794,
      181,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-216"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      428,
      4839,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-217"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      632,
      4725,
      60,
      20
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "mode": 1,
     "text": "off",
     "texton": "on",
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
      1.0,
      0.55,
      0.42,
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
     "varname": "sw_fragments_clicks",
     "id": "obj-218",
     "presentation": 1,
     "presentation_rect": [
      1156.0,
      426.0,
      32.0,
      15.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sw_fragments_clicks",
     "patching_rect": [
      632,
      4794,
      194,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-219"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.sound",
     "patching_rect": [
      632,
      4839,
      82,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-220"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LABELS of the presentation",
     "patching_rect": [
      2080,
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
     "id": "obj-221"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      1770,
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
     "id": "obj-158",
     "presentation": 1,
     "presentation_rect": [
      4.0,
      98.0,
      296.0,
      510.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      1815,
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
     "id": "obj-159",
     "presentation": 1,
     "presentation_rect": [
      304.0,
      98.0,
      296.0,
      510.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      1860,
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
     "id": "obj-160",
     "presentation": 1,
     "presentation_rect": [
      604.0,
      98.0,
      296.0,
      510.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1796,
      1905,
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
     "id": "obj-161",
     "presentation": 1,
     "presentation_rect": [
      904.0,
      98.0,
      296.0,
      510.0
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
      "obj-5",
      0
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
      "obj-6",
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
      "obj-13",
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
      "obj-14",
      0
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
      "obj-18",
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
      "obj-24",
      0
     ],
     "destination": [
      "obj-25",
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
      "obj-27",
      0
     ],
     "destination": [
      "obj-28",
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
      "obj-29",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      0
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-38",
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
      "obj-42",
      0
     ],
     "destination": [
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-45",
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
      "obj-56",
      0
     ],
     "destination": [
      "obj-57",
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
      "obj-61",
      0
     ],
     "destination": [
      "obj-62",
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
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-68",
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
      "obj-73",
      0
     ],
     "destination": [
      "obj-74",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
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
      "obj-78",
      0
     ],
     "destination": [
      "obj-79",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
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
      "obj-81",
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
      "obj-82",
      0
     ],
     "destination": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-85",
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
      "obj-87",
      0
     ],
     "destination": [
      "obj-88",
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
      "obj-90",
      0
     ],
     "destination": [
      "obj-91",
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
      "obj-98",
      0
     ],
     "destination": [
      "obj-99",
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
      "obj-101",
      0
     ],
     "destination": [
      "obj-102",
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
      "obj-104",
      0
     ],
     "destination": [
      "obj-105",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-105",
      0
     ],
     "destination": [
      "obj-106",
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
      "obj-110",
      0
     ],
     "destination": [
      "obj-111",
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
      "obj-114",
      0
     ],
     "destination": [
      "obj-115",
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
      "obj-120",
      0
     ],
     "destination": [
      "obj-121",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-124",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-124",
      0
     ],
     "destination": [
      "obj-125",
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
      "obj-128",
      0
     ],
     "destination": [
      "obj-129",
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
      "obj-131",
      0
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
      "obj-132",
      0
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
      "obj-134",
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
      "obj-135",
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
      "obj-137",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-137",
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
      "obj-140",
      0
     ],
     "destination": [
      "obj-141",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      0
     ],
     "destination": [
      "obj-142",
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
      "obj-144",
      0
     ],
     "destination": [
      "obj-145",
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
      "obj-147",
      0
     ],
     "destination": [
      "obj-148",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-150",
      0
     ],
     "destination": [
      "obj-151",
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
      "obj-165",
      0
     ],
     "destination": [
      "obj-166",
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
      "obj-168",
      0
     ],
     "destination": [
      "obj-169",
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
      "obj-171",
      0
     ],
     "destination": [
      "obj-172",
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
      "obj-174",
      0
     ],
     "destination": [
      "obj-175",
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
      "obj-177",
      0
     ],
     "destination": [
      "obj-178",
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
      "obj-182",
      0
     ],
     "destination": [
      "obj-183",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-183",
      0
     ],
     "destination": [
      "obj-184",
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
      "obj-188",
      0
     ],
     "destination": [
      "obj-189",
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
      "obj-190",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-191",
      0
     ],
     "destination": [
      "obj-192",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-192",
      0
     ],
     "destination": [
      "obj-193",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-194",
      0
     ],
     "destination": [
      "obj-195",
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
      "obj-197",
      0
     ],
     "destination": [
      "obj-198",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-198",
      0
     ],
     "destination": [
      "obj-199",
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
      "obj-203",
      0
     ],
     "destination": [
      "obj-204",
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
      "obj-206",
      0
     ],
     "destination": [
      "obj-207",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-207",
      0
     ],
     "destination": [
      "obj-208",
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
      "obj-210",
      0
     ],
     "destination": [
      "obj-211",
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
      "obj-215",
      0
     ],
     "destination": [
      "obj-216",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-216",
      0
     ],
     "destination": [
      "obj-217",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-218",
      0
     ],
     "destination": [
      "obj-219",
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
   }
  ]
 }
}