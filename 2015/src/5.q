// read in strings from file
t:read0 hsym `$ getenv[`RES_2015],"5.1.txt";

// small functions to check each condition
check_vowel:{2<sum(count each group x)["aeiou"]}; 

check_two:{any 1=count each distinct each -1_ x,'(1_ x,"_")};

check_sub:{any 0<count each ss[x;] each ("ab";"cd";"pq";"xy")};

// overall function
// profile each function, early return by quickest check to optimize
nice_string:{
    if[&[check_vowel x;check_two x] and not check_sub x;:1b];
    0b};
    
-1 "Number of nice strings: ",string count where nice_string each t;


