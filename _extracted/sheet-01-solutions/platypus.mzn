% Run with:
% /opt/minizinc/v2.8.7/bin/minizinc platypus.mzn --all-solutions --solver Chuffed

% Consider the following logic puzzle.
% There are five houses in a row.
% Each house has a different color.
% Each house is occupied by a single person.
% Each person is of a different nationality,
% each eats a different food,
% each prefers a different drink, and
% each has a different pet.
%
% The Englishman lives in the red house.
% The Spaniard owns the dog.
% The Norwegian lives in the first house on the left.
% The green house is immediately to the right of the ivory house.
% The man who eats Gulash lives in the house next to the man with the fox.
% Hot Dogs are eaten in the yellow house.
% The Norwegian lives next to the blue house.
% The Gazpacho eater owns snails.
% The French Fries eater drinks orange juice.
% The Czech drinks beer.
% The Japanese eats Hamburgers.
% Hot Dogs are eaten in a house next to the house where the horse is kept.
% Coffee is drunk in the green house.
% Milk is drunk in the middle house.
%
%
% Answer the following questions:
% Where does the platypus live?
% Who drinks water and where does they live?
% What does the Czech drink and eat?

include "alldifferent.mzn";

array[1..5] of var 1..5: nat;
int: Eng = 1;
int: Spain = 2;
int: Norw = 3;
int: Czech = 4;
int: Jap = 5;

array[1..5] of var 1..5: color;
int: Red = 1;
int: Green = 2;
int: Ivory = 3;
int: Yellow = 4;
int: Blue = 5;

array[1..5] of var 1..5: drink;
int: Juice = 1;
int: Beer = 2;
int: Coffee = 3;
int: Milk = 4;
int: Water = 5;

array[1..5] of var 1..5: food;
int: Gulash = 1;
int: HotDog = 2;
int: Gazpacho = 3;
int: FrenchFries = 4;
int: Hamburger = 5;

array[1..5] of var 1..5: pet;
int: Dog = 1;
int: Fox = 2;
int: Snail = 3;
int: Horse = 4;
int: Platypus = 5;

constraint alldifferent([color[i] | i in 1..5]);
constraint alldifferent([nat[i] | i in 1..5]);
constraint alldifferent([drink[i] | i in 1..5]);
constraint alldifferent([food[i] | i in 1..5]);
constraint alldifferent([pet[i] | i in 1..5]);

% The Englishman lives in the red house.
constraint nat[Eng] = color[Red];

%The Spaniard owns the dog.
constraint nat[Spain] = pet[Dog];

%The Norwegian lives in the first house on the left.
constraint nat[Norw] = 1;

%The green house is immediately to the right of the ivory house.
constraint color[Green] = color[Ivory] + 1;

%The man who eats Gulash lives in the house next to the man with the fox.
constraint food[Gulash] = pet[Fox] + 1 \/ food[Gulash] = pet[Fox] - 1;

%Hot Dogs are eaten in the yellow house.
constraint food[HotDog] = color[Yellow];

%The Norwegian lives next to the blue house.
constraint nat[Norw] = color[Blue] + 1 \/ nat[Norw] = color[Blue] - 1;

%The Gazpacho eater owns snails.
constraint food[Gazpacho] = pet[Snail];

%The FrenchFries eater drinks orange juice.
constraint food[FrenchFries] = drink[Juice];

%The Ukrainian drinks tea.
constraint nat[Czech] = drink[Beer];

%The Japanese eats Hamburgers.
constraint nat[Jap] = food[Hamburger];

%Hot Dogs are eaten in a house next to the house where the horse is kept.
constraint food[HotDog] = pet[Horse] + 1 \/ food[HotDog] = pet[Horse] - 1;

%Coffee is drunk in the green house.
constraint drink[Coffee] = color[Green];

%Milk is drunk in the middle house.
constraint drink[Milk] = 3;

solve satisfy;

output [
    "Platypus lives in the house: \(pet[Platypus])\n",
    "Water is drunk in the house: \(drink[Water])\n",
    "\n",
    "Nationality:\t", show(nat), "\n",
    "Color:\t\t", show(color), "\n",
    "Food:\t\t", show(food), "\n",
    "Drink:\t\t", show(drink), "\n",
    "Pet:\t\t", show(pet)
]
