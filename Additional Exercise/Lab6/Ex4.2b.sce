// DSP Lab 6 - Ex4.2b (standalone)
clc;
clear;

function drawSpectrum(id, f, X, name, xlabelText)
    mag = abs(X);
    ph = %nan * ones(1, length(f));
    valid = find(mag > 1e-10 * max([1, max(mag)]));
    if size(valid, "*") > 0 then
        ph(valid) = atan(imag(X(valid)), real(X(valid)));
    end
    scf(id); clf();
    subplot(2, 1, 1);
    plot(f, mag);
    xtitle(name + " - Magnitude", xlabelText, "Magnitude");
    xgrid();
    subplot(2, 1, 2);
    plot(f, ph);
    xtitle(name + " - Phase", xlabelText, "Phase (rad)");
    xgrid();
endfunction

F = linspace(-5, 5, 2401);

// Exitional 4.2(b)
A = 1; a = 1;
X = 2*A*a ./ (a^2 + (2*%pi*F).^2);
drawSpectrum(1, F, X, "4.2(b)", "F (Hz)");

// Save PNG next to this script, in figures/.
export_png = %t;
if export_png then
    export_dir = get_absolute_file_path("Ex4.2b.sce") + "figures";
    if ~isdir(export_dir) then
        mkdir(export_dir);
    end
    xs2png(1, export_dir + filesep() + "ex42b.png");
end
