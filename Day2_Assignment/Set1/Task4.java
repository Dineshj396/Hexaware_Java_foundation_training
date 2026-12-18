public class Task4 {

    static String toTimeLabel(int minuteIndex) {
        int hrs = minuteIndex / 60;
        int mins = minuteIndex % 60;
        return String.format("%02d:%02d", hrs, mins);
    }

    public static void main(String[] args) {
        int dayMinutes = 24 * 60;
        int spanMinutes = 3 * 60;

        int[] requestsPerMinute = new int[dayMinutes];
        for (int min = 0; min < dayMinutes; min++) {
            int hr = min / 60;
            int load = 120 + (min % 17) * 5;
            if (hr >= 18 && hr < 21) {
                load += 450;
            } else if (hr >= 12 && hr < 14) {
                load += 200;
            }
            requestsPerMinute[min] = load;
        }

        long currentSum = 0;
        for (int idx = 0; idx < spanMinutes; idx++) {
            currentSum += requestsPerMinute[idx];
        }

        long highestSum = currentSum;
        int peakStartMinute = 0;

        for (int idx = spanMinutes; idx < dayMinutes; idx++) {
            currentSum += requestsPerMinute[idx] - requestsPerMinute[idx - spanMinutes];
            if (currentSum > highestSum) {
                highestSum = currentSum;
                peakStartMinute = idx - spanMinutes + 1;
            }
        }

        int peakEndMinute = peakStartMinute + spanMinutes - 1;
        double peakAverage = (double) highestSum / spanMinutes;

        System.out.println("-- 24-Hour Traffic Window Report --");
        System.out.println("Minutes scanned       : " + dayMinutes);
        System.out.println("Window width          : " + spanMinutes + " mins (3 hrs)");
        System.out.println("Peak traffic interval : " + toTimeLabel(peakStartMinute) + " - " + toTimeLabel(peakEndMinute));
        System.out.println("Peak request volume   : " + highestSum + " requests");
        System.out.printf("Peak average rate     : %.2f req/min%n", peakAverage);
    }
}

/*
output
-- 24-Hour Traffic Window Report --
Minutes scanned       : 1440
Window width          : 180 mins (3 hrs)
Peak traffic interval : 18:00 - 20:59
Peak request volume   : 109905 requests
Peak average rate     : 610.58 req/min

To locate the highest-traffic 3-hour stretch within a full 24-hour (1440-minute) log, I applied a fixed-size sliding window.
The 180-minute window updates in O(1) per step by adding the incoming minute's traffic and subtracting the minute leaving the window.
This single linear scan gives both the peak total requests and the highest average RPM without recomputing overlapping sums.
*/
