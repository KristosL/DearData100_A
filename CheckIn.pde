// -- a class for every check-in (one observation of weather, temperature and mood)

class CheckIn {

  // -- the fields that hold the data for this observation:
  int day, hour, temp, mood;
  String weather;
  PVector coords = new PVector(0, 0);   // place to draw on the canvas - (0,0) initially
  float size;
  color tempColour;

  // -- the Constructor is called whenever a new CheckIn object is made:
  CheckIn (int dayNum, int hourNum, String weatherText, int tempNum, int moodNum) {
    day = dayNum;
    hour = hourNum;
    weather = weatherText;
    temp = tempNum;
    mood = moodNum;

    // -- scale mood using map() so a happier mood makes a bigger shape:
    size = map(mood, 1, 10, 6, 30);

    // -- temperature sets the colour: 10C and above = red (warm), 9C and below = blue (cold)
    if (temp >= 10) {
      tempColour = color(230, 40, 40);    // red
    } else {
      tempColour = color(40, 90, 255);    // blue
    }
  }

  // -- should this check-in be drawn? It depends on which key was pressed last
  boolean isShown() {
    if (showOnly.equals("all")) {
      return true;
    } else if (showOnly.equals("sunny")) {
      return weather.equals("Sunny");
    } else if (showOnly.equals("cloudy")) {
      return weather.equals("Cloudy");
    } else if (showOnly.equals("raining")) {
      return weather.equals("Raining");
    } else if (showOnly.equals("happy")) {
      return mood >= 7;          // happy = mood 7 or more
    } else if (showOnly.equals("sad")) {
      return mood <= 5;          // sad = mood 5 or less
    }
    return true;
  }

  // -- draw method: the shape depends on the weather
  void draw () {
    noStroke();
    fill(tempColour);

    if (weather.equals("Sunny")) {
      // -- sunny = circle
      ellipse(coords.x, coords.y, size, size);
    } else if (weather.equals("Cloudy")) {
      // -- cloudy = square
      rect(coords.x, coords.y, size, size);
    } else {
      // -- raining = triangle pointing down, with random jitter so it shakes like rain
      float randomY = random(-2, 2);
      float x = coords.x;
      float y = coords.y + randomY;
      triangle(x - size/2, y - size/2, x + size/2, y - size/2, x, y + size/2);
    }
  }
}
