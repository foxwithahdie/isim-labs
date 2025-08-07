function bode_plot(file_name, title_name, subtitle_name)
    data = readtable(file_name);

    semilogx(data.freq, data.gain, Color='r', LineWidth=2);
    title(title_name);
    subtitle(subtitle_name);
    xlabel("Frequency (Hz)"); ylabel("Gain (dBV)");
end