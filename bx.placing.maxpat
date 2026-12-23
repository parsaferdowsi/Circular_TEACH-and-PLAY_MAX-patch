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
   90.0,
   110.0,
   260.0,
   490.0
  ],
  "openinpresentation": 1,
  "default_fontsize": 12.0,
  "default_fontname": "Arial",
  "gridsize": [
   10.0,
   10.0
  ],
  "editing_bgcolor": [
   0.255,
   0.255,
   0.268,
   1.0
  ],
  "locked_bgcolor": [
   0.255,
   0.255,
   0.268,
   1.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "PLACES",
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
     "text": "Make a place, try it, save it. Every control goes to bx.places.js.",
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
     "text": "THE BRAIN OF THE PLACES",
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
     "text": "r bx.places",
     "patching_rect": [
      20,
      150,
      88,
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
     "text": "v8 bx.places.js",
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
     "text": "PLACES",
     "patching_rect": [
      1706,
      100,
      71,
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
     "id": "obj-7",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      0.0,
      66.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "choose, change or make one",
     "patching_rect": [
      1706,
      126,
      156,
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
     "id": "obj-8",
     "presentation": 1,
     "presentation_rect": [
      70.0,
      2.0,
      180.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CONTROLS",
     "patching_rect": [
      356,
      105,
      81,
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
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "patching_rect": [
      356,
      150,
      200,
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
      "a new place"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "varname": "places",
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
     "id": "obj-10",
     "presentation": 1,
     "presentation_rect": [
      2.0,
      28.0,
      188.0,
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
     "text": "prepend places",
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
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.places",
     "patching_rect": [
      356,
      264,
      88,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      644,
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
     "mode": 0,
     "text": "delete",
     "texton": "delete",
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
     "id": "obj-13",
     "presentation": 1,
     "presentation_rect": [
      196.0,
      27.0,
      58.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "erase",
     "patching_rect": [
      644,
      219,
      80,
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
     "text": "s bx.places",
     "patching_rect": [
      644,
      264,
      88,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ROOM: AN IMPULSE RESPONSE",
     "patching_rect": [
      1706,
      149,
      187,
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
     "id": "obj-16",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      62.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "none: no room",
     "patching_rect": [
      1496,
      276,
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
     "id": "obj-17",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      80.0,
      254.0,
      20.0
     ],
     "varname": "irname"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      356,
      360,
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
     "text": "load ...",
     "texton": "load ...",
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
     "id": "obj-18",
     "presentation": 1,
     "presentation_rect": [
      2.0,
      102.0,
      80.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "opendialog sound",
     "patching_rect": [
      356,
      414,
      115,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend irload",
     "patching_rect": [
      356,
      468,
      108,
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
     "text": "s bx.places",
     "patching_rect": [
      356,
      513,
      88,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      536,
      360,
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
     "text": "none",
     "texton": "none",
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
     "id": "obj-22",
     "presentation": 1,
     "presentation_rect": [
      88.0,
      102.0,
      60.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "irnone",
     "patching_rect": [
      536,
      429,
      80,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.places",
     "patching_rect": [
      536,
      474,
      88,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      716,
      360,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "amount",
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
       "parameter_longname": "bx_p_amount",
       "parameter_shortname": "how much room",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        55
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 5,
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-25",
     "presentation": 1,
     "presentation_rect": [
      2.0,
      132.0,
      252.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend amount",
     "patching_rect": [
      716,
      429,
      108,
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
     "text": "s bx.places",
     "patching_rect": [
      716,
      474,
      88,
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
     "maxclass": "comment",
     "text": "AMBIENT SOUND: ITS FIRST MINUTE",
     "patching_rect": [
      1706,
      172,
      211,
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
     "id": "obj-28",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      178.0,
      220.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "none",
     "patching_rect": [
      1496,
      342,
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
     "id": "obj-29",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      196.0,
      254.0,
      20.0
     ],
     "varname": "ambname"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      356,
      600,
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
     "text": "load ...",
     "texton": "load ...",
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
     "id": "obj-30",
     "presentation": 1,
     "presentation_rect": [
      2.0,
      218.0,
      80.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "opendialog sound",
     "patching_rect": [
      356,
      654,
      115,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend ambload",
     "patching_rect": [
      356,
      708,
      115,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.places",
     "patching_rect": [
      356,
      753,
      88,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      536,
      600,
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
     "text": "none",
     "texton": "none",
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
     "id": "obj-34",
     "presentation": 1,
     "presentation_rect": [
      88.0,
      218.0,
      60.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "ambnone",
     "patching_rect": [
      536,
      669,
      80,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.places",
     "patching_rect": [
      536,
      714,
      88,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "live.slider",
     "patching_rect": [
      716,
      600,
      150,
      36
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "amblevel",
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
       "parameter_longname": "bx_p_amblevel",
       "parameter_shortname": "its level",
       "parameter_mmin": -70.0,
       "parameter_mmax": 12.0,
       "parameter_initial": [
        -18
       ],
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%.0f dB",
       "parameter_exponent": 1.0,
       "parameter_modmode": 0
      }
     },
     "id": "obj-37",
     "presentation": 1,
     "presentation_rect": [
      2.0,
      248.0,
      252.0,
      36.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend amblevel",
     "patching_rect": [
      716,
      669,
      121,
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
     "text": "s bx.places",
     "patching_rect": [
      716,
      714,
      88,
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
     "text": "TRY IT (press again to stop)",
     "patching_rect": [
      1706,
      195,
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
     "id": "obj-40",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      294.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      356,
      840,
      150,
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
     "text": "the last take of the box",
     "texton": "the last take of the box",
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
     "varname": "trytake",
     "id": "obj-41",
     "presentation": 1,
     "presentation_rect": [
      2.0,
      314.0,
      252.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend trytake",
     "patching_rect": [
      356,
      909,
      115,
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
     "text": "s bx.places",
     "patching_rect": [
      356,
      954,
      88,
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
     "maxclass": "textbutton",
     "patching_rect": [
      596,
      840,
      150,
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
     "text": "only the ambient sound",
     "texton": "only the ambient sound",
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
     "varname": "tryambient",
     "id": "obj-44",
     "presentation": 1,
     "presentation_rect": [
      2.0,
      342.0,
      146.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend tryambient",
     "patching_rect": [
      596,
      909,
      134,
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
     "text": "s bx.places",
     "patching_rect": [
      596,
      954,
      88,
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
     "maxclass": "textbutton",
     "patching_rect": [
      836,
      840,
      150,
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
     "text": "yourself, live",
     "texton": "yourself, live",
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
     "varname": "trylive",
     "id": "obj-47",
     "presentation": 1,
     "presentation_rect": [
      154.0,
      342.0,
      100.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend trylive",
     "patching_rect": [
      836,
      909,
      115,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.places",
     "patching_rect": [
      836,
      954,
      88,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "KEEP IT",
     "patching_rect": [
      1706,
      218,
      57,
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
     "id": "obj-50",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      378.0,
      200.0,
      18.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "name",
     "patching_rect": [
      1706,
      241,
      42,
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
     "id": "obj-51",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      399.0,
      36.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textedit",
     "patching_rect": [
      356,
      1080,
      200,
      24
     ],
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "int",
      "",
      ""
     ],
     "varname": "placename",
     "keymode": 1,
     "lines": 1,
     "outputmode": 1,
     "parameter_enable": 0,
     "fontsize": 12.0,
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
     "text": "",
     "id": "obj-52",
     "presentation": 1,
     "presentation_rect": [
      38.0,
      396.0,
      216.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      356,
      1020,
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
     "text": "SAVE THIS PLACE",
     "texton": "SAVE THIS PLACE",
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
     "id": "obj-53",
     "presentation": 1,
     "presentation_rect": [
      2.0,
      426.0,
      252.0,
      28.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route text",
     "patching_rect": [
      356,
      1134,
      75,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend savename",
     "patching_rect": [
      356,
      1185,
      121,
      22.0
     ],
     "numinlets": 1,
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
     "text": "s bx.places",
     "patching_rect": [
      356,
      1236,
      88,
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
     "maxclass": "comment",
     "text": "",
     "patching_rect": [
      1496,
      408,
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
     "id": "obj-57",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      458.0,
      256.0,
      32.0
     ],
     "varname": "status",
     "presentation_linecount": 2
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LABELS of the presentation",
     "patching_rect": [
      1706,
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
     "id": "obj-58"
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
      "obj-11",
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
      "obj-13",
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
      "obj-14",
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
      "obj-18",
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
      "obj-20",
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
      "obj-23",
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
      "obj-34",
      0
     ],
     "destination": [
      "obj-35",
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
      "obj-47",
      0
     ],
     "destination": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      0
     ],
     "destination": [
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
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
      "obj-52",
      0
     ],
     "destination": [
      "obj-54",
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
   }
  ]
 }
}