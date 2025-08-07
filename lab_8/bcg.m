function bcg()
    data = readtable("bcg_circuit_data.csv");

    plot(data.t1 + 4, data.ch1, Color=[0.2, 1, 0.2], LineWidth=2);
    title("BCG Circuit Test");
    subtitle("Testing Heartbeat with a Scale");
    xlabel("Voltage (V)");
    ylabel("Time (s)");
end