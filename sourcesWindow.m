classdef sourcesWindow < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                matlab.ui.Figure
        TextArea                matlab.ui.control.TextArea
        BackButton              matlab.ui.control.Button
        SourcesWorksCitedLabel  matlab.ui.control.Label
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
            HomePage;
            delete(app);
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Color = [0.949 1 0.9961];
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';

            % Create SourcesWorksCitedLabel
            app.SourcesWorksCitedLabel = uilabel(app.UIFigure);
            app.SourcesWorksCitedLabel.FontName = 'Baloo Da 2';
            app.SourcesWorksCitedLabel.FontSize = 36;
            app.SourcesWorksCitedLabel.FontWeight = 'bold';
            app.SourcesWorksCitedLabel.Position = [137 391 368 47];
            app.SourcesWorksCitedLabel.Text = 'Sources / Works Cited';

            % Create BackButton
            app.BackButton = uibutton(app.UIFigure, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.Position = [521 25 100 23];
            app.BackButton.Text = 'Back';

            % Create TextArea
            app.TextArea = uitextarea(app.UIFigure);
            app.TextArea.Position = [40 74 573 299];
            app.TextArea.Value = {'“Classifier Comparison.” Scikit, scikit-learn.org/stable/auto_examples/classification/plot_classifier_comparison.html. Accessed 19 Mar. 2025. '; '“Climate Change Indicators: Heat-Related Deaths.” EPA, Environmental Protection Agency, 2024, www.epa.gov/climate-indicators/climate-change-indicators-heat-related-deaths. '; '“Climate Change Indicators: Heat-Related Illnesses.” EPA, Environmental Protection Agency, 2014, www.epa.gov/climate-indicators/heat-related-illnesses. '; '“Gradient Boost for Regression - Explained.” Datamapu.Com, 31 Jan. 2024, datamapu.com/posts/classical_ml/gradient_boosting_regression/. '; '“Gradient Boosting.” Gradient Boosting - an Overview | ScienceDirect Topics, 2021, www.sciencedirect.com/topics/computer-science/gradient-boosting#:~:text=In%20subject%20area:%20Computer%20Science,and%20Gas%20Using%20Python%2C%202021. '; 'Heat and Health Tracker | Tracking | NCEH | CDC. ephtracking.cdc.gov/Applications/heatTracker.'; 'The Search for Categorical Correlation, towardsdatascience.com/the-search-for-categorical-correlation-a1cf7f1888c9. Accessed 20 Mar. 2025. '; 'Kronenberg, Alan. “The 10 Hottest States in the U.S.” US News & World Report, U.S. News & World Report, 2024, www.usnews.com/news/best-states/slideshows/the-10-hottest-states-in-the-u-s.'; 'tentotheminus9. “What Causes Heart Disease? Explaining the Model.” Kaggle, Kaggle, 4 Mar. 2019, www.kaggle.com/tentotheminus9/what-causes-heart-disease-explaining-the-model. '; ''};

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = sourcesWindow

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
