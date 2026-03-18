t:read0 hsym `$ getenv[`RES_2017],"4.1.txt";

w:{`$x} each vs[" ";] each t;
dw:distinct each w;

-1"Number of valid pass phrases: ",string count where (count each w)=count each dw;

aw:{`$x} each {asc each x} each vs[" ";] each t;
daw:distinct each aw;

-1"Number of valid non-anagram pass phrases: ",string count where (count each aw)=count each daw;

