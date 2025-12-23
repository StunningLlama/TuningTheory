% Generate a list of intervals
[intervals, num, denom, intervalnames] = generateIntervals(16, 15+8); clear num; clear denom;
%intervals = [intervals 15/8]; intervalnames = [intervalnames, "15/8"];

%intervals =      [3/2,   4/3,   5/3,   5/4,   6/5,   7/6,   8/7,   9/8,   7/4,   9/5,   10/9,   9/7,   8/5,   7/5,   11/8,   13/8,   15/8];
%intervalnames = {'3/2', '4/3', '5/3', '5/4', '6/5', '7/6', '8/7', '9/8', '7/4', '9/5', '10/9', '9/7', '8/5', '7/5', '11/8', '13/8', '15/8'};

% Calculate dissonance of each interval and sort the list by dissonance
diss = calcDissonance(1, intervals, 50, 0.9)+0.1*log2(intervals);
tetnames = [];
deviations = [];
[diss, I] = sort(diss);
intervals = intervals(I);
intervalnames = intervalnames(I);

N_min = 2;
N_max = 72;
normalize = false; % Whether to divide errors by the size of a step

for N = N_min:N_max
    logp = [0:N]/N;
    p = 2.^logp;
    logr = log2(intervals);
    d = zeros(size(intervals));
    for i = 1:numel(intervals)
        r = intervals(i);
        [M I] = min(abs(logp-logr(i)));
        if (~normalize)
            d(i) = 1200*(logp(I) - logr(i));
        else
            d(i) = (logp(I) - logr(i))/(1/N);
        end
    end
    tetnames = [tetnames (num2str(N)+"-TET")];
    deviations = [deviations; d];
end

% Find best running approximation for each interval
optimal = zeros(size(deviations));
for i = 1:numel(intervals)
    if (normalize)
        r = intervals(i);
        for m = 1:50
            [N D] = contFrac(log2(r), m);
            if (D > 1 && D <= N_max)
                optimal(D - N_min + 1, i) = 1;
            end
            if (D > N_max)
                break;
            end
        end
    else
        min_dev = 1200;
        for N = N_min:N_max
            if (abs(deviations(N-N_min+1, i)) < abs(min_dev))
                min_dev = abs(deviations(N-N_min+1, i));
                optimal(N-N_min+1, i) = 1;
            end
        end
    end
end

Topt = array2table(optimal, 'RowNames', tetnames, 'VariableNames', intervalnames);
filename = 'optimal_approx.xlsx';
writetable(Topt,filename,'WriteRowNames',true);


T = array2table(deviations, 'RowNames', tetnames, 'VariableNames', intervalnames);
displayTable(T);
filename = 'et_table.xlsx';
writetable(T,filename,'WriteRowNames',true);

function displayTable(T)
    fig = uifigure;
    uit = uitable(fig, 'Data', T);

    s_red = uistyle("BackgroundColor",[1 0.6 0.6]);
    s_orange = uistyle("BackgroundColor",[1 0.8 0.3]);
    s_yellow = uistyle("BackgroundColor",[1 1 0.6]);
    s_green = uistyle("BackgroundColor",[0.6 1 0.6]);

    deviations = table2array(T);
    [row col] = find(abs(deviations) > 20);
    addStyle(uit,s_red,"cell",[row,col]);
    [row col] = find(abs(deviations) <= 20);
    addStyle(uit,s_orange,"cell",[row,col]);
    [row col] = find(abs(deviations) <= 10);
    addStyle(uit,s_yellow,"cell",[row,col]);
    [row col] = find(abs(deviations) <= 5);
    addStyle(uit,s_green,"cell",[row,col]);
    shg;
end