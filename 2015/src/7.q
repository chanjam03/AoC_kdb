// Read in txt file of the parenthesis in answer input
t:read0 hsym `$ getenv[`RES_2015],"7.1.txt";

// test case
.test:(
    "123 -> x";
    "456 -> y";
    "x AND y -> d";
    "x OR y -> e";
    "x LSHIFT 2 -> f";
    "y RSHIFT 2 -> g";
    "NOT x -> h";
    "NOT y -> i");

.sol:(`d`e`f`g`h`i`x`y)!(72;507;492;114;65412;65079;123;456);

// bit conv
bit16conv:{
    .bits:();
    while[not x=0;
        rem:`int$ x mod 2;
        if[rem;x:`int$(x-1)%2;.bits,:1b];
        if[not rem;x:`int$x%2;.bits,:0b];
        ];
    ((16-count[.bits])#0b),reverse .bits
    };

bitToInt:{`long$ sum xexp[2;] each where reverse x};

// create hash map
.hash:()!();

// parse line: simple function to get instructions
calc:{
    x:trim each vs["->";x];
    k:`$x 1;
    v:(),vs[" ";x 0];
    if[1=count v;.hash[k]:bit16conv "J"$first v];
    if[2=count v;
        if[v[0] like "NOT";
            .hash[k]:not .hash[`$v[1]];
            ];
        ];
    if[3=count v;
        if[v[1] like "AND";
            .hash[k]:.hash[`$v[0]] and .hash[`$v[2]];
            ]; 
        if[v[1] like "OR";
            .hash[k]:.hash[`$v[0]] or .hash[`$v[2]]; 
            ]; 
        if[v[1] like "LSHIFT";
            mv:"J"$v[2];
            .hash[k]:(mv _ .hash[`$v[0]]),mv#0b;
            ]; 
        if[v[1] like "RSHIFT";
            mv:"J"$v[2];
            .hash[k]:(mv#0b),neg[mv] _ .hash[`$v[0]];
            ];
        ];  
    };

// test case passed - running actuall
/calc each t;
/-1 "Signal provided to wire a: ",string .hash[`a];

