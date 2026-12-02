function path = fullPath(varargin)
%FULLPATH Full file path to assets
%   path = assets.fullPath("cards", "faces", "KC.png")
%       ../Suits52/assets/cards/faces/KC.png
%
%   path = assets.fullPath("ui", "table")
%       ../Suits52/assets/ui/table
%

    packageDir = fileparts(mfilename("fullpath"));  % ../Suits52/+assets
    rootDir = fileparts(packageDir);                % ../Suits52
    path = fullfile(rootDir,'assets',varargin{:});  % ../Suits52/assets/arg1/.../argN

end