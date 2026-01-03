<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Get My Location</title>
</head>
<body>

<h2>Find My Exact Location</h2>

<button onclick="getLocation()">Get Location</button>

<form id="locForm" action="location" method="post">
    <input type="hidden" id="lat" name="lat">
    <input type="hidden" id="lon" name="lon">
    <input type="hidden" id="acc" name="accuracy">
</form>

<script>
function getLocation() {
  navigator.geolocation.getCurrentPosition(
    function(pos) {

      let acc = pos.coords.accuracy;

      console.log("Accuracy:", acc);

      if (acc > 1000) {
        alert("Low accuracy: " + Math.round(acc) +
              " meters. Use mobile for best results.");
      }

      document.getElementById("lat").value = pos.coords.latitude;
      document.getElementById("lon").value = pos.coords.longitude;
      document.getElementById("acc").value = acc;

      document.getElementById("locForm").submit();
    },
    function(err) {
      alert("Location error: " + err.message);
    },
    {
      enableHighAccuracy: true,
      timeout: 15000,
      maximumAge: 0
    }
  );
}
</script>


</body>
</html>
    