
clc;
clear;

% Graph with path costs
graph.A = {'B',1; 'C',2};
graph.B = {'D',2; 'E',3};
graph.C = {'E',2};
graph.D = {'G',3};
graph.E = {'G',2};
graph.G = {};  % G has no neighbours

% Heuristic values
h.A = 6; h.B = 4; h.C = 5;
h.D = 2; h.E = 3; h.G = 0;

start = 'A';
goal = 'G';

open = {start};

gCost = containers.Map;
parent = containers.Map;

gCost(start) = 0;
parent(start) = '';

disp("A* Search Node Expansion:");

while ~isempty(open)

    % Compute f(n) = g(n) + h(n)
    fvals = cellfun(@(x) gCost(x) + h.(x), open);

    % Find node with minimum f-value
    [~, idx] = min(fvals);

    % Select and remove best node from Open List
    current = open{idx};
    open(idx) = [];

    fprintf("Expanding Node %s: g=%d, h=%d, f=%d\n", ...
        current, gCost(current), h.(current), ...
        gCost(current) + h.(current));

    % Check if goal is reached
    if strcmp(current, goal)
        disp("Goal Reached!");
        break;
    end

    % Get neighbours of current node
    neighbors = graph.(current);

    % Expand neighbours
    for i = 1:size(neighbors,1)

        child = neighbors{i,1};
        cost = neighbors{i,2};

        newG = gCost(current) + cost;

        % Update if node is new or a cheaper path is found
        if ~isKey(gCost, child) || newG < gCost(child)

            gCost(child) = newG;
            parent(child) = current;

            % Add child to Open List if not already present
            if ~any(strcmp(open, child))
                open{end+1} = child;
            end
        end
    end
end

% Display optimal path
disp("Optimal Path From Start to Goal:");

path = {};
s = goal;

while ~isempty(s)
    path{end+1} = s;
    s = parent(s);
end

% Print path from start to goal
for i = length(path):-1:1
    disp(path{i});
end
