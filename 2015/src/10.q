// Read in txt file of the parenthesis in answer input
.inp:"1113122113";

// test case
.test:(
    "1";
    "11";
    "21";
    "1211";
    "11121"
    );

.sol:(
    "11";
    "21";
    "1221";
    "111221";
    "312211"
    );

// simple function takes input number as string 'x'
//  number must be >0
foo:{
    l:(),$["J";] each x;
    breaks:(where not deltas[l]=0),count l;
    ranges:1_ prev[breaks],'breaks;
    broke:{y[0]_ y[1]#x}[l;] each ranges;
    raze {string[count[x]],string first distinct x} each broke
    };

// setting up itterator function
//  adding timing logging just for fun. Itterations 40-50 takes some time
.res:.inp;
.n:1;
itt:{
    -1 "Itteration: ",string .n;
    ct:.z.T;
    .res:foo .res;
    ft:.z.T;
    -1 "Itteration: ",string[.n]," complete | duration: ",string ft-ct;
    -1 "";
    .n+:1;
    };

do[40;itt`];
-1 "Length of result string: ",string count .res;

do[10;itt`];
-1 "Length of second result string: ",string count .res;

