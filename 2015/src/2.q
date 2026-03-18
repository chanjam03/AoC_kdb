// Read in source txt
t:read0 hsym `$ getenv[`RES_2015],"2.1.txt";
dims:"I"$ vs["x";] each t;

// define simple function for each 
sa:{[h;w;d]
    ahw:2*h*w;ahd:2*h*d;awd:2*w*d;
    sum[(ahw;ahd;awd)]+%[;2] min (ahw;ahd;awd)
    };

-1 "Total square feet: ",string sum .[sa;;()] each dims;

// simple perimeter function
perim:{[h;w;d]
    p:sum 2* 2# asc (h;w;d);
    p+h*w*d
    };

-1 "Total ribbon length: ",string sum .[perim;;()] each dims;

