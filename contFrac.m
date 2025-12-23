function [num denom] = contFrac(r, n)
    fn = r;
    an = floor(fn);
    a = [an];
    for i = 1:n
        fn = 1/(fn-floor(fn));
        an = floor(fn);

        a = [a an];
    end

    f = sym(a(end));
    for i = numel(a)-1:-1:1
        f = 1/f+sym(a(i));
    end

    [num denom] = numden(f);
end