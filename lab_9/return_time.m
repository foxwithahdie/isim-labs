function [distance, actual] = return_time(data, past_first_wave)
    arguments
        data table
        past_first_wave (1, 1) double
    end
    speed_of_sound = 343;
    data.t2 = data.t2 + abs(min(data.t2));
    data.t1 = data.t1 + abs(min(data.t1));

    sent_time = data.t1(max(min(find(data.ch1 > 1))));

    data_past_transmission = [zeros(size(data.ch2(1:past_first_wave-1))); data.ch2(past_first_wave:end)];
    [~, max_index] = max(data_past_transmission);
    actual_return_time = data.t1(max_index);

    actual = (actual_return_time) - sent_time;
    distance = (speed_of_sound * actual) / 2;
end