clc;
clear;

start='CBA';
goal='ABC';

open={start}; %open list
parent=containers.Map; %stores the previous state
action=containers.Map; %stores which operations was perforemd

parent(start)='';%CBA is parent no state before that - initial state has no parent

step=1;

while ~isempty(open) %continue until open list become empty
    %Calculate Heuristic for every state in open list
    h=cellfun(@(x) sum(x ~= goal),open);

    [~,idx]=min(h);  % ~ignore the actual minimum value
    %idx stores the position of minimum heuristic
    s=open{idx};     %Select the best state
    open(idx)=[];	 % Remove selected state from open list

    %Display current state and its heuristic value
    fprintf("Step %d: Current State = %s, Heuristic =%d\n",...
        step,s,sum(s ~=goal));
    step=step+1;     %Increase Step Counter

    if strcmp(s,goal) %Check Whether goal state is reached
        disp("Goal State Reached")
        break
    end	

    for i=1:length(s)-1 %Checks the adjacent positions that can be swapped
        ns=s;
        %Swap adjacent letters
        ns([i i+1]) =ns([i+1 i]);
        if ~isKey(parent,ns)	%Check whether the state already exists - iskey is a fun for index
            parent(ns)=s;
            action(ns)=sprintf("Swap %c and %c",...
                s(i),s(i+1)); % store the action
            open{end+1}=ns; %Add new state to open List
        end
    end
end