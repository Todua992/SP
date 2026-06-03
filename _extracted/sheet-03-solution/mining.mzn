int: M = 4; % number of mines
int: Y = 5; % years

% Maximum amount of ore that can be extracted from each mine
array[1..M] of float: A = [2, 2.5, 1.3, 3];

% Quality of ore per mine
array[1..M] of float: Q = [1, 0.7, 1.5, 0.5];

% Required quality per year
array[1..Y] of float: P = [0.9, 0.8, 1.2, 0.6, 1];

% revenue per year
array[1..Y] of float: revenue = [10, 10, 10, 10, 10];

% expenditure per mine
array[1..M] of float: expend = [ 5, 4, 15, 8];

% work[i,j] = 1 means mine i is worked in year j
array[1..M,1..Y] of var bool: work;
% open[i,j] = 1 means mine i is open in year j
array[1..M,1..Y] of var bool: open;
% output of mine i in year j
array[1..M,1..Y] of var float: out;
% quantity of blended ore in year j
array[1..Y] of var float: quant;

% output and quantity can only be non-negative
constraint forall(m in 1..M, y in 1..Y)(
    out[m,y] >= 0
);
constraint forall(y in 1..Y)(
    quant[y] >= 0
);

% if mine is not worked, it has zero output
constraint forall(m in 1..M, y in 1..Y)(
    out[m,y] - A[m]*work[m,y] <= 0
);

% at most 3 mines can be worked per year
constraint forall(y in 1..Y)(
    sum(m in 1..M)(work[m,y]) <= 3
);

% mine must be open to be worked
constraint forall(m in 1..M, y in 1..Y)(
    work[m,y] <= open[m,y]
);

% once mine is closed in remains closed
constraint forall(m in 1..M, y in 1..Y-1)(
    open[m,y+1] <= open[m,y]
);

% the required quality of the ore blend
constraint forall(y in 1..Y)(
    sum(m in 1..M)(Q[m]*out[m,y]) = P[y]*quant[y]
);

% quantity equals the output from all worked mines
constraint forall(y in 1..Y)(
    sum(m in 1..M)(out[m,y]) = quant[y]
);

var float: objval
    = sum(y in 1..Y)(revenue[y] * 0.9^(y - 1) * quant[y])
        - sum(m in 1..M,y in 1..Y)(expend[m] * 0.9^(y - 1) * open[m,y]);
solve maximize(objval);

output[show(objval)];
