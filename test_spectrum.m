function test_spectrum
% Exercise the script without overwriting user data in the project folder.
source = fullfile(fileparts(mfilename('fullpath')), 'LR3_variant2_master_updated.m');
folder = tempname;
mkdir(folder);
copyfile(source, folder);
original = pwd;
cleanup = onCleanup(@() cd(original));
cd(folder)
for N = [128, 127]
    Fs = N;
    t = (0:N-1)'/Fs;
    freq = floor((N-1)/2);
    expected = 2*sin(2*pi*freq*t);
    s = expected + 0.5*cos(2*pi*5*t);
    save('V_02.mat','Fs','s','t')
    processSignal()
    out = load(fullfile('LR3_variant2_output','LR3_variant2_results.mat'));
    assert(out.f0 == freq && abs(out.A1(freq+1)-2) < 1e-9)
    assert(max(abs(out.srec-expected)) < 1e-9)
    assert(numel(dir(fullfile('LR3_variant2_output','figures','*.png'))) == 6)
end
disp('PASS: even and odd FFT lengths')
end

function processSignal
LR3_variant2_master_updated
end
