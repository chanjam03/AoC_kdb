.key:"yzbqklnj"; /my key from input

// simple function that checks if string starts with 5 0s
cond:{"00000"~5#x};

// refuse to do this with while. Lets assume its a number less then a million ? 
//  probably a safe assumption
l:,[.key;] each string til 10000000;
l:l!{raze string x} each md5 each l;

-1 "First positive number given hash: ",key[l] first where cond each value l;

// add new condition function
//  could parameratize the previous 
cond2:{"000000"~6#x};

-1 "Next first positive number given hash: ",key[l] first where cond2 each value l;

// should experiment with while. My assumption is would take longer but much less memory 

