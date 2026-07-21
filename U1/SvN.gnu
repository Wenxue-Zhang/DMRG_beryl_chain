set tics font "Helvetica,18"
set key font "Helvetica,18"
set xlabel font "Helvetica,18"
set ylabel font "Helvetica,18"
set xlabel "g"
set ylabel "SvN"
p [][0:2.5] 'entropy_vN.txt'  t 'V6=0'  w l, \
'./10/entropy_vN.txt' t 'V6=10'  w l, \
'./20/entropy_vN.txt' t 'V6=20'  w lp, \
'./30/entropy_vN.txt' t 'V6=30'  w lp, \
log(6) lc "black"
