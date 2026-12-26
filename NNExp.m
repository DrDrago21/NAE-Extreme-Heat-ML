classdef NNExp < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure  matlab.ui.Figure
        NeuralNetworksExplainedTextArea  matlab.ui.control.TextArea
        NeuralNetworksExplainedTextAreaLabel  matlab.ui.control.Label
        Button    matlab.ui.control.Button
        Image     matlab.ui.control.Image
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: Button
        function ButtonPushed(app, event)
            neuralNetwork;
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
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.Position = [1 -70 718 622];
            app.Image.ImageSource = 'MIT-Neural-Networks-01.gif';

            % Create Button
            app.Button = uibutton(app.UIFigure, 'push');
            app.Button.ButtonPushedFcn = createCallbackFcn(app, @ButtonPushed, true);
            app.Button.Icon = fullfile(pathToMLAPP, 'hb.jpg');
            app.Button.Position = [579 24 36 32];
            app.Button.Text = '';

            % Create NeuralNetworksExplainedTextAreaLabel
            app.NeuralNetworksExplainedTextAreaLabel = uilabel(app.UIFigure);
            app.NeuralNetworksExplainedTextAreaLabel.HorizontalAlignment = 'right';
            app.NeuralNetworksExplainedTextAreaLabel.FontSize = 24;
            app.NeuralNetworksExplainedTextAreaLabel.FontColor = [1 1 1];
            app.NeuralNetworksExplainedTextAreaLabel.Position = [189 423 298 31];
            app.NeuralNetworksExplainedTextAreaLabel.Text = 'Neural Networks Explained';

            % Create NeuralNetworksExplainedTextArea
            app.NeuralNetworksExplainedTextArea = uitextarea(app.UIFigure);
            app.NeuralNetworksExplainedTextArea.FontSize = 24;
            app.NeuralNetworksExplainedTextArea.Position = [1 5 189 472];
            app.NeuralNetworksExplainedTextArea.Value = {'In machine learning, a neural network is a model inspired by the human brain, using interconnected nodes (neurons) to process information and make decisions, similar to how biological neurons work together. '};

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = NNExp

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
