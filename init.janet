(def home-dir (os/getenv "HOME"))

(defn dir-exists? [path]
  (= :directory (get (os/stat path) :mode)))

(defn git-clone [uri]
  (def name (->>
        uri
        (string/split "/")
        (last)))

  (def target-dir (string home-dir "/tmp/" name))
  (def rv (os/execute ["git" "clone" uri target-dir] :p))
  (if (= rv 0)
    (print "Cloned" name)
    (print "Cloning failed")
    )
  )

# xonsh
(if (dir-exists? (string home-dir "/tmp/xonshrc.git"))
   (print "xonshrc Exists already")
   (do
     (git-clone "https://github.com/mrsipan/xonshrc.git")
     (os/symlink (string home-dir "/tmp/xonshrc.git/xonshrc")
                 (string home-dir "/.xonshrc"))
     )
   )

# vim
(if (dir-exists? (string home-dir "/tmp/vim9.git"))
   (print "vim9 Exists already")
   (do
     (git-clone "https://github.com/mrsipan/vim9.git")
     (os/symlink (string home-dir "/tmp/vim9.git/vimrc")
                 (string home-dir "/.vimrc"))
     )
   )

# spacemacs

(if (dir-exists? (string home-dir "/tmp/_macs.git"))
   (print "_macs Exists already")
   (do
     (git-clone "https://github.com/mrsipan/_macs.git")
     (os/symlink (string home-dir "/tmp/_macs.git/spacemacs")
                 (string home-dir "/.spacemacs"))
     )
   )


