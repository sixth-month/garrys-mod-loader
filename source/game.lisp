(module source-gmod
  (:import game-loader source-game)
  (:export +gmod-app-id+
           gmod-game-start gmod-game-stop gmod-game-cleanup
           gmod-load-map gmod-status
           gmod-set-sky-mode gmod-set-map-sky-override gmod-sky-state))

(defparameter +gmod-app-id+ 4000)

(source-game-register +gmod-app-id+
                      :title "Garry's Mod"
                      :game-dirs (list "garrysmod")
                      :map-roots (list "garrysmod")
                      :default-map "gm_construct"
                      :workshop t
                      :loader-labels (list "Platform" "Sign" "Garry's Mod loader" "Garry's Mod loader panel"))

(defun gmod-load-map (&optional (map-name "gm_construct"))
  "Loads a Garry's Mod BSP map (default gm_construct) from the mounted install."
  (source-game-load-map map-name))

(defun gmod-game-start (mount &optional map-name)
  "Entry point called by game-loader when Garry's Mod is mounted."
  (source-game-start mount +gmod-app-id+ map-name))

(defun gmod-game-stop ()
  "Stops any in-flight Garry's Mod map load before world teardown."
  (source-game-stop))

(defun gmod-game-cleanup ()
  "Frees loaded Garry's Mod entities, BSP reader, VPK archives, and assets after teardown."
  (source-game-cleanup))

(defun gmod-status ()
  (source-game-status))

(defun gmod-set-sky-mode (mode)
  "Sets global Source skybox mode (:auto, :source, or :procedural)."
  (source-game-set-sky-mode mode))

(defun gmod-set-map-sky-override (map-name mode)
  "Sets per-map skybox mode override (:source, :procedural, or nil/:auto) for MAP-NAME."
  (source-game-set-map-sky-override map-name mode))

(defun gmod-sky-state ()
  "Returns current skybox mode and active Source sky state."
  (source-game-sky-state))

(loader-register-game +gmod-app-id+
                      :name "Garry's Mod"
                      :mount-fn (fn (name app-id)
                                  (when (eql app-id +gmod-app-id+) (gmod-game-start name)))
                      :activate-fn (fn (w e key kind state by)
                                     (source-game-activate w e key kind state by))
                      :stop-fn (fn () (gmod-game-stop))
                      :cleanup-fn (fn () (gmod-game-cleanup))
                      :step-fn (fn (_c _r) (source-game-step))
                      :ui-sync-fn #'source-game-ui-sync
                      :ui-answer-fn #'source-game-ui-answer)
