function sol = bisection(f, a, b, tol)


    sol = [];

    while (b - a) > tol
        m = (a + b) / 2;
        sol(end+1) = m;

        if f(a) * f(m) <= 0
            b = m;
        else
            a = m;
        end
    end
end
