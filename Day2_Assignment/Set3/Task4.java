import java.util.*;

public class Task4 {

    public static void main(String[] args) {
        int[] parcelsPerHour = {
            45, 32, 28, 25, 30, 55,
            110, 185, 240, 290, 310, 280,
            260, 295, 360, 410, 390, 350,
            275, 210, 165, 120, 85, 60
        };

        int windowHours = 4;
        int currentTotal = 0;
        for (int hr = 0; hr < windowHours; hr++) {
            currentTotal += parcelsPerHour[hr];
        }

        int peakTotal = currentTotal;
        int peakStartHour = 0;

        for (int hr = windowHours; hr < parcelsPerHour.length; hr++) {
            currentTotal += parcelsPerHour[hr] - parcelsPerHour[hr - windowHours];
            if (currentTotal > peakTotal) {
                peakTotal = currentTotal;
                peakStartHour = hr - windowHours + 1;
            }
        }

        double peakAvg = (double) peakTotal / windowHours;
        int[] peakSlice = Arrays.copyOfRange(parcelsPerHour, peakStartHour, peakStartHour + windowHours);

        System.out.println("-- 24-Hour Parcel Volume Analysis --");
        System.out.println("Hourly counts          : " + Arrays.toString(parcelsPerHour));
        System.out.printf("Peak 4-hour slot       : %02d:00 - %02d:00%n", peakStartHour, peakStartHour + windowHours);
        System.out.println("Window parcel counts   : " + Arrays.toString(peakSlice));
        System.out.println("Window total parcels   : " + peakTotal);
        System.out.printf("Peak 4-hour avg rate   : %.2f parcels/hr%n", peakAvg);
    }
}

/*
output
-- 24-Hour Parcel Volume Analysis --
Hourly counts          : [45, 32, 28, 25, 30, 55, 110, 185, 240, 290, 310, 280, 260, 295, 360, 410, 390, 350, 275, 210, 165, 120, 85, 60]
Peak 4-hour slot       : 14:00 - 18:00
Window parcel counts   : [360, 410, 390, 350]
Window total parcels   : 1510
Peak 4-hour avg rate   : 377.50 parcels/hr

Given 24 hourly parcel volumes, we want to identify the 4-hour interval with the maximum average load.
A fixed 4-slot sliding window computes the first interval sum and then shifts one hour at a time by adding the next hour and subtracting the earliest one.
This linear O(n) pass avoids redundant additions and directly gives the peak window's time range, total parcels, and average rate.
*/
