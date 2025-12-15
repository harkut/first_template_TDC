(defun generateSchematic ( bit_depth_fine, bit_depth_course )
  ;; bit_depth_course - depth output port TDC_C_OUT<bit_depth_course-1:0>.
  ;; bit_depth_fine - depth output port TDC_F_OUT<bit_depth_fine-1:0>.
  (let ((cv (dbOpenCellViewByType "TDC_tests" "TDC_test"
                                  "schematic" "schematic" "w" ))
        (tdc (dbOpenCellViewByType "TDC" "TDC" "symbol" nil "r"))
        (tdc_course (dbOpenCellViewByType "TDC" "TDC_course" "symbol" nil "r"))
        (tdc_tb (dbOpenCellViewByType "TDC_tests" "TDC_tb" "symbol" nil "r"))
        (gnd (dbOpenCellViewByType "basic" "gnd" "symbol" nil "r"))
        (vdc (dbOpenCellViewByType "analogLib" "vdc" "symbol" nil "r"))
        (right_border_shape 20.0)
        (font_height_wire 0.0625)
        (font_name "stick")
        )
    ;; Create instances.
    (setq inst_0 (schCreateInst cv
                                tdc_tb
                                (lsprintf "DA%d" 0)
                                (times 0.125 2)
                                :(times 0.125 0.0)
                                "R0"))
    (setq inst_1 (schCreateInst cv
                                tdc
                                (lsprintf "DA%d" 1)
                                (times 0.125 (right_border_shape
                                              + right_border_shape/2))
                                :(times 0.125 0.0)
                                "R0"))
    (setq inst_2 (schCreateInst cv
                                tdc_course
                                (lsprintf "DA%d" 2)
                                (times 0.125 (right_border_shape
                                              + right_border_shape/2))
                                :(times 0.125 -10.0)
                                "R0"))
    (setq inst_3 (schCreateInst cv
                                vdc
                                (lsprintf "DA%d" 3)
                                (times 0.125 2.0)
                                :(times 0.125 -2.0)
                                "R0"))
    (setq inst_4 (schCreateInst cv
                                gnd
                                (lsprintf "DA%d" 4)
                                (times 0.125 2.0)
                                :(times 0.125 -8.0)
                                "R0"))
    ;; Create wires.
    (setq wire_tdc_ref_in
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape + 4))
                          :(times 0.125 5.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 5.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_tdc_div_in
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape + 4))
                          :(times 0.125 4.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 4.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_tdc_clrn
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape + 4))
                          :(times 0.125 3.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 3.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_tdc_out
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 2.0)
                          :(times 0.125 4.0)
                          (times 0.125 1.0)
                          :(times 0.125 4.0)
                          (times 0.125 1.0)
                          :(times 0.125 8.0)
                          (times 0.125 (right_border_shape*2
                                        + right_border_shape/2
                                        + 3))
                          :(times 0.125 8.0)
                          (times 0.125 (right_border_shape*2
                                        + right_border_shape/2
                                        + 3))
                          :(times 0.125 3.0)
                          (times 0.125 (right_border_shape*2
                                        + right_border_shape/2
                                        + 2))
                          :(times 0.125 3.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_tdc_course_ref_in
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape + 4))
                          :(times 0.125 -5.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 -5.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_tdc_course_div_in
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape + 4))
                          :(times 0.125 -6.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 -6.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_tdc_course_clrn
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape + 4))
                          :(times 0.125 -7.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 -7.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_tdc_course_out
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 2.0)
                          :(times 0.125 2.0)
                          (times 0.125 0.0)
                          :(times 0.125 2.0)
                          (times 0.125 0.0)
                          :(times 0.125 9.0)
                          (times 0.125 (right_border_shape*2
                                        + right_border_shape/2
                                        + 4))
                          :(times 0.125 9.0)
                          (times 0.125 (right_border_shape*2
                                        + right_border_shape/2
                                        + 4))
                          :(times 0.125 -7.0)
                          (times 0.125 (right_border_shape*2
                                        + right_border_shape/2
                                        + 2))
                          :(times 0.125 -7.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_vdd
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 2.0)
                          :(times 0.125 -2.0)
                          (times 0.125 6.0)
                          :(times 0.125 -2.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_vdd_tdc
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 2.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2
                                        - 3.0))
                          :(times 0.125 2.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_vdd_tdc_course
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 -8.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2
                                        - 3.0))
                          :(times 0.125 -8.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_gnd
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 2.0)
                          :(times 0.125 -5.0)
                          (times 0.125 2.0)
                          :(times 0.125 -8.0)
                          (times 0.125 6.0)
                          :(times 0.125 -8.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_gnd_tdc
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 1.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2
                                        - 3.0))
                          :(times 0.125 1.0)
                          )
                         0.125
                         0.125
                         0))
    (setq wire_gnd_tdc_course
          (schCreateWire cv
                         "draw"
                         "full"
                         (list
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2))
                          :(times 0.125 -9.0)
                          (times 0.125 (right_border_shape
                                        + right_border_shape/2
                                        - 3.0))
                          :(times 0.125 -9.0)
                          )
                         0.125
                         0.125
                         0))
    ;; Create labels for wires.
    (schCreateWireLabel cv
                        car(wire_tdc_ref_in)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/4
                                      + 2))
                        :(times 0.125 5.2)
                        "ref_in"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_tdc_div_in)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/4
                                      + 2))
                        :(times 0.125 4.2)
                        "div_in"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_tdc_clrn)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/4
                                      + 2))
                        :(times 0.125 3.2)
                        "clrn"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_tdc_out)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/4
                                      + 2))
                        :(times 0.125 8.2)
                        (lsprintf "tdc_out<%d:0>" (sub1 bit_depth_fine))
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_tdc_course_ref_in)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/4
                                      + 2))
                        :(times 0.125 -4.8)
                        "ref_in"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_tdc_course_div_in)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/4
                                      + 2))
                        :(times 0.125 -5.8)
                        "div_in"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_tdc_course_clrn)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/4
                                      + 2))
                        :(times 0.125 -6.8)
                        "clrn"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_tdc_course_out)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/4
                                      + 2))
                        :(times 0.125 9.2)
                        (lsprintf
                         "tdc_course_out<%d:0>" (sub1 bit_depth_course))
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_gnd)
                        (times 0.125 6.0)
                        :(times 0.125 -7.8)
                        "gnd!"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_gnd_tdc)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/2
                                      - 3.0))
                        :(times 0.125 1.2)
                        "gnd!"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_gnd_tdc_course)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/2
                                      - 3.0))
                        :(times 0.125 -8.8)
                        "gnd!"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_vdd)
                        (times 0.125 6.0)
                        :(times 0.125 -1.8)
                        "vdd"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_vdd_tdc)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/2
                                      - 3.0))
                        :(times 0.125 2.2)
                        "vdd"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    (schCreateWireLabel cv
                        car(wire_vdd_tdc_course)
                        (times 0.125 (right_border_shape
                                      + right_border_shape/2
                                      - 3.0))
                        :(times 0.125 -7.8)
                        "vdd"
                        "lowerCenter"
                        "R0"
                        font_name
                        font_height_wire
                        nil)
    ;; Properties of instances.
    (setq a nth(3 cv~>instances))
    (dbReplaceProp a
                   "vdc"
                   "string"
                   "VDD")
    
    (schCheck cv)
    (dbSave cv)
    (dbClose cv)
    (dbClose tdc)
    (dbClose tdc_course)
    (dbClose tdc_tb)
    (dbClose vdc)
    (dbClose gnd)
    ))

