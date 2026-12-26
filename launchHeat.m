function launchHeat
% Open the project from its extracted GitHub folder.
root = fileparts(mfilename('fullpath'));
cd(root);
if ~isfile('NtrainedModel.mat') || ~isfile('boosted3.mat') || ~isfile('hb.jpg')
    unzip('resources.zip',root);
end
HomePage;
end
