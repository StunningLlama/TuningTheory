function [r, num, denom, names] = generateIntervals(ndmax, smax);
    r = [];
    num = [];
    denom = [];
    names = [];
    
    for A = [1:ndmax]
        for B = [1:ndmax]
            if gcd(A,B) == 1 && B/A > 1 && B/A < 2
                if (A+B <= smax)
                    num = [num B];
                    denom = [denom A];
                    r = [r B/A];
                    names = [names sprintf("%d/%d", B, A)];
                end
            end
        end
    end
end