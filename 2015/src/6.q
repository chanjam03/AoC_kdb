// get list of instruction
t:read0 hsym `$ getenv[`RES_2015],"6.1.txt";

// need to create a grid that will represent this
//  1000x1000 grid. Each light will have an x and y position
//  where false this means the light will be off
.cords:1000# enlist 1000# 0b;

// toggle function
updToggle:{$[.cords[x;y];.cords[x;y]:0b;.cords[x;y]:1b];};

// turn on function
updOn:{.cords[x;y]:1b;};

// turn off function
updOff:{.cords[x;y]:0b;};

// parse instruction from text line
parseInst:{
    inst:$[x like "turn on*";`on;
        x like "turn off*";`off;
        x like "toggle*";`switch];
    x:-3# vs[" ";x];
    ind:"I"$ vs[",";] sv[",";]  x[0 2];  
    (`inst`x0`x1`y0`y1)!inst,ind 0 2 1 3
    };

// full update function, takes the dictionary of instruction and updates in place
upd:{[d]
    xinds:d[`x0]+til 1+d[`x1]-d[`x0];
    yinds:d[`y0]+til 1+d[`y1]-d[`y0];
    inds:xinds cross yinds;
    if[`on=d`inst;{.[updOn;x;{'`noGood}]} each inds];
    if[`off=d`inst;{.[updOff;x;{'`noGood}]} each inds];
    if[`toggle=d`inst;{.[updToggle;x;{'`noGood}]} each inds];
    };

upd each parseInst each t;

-1 "Number of lights on: ",string sum {count where x} each .cords;

