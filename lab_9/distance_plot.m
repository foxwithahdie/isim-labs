 function distance_plot()
    data_files = ["data_1.csv", "data_2.csv", "data_3.csv", "data_4.csv", "data_5.csv", "data_6.csv"];
    known_distances = [0.25, 0.5, 0.75, 1, 1.25, 1.5]; % meters
    past_first_wave = [680, 491, 493, 208, 657, 223];
    measured_distances = zeros(size(data_files));
    times = zeros(size(data_files));
    for i = 1:length(data_files)
        data = readtable(data_files(i));
        [distance, time] = return_time(data, past_first_wave(i));
        times(i) = time;
        measured_distances(i) = distance;
    end

    hold on
    plot(known_distances, measured_distances, "-o", LineWidth=1, Color=[1, 0.2, 1], MarkerSize=10, MarkerFaceColor=[1, 0.2, 1], DisplayName="Range Finder");
    plot(known_distances, known_distances, Color=[1, 0.5, 0], DisplayName="Linear")
    xlim([0, inf])
    ylim([0, inf])
    legend();
    title("Distance Error");
    subtitle("Measured Distance from Ultrasonic Range Finder vs Known Distance")
    ylabel("Measured Distance (m)")
    xlabel("Known Distance (m)")
    hold off
end