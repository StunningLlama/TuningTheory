function width = findValleySize(r, f, fdissonance)
    p = 1200*log2(f);
    pr = 1200*log2(r);
    dp = 1;
    q = 1;
    a1 = interp1(p, fdissonance, pr+q);
    a2 = interp1(p, fdissonance, pr+q+dp);
    a3 = interp1(p, fdissonance, pr+q+2*dp);
    b1 = interp1(p, fdissonance, pr-q);
    b2 = interp1(p, fdissonance, pr-q-dp);
    b3 = interp1(p, fdissonance, pr-q-2*dp);
    
    dd_a = (a3+a1-2*a2)/dp^2;
    dd_b = (b3+b1-2*b2)/dp^2;
    d_a = (a3-a2)/(dp);
    d_b = (b3-b2)/(dp);
    width  = 2*0.5*(d_a/dd_a + d_b/dd_b);
end