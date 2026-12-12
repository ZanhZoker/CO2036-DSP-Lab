// DSP Lab 6 - Ex4.4a (standalone)
clc;
clear;

function drawStem(n, values, name, xlabelText, ylabelText)
    plot2d3(n, values);
    plot(n, values, "bo");
    xtitle(name, xlabelText, ylabelText);
    xgrid();
endfunction


// Exitional 4.4(a)
n = -12:12;
xp = [3 2 1 0 1 2];
x = xp(pmodulo(n, 6)+1);
k = 0:5;
ck = [3/2 2/3 0 1/6 0 2/3];
valid = find(abs(ck)>1e-10);
scf(1); clf();
subplot(3,1,1);
drawStem(n, x, "4.4(a) Periodic sequence", "n", "x(n)");
subplot(3,1,2);
drawStem(k, abs(ck), "Magnitude spectrum", "k", "|ck|");
subplot(3,1,3);
plot(k(valid), zeros(1,length(valid)), "bo");
ax = gca(); ax.data_bounds = [0,-1;5,1];
xtitle("Phase (undefined samples omitted)", "k", "Phase (rad)");
xgrid();

// Save PNG next to this script, in figures/.
export_png = %t;
if export_png then
    export_dir = get_absolute_file_path("Ex4.4a.sce") + "figures";
    if ~isdir(export_dir) then
        mkdir(export_dir);
    end
    xs2png(1, export_dir + filesep() + "ex44.png");
end
