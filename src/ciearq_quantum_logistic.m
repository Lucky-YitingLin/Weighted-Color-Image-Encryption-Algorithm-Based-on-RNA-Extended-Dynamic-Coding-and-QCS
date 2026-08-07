function sequence = ciearq_quantum_logistic(x0, y0, z0, length, r, beta)
%CIEARQ_QUANTUM_LOGISTIC Generate the x-orbit of the quantum Logistic map.
%   SEQUENCE = CIEARQ_QUANTUM_LOGISTIC(X0, Y0, Z0, LENGTH, R, BETA) evaluates
%   Equation (2) from the reference paper, discards a 200-step transient, and
%   returns LENGTH consecutive x-state values as a row vector.
%
%   The intended parameter region is r in [0, 4], beta >= 6, x in [0, 1],
%   y in [0, 0.1], and z in [0, 0.2]. Validation occurs when parameters are
%   derived from a valid SHA-256 key; this low-level routine remains reusable.

    transient = 200;
    totalLength = transient + length;
    x = zeros(1, totalLength + 1);
    y = zeros(1, totalLength + 1);
    z = zeros(1, totalLength + 1);

    x(1) = x0;
    y(1) = y0;
    z(1) = z0;

    for index = 1:totalLength
        x(index + 1) = r * (x(index) - abs(x(index))^2) - r * y(index);
        y(index + 1) = -y(index) * exp(-2 * beta) + exp(-beta) * r * ...
            ((2 - x(index) - conj(x(index))) * y(index) ...
            - x(index) * conj(z(index)) - conj(x(index)) * z(index));
        z(index + 1) = -z(index) * exp(-2 * beta) + exp(-beta) * r * ...
            (2 * (1 - conj(x(index))) * z(index) - 2 * x(index) * y(index) - x(index));
    end

    sequence = real(x(transient + 1:transient + length));
end
