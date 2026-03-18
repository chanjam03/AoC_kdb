// read in text eventually
t:first read0 hsym `$ getenv[`RES_2015],"3.1.txt";

.cords:(`x`y)!(0;0);

// function applys the cordinated move wrt to cords
//  should improve this by apply - if/else switch statement 
move:{
    $[x~"^";[.cords[`y]+:1;:value .cords];
        x~">";[.cords[`x]+:1;:value .cords];
        x~"v";[.cords[`y]-:1;:value .cords];
        x~"<";[.cords[`x]-:1;:value .cords]];
    };

h:enlist[(0;0)],move each t;
h:count each group h;

-1 "Number of houses: ",string count h;

// split path based on mod
i:til count t;
sm:t[i where 0=mod[;2] each i];
rsm:t[i where not 0=mod[;2] each i];

.cords:(`x`y)!(0;0);
sh:count each group enlist[(0;0)],move each sm;

.cords:(`x`y)!(0;0);
rsh:count each group enlist[(0;0)],move each rsm;

h:sh+rsh;

-1 "Number of houses: ",string count h;
