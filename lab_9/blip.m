function blip(distance, past_first_wave)
    arguments
        distance (1, 1) double
        % Distance from the wall, in meters.
        past_first_wave (1, 1) double
    end
    distance = distance * 2;
    sound_vel = 343;
    data = readtable("blip.csv");
    data.t1 = data.t1 + abs(min(data.t1));
    data.t2 = data.t2 + abs(min(data.t2));

    max_idx = min(find(data.ch1 > 1));

    data_past_transmission = [zeros(size(data.ch2(1:past_first_wave-1))); data.ch2(past_first_wave:end)];
    [~, max_index] = max(data_past_transmission);
    
    
    sent_time = data.t1(max(min(find(data.ch1 > 1))));

    calculated_return_time = sent_time + (distance / sound_vel);
    actual_return_time = data.t1(max_index);

    plot(data.t1 * 1000, data.ch1, Color=[1, 0.5, 0], LineWidth=0.3, DisplayName="Sent Data"); hold on
        plot(data.t2 * 1000, data.ch2, Color=[1, 0.2, 1], LineWidth=0.3, DisplayName="Received Data");
        xlabel("Time (ms)");
        ylabel("Voltage (V)")
        plot(sent_time * 1000, 2.55, "o", MarkerFaceColor=[0, 0, 0], MarkerSize=10, DisplayName="Sent Time");
        plot(calculated_return_time * 1000, 2.55, "o", MarkerFaceColor=[0, 1, 0], MarkerSize=10, DisplayName="Calculated Return Time");
        plot(actual_return_time * 1000, 2.55, "o", MarkerFaceColor=[0, 0, 1], MarkerSize=10, DisplayName="Actual Return Time");
        legend();
        title("Single Blip of Transmitted and Received Data")
        subtitle("Wall distance of " + distance / 2 + " meters")
    hold off;
end