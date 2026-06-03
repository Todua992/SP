% months
int: M = 6;
% oils: 1 = VEG 1, 2 = VEG 2, 3 = OIL 1, 4 = OIL 2, 5 = OIL 3
int: O = 5;

% How much was bought
array[1..M,1..O] of var float: bought;
% How much was used
array[1..M,1..O] of var float: used;
% How much was stored
array[0..M,1..O] of var float: stored;
% How much was produced each month
array[1..M] of var float: produced;

constraint forall(m in 1..M, o in 1..O)(
    bought[m,o] >= 0 /\ used[m,o] >= 0 /\ stored[m,o] >= 0
);

% Initial storage
constraint forall(o in 1..O)(
    stored[0,o]=500
);

% Final storage
constraint forall(o in 1..O)(
    stored[M,o]=500
);


% Bought, used and stored needs to be balanced
constraint forall(m in 1..M, o in 1..O)(
    stored[m-1,o] + bought[m,o] = used[m,o] + stored[m,o]
);

% Cannot refine more than 200 veg oils per month
constraint forall(m in 1..M)(
    used[m,1] + used[m,2] <= 200
);

% Cannot refine more than 250 non-veg oils per month
constraint forall(m in 1..M)(
    used[m,3] + used[m,4] + used[m,5] <= 250
);

% We can store at most 1000
constraint forall(m in 1..M, o in 1..O)(
    stored[m,o] <= 1000
);

% cost of storing the oils is 5 per unit
var float: storage_price = sum(m in 1..M, o in 1..O)(stored[m,o] * 5);

% hardness restriction
constraint forall(m in 1..M)(
    used[m,1] * 8.8 + used[m,2] * 6.1 + used[m,3] * 2 + used[m,4] * 4.2 +
        used[m,5] * 5 >= produced[m] * 3
    /\
    used[m,1] * 8.8 + used[m,2] * 6.1 + used[m,3] * 2 + used[m,4] * 4.2 +
        used[m,5] * 5 <= produced[m] * 6
);

array[1..M,1..O] of float: buy_costs =
[|110, 120, 130, 110, 115
 |130, 130, 110, 90 , 115
 |110, 140, 130, 100, 95 
 |120, 110, 120, 120, 125
 |100, 120, 150, 110, 105
 |90 , 100, 140, 80 , 135|];

var float: buy_price = sum(m in 1..M,o in 1..O)(bought[m,o]*buy_costs[m,o]);

% produced product
constraint forall(m in 1..M)(
    produced[m] = sum(o in 1..O)(used[m,o])
);

var float: profit = sum(m in 1..M)(produced[m] * 150);


% 1. The food may never be made up of more than three oils in any month.
% 2. If an oil is used in a month, at least 20 tons must be used.
% 3. If either of VEG 1 or VEG 2 are used in a month then OIL 3 must also

% indicator whether something is used
array[1..M,1..O] of var bool: is_used;

% set the indicator, use upper bound and lower bound (condition 2.)
constraint forall(m in 1..M)(
    used[m,1] <= 200 * is_used[m,1] /\ used[m,1] >= 20 * is_used[m,1]
    /\ used[m,2] <= 200 * is_used[m,2] /\ used[m,2] >= 20 * is_used[m,2]
    /\ used[m,3] <= 250 * is_used[m,3] /\ used[m,3] >= 20 * is_used[m,3]
    /\ used[m,4] <= 250 * is_used[m,4] /\ used[m,4] >= 20 * is_used[m,4]
    /\ used[m,5] <= 250 * is_used[m,5] /\ used[m,5] >= 20 * is_used[m,5]
);

% at most three oils combined
constraint forall(m in 1..M)(
    sum(o in 1..O)(is_used[m,o]) <= 3
);

% condition 3
constraint forall(m in 1..M)(
    is_used[m,5] >= is_used[m,1] /\ is_used[m,5] >= is_used[m,2]
);

var float: objval = -storage_price - buy_price + profit;

solve maximize(objval);

%output[show(objval)];
