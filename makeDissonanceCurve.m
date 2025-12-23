pcrit = 50;
harm_decay = 0.9;

f = 2.^([0:0.0001:1]);
fdissonance = calcDissonance(1, f, pcrit, harm_decay);
plot(1200*log2(f), fdissonance);

[r, num, denom] = generateIntervals(16, 21);
rsum = num+denom;
rdissonance = calcDissonance(1, r, pcrit, harm_decay);

plotIntervals(r, num, denom, rsum, rdissonance);

fontname('Andale Mono');
fontsize(10, 'points');
grid on;
grid minor;
xlabel('Interval (cents)');
ylabel('Dissonance')
shg;

sizes = zeros(size(r));
for i = 1:numel(sizes)
    sizes(i) = findValleySize(r(i), f, fdissonance);
end

function plotIntervals(r, N, D, rsum, dissonance)
    plotlines = true;

    hold on;
    for i = 1:numel(r)
        text(1200*log2(r(i)),dissonance(i)-0.04,num2str(N(i)) + "/" + num2str(D(i)), 'HorizontalAlignment','center');
        if (plotlines)
            scatter(1200*log2(r(i)), dissonance(i), '.b');
        end
    end
    hold off;
end