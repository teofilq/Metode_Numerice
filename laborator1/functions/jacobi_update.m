function x_new = jacobi_update(A, b, x_old, omega)

    n = length(b);
    x_new = zeros(n, 1);
    for i = 1:n
        s = A(i,:) * x_old - A(i,i) * x_old(i);
        x_new(i) = (1 - omega) * x_old(i) + omega * (b(i) - s) / A(i,i);
end

