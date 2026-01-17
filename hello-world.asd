(asdf:defsystem #:hello-world
  :description "Un semplice programma Hello World"
  :author "Alessandro Atanasio"
  :license "MIT"
  :version "0.1.0"
  :components ((:file "package")
               (:file "hello" :depends-on ("package"))))
