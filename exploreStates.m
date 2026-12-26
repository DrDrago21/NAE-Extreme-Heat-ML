data1 = readmatrix('heat-deaths_fig-2.csv');

% data on regular populations and heat related deaths

yrs1 = data1(7:end,1);
normalDeaths = data1(7:end,2);
oldDeaths = data1(7:end,3);
minorityD = data1(7:end,4);


% this has data on minority populations across the US, has data on poverty
% rates, education levels, health concerns, uninsured rates, and number of
% extreme heat days
% has specific data for each state, could be a toggle option on graphs

statesData = readmatrix('HHI Data 2024 United States.xlsx');
% number of extreme heat days in states
indTX = statesData(:,1) == 48;
P_NEHDTX = statesData(indTX,11);

indFL = statesData(:,1) == 12;
P_NEHDFL = statesData(indFL,11);

indAZ = statesData(:,1) == 04;
P_NEHDAZ = statesData(indAZ,11);

indLA = statesData(:,1) == 22;
P_NEHLA = statesData(indLA,11);


%can choose from four deciding factors:
% poverty percentage levels

P_POVTX = statesData(indTX,38);

P_POVFL = statesData(indFL,38);

P_POVAZ = statesData(indAZ,38);

P_POVLA = statesData(indLA,38);






% aged 65 and older

P_AGE65TX = statesData(indTX,52 );
P_AGE65FL = statesData(indFL,52);
P_AGE65AZ = statesData(indAZ,52);
P_AGE65LA = statesData(indLA,52);

% percent employed in construction or maintenance

P_ODWTX = statesData(indTX,50);
P_ODWFL = statesData(indFL,50);

P_ODWAZ = statesData(indAZ,50);
P_ODWLA = statesData(indLA,50);

P_NEHDTX = P_NEHDTX(all(P_NEHDTX ~= -999, 2), :);
P_NEHDFL = P_NEHDFL(all(P_NEHDFL ~= -999, 2), :);
