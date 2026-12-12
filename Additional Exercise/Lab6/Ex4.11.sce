// DSP Lab 6 - Ex4.11 (standalone)
clc;
clear;

function drawStem(n, values, name, xlabelText, ylabelText)
    plot2d3(n, values);
    plot(n, values, "bo");
    xtitle(name, xlabelText, ylabelText);
    xgrid();
endfunction


// Exitional 4.11
n = -5:3;
yr = [0.5 0 1 2 1 0 0.5 0 0];
yi = [0 0 -0.5 0 2 0 -2 0 0.5];
scf(1); clf();
subplot(2,1,1);
drawStem(n, yr, "4.11 Real part", "n", "Re(y(n))");
subplot(2,1,2);
drawStem(n, yi, "4.11 Imaginary part", "n", "Im(y(n))");

// Save PNG next to this script, in figures/.
export_png = %t;
if export_png then
    export_dir = get_absolute_file_path("Ex4.11.sce") + "figures";
    if ~isdir(export_dir) then
        mkdir(export_dir);
    end
    xs2png(1, export_dir + filesep() + "ex411.png");
end
