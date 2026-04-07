import Toybox.Application;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;

class SleepDataLogger {
    private var hrHistory;
    private var accelHistory;
    private var timeHistory;
    private var isMonitoring;
    private var currentIndex;
    private var maxSamples;

    public function initialize() {
        maxSamples = 28800;  // 8 hours * 3600 seconds
        hrHistory = [];
        accelHistory = [];
        timeHistory = [];
        isMonitoring = false;
        currentIndex = 0;
    }

    public function startMonitoring() as Void {
        isMonitoring = true;
        System.println("Data logger monitoring started");
    }

    public function stopMonitoring() as Void {
        isMonitoring = false;
        System.println("Data logger monitoring stopped");
    }

    public function recordHeartRate(hr) as Void {
        if (!isMonitoring) {
            return;
        }

        if (currentIndex >= maxSamples) {
            System.println("Data buffer full");
            return;
        }

        hrHistory.add(hr != null ? hr : 0);
        accelHistory.add(0);
        timeHistory.add(System.getTimer());  // Milliseconds since device start
        currentIndex += 1;
    }

    public function getDataSize() {
        return currentIndex;
    }

    public function saveToDisk() as Void {
        var dataSize = getDataSize();
        if (dataSize == 0) {
            System.println("No data to save");
            return;
        }

        try {
            var clockTime = System.getClockTime();
            var fileName = "sleep_" + clockTime.hour.toString() + "_" + clockTime.min.toString();
            var storage = Application.Storage;

            var data = {
                :hr => hrHistory,
                :accel => accelHistory,
                :timestamps => timeHistory,
                :samples => dataSize
            };

            storage.setValue(fileName, data);
            System.println("Data saved: " + fileName + " (" + dataSize.toString() + " samples)");
        } catch (ex) {
            System.println("Error saving data: " + ex.getErrorMessage());
        }
    }
}
