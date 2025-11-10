function [x, kf] = solver(A, b, x0, omega, ITMAX, TOL, OPT, scheme)

    if nargin < 4 || isempty(omega), omega = 1; end

    n = length(b);
    x_old = x0;
    for k = 1:ITMAX
        switch upper(scheme)
            case {'JACOBI', 'JOR'}
                x_new = jacobi_update(A, b, x_old, omega);
            case {'GS', 'SOR'}
                x_new = forward_update(A, b, x_old, omega);
            case {'GSB', 'SORB'}
                x_new = backward_update(A, b, x_old, omega);
            case {'SGS', 'SSOR'}
                x_half = forward_update(A, b, x_old, omega);
                x_new  = backward_update(A, b, x_half, omega);

            otherwise
                error('Schema nu e %s', scheme);
        end

        dx = norm(x_new - x_old, 2);
        r = norm(b - A*x_new, 2);

        fprintf('%3d  %.4e  %.4e\n', k, dx, r);

        if (OPT == 0 && dx < TOL) || (OPT == 1 && r < TOL)
            break;
        end

        x_old = x_new;
    end

    x = x_new;
    kf = k;
end
