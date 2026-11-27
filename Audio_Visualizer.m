% Sampling parameters
Fs = 44100;                        % Sampling frequency in Hz
nBits = 16;                        % Bit depth
nChannels = 1;                     % Mono audio
recordDuration = 0.1;             % Duration per recording frame in seconds
samplesPerFrame = round(Fs * recordDuration);  % Number of samples per frame
numFrames = 50;                   % Number of frames to store for 3D plot
volumeThreshold = 0.004;          % Lowered RMS threshold to allow normal speech

% Initialize audio recorder object
recObj = audiorecorder(Fs, nBits, nChannels);

% Initialize 3D data buffer
zBuffer = zeros(numFrames, samplesPerFrame);

% Create figure and 3D surface plot
figure('Name', 'Volume-Sensitive 3D Waveform', 'NumberTitle', 'off');

% Subplot 1: 3D surface plot (main)
subplot(2,2,[1 2]);  % Full-width top row
[X, Y] = meshgrid(1:samplesPerFrame, 1:numFrames);  % Coordinate grid
hSurf = surf(X, Y, zBuffer);       % Create 3D surface
shading interp;                    % Smooth color shading
zlim([-1 1]);                      % Set amplitude limits

xlabel('Sample Index');           % X-axis: Position of each sample in a frame
ylabel('Frame Index');            % Y-axis: Sequence of frames over time
zlabel('Amplitude');              % Z-axis: Loudness of audio at each sample

title('Live Audio (Filtered, Silence-Sensitive)');
colormap(jet);                    % Color represents amplitude values (red = louder, blue = softer)
view(3);                          % 3D view angle

% Subplot 2: Time-domain waveform (bottom-left)
subplotTime = subplot(2,2,3);
hTimePlot = plot(nan);
title('Current Time-Domain Signal');
xlabel('Sample Index');
ylabel('Amplitude');
ylim([-1 1]);

% Subplot 3: Frequency-domain spectrum (bottom-right)
subplotFreq = subplot(2,2,4);
hFreqPlot = plot(nan);
title('Current Frequency Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
xlim([0 5000]);  % Up to 5 kHz for clarity

% Low-pass filter cutoff frequency
cutoffFreq = 2000;  % 2 kHz

% Start recording loop
disp('Start speaking...');
while ishandle(hSurf)
    % Record one audio frame
    recordblocking(recObj, recordDuration);
    audioData = getaudiodata(recObj);
    N = length(audioData);
    
    % Apply FFT-based low-pass filter
    fftData = fft(audioData);
    freq = (0:N-1)*(Fs/N);
    fftData(freq > cutoffFreq) = 0;
    fftData(freq > Fs - cutoffFreq) = 0;
    filteredData = real(ifft(fftData));

    % Compute frame RMS volume
    volume = rms(filteredData);

    % Silence suppression: zero out very quiet frames
    if volume < volumeThreshold
        filteredData = zeros(size(filteredData));  
    else
        filteredData = filteredData / (max(abs(filteredData)) + eps);  % Normalize
    end

    % Pad or trim to exact frame size
    if length(filteredData) < samplesPerFrame
        filteredData(end+1:samplesPerFrame) = 0;
    elseif length(filteredData) > samplesPerFrame
        filteredData = filteredData(1:samplesPerFrame);
    end

    % Scroll zBuffer and add new frame
    zBuffer = [zBuffer(2:end, :); filteredData(:)'];

    % Update 3D surface plot
    set(hSurf, 'ZData', zBuffer);

    % Update time-domain plot
    set(hTimePlot, 'YData', filteredData, 'XData', 1:samplesPerFrame);

    % Update frequency-domain plot
    fftMag = abs(fft(filteredData));
    freqAxis = (0:length(fftMag)-1)*(Fs/length(fftMag));
    set(hFreqPlot, 'YData', fftMag, 'XData', freqAxis);

    drawnow;
end
