import Toybox.Application;
import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Sensor;
import Toybox.System;

class SleepLoggerApp extends Application.AppBase {
    private var dataLogger;
    private var sampleCount;

    public function initialize() {
        AppBase.initialize();
        dataLogger = new SleepDataLogger();
        sampleCount = 0;
    }

    public function onStart(state) as Void {
        Sensor.setEnabledSensors([Sensor.SENSOR_HEARTRATE]);
        Sensor.enableSensorEvents(method(:onSensorEvent));
        dataLogger.startMonitoring();
        System.println("Sleep Logger Started");
    }

    public function onStop(state) as Void {
        dataLogger.stopMonitoring();
        dataLogger.saveToDisk();
        System.println("Sleep Logger Stopped - Data Saved");
    }

    public function getInitialView() {
        return [new SleepLoggerView(self)];
    }
    
    public function onSensorEvent(sensorInfo as Sensor.Info) as Void {
        if (sensorInfo.heartRate != null) {
            var hr = sensorInfo.heartRate;
            dataLogger.recordHeartRate(hr);
            sampleCount += 1;
            
            // Log every 100 samples
            if (sampleCount % 100 == 0) {
                System.println("Sample " + sampleCount + ": HR=" + hr);
            }
            
            // Request UI update
            WatchUi.requestUpdate();
        }
    }
    
    public function getSampleCount() {
        return sampleCount;
    }
    
    public function getLogger() {
        return dataLogger;
    }
}

class SleepLoggerView extends WatchUi.View {
    private var app;

    public function initialize(theApp) {
        View.initialize();
        app = theApp;
    }

    public function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var centerX = dc.getWidth() / 2;
        var height = dc.getHeight();
        var titleY = height / 6;
        var countY = (height / 2) - 10;
        var labelY = countY + 45;
        var infoY1 = height - 70;
        var infoY2 = height - 45;

        // Title
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, titleY, Graphics.FONT_MEDIUM, "Sleep Logger", Graphics.TEXT_JUSTIFY_CENTER);

        // Sample count
        var count = app.getSampleCount();
        dc.drawText(centerX, countY, Graphics.FONT_LARGE, count.toString(), Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(centerX, labelY, Graphics.FONT_SMALL, "samples recorded", Graphics.TEXT_JUSTIFY_CENTER);

        // Instructions
        dc.drawText(centerX, infoY1, Graphics.FONT_TINY, "Run all night", Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(centerX, infoY2, Graphics.FONT_TINY, "to collect data", Graphics.TEXT_JUSTIFY_CENTER);
    }
}
