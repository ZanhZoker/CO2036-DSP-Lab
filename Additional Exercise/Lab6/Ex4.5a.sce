// DSP Lab 6 - Ex4.5a (standalone)
clc;
clear;

function drawStem(n, values, name, xlabelText, ylabelText)
    plot2d3(n, values);
    plot(n, values, "bo");
    xtitle(name, xlabelText, ylabelText);
    xgrid();
endfunction


// Exitional 4.5(a)
k = 0:7;
ck = [2 1 1/2 1/4 0 1/4 1/2 1];
scf(1); clf();
drawStem(k, abs(ck).^2, "4.5(a) Power density", "k (omega = k*pi/4)", "|ck|^2");

// Save PNG next to this script, in figures/.
export_png = %t;
if export_png then
    export_dir = get_absolute_file_path("Ex4.5a.sce") + "figures";
    if ~isdir(export_dir) then
        mkdir(export_dir);
    end
    xs2png(1, export_dir + filesep() + "ex45.png");
end
