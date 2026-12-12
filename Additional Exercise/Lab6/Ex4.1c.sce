// DSP Lab 6 - Ex4.1c (standalone)
clc;
clear;

function drawStem(n, values, name, xlabelText, ylabelText)
    plot2d3(n, values);
    plot(n, values, "bo");
    xtitle(name, xlabelText, ylabelText);
    xgrid();
endfunction


// Exitional 4.1(c)
A = 1; tau = 1;
k = -20:20;
ck = (2*A/%pi) ./ (1 - 4*k.^2);
scf(1); clf();
drawStem(k/tau, abs(ck).^2, "4.1(c) Power density", "F (Hz)", "|ck|^2");

// Save PNG next to this script, in figures/.
export_png = %t;
if export_png then
    export_dir = get_absolute_file_path("Ex4.1c.sce") + "figures";
    if ~isdir(export_dir) then
        mkdir(export_dir);
    end
    xs2png(1, export_dir + filesep() + "ex41.png");
end
