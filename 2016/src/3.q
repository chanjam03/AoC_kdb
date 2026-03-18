// read in
t:read0 hsym `$ getenv[`RES_2016],"3.1.txt";
t:vs[" ";] each trim each t;
t:"I"${x except enlist ""} each t;

// check function
chk:{
    x:asc x;
    not first sum[2#x]<=-1#x
    };

// get each
rets:chk each t;


