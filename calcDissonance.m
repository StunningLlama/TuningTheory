function d = calcDissonance(f1, f2, pcrit, harm_decay)
    assert(harm_decay <= 0.95);
    d = 0;
    for i = 1:100
        for j = 1:100
            A1 = harm_decay^i;
            A2 = harm_decay^j;
            d = d + A1*A2*pairDissonance(log2(f1*i) - log2(f2*j), pcrit/1200);
        end
    end
end

function y = pairDissonance(dp, pcrit)
    y = abs(dp/pcrit).*(exp(-abs(dp/pcrit)));
end