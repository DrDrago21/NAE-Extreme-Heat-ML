classdef moreABTSVM < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                       matlab.ui.Figure
        Label                          matlab.ui.control.Label
        HowcanSVMbeappliedtoourdataLabel  matlab.ui.control.Label
        Image3                         matlab.ui.control.Image
        WhatisSVMLabel                 matlab.ui.control.Label
        GraphingSVMButton              matlab.ui.control.Button
        BackToHomePageButton           matlab.ui.control.Button
        TextArea                       matlab.ui.control.TextArea
        Image                          matlab.ui.control.Image
        SupportVectorMachinesSVMLabel  matlab.ui.control.Label
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackToHomePageButton
        function BackToHomePageButtonPushed(app, event)
            HomePage
            delete(app)

        end

        % Button pushed function: GraphingSVMButton
        function GraphingSVMButtonPushed(app, event)
            SVM
            delete(app)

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
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';

            % Create SupportVectorMachinesSVMLabel
            app.SupportVectorMachinesSVMLabel = uilabel(app.UIFigure);
            app.SupportVectorMachinesSVMLabel.FontName = 'Baloo Da 2';
            app.SupportVectorMachinesSVMLabel.FontSize = 36;
            app.SupportVectorMachinesSVMLabel.FontWeight = 'bold';
            app.SupportVectorMachinesSVMLabel.Position = [78 413 507 44];
            app.SupportVectorMachinesSVMLabel.Text = 'Support Vector Machines (SVM)';

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.Position = [46 222 237 173];
            app.Image.ImageSource = fullfile(pathToMLAPP, 'SVMPhoto.jpg');

            % Create TextArea
            app.TextArea = uitextarea(app.UIFigure);
            app.TextArea.Editable = 'off';
            app.TextArea.FontName = 'Baloo Da 2';
            app.TextArea.BackgroundColor = [0.8706 0.9412 1];
            app.TextArea.Position = [315 222 271 147];
            app.TextArea.Value = {'Support Vector Machines (SVM) are a type of classifer that helps find the best possible line that seperates two different sets of classes. This "best" seperator is called the hyperplane, which maximizes the difference between the top and bottom margins that do not include any data points.'};

            % Create BackToHomePageButton
            app.BackToHomePageButton = uibutton(app.UIFigure, 'push');
            app.BackToHomePageButton.ButtonPushedFcn = createCallbackFcn(app, @BackToHomePageButtonPushed, true);
            app.BackToHomePageButton.Position = [29 21 119 23];
            app.BackToHomePageButton.Text = 'Back To Home Page';

            % Create GraphingSVMButton
            app.GraphingSVMButton = uibutton(app.UIFigure, 'push');
            app.GraphingSVMButton.ButtonPushedFcn = createCallbackFcn(app, @GraphingSVMButtonPushed, true);
            app.GraphingSVMButton.Position = [506 21 100 23];
            app.GraphingSVMButton.Text = 'Graphing SVM!';

            % Create WhatisSVMLabel
            app.WhatisSVMLabel = uilabel(app.UIFigure);
            app.WhatisSVMLabel.FontName = 'Baloo Da 2';
            app.WhatisSVMLabel.FontSize = 18;
            app.WhatisSVMLabel.FontWeight = 'bold';
            app.WhatisSVMLabel.Position = [396 368 112 32];
            app.WhatisSVMLabel.Text = 'What is SVM?';

            % Create Image3
            app.Image3 = uiimage(app.UIFigure);
            app.Image3.Position = [344 62 279 125];
            app.Image3.ImageSource = fullfile(pathToMLAPP, 'United States Animation GIF by Urban Institute.gif');

            % Create HowcanSVMbeappliedtoourdataLabel
            app.HowcanSVMbeappliedtoourdataLabel = uilabel(app.UIFigure);
            app.HowcanSVMbeappliedtoourdataLabel.FontName = 'Baloo Da 2';
            app.HowcanSVMbeappliedtoourdataLabel.FontSize = 14;
            app.HowcanSVMbeappliedtoourdataLabel.FontWeight = 'bold';
            app.HowcanSVMbeappliedtoourdataLabel.Position = [64 165 238 22];
            app.HowcanSVMbeappliedtoourdataLabel.Text = 'How can SVM be applied to our data?';

            % Create Label
            app.Label = uilabel(app.UIFigure);
            app.Label.WordWrap = 'on';
            app.Label.FontName = 'Baloo Da 2';
            app.Label.Position = [49 62 269 107];
            app.Label.Text = 'In this app we will be using data from two different states (Texas and Florida) and their percentage of record heat days in each county and chosen minority population in each county to highlight the number of people suseptible to the rising heat in the US.';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = moreABTSVM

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
