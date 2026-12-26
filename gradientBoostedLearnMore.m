classdef gradientBoostedLearnMore < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                     matlab.ui.Figure
        Image                        matlab.ui.control.Image
        Label                        matlab.ui.control.Label
        WhatisGradientBoostingLabel  matlab.ui.control.Label
        BackButton                   matlab.ui.control.Button
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
            gradientBoostedWindow;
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

            % Create BackButton
            app.BackButton = uibutton(app.UIFigure, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.Position = [508 30 100 23];
            app.BackButton.Text = 'Back';

            % Create WhatisGradientBoostingLabel
            app.WhatisGradientBoostingLabel = uilabel(app.UIFigure);
            app.WhatisGradientBoostingLabel.FontSize = 36;
            app.WhatisGradientBoostingLabel.Position = [83 405 478 47];
            app.WhatisGradientBoostingLabel.Text = 'What is "Gradient Boosting?"';

            % Create Label
            app.Label = uilabel(app.UIFigure);
            app.Label.WordWrap = 'on';
            app.Label.FontSize = 18;
            app.Label.Position = [28 271 587 111];
            app.Label.Text = '"Gradient Boosting" is essentially a machine learning technique that combines weak predictive models, which are usually decision trees, to create a stronger and more accurate predictive model. This works by sequentially training models where each model focuses on correcting errors of previous models.';

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.Position = [26 30 484 227];
            app.Image.ImageSource = fullfile(pathToMLAPP, 'gb_illustrated.png');

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = gradientBoostedLearnMore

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
