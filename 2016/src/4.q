// read in instructions
t:read0 hsym `$ getenv[`RES_2016],"4.1.txt";

// test cases
.test:(
    "aaaaa-bbb-z-y-x-123[abxyz]";
    "a-b-c-d-e-f-g-h-987[abcde]";
    "not-a-real-room-404[oarel]";
    "totally-real-room-200[decoy]"
    );

.sol:1514;

// simple line parse function to get details in a legible way
p:{
    x:"-" vs x; 
    name:"-" sv -1 _ x;
    secid:"J"$first x:vs["[";] first -1#x;
    hash:-1 _ last x;
    (`name`secid`hash)!(name;secid;hash)
    };

parsed:p each t;

// check function for room validity
//  if valid return secid
chk:{
    c:group desc count each group x[`name] except "-";
    c:raze asc each value c;
    c:$[5<=cn:count c;5#c;cn#c];
    c like x`hash 
    };

realrooms:parsed where chk each parsed;

-1"Sum of real room secids: ",string sum realrooms[`secid];

// shift cipher function
shift:{[l;n] $[l~"-";" ";.Q.a mod[n+.Q.a?lower[l];26]]};

realrooms:{x[`decrypted]:shift[;x`secid] each x`name;x} each realrooms;

-1"Room secid where north pole objects are stored: ",.Q.s1 exec secid from realrooms where decrypted like "*north*";

