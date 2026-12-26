data1 = readmatrix('heat-deaths_fig-2.csv');


% data on regular populations and heat related deaths 

yrs1 = data1(7:end,1);
normalDeaths = data1(7:end,2);
oldDeaths = data1(7:end,3);
minorityD = data1(7:end,4);

d2 = [minorityD';normalDeaths';oldDeaths']';

area(d2);
