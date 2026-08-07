function sequence = ciearq_sequence(parameters, parameterIndex, length, modulus, oneBased)
%CIEARQ_SEQUENCE Produce a discretized chaotic sequence for one algorithm step.
%   SEQUENCE = CIEARQ_SEQUENCE(PARAMETERS, PARAMETERINDEX, LENGTH, MODULUS,
%   ONEBASED) generates LENGTH values from the indexed quantum Logistic-map
%   parameters. Values are floor(mod(S * 1e10, MODULUS)); ONEBASED adds one
%   for MATLAB indices such as the block-permutation sequence.

    if length < 1 || floor(length) ~= length
        error("ciearq:InvalidSequenceLength", "Sequence length must be a positive integer.");
    end
    if modulus < 1 || floor(modulus) ~= modulus
        error("ciearq:InvalidSequenceModulus", "Sequence modulus must be a positive integer.");
    end
    if parameterIndex < 1 || parameterIndex > numel(parameters)
        error("ciearq:InvalidParameterIndex", "Requested parameter set does not exist.");
    end

    parameterSet = parameters(parameterIndex);
    orbit = ciearq_quantum_logistic( ...
        parameterSet.x, parameterSet.y, parameterSet.z, length, parameterSet.r, parameterSet.beta);
    sequence = floor(mod(orbit * 1e10, modulus)) + double(oneBased);
end
