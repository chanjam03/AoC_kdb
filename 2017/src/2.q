t:read0 hsym `$ getenv[`RES_2017],"2.1.txt";
t:"J"$vs["\t";] each t;

checksum:{max[x]-min[x]};

-1 "Total checksum for input: ",string sum checksum each t;

// assumes values dont repreat in row
checkmod:{
    if[x~distinct x;
        x:x cross x;
        x:distinct desc each x;
        x:x where not x[;0]=x[;1];
        r:.[mod;;()] each x;
        :x where r=0;
        ];
    if[not x~distinct x;'`break];
    };

pairs:first each checkmod each t;
-1 "Total division checksum for input: ",string sum .[%;;{'`break}] each pairs;

