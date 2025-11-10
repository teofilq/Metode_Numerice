function x_new = backward_update(A, b, x_old, omega)
    n = length(b);
    x_new = x_old;
    for i = n:-1:1
        sum_l = A(i,1:i-1) * x_new(1:i-1);
        sum_r = A(i,i+1:n) * x_old(i+1:n);
        x_new(i) = (1 - omega) * x_old(i) + omega * (b(i) - sum_l - sum_r) / A(i,i);
    end
end

