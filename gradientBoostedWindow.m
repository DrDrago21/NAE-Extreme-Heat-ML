classdef gradientBoostedWindow < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                  matlab.ui.Figure
        PredictedDataBlackPopulationButton  matlab.ui.control.Button
        PredictedDataSeniorPopulationButton  matlab.ui.control.Button
        PredictedDataGeneralPopulationButton  matlab.ui.control.Button
        Image2                    matlab.ui.control.Image
        Image                     matlab.ui.control.Image
        CloserLookDropDown        matlab.ui.control.DropDown
        LearnMoreButton           matlab.ui.control.Button
        ResetGraphsButton         matlab.ui.control.Button
        GenerateGraphsButton      matlab.ui.control.Button
        BackButton                matlab.ui.control.Button
        GradientBoostedDataLabel  matlab.ui.control.Label
        CloseGraph                matlab.ui.control.UIAxes
        SenPopGraph               matlab.ui.control.UIAxes
        BlackPopGraph             matlab.ui.control.UIAxes
        GenPopGraph               matlab.ui.control.UIAxes
    end





    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
            HomePage;
            delete(app);
        end

        % Button pushed function: GenerateGraphsButton
        function GenerateGraphsButtonPushed(app, event)
            % hide the images
            app.Image.Visible = "off";
            app.Image2.Visible = "off";

            % show components
            app.PredictedDataGeneralPopulationButton.Visible = "on";
            app.PredictedDataSeniorPopulationButton.Visible = "on";
            app.PredictedDataBlackPopulationButton.Visible = "on";
            app.GenPopGraph.Visible = "on";
            app.SenPopGraph.Visible = "on";
            app.BlackPopGraph.Visible = "on";
            app.CloserLookDropDown.Visible = "on";

            % change the generate graphs button and reset button
            app.ResetGraphsButton.Visible = "on";
            app.GenerateGraphsButton.Visible = "off";

            % load in the original data
            loadin = readmatrix("heat-deaths_fig-2.csv");

            Year = loadin(:,1);
            CrudeSummerDeathRatePerMillion_GeneralPopulation = loadin(:,2);
            CrudeSummerDeathRatePerMillion_Age65_Population = loadin(:,3);
            CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation = loadin(:,4);

            % trained data for general population
            gBoost1 = load("boosted1.mat");
            trained = table(Year, CrudeSummerDeathRatePerMillion_GeneralPopulation, CrudeSummerDeathRatePerMillion_Age65_Population, CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation);
            yfitGenPop = gBoost1.trainedModel1.predictFcn(trained);

            % trained data for senior population
            gBoost2 = load("boosted2.mat");
            yfitSenPop = gBoost2.trainedModel2.predictFcn(trained);

            % trained data for non-hispanic black population
            gBoost3 = load("boosted3.mat");
            yfitBlackPop = gBoost3.trainedModel3.predictFcn(trained);

            % graph general population deaths
            % general population graph
            hold(app.GenPopGraph, "on");
            title(app.GenPopGraph, "General Population");
            gp1 = plot(app.GenPopGraph, Year, yfitGenPop, "r-");
            gp2 = plot(app.GenPopGraph, Year, CrudeSummerDeathRatePerMillion_GeneralPopulation, "kx");
            legend(app.GenPopGraph, "show");
            legend(app.GenPopGraph, [gp1, gp2], {'Predicted', 'Actual'}, 'Location','best');
            hold(app.GenPopGraph, "off");

            % graph senior population deaths
            hold(app.SenPopGraph, "on");
            title(app.SenPopGraph, "Senior Population");
            sp1 = plot(app.SenPopGraph, Year, yfitSenPop, "r-");
            sp2 = plot(app.SenPopGraph, Year, CrudeSummerDeathRatePerMillion_Age65_Population, "kx");
            legend(app.SenPopGraph, "show");
            legend(app.SenPopGraph, [sp1, sp2], {'Predicted', 'Actual'}, 'Location','best');
            hold(app.SenPopGraph, "off");

            % graph non-hispanic black population deaths
            hold(app.BlackPopGraph, "on");
            title(app.BlackPopGraph, "Black Population");
            bp1 = plot(app.BlackPopGraph, Year, yfitBlackPop, "r-");
            bp2 = plot(app.BlackPopGraph, Year, CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation, "kx");
            legend(app.BlackPopGraph, "show");
            legend(app.BlackPopGraph, [bp1, bp2], {'Predicted', 'Actual'}, 'Location','best');
            hold(app.BlackPopGraph, "off");

        end

        % Button pushed function: ResetGraphsButton
        function ResetGraphsButtonPushed(app, event)
            % reset the dropdown selection
            app.CloserLookDropDown.Value = "None";

            % make the reset button disappear after it is pressed
            app.ResetGraphsButton.Visible = "off";
            app.CloserLookDropDown.Visible = "off";

            % show the generate graph button
            app.GenerateGraphsButton.Visible = "on";

            % clear axes so points or the legend is not visible
            cla(app.GenPopGraph);
            legend(app.GenPopGraph, "off");
            cla(app.SenPopGraph);
            legend(app.SenPopGraph, "off");
            cla(app.BlackPopGraph);
            legend(app.BlackPopGraph, "off");
            cla(app.CloseGraph);
            legend(app.CloseGraph, "off");

            % hide the graphs
            app.GenPopGraph.Visible = "off";
            app.SenPopGraph.Visible = "off";
            app.BlackPopGraph.Visible = "off";
            app.CloseGraph.Visible = "off";

            % hide buttons
            app.PredictedDataSeniorPopulationButton.Visible = "off";
            app.PredictedDataBlackPopulationButton.Visible = "off";
            app.PredictedDataGeneralPopulationButton.Visible = "off";

        end

        % Button pushed function: LearnMoreButton
        function LearnMoreButtonPushed(app, event)
            gradientBoostedLearnMore;
            delete(app);
        end

        % Value changed function: CloserLookDropDown
        function CloserLookDropDownValueChanged(app, event)
            % clear the axes from previous iterations
            cla(app.CloseGraph);
            legend(app.CloseGraph, "off");

            % re-load the data
            loadin = readmatrix("heat-deaths_fig-2.csv");
            Year = loadin(:,1);
            CrudeSummerDeathRatePerMillion_GeneralPopulation = loadin(:,2);
            CrudeSummerDeathRatePerMillion_Age65_Population = loadin(:,3);
            CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation = loadin(:,4);

            % trained data for general population
            gBoost1 = load("boosted1.mat");
            trained = table(Year, CrudeSummerDeathRatePerMillion_GeneralPopulation, CrudeSummerDeathRatePerMillion_Age65_Population, CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation);
            yfitGenPop = gBoost1.trainedModel1.predictFcn(trained);

            % trained data for senior population
            gBoost2 = load("boosted2.mat");
            yfitSenPop = gBoost2.trainedModel2.predictFcn(trained);

            % trained data for non-hispanic black population
            gBoost3 = load("boosted3.mat");
            yfitBlackPop = gBoost3.trainedModel3.predictFcn(trained);

            % show the close up graph
            app.CloseGraph.Visible = "on";

            % clear out axes from other graphs before cleaning up
            cla(app.GenPopGraph);
            legend(app.GenPopGraph, "off");
            cla(app.SenPopGraph);
            legend(app.SenPopGraph, "off");
            cla(app.BlackPopGraph);
            legend(app.BlackPopGraph, "off");
            % make other graphs invisible
            app.GenPopGraph.Visible = "off";
            app.SenPopGraph.Visible = "off";
            app.BlackPopGraph.Visible = "off";

            % grab selection value / string
            selection = app.CloserLookDropDown.Value;

            % depending on which is selected, show the graph
            if selection == "General Population"
                % hide other buttons depending on which selection is made
                app.PredictedDataSeniorPopulationButton.Visible = "off";
                app.PredictedDataBlackPopulationButton.Visible = "off";
                app.PredictedDataGeneralPopulationButton.Visible = "on";
                % plot the graph
                hold(app.CloseGraph, "on");
                title(app.CloseGraph, "General Population");
                % use d1 and d2 variables to accurately display legend
                d1 = plot(app.CloseGraph, Year, yfitGenPop, "r-");
                d2 = plot(app.CloseGraph, Year, CrudeSummerDeathRatePerMillion_GeneralPopulation, "kx");
                legend(app.CloseGraph, "show");
                legend(app.CloseGraph, [d1,d2], {'Predicted', 'Actual'}, 'Location','best');
                hold(app.CloseGraph, "off");
            elseif selection == "Senior Population"
                % hide buttons
                app.PredictedDataSeniorPopulationButton.Visible = "on";
                app.PredictedDataBlackPopulationButton.Visible = "off";
                app.PredictedDataGeneralPopulationButton.Visible = "off";
                % plot graph
                hold(app.CloseGraph, "on");
                title(app.CloseGraph, "Senior Population");
                % using d1 and d2 for legend displaying purposes
                d1 = plot(app.CloseGraph, Year, yfitSenPop, "r-");
                d2 = plot(app.CloseGraph, Year, CrudeSummerDeathRatePerMillion_Age65_Population, "kx");
                legend(app.CloseGraph, "show");
                legend(app.CloseGraph, [d1,d2], {'Predicted', 'Actual'}, 'Location','best');
                hold(app.CloseGraph, "off");
            elseif selection == "Black Population"
                % hide buttons
                app.PredictedDataSeniorPopulationButton.Visible = "off";
                app.PredictedDataBlackPopulationButton.Visible = "on";
                app.PredictedDataGeneralPopulationButton.Visible = "off";
                % plot graph
                hold(app.CloseGraph, "on");
                title(app.CloseGraph, "Non-Hispanic Black Population");
                % use variables to display legend
                d1 = plot(app.CloseGraph, Year, yfitBlackPop, "r-");
                d2 = plot(app.CloseGraph, Year, CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation, "kx");
                legend(app.CloseGraph, "show");
                legend(app.CloseGraph, [d1,d2], {'Predicted', 'Actual'}, 'Location','best');
                hold(app.CloseGraph, "off");
            else
                % show all buttons
                app.PredictedDataSeniorPopulationButton.Visible = "on";
                app.PredictedDataBlackPopulationButton.Visible = "on";
                app.PredictedDataGeneralPopulationButton.Visible = "on";

                % hide the close up graph
                cla(app.CloseGraph);
                legend(app.CloseGraph, {'Predicted', 'Actual'}, 'Location','best');
                legend(app.CloseGraph, "off");
                app.CloseGraph.Visible = "off";
                app.GenPopGraph.Visible = "on";
                app.SenPopGraph.Visible = "on";
                app.BlackPopGraph.Visible = "on";

                % show other graphs
                % general population graph (show)
                hold(app.GenPopGraph, "on");
                title(app.GenPopGraph, "General Population");
                gp1 = plot(app.GenPopGraph, Year, yfitGenPop, "r-");
                gp2 = plot(app.GenPopGraph, Year, CrudeSummerDeathRatePerMillion_GeneralPopulation, "kx");
                legend(app.GenPopGraph, "show");
                legend(app.GenPopGraph, [gp1, gp2], {'Predicted', 'Actual'}, 'Location','best');
                hold(app.GenPopGraph, "off");

                % senior population graph (show)
                hold(app.SenPopGraph, "on");
                title(app.SenPopGraph, "Senior Population");
                sp1 = plot(app.SenPopGraph, Year, yfitSenPop, "r-");
                sp2 = plot(app.SenPopGraph, Year, CrudeSummerDeathRatePerMillion_Age65_Population, "kx");
                legend(app.SenPopGraph, "show");
                legend(app.SenPopGraph, [sp1, sp2], {'Predicted', 'Actual'}, 'Location','best');
                hold(app.SenPopGraph, "off");

                % non-hispanic black population graph (show)
                hold(app.BlackPopGraph, "on");
                title(app.BlackPopGraph, "Black Population");
                bp1 = plot(app.BlackPopGraph, Year, yfitBlackPop, "r-");
                bp2 = plot(app.BlackPopGraph, Year, CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation, "kx");
                legend(app.BlackPopGraph, "show");
                legend(app.BlackPopGraph, [bp1, bp2], {'Predicted', 'Actual'}, 'Location','best');
                hold(app.BlackPopGraph, "off");



            end
        end

        % Button pushed function: PredictedDataGeneralPopulationButton
        function PredictedDataGeneralPopulationButtonPushed(app, event)
            % open the figure on a tab
            openfig("gboost1Fig.fig");
        end

        % Button pushed function: PredictedDataSeniorPopulationButton
        function PredictedDataSeniorPopulationButtonPushed(app, event)
            % open the figure on a tab
            openfig("gboost2Fig.fig");
        end

        % Button pushed function: PredictedDataBlackPopulationButton
        function PredictedDataBlackPopulationButtonPushed(app, event)
            % open the figure on a tab
            openfig("gboost3Fig.fig");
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
            app.UIFigure.Color = [1 0.8118 0.8118];
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';

            % Create GenPopGraph
            app.GenPopGraph = uiaxes(app.UIFigure);
            title(app.GenPopGraph, 'General Population')
            xlabel(app.GenPopGraph, 'Year')
            ylabel(app.GenPopGraph, 'Death Rate per Million')
            zlabel(app.GenPopGraph, 'Z')
            app.GenPopGraph.Visible = 'off';
            app.GenPopGraph.Position = [183 234 239 151];

            % Create BlackPopGraph
            app.BlackPopGraph = uiaxes(app.UIFigure);
            title(app.BlackPopGraph, 'Black Population')
            xlabel(app.BlackPopGraph, 'Year')
            ylabel(app.BlackPopGraph, 'Death Rate per Million')
            zlabel(app.BlackPopGraph, 'Z')
            app.BlackPopGraph.Visible = 'off';
            app.BlackPopGraph.Position = [321 59 239 151];

            % Create SenPopGraph
            app.SenPopGraph = uiaxes(app.UIFigure);
            title(app.SenPopGraph, 'Senior Population')
            xlabel(app.SenPopGraph, 'Year')
            ylabel(app.SenPopGraph, 'Death Rate per Million')
            zlabel(app.SenPopGraph, 'Z')
            app.SenPopGraph.Visible = 'off';
            app.SenPopGraph.Position = [25 59 239 151];

            % Create CloseGraph
            app.CloseGraph = uiaxes(app.UIFigure);
            title(app.CloseGraph, 'Title')
            xlabel(app.CloseGraph, 'Year')
            ylabel(app.CloseGraph, 'Death Rate per million')
            zlabel(app.CloseGraph, 'Z')
            app.CloseGraph.Visible = 'off';
            app.CloseGraph.Position = [34 78 418 254];

            % Create GradientBoostedDataLabel
            app.GradientBoostedDataLabel = uilabel(app.UIFigure);
            app.GradientBoostedDataLabel.HorizontalAlignment = 'center';
            app.GradientBoostedDataLabel.FontName = 'Franklin Gothic Medium';
            app.GradientBoostedDataLabel.FontSize = 36;
            app.GradientBoostedDataLabel.FontColor = [0.6118 0.0784 0.1804];
            app.GradientBoostedDataLabel.Position = [139 418 371 47];
            app.GradientBoostedDataLabel.Text = 'Gradient Boosted Data';

            % Create BackButton
            app.BackButton = uibutton(app.UIFigure, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.Position = [511 19 100 23];
            app.BackButton.Text = 'Back';

            % Create GenerateGraphsButton
            app.GenerateGraphsButton = uibutton(app.UIFigure, 'push');
            app.GenerateGraphsButton.ButtonPushedFcn = createCallbackFcn(app, @GenerateGraphsButtonPushed, true);
            app.GenerateGraphsButton.Position = [34 373 102 23];
            app.GenerateGraphsButton.Text = 'Generate Graphs';

            % Create ResetGraphsButton
            app.ResetGraphsButton = uibutton(app.UIFigure, 'push');
            app.ResetGraphsButton.ButtonPushedFcn = createCallbackFcn(app, @ResetGraphsButtonPushed, true);
            app.ResetGraphsButton.Visible = 'off';
            app.ResetGraphsButton.Position = [35 344 100 23];
            app.ResetGraphsButton.Text = 'Reset Graphs';

            % Create LearnMoreButton
            app.LearnMoreButton = uibutton(app.UIFigure, 'push');
            app.LearnMoreButton.ButtonPushedFcn = createCallbackFcn(app, @LearnMoreButtonPushed, true);
            app.LearnMoreButton.Position = [26 19 100 23];
            app.LearnMoreButton.Text = 'Learn More';

            % Create CloserLookDropDown
            app.CloserLookDropDown = uidropdown(app.UIFigure);
            app.CloserLookDropDown.Items = {'None', 'General Population', 'Senior Population', 'Black Population'};
            app.CloserLookDropDown.ValueChangedFcn = createCallbackFcn(app, @CloserLookDropDownValueChanged, true);
            app.CloserLookDropDown.Visible = 'off';
            app.CloserLookDropDown.Position = [201 397 239 22];
            app.CloserLookDropDown.Value = 'None';

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.Position = [26 89 242 243];
            app.Image.ImageSource = fullfile(pathToMLAPP, 'boosted_stumps.gif');

            % Create Image2
            app.Image2 = uiimage(app.UIFigure);
            app.Image2.Position = [281 120 316 201];
            app.Image2.ImageSource = fullfile(pathToMLAPP, 'topic10_good_fit.png');

            % Create PredictedDataGeneralPopulationButton
            app.PredictedDataGeneralPopulationButton = uibutton(app.UIFigure, 'push');
            app.PredictedDataGeneralPopulationButton.ButtonPushedFcn = createCallbackFcn(app, @PredictedDataGeneralPopulationButtonPushed, true);
            app.PredictedDataGeneralPopulationButton.Visible = 'off';
            app.PredictedDataGeneralPopulationButton.Position = [437 363 201 23];
            app.PredictedDataGeneralPopulationButton.Text = 'Predicted Data General Population';

            % Create PredictedDataSeniorPopulationButton
            app.PredictedDataSeniorPopulationButton = uibutton(app.UIFigure, 'push');
            app.PredictedDataSeniorPopulationButton.ButtonPushedFcn = createCallbackFcn(app, @PredictedDataSeniorPopulationButtonPushed, true);
            app.PredictedDataSeniorPopulationButton.Visible = 'off';
            app.PredictedDataSeniorPopulationButton.Position = [440 334 193 23];
            app.PredictedDataSeniorPopulationButton.Text = 'Predicted Data Senior Population';

            % Create PredictedDataBlackPopulationButton
            app.PredictedDataBlackPopulationButton = uibutton(app.UIFigure, 'push');
            app.PredictedDataBlackPopulationButton.ButtonPushedFcn = createCallbackFcn(app, @PredictedDataBlackPopulationButtonPushed, true);
            app.PredictedDataBlackPopulationButton.Visible = 'off';
            app.PredictedDataBlackPopulationButton.Position = [443 303 187 23];
            app.PredictedDataBlackPopulationButton.Text = 'Predicted Data Black Population';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = gradientBoostedWindow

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
