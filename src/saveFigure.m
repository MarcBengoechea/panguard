function saveFigure(fig, outFile)
%SAVEFIGURE Save a figure as PNG (200 dpi); warn instead of failing.
%   Does nothing if outFile is empty. Creates the output folder if needed.

if nargin < 2 || isempty(outFile), return; end
folder = fileparts(outFile);
if ~isempty(folder) && ~exist(folder, 'dir'), mkdir(folder); end
try
    drawnow;
    print(fig, outFile, '-dpng', '-r200');
catch err
    warning('Could not save %s (%s). Save it manually from the figure window.', ...
            outFile, err.message);
end
end
