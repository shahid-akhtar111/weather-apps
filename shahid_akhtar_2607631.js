let temperature = document.getElementById("temperature");
let weatherCondition = document.getElementById("weathercondition");
let mainWeather = document.getElementById("mainweather");
let cityDisplay = document.getElementById("city");
let dateDisplay = document.getElementById("date");
let dayDisplay = document.getElementById("day");
let sunriseDisplay = document.getElementById("sunrise");
let sunsetDisplay = document.getElementById("sunset");
let longitudeDisplay = document.getElementById("longitude");
let latitudeDisplay = document.getElementById("latitude");
let iconDisplay = document.getElementById("icon");
let button = document.getElementById("searchbtn");
let searchBar = document.getElementById("searchbar");

let detailBoxes = document.getElementsByClassName("detail-box");
let pressureDetail = detailBoxes[0];
let humidityDetail = detailBoxes[1];
let windDetail = detailBoxes[2];
let directionDetail = detailBoxes[3];


button.addEventListener("click", function () {
  weatherData(searchBar.value);
});

async function weatherData(city) {
  try {
          let data;
    if (navigator.onLine) {
        const response = await fetch(`http://localhost/Prototype_3_Main/shahid_akhtar_2607631.php?q=${city}`);
        data = await response.json();
        localStorage.setItem(city, JSON.stringify(data));
    } else {
        data = JSON.parse(localStorage.getItem(city));
    }

      

    temperature.textContent = data.current.temperature + "°C";
    weatherCondition.textContent = data.current.weather_description;
    mainWeather.textContent = data.current.weather_main;
    cityDisplay.textContent = data.current.city;

    let currentDate = new Date();
    dateDisplay.textContent = "Date: " + currentDate.toLocaleDateString();
    dayDisplay.textContent = "Day: " + currentDate.toLocaleDateString(undefined, { weekday: "long" }).split(",")[0];

  

    if (data.current.weather_icon) {
      iconDisplay.src = "https://openweathermap.org/img/wn/" + data.current.weather_icon + "@2x.png";
      iconDisplay.alt = data.current.description;
    } else {
      iconDisplay.src = "default-icon.png"; 
      iconDisplay.alt = "No icon available";
    }

    pressureDetail.querySelector("p").textContent = "Pressure: " + data.current.pressure + " hPa";
    humidityDetail.querySelector("p").textContent = "Humidity: " + data.current.humidity + "%";
    windDetail.querySelector("p").textContent = "Windspeed: " + data.current.wind_speed + " m/s";
    directionDetail.querySelector("p").textContent = "Direction: " + data.current.wind_deg + "°";

  } catch (error) {
    alert("Error: " + error.message);
  }
}


weatherData("London");







