classdef SVM < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                    matlab.ui.Figure
        Image2                      matlab.ui.control.Image
        NEHDandODW                  matlab.ui.control.TextArea
        NEHDand65                   matlab.ui.control.TextArea
        NEHDandPOV                  matlab.ui.control.TextArea
        ImportanceText              matlab.ui.control.TextArea
        ResetButton_2               matlab.ui.control.Button
        DescriptionofGraphButton    matlab.ui.control.Button
        WhyisthisimportantButton    matlab.ui.control.Button
        ClicktoLearnMoreLabel       matlab.ui.control.Label
        ResetButton                 matlab.ui.control.Button
        LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel  matlab.ui.control.Label
        Image                       matlab.ui.control.Image
        ClickOrangeandYellowText    matlab.ui.control.TextArea
        BackToHomePageButton        matlab.ui.control.Button
        GenerateGraphButton         matlab.ui.control.Button
        DropDown                    matlab.ui.control.DropDown
        ChooseaMinorityPopulationsHeatRisktoCompareLabel  matlab.ui.control.Label
        LearnMoreaboutSVMButton     matlab.ui.control.Button
        LoadTexasandFloridaSpecificDataButton  matlab.ui.control.Button
        SupportVectorMachinesLabel  matlab.ui.control.Label
        UIAxes                      matlab.ui.control.UIAxes
    end


    properties (Access = private)
        P_NEHDTX % Description
        P_NEHDFL
        P_POVTX
        P_POVFL
        P_AGE65TX
        P_AGE65FL
        P_ODWTX
        P_ODWFL
        X1
        X2
    end


    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: LoadTexasandFloridaSpecificDataButton
        function LoadTexasandFloridaSpecificDataButtonPushed(app, event)
            data = readmatrix('heat-deaths_fig-2.csv');
app.Image.Visible = 'off';

     app.Image2.Visible = 'on';

statesData = readmatrix('HHI Data 2024 United States.xlsx');
% percentage of extreme heat days in states
indTX = statesData(:,1) == 48;
app.P_NEHDTX = statesData(indTX,11);

indFL = statesData(:,1) == 12;
app.P_NEHDFL = statesData(indFL,11);


%can choose from four deciding factors:
% poverty percentage levels

app.P_POVTX = statesData(indTX,38);

app.P_POVFL = statesData(indFL,38);






% aged 65 and older

app.P_AGE65TX = statesData(indTX,52 );
app.P_AGE65FL = statesData(indFL,52);

% percent employed in construction or maintenance

app.P_ODWTX = statesData(indTX,50);
app.P_ODWFL = statesData(indFL,50);


app.ChooseaMinorityPopulationsHeatRisktoCompareLabel.Visible = 'on';
app.DropDown.Visible = 'on';
app.GenerateGraphButton.Visible = 'on';
app.ResetButton.Visible = 'on';







        end

        % Button pushed function: LearnMoreaboutSVMButton
        function LearnMoreaboutSVMButtonPushed(app, event)
            moreABTSVM
            delete(app)





        end

        % Button pushed function: GenerateGraphButton
        function GenerateGraphButtonPushed(app, event)
         DropDown = app.DropDown.Value;

        data = readmatrix('heat-deaths_fig-2.csv');

    yrs1 = data(:,1);
    normalDeaths = data(:,2);
    oldDeaths = data(:,3);
    minorityD = data(:,4);



cla(app.UIAxes)

app.Image2.Visible = 'off';

app.DescriptionofGraphButton.Enable = 'on';

% this has data on minority populations across the US, has data on poverty
% rates, education levels, health concerns, uninsured rates, and number of
% extreme heat days
% has specific data for each state, could be a toggle option on graphs





switch DropDown
    case 'Poverty Levels'




app.Image.Visible = 'off';
app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.Visible = 'off';
app.UIAxes.Visible ='on';



app.P_NEHDTX = app.P_NEHDTX(all(app.P_NEHDTX ~= -999, 2), :);
app.P_NEHDFL = app.P_NEHDFL(all(app.P_NEHDFL ~= -999, 2), :);
app.P_POVTX = app.P_POVTX(all(app.P_POVTX ~= -999, 2), :);
app.P_POVFL = app.P_POVFL(all(app.P_POVFL ~= -999, 2), :);


minLen = min(length(app.P_NEHDTX), length(app.P_NEHDFL));
app.P_NEHDTX = app.P_NEHDTX(1:minLen);
app.P_NEHDFL = app.P_NEHDFL(1:minLen);
app.P_POVTX = app.P_POVTX(1:minLen);
app.P_POVFL = app.P_POVFL(1:minLen);


XTX = [app.P_NEHDTX,app.P_POVTX];
XFL = [app.P_NEHDFL,app.P_POVFL];

X = [XTX;XFL];

        % combine Data





  y = [ones(size(XTX,1),1); zeros(size(XFL,1),1)];

SVMModel = fitcsvm(X, y);

       % SVMModel = fitcsvm(X,y);


        sv = SVMModel.SupportVectors; % Support vectors
        beta = SVMModel.Beta; % Linear predictor coefficients
        b = SVMModel.Bias; % Bias term





hold (app.UIAxes,'on')
gscatter(app.UIAxes,X(:,1),X(:,2),y)

plot(app.UIAxes,sv(:,1),sv(:,2),'ko','MarkerSize',15)

title(app.UIAxes,'Number of Extreme Heat Days in Each County vs Poverty Levels In Each County')

  app.X1 = linspace(min(X(:,1)),max(X(:,1)),100);
  app.X2 = -(beta(1)/beta(2)*app.X1)-b/beta(2);
  plot(app.UIAxes,app.X1,app.X2,'-')

m = 1/sqrt(beta(1)^2 + beta(2)^2);  % Margin half-width
X1margin_low = app.X1+beta(1)*m^2;
X2margin_low = app.X2+beta(2)*m^2;
X1margin_high = app.X1-beta(1)*m^2;
X2margin_high = app.X2-beta(2)*m^2;
plot(app.UIAxes,X1margin_high,X2margin_high,'b--')
plot(app.UIAxes,X1margin_low,X2margin_low,'r--')
xlabel(app.UIAxes,'Number of Extreme Heat Days in Each County')
ylabel(app.UIAxes,'Poverty Percentage Levels in Each County')
legend(app.UIAxes,'Texas','Florida','Support Vector', ...
    'Boundary Line','Upper Margin','Lower Margin')
hold (app.UIAxes,'off')


    case 'Age 65+'

app.Image.Visible = 'off';
app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.Visible = 'off';
app.UIAxes.Visible ='on';


% clean data (get rid of random -999 values)
app.P_NEHDTX = app.P_NEHDTX(all(app.P_NEHDTX ~= -999, 2), :);
app.P_NEHDFL = app.P_NEHDFL(all(app.P_NEHDFL ~= -999, 2), :);
app.P_AGE65TX = app.P_AGE65TX(all(app.P_AGE65TX ~= -999, 2), :);
app.P_AGE65FL = app.P_AGE65FL(all(app.P_AGE65FL ~= -999, 2), :);


minLen = min(length(app.P_NEHDTX), length(app.P_NEHDFL));
app.P_NEHDTX = app.P_NEHDTX(1:minLen);
app.P_NEHDFL = app.P_NEHDFL(1:minLen);
app.P_AGE65TX = app.P_AGE65TX(1:minLen);
app.P_AGE65FL = app.P_AGE65FL(1:minLen);


XTX = [app.P_NEHDTX,app.P_AGE65TX];
XFL = [app.P_NEHDFL,app.P_AGE65FL];

X = [XTX;XFL];

        % combine Data





  y = [ones(size(XTX,1),1); zeros(size(XFL,1),1)];

SVMModel = fitcsvm(X, y);

       % SVMModel = fitcsvm(X,y);


        sv = SVMModel.SupportVectors; % Support vectors
        beta = SVMModel.Beta; % Linear predictor coefficients
        b = SVMModel.Bias; % Bias term





hold (app.UIAxes,'on')
gscatter(app.UIAxes,X(:,1),X(:,2),y)

plot(app.UIAxes,sv(:,1),sv(:,2),'ko','MarkerSize',10)

title(app.UIAxes,'Number of Extreme Heat Days in State (by County) vs Population 65+ (by County)')

  app.X1 = linspace(min(X(:,1)),max(X(:,1)),100);
  app.X2 = -(beta(1)/beta(2)*app.X1)-b/beta(2);
  plot(app.UIAxes,app.X1,app.X2,'-')

m = 1/sqrt(beta(1)^2 + beta(2)^2);  % Margin half-width
X1margin_low = app.X1+beta(1)*m^2;
X2margin_low = app.X2+beta(2)*m^2;
X1margin_high = app.X1-beta(1)*m^2;
X2margin_high = app.X2-beta(2)*m^2;
plot(app.UIAxes,X1margin_high,X2margin_high,'b--')
plot(app.UIAxes,X1margin_low,X2margin_low,'r--')
xlabel(app.UIAxes,'Number of Extreme Heat Days in State (by County)')
ylabel(app.UIAxes,'Population 65+ (by County)')
legend(app.UIAxes,'Texas','Florida','Support Vector', ...
    'Boundary Line','Upper Margin','Lower Margin')
hold (app.UIAxes,'off')





    case 'Outdoor Workers'






app.Image.Visible = 'off';
app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.Visible = 'off';
app.UIAxes.Visible ='on';


% clean data (get rid of random -999 values)
app.P_NEHDTX = app.P_NEHDTX(all(app.P_NEHDTX ~= -999, 2), :);
app.P_NEHDFL = app.P_NEHDFL(all(app.P_NEHDFL ~= -999, 2), :);
app.P_ODWTX = app.P_ODWTX(all(app.P_ODWTX ~= -999, 2), :);
app.P_ODWFL = app.P_ODWFL(all(app.P_ODWFL ~= -999, 2), :);


minLen = min(length(app.P_NEHDTX), length(app.P_NEHDFL));
app.P_NEHDTX = app.P_NEHDTX(1:minLen);
app.P_NEHDFL = app.P_NEHDFL(1:minLen);
app.P_ODWTX = app.P_ODWTX(1:minLen);
app.P_ODWFL = app.P_ODWFL(1:minLen);


XTX = [app.P_NEHDTX,app.P_ODWTX];
XFL = [app.P_NEHDFL,app.P_ODWFL];

X = [XTX;XFL];

        % combine Data





  y = [ones(size(XTX,1),1); zeros(size(XFL,1),1)];

SVMModel = fitcsvm(X, y);

       % SVMModel = fitcsvm(X,y);


        sv = SVMModel.SupportVectors; % Support vectors
        beta = SVMModel.Beta; % Linear predictor coefficients
        b = SVMModel.Bias; % Bias term





hold (app.UIAxes,'on')
gscatter(app.UIAxes,X(:,1),X(:,2),y)

plot(app.UIAxes,sv(:,1),sv(:,2),'ko','MarkerSize',10)

title(app.UIAxes,'Number of Extreme Heat Days in State (by County) vs Percentage of Outdoor Workers (by County)')

  app.X1 = linspace(min(X(:,1)),max(X(:,1)),100);
  app.X2 = -(beta(1)/beta(2)*app.X1)-b/beta(2);
  plot(app.UIAxes,app.X1,app.X2,'-')

m = 1/sqrt(beta(1)^2 + beta(2)^2);  % Margin half-width
X1margin_low = app.X1+beta(1)*m^2;
X2margin_low = app.X2+beta(2)*m^2;
X1margin_high = app.X1-beta(1)*m^2;
X2margin_high = app.X2-beta(2)*m^2;
plot(app.UIAxes,X1margin_high,X2margin_high,'b--')
plot(app.UIAxes,X1margin_low,X2margin_low,'r--')
xlabel(app.UIAxes,'Number of Extreme Heat Days in State (by County)')
ylabel(app.UIAxes,'Percentage of Outdoor Workers (by County)')
legend(app.UIAxes,'Texas','Florida','Support Vector', ...
    'Boundary Line','Upper Margin','Lower Margin')
hold (app.UIAxes,'off')









end








%
% %clean data
% app.P_NEHDTX = app.P_NEHDTX(all(app.P_NEHDTX ~= -999, 2), :);
% app.P_NEHDFL = app.P_NEHDFL(all(app.P_NEHDFL ~= -999, 2), :);
% app.P_POVTX = app.P_POVTX(all(app.P_POVTX ~= -999, 2), :);
% app.P_POVFL = app.P_POVFL(all(app.P_POVFL ~= -999, 2), :);
%
%
% minLen = min(length(app.P_NEHDTX), length(app.P_NEHDFL));
% app.P_NEHDTX = app.P_NEHDTX(1:minLen);
% app.P_NEHDFL = app.P_NEHDFL(1:minLen);
% app.P_POVTX = app.P_POVTX(1:minLen);
% app.P_POVFL = app.P_POVFL(1:minLen);
%
%
% XTX = [app.P_NEHDTX,app.P_POVTX];
% XFL = [app.P_NEHDFL,app.P_POVFL];
%
% X = [XTX;XFL];
%
%         % combine Data
%
%
%
%
%
%   y = [ones(size(XTX,1),1); zeros(size(XFL,1),1)];
%
% SVMModel = fitcsvm(X, y);
%
%        % SVMModel = fitcsvm(X,y);
%
%
%         sv = SVMModel.SupportVectors; % Support vectors
%         beta = SVMModel.Beta; % Linear predictor coefficients
%         b = SVMModel.Bias; % Bias term
%
%
%
%
%
% hold (app.UIAxes,'on')
% gscatter(app.UIAxes,X(:,1),X(:,2),y)
%
% plot(app.UIAxes,sv(:,1),sv(:,2),'ko','MarkerSize',10)
%
%
%   app.X1 = linspace(min(X(:,1)),max(X(:,1)),100);
%   app.X2 = -(beta(1)/beta(2)*app.X1)-b/beta(2);
%   plot(app.UIAxes,app.X1,app.X2,'-')
%
% m = 1/sqrt(beta(1)^2 + beta(2)^2);  % Margin half-width
% X1margin_low = app.X1+beta(1)*m^2;
% X2margin_low = app.X2+beta(2)*m^2;
% X1margin_high = app.X1-beta(1)*m^2;
% X2margin_high = app.X2-beta(2)*m^2;
% plot(app.UIAxes,X1margin_high,X2margin_high,'b--')
% plot(app.UIAxes,X1margin_low,X2margin_low,'r--')
% xlabel(app.UIAxes,'Number of Extreme Heat Days in State')
% ylabel(app.UIAxes,'Poverty Percentage Levels')
% legend(app.UIAxes,'Texas','Florida','Support Vector', ...
%     'Boundary Line','Upper Margin','Lower Margin')
% hold (app.UIAxes,'off')
%


        end

        % Button pushed function: BackToHomePageButton
        function BackToHomePageButtonPushed(app, event)
            HomePage
            delete(app)

        end

        % Button pushed function: ResetButton
        function ResetButtonPushed(app, event)
            cla(app.UIAxes)
            app.UIAxes.Visible = 'off';
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.Visible = 'on';
            app.Image.Visible = 'on';
            app.DescriptionofGraphButton.Enable = 'off';
legend(app.UIAxes,'off')

        end

        % Button pushed function: WhyisthisimportantButton
        function WhyisthisimportantButtonPushed(app, event)
            app.ImportanceText.Visible = 'on';
             app.NEHDandPOV.Visible = 'off';
            app.NEHDand65.Visible = 'off';
                            app.NEHDandODW.Visible = 'off';
                            app.ClickOrangeandYellowText.Visible = 'off';

        end

        % Button pushed function: ResetButton_2
        function ResetButton_2Pushed(app, event)
            app.ImportanceText.Visible = 'off';
            app.NEHDandPOV.Visible = 'off';
            app.NEHDand65.Visible = 'off';
            app.NEHDandODW.Visible = 'off';
            app.ClickOrangeandYellowText. Visible = 'on';


        end

        % Button pushed function: DescriptionofGraphButton
        function DescriptionofGraphButtonPushed(app, event)
             DropDown = app.DropDown.Value;


        switch DropDown
            case 'Poverty Levels'


            app.ImportanceText.Visible = 'off';
            app.NEHDand65.Visible = 'off';
            app.ClickOrangeandYellowText.Visible = 'off';






                app.NEHDandPOV.Visible = 'on';

            case 'Age 65+'


            app.ImportanceText.Visible = 'off';
            app.NEHDandPOV.Visible = 'off';
            app.ClickOrangeandYellowText.Visible = 'off';






                app.NEHDand65.Visible = 'on';


            case 'Outdoor Workers'

            app.ImportanceText.Visible = 'off';
            app.NEHDandPOV.Visible = 'off';
            app.NEHDand65.Visible = 'off';
            app.ClickOrangeandYellowText.Visible = 'off';


                app.NEHDandODW.Visible = 'on';
        end






        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Get the file path for locating images
            pathToMLAPP = fileparts(mfilename('fullpath'));

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Color = [0.8706 0.9412 1];
            app.UIFigure.Position = [100 100 731 536];
            app.UIFigure.Name = 'MATLAB App';

            % Create UIAxes
            app.UIAxes = uiaxes(app.UIFigure);
            title(app.UIAxes, 'Years vs Crude Heat Related Deaths')
            xlabel(app.UIAxes, 'Years')
            ylabel(app.UIAxes, 'Y')
            zlabel(app.UIAxes, 'Z')
            app.UIAxes.Visible = 'off';
            app.UIAxes.Position = [263 169 433 255];

            % Create SupportVectorMachinesLabel
            app.SupportVectorMachinesLabel = uilabel(app.UIFigure);
            app.SupportVectorMachinesLabel.FontName = 'Baloo Da 2';
            app.SupportVectorMachinesLabel.FontSize = 36;
            app.SupportVectorMachinesLabel.FontWeight = 'bold';
            app.SupportVectorMachinesLabel.Position = [191 444 415 44];
            app.SupportVectorMachinesLabel.Text = 'Support Vector Machines';

            % Create LoadTexasandFloridaSpecificDataButton
            app.LoadTexasandFloridaSpecificDataButton = uibutton(app.UIFigure, 'push');
            app.LoadTexasandFloridaSpecificDataButton.ButtonPushedFcn = createCallbackFcn(app, @LoadTexasandFloridaSpecificDataButtonPushed, true);
            app.LoadTexasandFloridaSpecificDataButton.WordWrap = 'on';
            app.LoadTexasandFloridaSpecificDataButton.BackgroundColor = [0.9216 1 0.8784];
            app.LoadTexasandFloridaSpecificDataButton.FontName = 'Baloo Da 2';
            app.LoadTexasandFloridaSpecificDataButton.Position = [276 70 98 54];
            app.LoadTexasandFloridaSpecificDataButton.Text = 'Load Texas and Florida Specific Data!';

            % Create LearnMoreaboutSVMButton
            app.LearnMoreaboutSVMButton = uibutton(app.UIFigure, 'push');
            app.LearnMoreaboutSVMButton.ButtonPushedFcn = createCallbackFcn(app, @LearnMoreaboutSVMButtonPushed, true);
            app.LearnMoreaboutSVMButton.Position = [37 61 139 23];
            app.LearnMoreaboutSVMButton.Text = 'Learn More about SVM';

            % Create ChooseaMinorityPopulationsHeatRisktoCompareLabel
            app.ChooseaMinorityPopulationsHeatRisktoCompareLabel = uilabel(app.UIFigure);
            app.ChooseaMinorityPopulationsHeatRisktoCompareLabel.WordWrap = 'on';
            app.ChooseaMinorityPopulationsHeatRisktoCompareLabel.FontName = 'Baloo Da 2';
            app.ChooseaMinorityPopulationsHeatRisktoCompareLabel.Visible = 'off';
            app.ChooseaMinorityPopulationsHeatRisktoCompareLabel.Position = [396 83 212 40];
            app.ChooseaMinorityPopulationsHeatRisktoCompareLabel.Text = 'Choose a Minority Population''s Heat Risk to Compare';

            % Create DropDown
            app.DropDown = uidropdown(app.UIFigure);
            app.DropDown.Items = {'Poverty Levels', 'Age 65+', 'Outdoor Workers'};
            app.DropDown.Visible = 'off';
            app.DropDown.FontName = 'Baloo Da 2';
            app.DropDown.Position = [397 49 165 22];
            app.DropDown.Value = 'Poverty Levels';

            % Create GenerateGraphButton
            app.GenerateGraphButton = uibutton(app.UIFigure, 'push');
            app.GenerateGraphButton.ButtonPushedFcn = createCallbackFcn(app, @GenerateGraphButtonPushed, true);
            app.GenerateGraphButton.WordWrap = 'on';
            app.GenerateGraphButton.BackgroundColor = [0.9686 0.6 0.6];
            app.GenerateGraphButton.FontName = 'Baloo Da 2';
            app.GenerateGraphButton.FontSize = 14;
            app.GenerateGraphButton.FontWeight = 'bold';
            app.GenerateGraphButton.Visible = 'off';
            app.GenerateGraphButton.Position = [619 79 73 45];
            app.GenerateGraphButton.Text = 'Generate Graph';

            % Create BackToHomePageButton
            app.BackToHomePageButton = uibutton(app.UIFigure, 'push');
            app.BackToHomePageButton.ButtonPushedFcn = createCallbackFcn(app, @BackToHomePageButtonPushed, true);
            app.BackToHomePageButton.Position = [44 31 125 23];
            app.BackToHomePageButton.Text = 'Back To Home Page';

            % Create ClickOrangeandYellowText
            app.ClickOrangeandYellowText = uitextarea(app.UIFigure);
            app.ClickOrangeandYellowText.FontName = 'Baloo Da 2';
            app.ClickOrangeandYellowText.FontSize = 18;
            app.ClickOrangeandYellowText.Position = [40 111 160 188];
            app.ClickOrangeandYellowText.Value = {'Click the orange and yellow buttons for more information!'};

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.Position = [397 141 213 177];
            app.Image.ImageSource = fullfile(pathToMLAPP, 'Stop No Sticker by Loof and Timmy.gif');

            % Create LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel = uilabel(app.UIFigure);
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.HorizontalAlignment = 'center';
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.WordWrap = 'on';
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.FontName = 'Baloo Da 2';
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.FontSize = 14;
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.FontWeight = 'bold';
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.Position = [382 331 257 44];
            app.LoadDataChooseaPopulationandClickGeneratetoseeGraphLabel.Text = 'Load Data, Choose a Population, and Click Generate to see Graph!';

            % Create ResetButton
            app.ResetButton = uibutton(app.UIFigure, 'push');
            app.ResetButton.ButtonPushedFcn = createCallbackFcn(app, @ResetButtonPushed, true);
            app.ResetButton.BackgroundColor = [0.9412 0.5843 0.5843];
            app.ResetButton.FontName = 'Baloo Da 2';
            app.ResetButton.FontSize = 14;
            app.ResetButton.FontWeight = 'bold';
            app.ResetButton.Visible = 'off';
            app.ResetButton.Position = [631 47 50 26];
            app.ResetButton.Text = 'Reset';

            % Create ClicktoLearnMoreLabel
            app.ClicktoLearnMoreLabel = uilabel(app.UIFigure);
            app.ClicktoLearnMoreLabel.FontName = 'Baloo Da 2';
            app.ClicktoLearnMoreLabel.FontSize = 18;
            app.ClicktoLearnMoreLabel.FontWeight = 'bold';
            app.ClicktoLearnMoreLabel.Position = [40 390 165 22];
            app.ClicktoLearnMoreLabel.Text = 'Click to Learn More!';

            % Create WhyisthisimportantButton
            app.WhyisthisimportantButton = uibutton(app.UIFigure, 'push');
            app.WhyisthisimportantButton.ButtonPushedFcn = createCallbackFcn(app, @WhyisthisimportantButtonPushed, true);
            app.WhyisthisimportantButton.BackgroundColor = [1 0.6353 0.4784];
            app.WhyisthisimportantButton.FontName = 'Baloo Da 2';
            app.WhyisthisimportantButton.FontSize = 14;
            app.WhyisthisimportantButton.FontWeight = 'bold';
            app.WhyisthisimportantButton.Position = [41 355 157 25];
            app.WhyisthisimportantButton.Text = 'Why is this important?';

            % Create DescriptionofGraphButton
            app.DescriptionofGraphButton = uibutton(app.UIFigure, 'push');
            app.DescriptionofGraphButton.ButtonPushedFcn = createCallbackFcn(app, @DescriptionofGraphButtonPushed, true);
            app.DescriptionofGraphButton.BackgroundColor = [1 0.9451 0.451];
            app.DescriptionofGraphButton.FontName = 'Baloo Da 2';
            app.DescriptionofGraphButton.FontSize = 14;
            app.DescriptionofGraphButton.FontWeight = 'bold';
            app.DescriptionofGraphButton.Enable = 'off';
            app.DescriptionofGraphButton.Position = [45 331 147 25];
            app.DescriptionofGraphButton.Text = 'Description of Graph';

            % Create ResetButton_2
            app.ResetButton_2 = uibutton(app.UIFigure, 'push');
            app.ResetButton_2.ButtonPushedFcn = createCallbackFcn(app, @ResetButton_2Pushed, true);
            app.ResetButton_2.BackgroundColor = [1 0.5098 0.5098];
            app.ResetButton_2.FontName = 'Baloo Da 2';
            app.ResetButton_2.FontSize = 14;
            app.ResetButton_2.FontWeight = 'bold';
            app.ResetButton_2.Position = [69 307 100 25];
            app.ResetButton_2.Text = 'Reset';

            % Create ImportanceText
            app.ImportanceText = uitextarea(app.UIFigure);
            app.ImportanceText.Editable = 'off';
            app.ImportanceText.FontName = 'Baloo Da 2';
            app.ImportanceText.Visible = 'off';
            app.ImportanceText.Position = [39 111 160 188];
            app.ImportanceText.Value = {'Why Texas and Florida specifically?'; '-  According to the CDC, Texas and Florida both have very high rates of heat related-deaths and illnesses in the US. Florida and Texas are also ranked in the top five hottest states in the US by the US News & World Report. By highlighting marginalized populations in these states we can better understand how impacted they may be by rising temperatures. '};

            % Create NEHDandPOV
            app.NEHDandPOV = uitextarea(app.UIFigure);
            app.NEHDandPOV.Editable = 'off';
            app.NEHDandPOV.Visible = 'off';
            app.NEHDandPOV.Position = [38 111 160 188];
            app.NEHDandPOV.Value = {'What is this graph showing?'; 'With the X axis being number of extreme heat days in each county of Florida and Texas and the Y axis being poverty percentages in the same county, we are given a relationship that highlights the most that the most susceptible populations grow in areas that have higher number of extreme heat days. The hyperplane gives us a regression line, and while it does not prove causation, it does emphasize the importance of attention towards these groups.'};

            % Create NEHDand65
            app.NEHDand65 = uitextarea(app.UIFigure);
            app.NEHDand65.Editable = 'off';
            app.NEHDand65.Visible = 'off';
            app.NEHDand65.Position = [40 107 163 192];
            app.NEHDand65.Value = {'With the X axis being number of extreme heat days in each county of Florida and Texas and the Y axis being the population 65+ percentages in the same county, we are given a relationship that highlights the most susceptible populations grow in areas that have higher number of extreme heat days. The hyperplane gives us a regression line, and while it does not prove causation, it does emphasize the importance of attention towards these groups. A positive slope indicates higher risk for 65+ populations.'};

            % Create NEHDandODW
            app.NEHDandODW = uitextarea(app.UIFigure);
            app.NEHDandODW.Editable = 'off';
            app.NEHDandODW.Visible = 'off';
            app.NEHDandODW.Position = [39 107 163 188];
            app.NEHDandODW.Value = {'With the X axis being number of extreme heat days in each county of Florida and Texas and the Y axis being the population of outdoor worker percentages in the same county, we are given a relationship that highlights that outdoor workers are exposed to greater number of extreme heat days in these states. '};

            % Create Image2
            app.Image2 = uiimage(app.UIFigure);
            app.Image2.Visible = 'off';
            app.Image2.Position = [428 155 166 163];
            app.Image2.ImageSource = fullfile(pathToMLAPP, 'Video Game Running Sticker by Holler Studios.gif');

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = SVM

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end
