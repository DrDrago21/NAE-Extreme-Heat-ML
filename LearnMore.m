classdef LearnMore < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure               matlab.ui.Figure
        HomePageButton         matlab.ui.control.Button
        BackButton             matlab.ui.control.Button
        Image                  matlab.ui.control.Image
        Label_2                matlab.ui.control.Label
        Label                  matlab.ui.control.Label
        KmeansClusteringLabel  matlab.ui.control.Label
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
             KmeansWindonw;
            delete(app);
        end

        % Button pushed function: HomePageButton
        function HomePageButtonPushed(app, event)
             HomePage;
            delete(app);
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
            app.UIFigure.Color = [0.9294 0.6941 0.1255];
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';

            % Create KmeansClusteringLabel
            app.KmeansClusteringLabel = uilabel(app.UIFigure);
            app.KmeansClusteringLabel.FontSize = 24;
            app.KmeansClusteringLabel.Position = [216 427 209 32];
            app.KmeansClusteringLabel.Text = 'Kmeans Clustering';

            % Create Label
            app.Label = uilabel(app.UIFigure);
            app.Label.HorizontalAlignment = 'center';
            app.Label.Position = [16 297 150 103];
            app.Label.Text = {'This method of maching'; ' learning is helpful'; ' in finding similarities'; ' when data is in more than '; '3 dimensions or '; 'if the human eye just '; 'cant interpret it'};

            % Create Label_2
            app.Label_2 = uilabel(app.UIFigure);
            app.Label_2.HorizontalAlignment = 'center';
            app.Label_2.Position = [16 173 178 74];
            app.Label_2.Text = {'The basic idea'; ' is it looks for clusters '; 'of data in order to '; 'help us mark '; 'data points that have similarities'};

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.Position = [208 127 367 250];
            app.Image.ImageSource = fullfile(pathToMLAPP, 'kmeans2.png');

            % Create BackButton
            app.BackButton = uibutton(app.UIFigure, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.BackgroundColor = [0.6353 0.0784 0.1843];
            app.BackButton.FontColor = [1 1 1];
            app.BackButton.Position = [526 14 100 23];
            app.BackButton.Text = 'Back';

            % Create HomePageButton
            app.HomePageButton = uibutton(app.UIFigure, 'push');
            app.HomePageButton.ButtonPushedFcn = createCallbackFcn(app, @HomePageButtonPushed, true);
            app.HomePageButton.BackgroundColor = [0.4667 0.6745 0.1882];
            app.HomePageButton.FontColor = [1 1 1];
            app.HomePageButton.Position = [526 55 100 23];
            app.HomePageButton.Text = 'Home Page';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = LearnMore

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
