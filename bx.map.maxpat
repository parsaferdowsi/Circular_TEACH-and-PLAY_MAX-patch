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
   80.0,
   80.0,
   1040.0,
   680.0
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
     "text": "THE MAP OF THE SLICES",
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
     "text": "Every slice of your takes is a dot. The brain sends the dots; clicks and areas go back to it.",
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
     "maxclass": "inlet",
     "patching_rect": [
      1316,
      60,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 1,
     "comment": "open: shows this window",
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "patching_rect": [
      20,
      105,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "title \"The map of the slices\"",
     "patching_rect": [
      20,
      158,
      190,
      22.0
     ],
     "numinlets": 2,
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
     "text": "thispatcher",
     "patching_rect": [
      20,
      210,
      80,
      22.0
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
     "text": "THE PICTURE",
     "patching_rect": [
      308,
      105,
      95,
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
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r bx.dots",
     "patching_rect": [
      308,
      150,
      75,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route axes said",
     "patching_rect": [
      308,
      202,
      260,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend axes",
     "patching_rect": [
      308,
      368,
      90,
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
     "text": "t l l",
     "patching_rect": [
      308,
      255,
      80,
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
     "text": "unpack 0 0",
     "patching_rect": [
      716,
      308,
      150,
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
     "maxclass": "jsui",
     "patching_rect": [
      308,
      435,
      260,
      120
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "bx.map.js",
     "varname": "map",
     "parameter_enable": 0,
     "border": 0,
     "id": "obj-13",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      92.0,
      1000.0,
      540.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      308,
      645,
      68,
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
     "text": "THE MAP OF THE SLICES",
     "patching_rect": [
      1394,
      100,
      224,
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
     "id": "obj-15",
     "presentation": 1,
     "presentation_rect": [
      18.0,
      10.0,
      260.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "left to right",
     "patching_rect": [
      1394,
      130,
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
     "id": "obj-16",
     "presentation": 1,
     "presentation_rect": [
      470.0,
      14.0,
      76.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "bottom to top",
     "patching_rect": [
      1394,
      153,
      78,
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
     "id": "obj-17",
     "presentation": 1,
     "presentation_rect": [
      680.0,
      14.0,
      84.0,
      20.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "patching_rect": [
      716,
      368,
      80,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "patching_rect": [
      716,
      420,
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
      "pitch",
      ",",
      "brightness",
      ",",
      "loudness"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "varname": "mapx",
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
     "id": "obj-19",
     "presentation": 1,
     "presentation_rect": [
      546.0,
      12.0,
      110.0,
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
     "text": "prepend mapx",
     "patching_rect": [
      716,
      471,
      95,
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
     "text": "s bx.set",
     "patching_rect": [
      716,
      516,
      68,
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
     "maxclass": "newobj",
     "text": "prepend set",
     "patching_rect": [
      877,
      368,
      80,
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
     "maxclass": "umenu",
     "patching_rect": [
      877,
      420,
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
      "pitch",
      ",",
      "brightness",
      ",",
      "loudness"
     ],
     "parameter_enable": 0,
     "fontsize": 11.0,
     "varname": "mapy",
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
     "id": "obj-23",
     "presentation": 1,
     "presentation_rect": [
      764.0,
      12.0,
      110.0,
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
     "text": "prepend mapy",
     "patching_rect": [
      877,
      471,
      95,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      877,
      516,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "patching_rect": [
      1028,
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
     "varname": "marking",
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "parameter_enable": 1,
     "fontsize": 12.0,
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
        "LISTEN",
        "MARK"
       ],
       "parameter_longname": "bx_marking",
       "parameter_shortname": "marking",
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
     "id": "obj-26",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      52.0,
      260.0,
      28.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend marking",
     "patching_rect": [
      1028,
      210,
      110,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LISTEN: click a dot, or hold and move over the dots. MARK: draw around the\ndots that FRAGMENTS may use.",
     "patching_rect": [
      1394,
      176,
      260,
      43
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
     "id": "obj-28",
     "presentation": 1,
     "presentation_rect": [
      294.0,
      48.0,
      400.0,
      36.0
     ],
     "presentation_linecount": 2
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1028,
      300,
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
     "text": "remove the last area",
     "texton": "remove the last area",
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
     "id": "obj-29",
     "presentation": 1,
     "presentation_rect": [
      760.0,
      54.0,
      130.0,
      26.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "lastarea",
     "patching_rect": [
      1028,
      351,
      65,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s bx.set",
     "patching_rect": [
      1028,
      396,
      68,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "patching_rect": [
      1208,
      300,
      122,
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
     "text": "remove all areas",
     "texton": "remove all areas",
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
     "id": "obj-32",
     "presentation": 1,
     "presentation_rect": [
      898.0,
      54.0,
      122.0,
      26.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "noareas",
     "patching_rect": [
      1208,
      351,
      58,
      22.0
     ],
     "numinlets": 2,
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
      1208,
      396,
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
     "maxclass": "comment",
     "text": "",
     "patching_rect": [
      716,
      600,
      300,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.92,
      0.92,
      0.9,
      1.0
     ],
     "linecount": 1,
     "textjustification": 0,
     "id": "obj-35",
     "presentation": 1,
     "presentation_rect": [
      20.0,
      642.0,
      1000.0,
      22.0
     ],
     "varname": "said"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "patching_rect": [
      716,
      555,
      80,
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
     "maxclass": "comment",
     "text": "LABELS of the presentation",
     "patching_rect": [
      1394,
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
     "id": "obj-37"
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
      "obj-9",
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
      "obj-10",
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
      "obj-12",
      0
     ],
     "midpoints": [
      378.5,
      280,
      378.5,
      300,
      725.5,
      300,
      725.5,
      305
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
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      2
     ],
     "destination": [
      "obj-13",
      0
     ],
     "midpoints": [
      558.5,
      225,
      558.5,
      425,
      317.5,
      425,
      317.5,
      430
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
      "obj-12",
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
      "obj-12",
      1
     ],
     "destination": [
      "obj-22",
      0
     ],
     "midpoints": [
      856.5,
      335,
      856.5,
      360,
      886.5,
      360,
      886.5,
      365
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
      "obj-27",
      0
     ],
     "destination": [
      "obj-13",
      0
     ],
     "midpoints": [
      1037.5,
      235,
      1037.5,
      250,
      305,
      250,
      305,
      425,
      317.5,
      425,
      317.5,
      430
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-30",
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
      "obj-9",
      1
     ],
     "destination": [
      "obj-36",
      0
     ],
     "midpoints": [
      438.0,
      225,
      438.0,
      415,
      710,
      415,
      710,
      545,
      725.5,
      545,
      725.5,
      550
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
      "obj-35",
      0
     ]
    }
   }
  ]
 }
}