set tics font "Helvetica,18"
set key font "Helvetica,18"
set xlabel font "Helvetica,18"
set ylabel font "Helvetica,18"
set xlabel "g"
set ylabel "Binder"
p [] [0:.7]'binder_x.txt' u 1:3 w l t 'V6=0' , \
 './10/binder_x.txt'   u 1:3 w l t 'V6=10' , \
 './20/binder_x.txt'   u 1:3 w lp t 'V6=20' , \
 './30/binder_x.txt'   u 1:3 w lp t 'V6=30' , \
0.5 lc  "black"
