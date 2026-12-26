classdef neuralNetwork < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure             matlab.ui.Figure
        OldpeopleButton      matlab.ui.control.Button
        Image                matlab.ui.control.Image
        ResetButton          matlab.ui.control.Button
        LoadButton           matlab.ui.control.Button
        GoTotheMoonButton    matlab.ui.control.Button
        BackButton           matlab.ui.control.Button
        NeuralNetworksLabel  matlab.ui.control.Label
        G2                   matlab.ui.control.UIAxes
        G1                   matlab.ui.control.UIAxes
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
            HomePage;
            delete(app);
        end

        % Button pushed function: GoTotheMoonButton
        function GoTotheMoonButtonPushed(app, event)
% Reset Visible and other invis
            app.ResetButton.Visible = "on";
            app.GoTotheMoonButton.Visible = "off";
            %load data
            import = readmatrix("heat-deaths_fig-2.csv");
            % give data varieables
            Year = import(:,1);
            CrudeSummerDeathRatePerMillion_GeneralPopulation = import(:,2);
            CrudeSummerDeathRatePerMillion_Age65_Population = import(:,3);
            CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation = import(:,4);
            %load nural netowrk
            NN1 = load("NtrainedModel");
trained = table(Year, CrudeSummerDeathRatePerMillion_GeneralPopulation, CrudeSummerDeathRatePerMillion_Age65_Population, CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation);
GenPop = NN1.NtrainedModel.predictFcn(trained);
          hold(app.G1, "on");
            title(app.G1, "General Population");
            gp1 = plot(app.G1, Year, GenPop, "r-");
            gp2 = plot(app.G1, Year, CrudeSummerDeathRatePerMillion_GeneralPopulation, "kx");
            legend(app.G1, "show");
            legend(app.G1, [gp1, gp2], {'Predicted', 'Actual'}, 'Location','best');
            hold(app.G1, "off");
        end

        % Button pushed function: LoadButton
        function LoadButtonPushed(app, event)
 app.G1.Visible = "on";
 app.GoTotheMoonButton.Visible = "on";
import = readmatrix("heat-deaths_fig-2.csv");

            Year = import(:,1);
            CrudeSummerDeathRatePerMillion_GeneralPopulation = import(:,2);
            CrudeSummerDeathRatePerMillion_Age65_Population = import(:,3);
            CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation = import(:,4);

NN1 = load("NtrainedModel");
Network = table(Year, CrudeSummerDeathRatePerMillion_GeneralPopulation, CrudeSummerDeathRatePerMillion_Age65_Population, CrudeSummerDeathRatePerMillion_Non_HispanicBlackPopulation);
GenPop = NN1.NtrainedModel.predictFcn(Network);
        end

        % Button pushed function: ResetButton
        function ResetButtonPushed(app, event)
            app.ResetButton.Visible = "off";
            app.GoTotheMoonButton.Visible = "on";
          cla(app.G1);
            legend(app.G1, "off");

            % hide the graphs
            app.G1.Visible = "off";

        end

        % Image clicked function: Image
        function ImageClicked(app, event)
            NNExp;
            delete(app);

        end

        % Button pushed function: OldpeopleButton
        function OldpeopleButtonPushed(app, event)
             %hold(app.G2, "on");
            %title(app.G2, "Senior Population");
            %sp1 = plot(app.G2, Year, yfitSenPop, "r-");
            %sp2 = plot(app.G2, Year, CrudeSummerDeathRatePerMillion_Age65_Population, "kx");
            %legend(app.G2, "show");
            %legend(app.G2, [sp1, sp2], {'Predicted', 'Actual'}, 'Location','best');
            %hold(app.G2, "off");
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
            app.UIFigure.Color = [0.302 0.7451 0.9333];
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';

            % Create G1
            app.G1 = uiaxes(app.UIFigure);
            title(app.G1, 'Title')
            xlabel(app.G1, 'X')
            ylabel(app.G1, 'Y')
            zlabel(app.G1, 'Z')
            app.G1.Visible = 'off';
            app.G1.Position = [211 160 300 185];

            % Create G2
            app.G2 = uiaxes(app.UIFigure);
            title(app.G2, 'Title')
            xlabel(app.G2, 'X')
            ylabel(app.G2, 'Y')
            zlabel(app.G2, 'Z')
            app.G2.Visible = 'off';
            app.G2.Position = [310 230 300 185];

            % Create NeuralNetworksLabel
            app.NeuralNetworksLabel = uilabel(app.UIFigure);
            app.NeuralNetworksLabel.HorizontalAlignment = 'center';
            app.NeuralNetworksLabel.FontSize = 36;
            app.NeuralNetworksLabel.FontWeight = 'bold';
            app.NeuralNetworksLabel.FontAngle = 'italic';
            app.NeuralNetworksLabel.Position = [159 414 293 47];
            app.NeuralNetworksLabel.Text = 'Neural Networks';

            % Create BackButton
            app.BackButton = uibutton(app.UIFigure, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.BackgroundColor = [1 0 0];
            app.BackButton.FontWeight = 'bold';
            app.BackButton.Position = [510 28 100 22];
            app.BackButton.Text = 'Back';

            % Create GoTotheMoonButton
            app.GoTotheMoonButton = uibutton(app.UIFigure, 'push');
            app.GoTotheMoonButton.ButtonPushedFcn = createCallbackFcn(app, @GoTotheMoonButtonPushed, true);
            app.GoTotheMoonButton.BackgroundColor = [0.502 0.502 0.502];
            app.GoTotheMoonButton.Visible = 'off';
            app.GoTotheMoonButton.Position = [28 290 102 66];
            app.GoTotheMoonButton.Text = 'Compare fit';

            % Create LoadButton
            app.LoadButton = uibutton(app.UIFigure, 'push');
            app.LoadButton.ButtonPushedFcn = createCallbackFcn(app, @LoadButtonPushed, true);
            app.LoadButton.Position = [29 191 100 22];
            app.LoadButton.Text = 'Load';

            % Create ResetButton
            app.ResetButton = uibutton(app.UIFigure, 'push');
            app.ResetButton.ButtonPushedFcn = createCallbackFcn(app, @ResetButtonPushed, true);
            app.ResetButton.Visible = 'off';
            app.ResetButton.Position = [30 241 100 22];
            app.ResetButton.Text = 'Reset';

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.ImageClickedFcn = createCallbackFcn(app, @ImageClicked, true);
            app.Image.Position = [28 1 100 100];
            app.Image.ImageSource = fullfile(pathToMLAPP, 'MIT-Neural-Networks-01.gif');

            % Create OldpeopleButton
            app.OldpeopleButton = uibutton(app.UIFigure, 'push');
            app.OldpeopleButton.ButtonPushedFcn = createCallbackFcn(app, @OldpeopleButtonPushed, true);
            app.OldpeopleButton.Visible = 'off';
            app.OldpeopleButton.Position = [28 365 100 22];
            app.OldpeopleButton.Text = 'Age 65+';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = neuralNetwork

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
