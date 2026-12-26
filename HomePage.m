classdef HomePage < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure               matlab.ui.Figure
        Image4                 matlab.ui.control.Image
        Image3                 matlab.ui.control.Image
        Image2                 matlab.ui.control.Image
        Image                  matlab.ui.control.Image
        KMeansButton           matlab.ui.control.Button
        GroupMembersOwenCaiIsraelAdeboyeEmilyPerezBryanSortoLabel  matlab.ui.control.Label
        GroupLEBRONNLabel      matlab.ui.control.Label
        ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel  matlab.ui.control.Label
        SourcesButton          matlab.ui.control.Button
        SVMButton              matlab.ui.control.Button
        NeuralNetworkButton    matlab.ui.control.Button
        GradientBoostedButton  matlab.ui.control.Button
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: GradientBoostedButton
        function GradientBoostedButtonPushed(app, event)
            gradientBoostedWindow;
            delete(app);
        end

        % Button pushed function: NeuralNetworkButton
        function NeuralNetworkButtonPushed(app, event)
            neuralNetwork;
            delete(app);
        end

        % Button pushed function: SVMButton
        function SVMButtonPushed(app, event)
            moreABTSVM;
            delete(app);
        end

        % Button pushed function: SourcesButton
        function SourcesButtonPushed(app, event)
            sourcesWindow;
            delete(app);
        end

        % Button pushed function: KMeansButton
        function KMeansButtonPushed(app, event)
            KmeansWindonw;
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

            % Create GradientBoostedButton
            app.GradientBoostedButton = uibutton(app.UIFigure, 'push');
            app.GradientBoostedButton.ButtonPushedFcn = createCallbackFcn(app, @GradientBoostedButtonPushed, true);
            app.GradientBoostedButton.FontWeight = 'bold';
            app.GradientBoostedButton.Position = [248 221 156 23];
            app.GradientBoostedButton.Text = 'Gradient Boosted';

            % Create NeuralNetworkButton
            app.NeuralNetworkButton = uibutton(app.UIFigure, 'push');
            app.NeuralNetworkButton.ButtonPushedFcn = createCallbackFcn(app, @NeuralNetworkButtonPushed, true);
            app.NeuralNetworkButton.FontWeight = 'bold';
            app.NeuralNetworkButton.Position = [247 189 157 23];
            app.NeuralNetworkButton.Text = 'Neural Network';

            % Create SVMButton
            app.SVMButton = uibutton(app.UIFigure, 'push');
            app.SVMButton.ButtonPushedFcn = createCallbackFcn(app, @SVMButtonPushed, true);
            app.SVMButton.FontWeight = 'bold';
            app.SVMButton.Position = [248 155 157 23];
            app.SVMButton.Text = 'SVM';

            % Create SourcesButton
            app.SourcesButton = uibutton(app.UIFigure, 'push');
            app.SourcesButton.ButtonPushedFcn = createCallbackFcn(app, @SourcesButtonPushed, true);
            app.SourcesButton.Position = [39 32 157 22];
            app.SourcesButton.Text = 'Sources';

            % Create ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel
            app.ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel = uilabel(app.UIFigure);
            app.ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel.HorizontalAlignment = 'center';
            app.ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel.WordWrap = 'on';
            app.ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel.FontName = 'Baloo Da 2';
            app.ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel.FontSize = 32;
            app.ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel.FontWeight = 'bold';
            app.ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel.Position = [38 365 577 88];
            app.ExtremeHeatandItsAffectsonMinorityPopulationsAcrosstheUSLabel.Text = 'Extreme Heat and Its Effects on Minority Populations Across the US';

            % Create GroupLEBRONNLabel
            app.GroupLEBRONNLabel = uilabel(app.UIFigure);
            app.GroupLEBRONNLabel.HorizontalAlignment = 'center';
            app.GroupLEBRONNLabel.FontName = 'Baloo Da 2';
            app.GroupLEBRONNLabel.FontSize = 18;
            app.GroupLEBRONNLabel.Position = [242 315 167 34];
            app.GroupLEBRONNLabel.Text = 'Group: LEBRONN!!!';

            % Create GroupMembersOwenCaiIsraelAdeboyeEmilyPerezBryanSortoLabel
            app.GroupMembersOwenCaiIsraelAdeboyeEmilyPerezBryanSortoLabel = uilabel(app.UIFigure);
            app.GroupMembersOwenCaiIsraelAdeboyeEmilyPerezBryanSortoLabel.HorizontalAlignment = 'center';
            app.GroupMembersOwenCaiIsraelAdeboyeEmilyPerezBryanSortoLabel.FontName = 'Baloo Da 2';
            app.GroupMembersOwenCaiIsraelAdeboyeEmilyPerezBryanSortoLabel.FontSize = 14;
            app.GroupMembersOwenCaiIsraelAdeboyeEmilyPerezBryanSortoLabel.Position = [38 282 576 34];
            app.GroupMembersOwenCaiIsraelAdeboyeEmilyPerezBryanSortoLabel.Text = 'Group Members: Owen Cai, Israel Adeboye, Emily Perez, Bryan Sorto';

            % Create KMeansButton
            app.KMeansButton = uibutton(app.UIFigure, 'push');
            app.KMeansButton.ButtonPushedFcn = createCallbackFcn(app, @KMeansButtonPushed, true);
            app.KMeansButton.FontWeight = 'bold';
            app.KMeansButton.Position = [249 119 156 23];
            app.KMeansButton.Text = 'K-Means';

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.Position = [534 288 100 100];
            app.Image.ImageSource = fullfile(pathToMLAPP, 'SunglassesSun.gif');

            % Create Image2
            app.Image2 = uiimage(app.UIFigure);
            app.Image2.Position = [38 95 168 162];
            app.Image2.ImageSource = fullfile(pathToMLAPP, 'Happy Fire Sticker.gif');

            % Create Image3
            app.Image3 = uiimage(app.UIFigure);
            app.Image3.Position = [40 305 50 55];
            app.Image3.ImageSource = fullfile(pathToMLAPP, 'LEBRON.gif');

            % Create Image4
            app.Image4 = uiimage(app.UIFigure);
            app.Image4.Position = [432 64 183 225];
            app.Image4.ImageSource = fullfile(pathToMLAPP, 'hot weather Sticker.gif');

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = HomePage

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
