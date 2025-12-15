(defun generateSchematicSymbolTB ( bit_depth_fine, bit_depth_course )
  ;; bit_depth_course - depth output port TDC_C_OUT<bit_depth_course-1:0>.
  ;; bit_depth_fine - depth output port TDC_F_OUT<bit_depth_fine-1:0>.
  (let ((cv (dbOpenCellViewByType "TDC_tests" "TDC_tb"
                                  "symbol" "schematicSymbol" "w" ))
        (ip_id (dbOpenCellViewByType "basic" "actHiInp" "symbol" nil "r"))
        (op_id (dbOpenCellViewByType "basic" "actHiOut" "symbol" nil "r"))
        (iop_id (dbOpenCellViewByType "basic" "actHiInOut" "symbol" nil "r"))
        (right_border_shape 20.0)
        (font_height_pin 0.0875)
        (font_height_instance 0.125)
        (font_name "stick")
        (name_instance_label "[@instanceName]")
        (name_cell_name "STIM")
        )
    ;; Input ports.
    (setq pinid (schCreatePin cv
                              ip_id
                              (lsprintf "TDC_C_OUT<%d:0>" (sub1
                                                           bit_depth_course))
                              "input"
                              nil
                              (times 0.125 0.0)
                              :(times 0.125 2.0)
                              "R0"
                              nil
                              nil
                              "signal"))
    (setq pinid (schCreatePin cv
                              ip_id
                              (lsprintf "TDC_F_OUT<%d:0>" (sub1
                                                           bit_depth_fine))
                              "input"
                              nil
                              (times 0.125 0.0)
                              :(times 0.125 4.0)
                              "R0"
                              nil
                              nil
                              "signal"))
    ;; Output ports.
    (setq pinid (schCreatePin cv
                              op_id
                              "REF_IN"
                              "output"
                              nil
                              (times 0.125 plus(right_border_shape 2))
                              :(times 0.125 5.0)
                              "R0"
                              nil
                              nil
                              "signal"))
    (setq pinid (schCreatePin cv
                              op_id
                              "DIV_IN"
                              "output"
                              nil
                              (times 0.125 plus(right_border_shape 2))
                              :(times 0.125 4.0)
                              "R0"
                              nil
                              nil
                              "signal"))
    (setq pinid (schCreatePin cv
                              op_id
                              "CLRN"
                              "output"
                              nil
                              (times 0.125 plus(right_border_shape 2))
                              :(times 0.125 3.0)
                              "R0"
                              nil
                              nil
                              "signal"))
    ;; InputOutput ports.
    ;; (setq pinid (schCreatePin cv
    ;;                           iop_id
    ;;                           "VDD"
    ;;                           "inputOutput"
    ;;                           nil
    ;;                           (times 0.125 0.0)
    ;;                           :(times 0.125 2.0)
    ;;                           "R180"))
    ;; (setq pinid (schCreatePin cv
    ;;                           iop_id
    ;;                           "VSS"
    ;;                           "inputOutput"
    ;;                           nil
    ;;                           (times 0.125 0.0)
    ;;                           :(times 0.125 1.0)
    ;;                           "R180"))
    ;; Input ports labels.
    (schCreateSymbolLabel cv
                          (times 0.125 2.0)
                          :(times 0.125 2.0)
                          "pin name"
                          (lsprintf "TDC_C_OUT<%d:0>" (sub1
                                                       bit_depth_course))
                          "centerLeft"
                          "R0"
                          font_name
                          font_height_pin
                          "normalLabel")
    (schCreateSymbolLabel cv
                          (times 0.125 2.0)
                          :(times 0.125 4.0)
                          "pin name"
                          (lsprintf "TDC_F_OUT<%d:0>" (sub1
                                                     bit_depth_fine))
                          "centerLeft"
                          "R0"
                          font_name
                          font_height_pin
                          "normalLabel")
    ;; Output ports labels.
    (schCreateSymbolLabel cv
                          (times 0.125 plus(right_border_shape 0))
                          :(times 0.125 5.0)
                          "pin name"
                          "REF_IN"
                          "centerRight"
                          "R0"
                          font_name
                          font_height_pin
                          "normalLabel")
    (schCreateSymbolLabel cv
                          (times 0.125 plus(right_border_shape 0))
                          :(times 0.125 4.0)
                          "pin name"
                          "DIV_IN"
                          "centerRight"
                          "R0"
                          font_name
                          font_height_pin
                          "normalLabel")
    (schCreateSymbolLabel cv
                          (times 0.125 plus(right_border_shape 0))
                          :(times 0.125 3.0)
                          "pin name"
                          "CLRN"
                          "centerRight"
                          "R0"
                          font_name
                          font_height_pin
                          "normalLabel")
    ;; InputOutput ports labels.
    ;; (schCreateSymbolLabel cv
    ;;                       (times 0.125 2.0)
    ;;                       :(times 0.125 2.0)
    ;;                       "pin name"
    ;;                       "VDD"
    ;;                       "centerLeft"
    ;;                       "R0"
    ;;                       font_name
    ;;                       font_height_pin
    ;;                       "normalLabel")
    ;; (schCreateSymbolLabel cv
    ;;                       (times 0.125 2.0)
    ;;                       :(times 0.125 1.0)
    ;;                       "pin name"
    ;;                       "VSS"
    ;;                       "centerLeft"
    ;;                       "R0"
    ;;                       font_name
    ;;                       font_height_pin
    ;;                       "normalLabel")
    ;; Cell`s body.
    (schCreateSymbolShape cv
                          "rectangle"
                          "outline"
                          list((times 0.125 2.0)
                               :(times 0.125 0.0)
                               (times 0.125 right_border_shape)
                               :(times 0.125 6.0)))
    (schCreateInstBox cv nil)
    ;; Instance name.
    (schCreateSymbolLabel cv
                          (times 0.125 ((right_border_shape + 2)/2))
                          :(times 0.125 7.0)
                          "instance label"
                          name_instance_label
                          "centerCenter"
                          "R0"
                          font_name
                          font_height_instance
                          "NLPLabel")
    ;; Cell name.
    (schCreateNoteLabel cv
                        (times 0.125 ((right_border_shape + 2)/2))
                        :(times 0.125 5.0)
                        name_cell_name
                        "centerCenter"
                        "R0"
                        font_name
                        font_height_instance
                        "normalLabel")
    (schCreateSymbolLabel cv
                          (times 0.125 ((right_border_shape + 2)/2))
                          :(times 0.125 -1.0)
                          "logical label"
                          "[@cellName]"
                          "centerCenter"
                          "R0"
                          font_name
                          font_height_pin
                          "NLPLabel")
    (dbSave cv)
    (dbClose cv)
    (dbClose ip_id)
    (dbClose op_id)
    (dbClose iop_id)
    ))
