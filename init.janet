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
   (print "Exists already")
   (do 
     (git-clone "https://github.com/mrsipan/xonshrc.git")
     (os/symlink (string home-dir "/tmp/xonshrc.git/xonshrc")
                 (string home-dir "/.xonshrc"))
     )
   )

