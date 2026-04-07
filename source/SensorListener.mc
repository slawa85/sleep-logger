import Toybox.Math;
import Toybox.Sensor;
import Toybox.System;

class SensorListener {
    private var logger;
    private var sampleCount;

    public function initialize(parentLogger) {
        logger = parentLogger;
        sampleCount = 0;
    }

    public function onSensorEvent(sensorInfo as Sensor.Info) as Void {
        if (logger == null) {
            return;
        }

        var hr = null;

        // Extract heart rate
        if (sensorInfo.heartRate != null) {
            hr = sensorInfo.heartRate;
        }

        // Record in logger (accelerometer requires separate sensor data listener)
        if (hr != null) {
            logger.recordHeartRate(hr, 0);
            sampleCount += 1;

            // Log every 3600 samples
            if (sampleCount % 3600 == 0) {
                System.println("Recorded " + sampleCount.toString() + " samples");
            }
        }
    }
}
