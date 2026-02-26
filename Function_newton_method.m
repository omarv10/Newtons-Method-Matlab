function [root, iterations] = Function_newton_method(f, df, x0, precision, max_steps)
    x = x0;
    
    for iterations = 1:max_steps
        deriv = df(x); 
        
        if abs(deriv) < 1e-12
            error('Slope is too flat.');
        end
        
        x_new = x - f(x) / deriv;
        
        if abs(x_new - x) < precision
            root = x_new;
            return;
        end
        x = x_new;
    end
    root = x;
end