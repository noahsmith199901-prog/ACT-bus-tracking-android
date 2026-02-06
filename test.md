1. API Endpoint & Integration
Do you already have the Django API endpoint URL and specification from your backend team?
no they said we will talk to the backend team
Or should I design a reasonable API format (e.g., POST /api/bus-location/ with JSON payload)?
i have no clue but i suppose json is the best
What data should we send?
{
  "driver_id": "Vachik hopar",
  "route_id": "Kayaran-Erord mas",
  "latitude": 40.1814,
  "longitude": 44.5144,
  "timestamp": "2026-02-06T21:02:08+04:00"
}
here is some brief example of what i want to send
2. Bus Identification
How should each app identify which bus it is? Options:
Simple: Hardcode bus ID in each app (Bus 1, Bus 2, Bus 3)
User selects: Driver selects their bus number on first launch
lets just do that every phone has the name of the driver and the route id. when installing the app the driver will enter his name and the route id. and that will be the identification of the bus.

Authentication: Each bus has a unique API key
3. Background Tracking
Should the app continue tracking even when closed/minimized? (This is typical for driver tracking apps)
YES! this is the main point of the app. the driver should be able to close the app and the app should continue tracking. it should run continuously when driving the bus and the app should have disable/enable button. 
Any battery optimization concerns, or should it run continuously during work hours?
it should run even in background but the thing is it should not wor 24/7. it should only work when the driver is driving the bus. (the driver will press the enable button when he starts driving and the disable button when he finishes driving)
4. App Features
Should the driver see anything in the app, or just "tracking active" status?
just the tracking active status and the name of the driver and the route id. and the enable/disable button.
Start/Stop tracking button, or auto-start when app opens? both. the driver will press the enable button when he starts driving and the disable button when he finishes driving. but when launching the app it should turn on the tracking automatically. but it should notify as long as its tracking. 
Any driver-side features needed? (e.g., "Mark delay", "Emergency button")
no
5. Route Information
Do you have the 3 route names/details to hardcode? (e.g., "Campus to Downtown", "Hostel Route", etc.)
yep
1. Vachik hopar - Kayaran-Erord mas
2. Ararat hopar - z
3. x driver - y route
this is an example but it will be configured when the driver is installing the app. the driver will enter his name and the route id. and that will be the identification of the bus.