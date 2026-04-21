%% Astrodynamics - Addison Stindle
% Rotation Matrix Function (easy peasy)
function R = RotationMatrix(angle, axis)
    % Compute the rotation matrix for a given angle and axis
    c = cos(angle);
    s = sin(angle);
    switch axis
        case 1 
            R = [1, 0, 0; 0, c, -s; 0, s, c];
        case 2 
            R = [c, 0, s; 0, 1, 0; -s, 0, c];
        case 3 
            R = [c, -s, 0; s, c, 0; 0, 0, 1];
        otherwise
            error('Invalid axis. Choose ''1'', ''2'', or ''3''.');
    end
end