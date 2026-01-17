(load "~/quicklisp/setup.lisp")
(ql:quickload :hello-world)

#+sbcl
(sb-ext:save-lisp-and-die "hello-world"
                          :toplevel #'hello-world:main
                          :executable t
                          :compression t)

#+ecl
(progn
  (asdf:make-build :hello-world
                   :type :program
                   :move-here #P"./"
                   :epilogue-code '(progn (hello-world:main) (ext:quit 0)))
  (ext:quit 0))
