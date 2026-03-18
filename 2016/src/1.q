// read in instructions
t:first read0 hsym `$ getenv[`RES_2016],"1.1.txt";
t:trim each "," vs t;

// set some basic global variables
.cords:(`x`y)!(0;0);
.due:`N;
.visited:enlist(0;0);
.revisit:();

reset:{
    .cords:(`x`y)!(0;0);
    .due:`N;
    };

// map function based on instruction and which way due
.map:(`N`E`S`W)!(
    (`R`L)!(`E`W); 
    (`R`L)!(`S`N);
    (`R`L)!(`W`E);
    (`R`L)!(`N`S)
    );

move:()!();
move[`N]:{.cords[`y]+:x};
move[`E]:{.cords[`x]+:x};
move[`S]:{.cords[`y]-:x};
move[`W]:{.cords[`x]-:x};

// parse function for learning what each instruciton means
parseI:{
    dir:.map[.due][`$1#x];
    move[dir] "J"$ 1_ x;
    .due:dir;
    };

parseI each t;
-1 "Total blocks away from origin: ",string sum value .cords;

// go through second time for first location visited twice
reset`;
parseIV:{
    dir:.map[.due][`$1#x];
    move[dir] "J"$1_ x;
    if[value[.cords] in .visited;
        if[not .revisit~();
            .revisit:.cords]];
    .visited,:value .cords;
    .due:dir;
    `};


revisit:parseIV each t;

/-1 "Totaly blocks away from revisit: ",string sum key[grp] first where 1<value grp;

