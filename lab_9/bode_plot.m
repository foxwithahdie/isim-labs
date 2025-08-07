function bode_plot()
    data = readtable("lab_9_bode_plot.csv");
    semilogx(data.freq, data.gain, Color=[1, 0.2, 1], LineWidth=2); hold on
        xlabel("Frequency (Hz)"); ylabel("Gain (dBV (V_{out} / V_{in}))")
        title("Complete Receiver Circuit Bode Plot");
        subtitle("Ranging from 1kHz to 200kHz");
    hold off
end