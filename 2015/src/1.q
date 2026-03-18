// Read in txt file of the parenthesis in answer input
t:first read0 hsym `$ getenv[`RES_2015],"1.1.txt";
n:count each group t;
show "Floors: ",string n["("]-n")";

// Find the first occurence where -1 -> take a rolling sum
//  append 0 at the start to line up internal index with position
l:0,t;
l:@[l;where l="(";:;1];
l:@[l;where l=")";:;-1];
l:sums l;
show "First basement: ",string first where l<0;
