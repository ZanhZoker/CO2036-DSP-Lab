// DSP Lab 6 - Ex4.9f (standalone)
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

w = linspace(-%pi, %pi, 2401);

// Exitional 4.9(f): linear ramp, not an exponential.
X = zeros(1,length(w));
for n = -4:4
    X = X + (2-0.5*n)*exp(-%i*w*n);
end
drawSpectrum(1, w, X, "4.9(f)", "omega (rad/sample)");

// Save PNG next to this script, in figures/.
export_png = %t;
if export_png then
    export_dir = get_absolute_file_path("Ex4.9f.sce") + "figures";
    if ~isdir(export_dir) then
        mkdir(export_dir);
    end
    xs2png(1, export_dir + filesep() + "ex49f.png");
end
