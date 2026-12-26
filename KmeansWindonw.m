classdef KmeansWindonw < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                matlab.ui.Figure
        LearnMoreButton         matlab.ui.control.Button
        GivemeagraphButton      matlab.ui.control.Button
        Label                   matlab.ui.control.Label
        FindsimilaritiesButton  matlab.ui.control.Button
        BackButton              matlab.ui.control.Button
        DeathbyHeatLabel        matlab.ui.control.Label
        UIAxes2                 matlab.ui.control.UIAxes
        UIAxes                  matlab.ui.control.UIAxes
    end





    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
           %going to the home page
            HomePage;
            delete(app);
        end

        % Callback function
        function UIAxesButtonDown(app, event)

        end

        % Callback function
        function RandomLocationButtonPushed(app, event)

        end

        % Callback function
        function LoadDataButtonPushed(app, event)
X = readmatrix('heat-deaths_fig-2.csv')
        end

        % Callback function: FindsimilaritiesButton, UIAxes2
        function DeathbyHeatButtonPushed(app, event)
     %loading in data
            X = readmatrix('heat-deaths_fig-2.csv')

            %starting to run the kmeans fucntions
        opts = statset('Display','final');

[idx,C] = kmeans(X,2,'Distance','cityblock',...
    'Replicates',8,'Options',opts);

 %plotting k means
plot(app.UIAxes2,X(idx==1,1),X(idx==1,2),'r.','MarkerSize',12)
hold(app.UIAxes2,'on')
plot(app.UIAxes2,X(idx==2,1),X(idx==2,2),'b.','MarkerSize',12)
plot(app.UIAxes2,C(:,1),C(:,2),'kx',...
     'MarkerSize',15,'LineWidth',3)
legend(app.UIAxes2,'Cluster 1','Cluster 2','Centroids',...
       'Location','NW')
hold(app.UIAxes2,'off')


        end

        % Callback function: GivemeagraphButton, UIAxes
        function GivemeagraphButtonPushed(app, event)
    app.FindsimilaritiesButton.Enable = 'on'
            %loading data
            X = readmatrix('heat-deaths_fig-2.csv')

          %plotting raw data
plot(app.UIAxes,X(:,1),X(:,2),'.');

        end

        % Button pushed function: LearnMoreButton
        function LearnMoreButtonPushed(app, event)
            %moving to the learn more tab
            LearnMore;
            delete(app);
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Color = [0.9294 0.6941 0.1255];
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';

            % Create UIAxes
            app.UIAxes = uiaxes(app.UIFigure);
            title(app.UIAxes, 'Death Due to Heat')
            xlabel(app.UIAxes, 'Year')
            ylabel(app.UIAxes, 'Deaths')
            zlabel(app.UIAxes, 'Z')
            app.UIAxes.Toolbar.Visible = 'off';
            app.UIAxes.ButtonDownFcn = createCallbackFcn(app, @GivemeagraphButtonPushed, true);
            app.UIAxes.Position = [20 255 263 157];

            % Create UIAxes2
            app.UIAxes2 = uiaxes(app.UIFigure);
            title(app.UIAxes2, 'Centroid Marked Graph')
            xlabel(app.UIAxes2, 'Year')
            ylabel(app.UIAxes2, 'Deaths')
            zlabel(app.UIAxes2, 'Z')
            app.UIAxes2.Toolbar.Visible = 'off';
            app.UIAxes2.HandleVisibility = 'off';
            app.UIAxes2.ButtonDownFcn = createCallbackFcn(app, @DeathbyHeatButtonPushed, true);
            app.UIAxes2.Position = [20 83 263 153];

            % Create DeathbyHeatLabel
            app.DeathbyHeatLabel = uilabel(app.UIFigure);
            app.DeathbyHeatLabel.HorizontalAlignment = 'center';
            app.DeathbyHeatLabel.FontName = 'Copperplate';
            app.DeathbyHeatLabel.FontSize = 36;
            app.DeathbyHeatLabel.Position = [146 420 350 61];
            app.DeathbyHeatLabel.Text = 'Death by Heat';

            % Create BackButton
            app.BackButton = uibutton(app.UIFigure, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.BackgroundColor = [0.5882 0.0824 0.0824];
            app.BackButton.FontColor = [1 1 1];
            app.BackButton.Position = [529 18 100 23];
            app.BackButton.Text = 'Back';

            % Create FindsimilaritiesButton
            app.FindsimilaritiesButton = uibutton(app.UIFigure, 'push');
            app.FindsimilaritiesButton.ButtonPushedFcn = createCallbackFcn(app, @DeathbyHeatButtonPushed, true);
            app.FindsimilaritiesButton.BackgroundColor = [0.498 0.7647 0.9412];
            app.FindsimilaritiesButton.Enable = 'off';
            app.FindsimilaritiesButton.Position = [342 291 100 23];
            app.FindsimilaritiesButton.Text = 'Find similarities';

            % Create Label
            app.Label = uilabel(app.UIFigure);
            app.Label.HorizontalAlignment = 'center';
            app.Label.VerticalAlignment = 'bottom';
            app.Label.Position = [476 313 126 84];
            app.Label.Text = {'In this app we can '; 'try to see trends '; 'among data realting'; ' to heat death and '; 'try to find similarities'};

            % Create GivemeagraphButton
            app.GivemeagraphButton = uibutton(app.UIFigure, 'push');
            app.GivemeagraphButton.ButtonPushedFcn = createCallbackFcn(app, @GivemeagraphButtonPushed, true);
            app.GivemeagraphButton.Position = [342 352 103 23];
            app.GivemeagraphButton.Text = 'Give me a graph';

            % Create LearnMoreButton
            app.LearnMoreButton = uibutton(app.UIFigure, 'push');
            app.LearnMoreButton.ButtonPushedFcn = createCallbackFcn(app, @LearnMoreButtonPushed, true);
            app.LearnMoreButton.BackgroundColor = [0.4667 0.6745 0.1882];
            app.LearnMoreButton.FontColor = [1 1 1];
            app.LearnMoreButton.Position = [342 230 100 23];
            app.LearnMoreButton.Text = 'Learn More';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = KmeansWindonw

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
