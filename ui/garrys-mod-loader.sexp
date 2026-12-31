(:ui-doc :version 1 :w 700 :h 440 :lit nil :bare :ghost
  (script
    (defstate :visible t :idle t :asking nil :unowned nil :mounted nil
              :has-filters nil
              :has-ws-filters nil
              :no-maps nil
              :scroll-key :all
              :mounted-title "Garry's Mod - Map Selection"
              :map-status "Select a map to load."
              :load-label "Load Map"
              :filter-all-bg #x192c46
              :filter-local-bg #x181c24
              :filter-ws-bg #x181c24
              :filter-hl2-bg #x181c24
              :filter-ep1-bg #x181c24
              :filter-ep2-bg #x181c24
              :filter-lc-bg #x181c24
              :maps nil))

  (:box (:when :visible :flex 1.0 :pad 22 :gap 10 :bg #x0f1116 :radius 14 :border 1.5 :border-col #x1e88e5)
    (:row (:align :center :gap 10)
      (:text (:size 26.0 :color :white :when :mounted :bind (:text :mounted-title)) "Garry's Mod - Map Selection")
      (:text (:size 32.0 :color :white :when :idle) "Garry's Mod Loader")
      (:text (:size 32.0 :color :white :when :asking) "Garry's Mod Loader")
      (:text (:size 32.0 :color :white :when :unowned) "Garry's Mod Loader"))
    (:text (:size 22.0 :color :dim :wrap t :when :idle)
           "Press the loader button to check Steam ownership and mount Garry's Mod read-only.")
    (:text (:size 22.0 :color :dim :wrap t :when :asking)
           "This world wants a read-only view of your installed copy of Garry's Mod. Nothing is copied or changed.")
    (:text (:size 22.0 :color :dim :wrap t :when :unowned)
           "Steam does not report Garry's Mod as installed and owned on this account.")

    (:column (:when :mounted :flex 1.0 :gap 8 :align :stretch)
      (:row (:when :has-ws-filters :gap 8)
        (:button (:id :f-all :h 32 :pad (12 4 12 4) :radius 6 :bg-bind (:state :filter-all-bg)
                  :on-clicked (script (ui-emit :loader-answer :choice :filter-all)))
          (:text (:size 13.0 :color :white) "All"))
        (:button (:id :f-local :h 32 :pad (12 4 12 4) :radius 6 :bg-bind (:state :filter-local-bg)
                  :on-clicked (script (ui-emit :loader-answer :choice :filter-local)))
          (:text (:size 13.0 :color :white) "Local"))
        (:button (:id :f-ws :h 32 :pad (12 4 12 4) :radius 6 :bg-bind (:state :filter-ws-bg)
                  :on-clicked (script (ui-emit :loader-answer :choice :filter-workshop)))
          (:text (:size 13.0 :color :white) "Workshop")))
      (:text (:size 14.0 :color :mint :bind (:text :map-status)) "Select a map.")
      (:scroll (:flex 1.0 :align :stretch :reset-bind :scroll-key)
        (:column (:gap 6 :repeat :maps :align :stretch)
          (:button (:h 40 :pad (12 4 12 4) :radius 7
                    :bg-bind (:item :bgcol)
                    :border 1.2 :border-col-bind (:item :bcol)
                    :on-clicked (script
                                  (ui-emit :loader-answer :choice :select-map
                                           :map (ui-item :name))))
            (:row (:flex 1.0 :align :center :gap 10)
              (:text (:size 17.0 :color-bind (:item :tcol) :bind (:item :name)) "gm_construct")
              (:spacer (:flex 1.0))
              (:text (:size 13.0 :color :dim :bind (:item :tag)) "garrysmod")))))
      (:text (:size 15.0 :color :dim :wrap t :when :no-maps)
             "No .bsp maps found in garrysmod/maps.")
      (:row (:gap 10)
        (:button (:id :load-selected :flex 2.0 :h 44 :radius 8 :bg #x162942 :border 1.4 :border-col #x1e88e5
                  :on-clicked (script (ui-emit :loader-answer :choice :load-selected)))
          (:text (:size 16.0 :color :white :bind (:text :load-label)) "Load Map"))
        (:button (:id :refresh-m :flex 0.8 :h 44 :radius 8
                  :on-clicked (script (ui-emit :loader-answer :choice :refresh-maps))) "Refresh")
        (:button (:id :close-m :flex 0.8 :h 44 :radius 8
                  :on-clicked (script (ui-emit :loader-answer :choice :close))) "Close")))

    (:spacer (:flex 1.0 :when :idle))
    (:spacer (:flex 1.0 :when :asking))
    (:spacer (:flex 1.0 :when :unowned))
    (:row (:gap 16 :when :asking)
      (:button (:id :accept :flex 1.0 :h 54 :on-clicked (script (ui-emit :loader-answer :choice :accept))) "Accept")
      (:button (:id :deny :flex 1.0 :h 54 :on-clicked (script (ui-emit :loader-answer :choice :deny))) "Deny"))
    (:button (:id :close-u :h 54 :when :unowned :on-clicked (script (ui-emit :loader-answer :choice :close))) "Close")))
