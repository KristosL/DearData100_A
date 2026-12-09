// -- Dear Data 100 : My Mood vs The Weather
// -- 37 days, 3 check-ins a day (9am, 3pm, 7pm) = 111 check-ins
// -- each check-in records weather, temperature and mood = 333 readings

// -- An array of strings into which we will load our data file:
String [] dataFileRows;

// -- an empty ArrayList that will contain our CheckIn objects:
ArrayList<CheckIn> checkIns = new ArrayList<CheckIn>();

// -- which check-ins to show - changed by pressing keys (see keyPressed):
String showOnly = "all";


void setup () {
  size(1200, 600);
  rectMode(CENTER);
  textAlign(CENTER, CENTER);

  // -- Read the data and create the objects:
  int thisRow = 0;

  dataFileRows = loadStrings("weather_mood.csv"); // <-- load the data from file

  for (String row : dataFileRows) {
    if (thisRow > 0) {  // <-- ignore the first row - column headers, not data

      // -- Split the row at each comma and store the output in a new 'tokens' array:
      String [] tokens = split(row, ",");

      // -- use tokens array to grab data from the row:
      int day = int(tokens[0]);
      int hour = int(tokens[1]);
      String weather = tokens[2];
      int temp = int(tokens[3]);
      int mood = int(tokens[4]);

      // -- create a new CheckIn object using the data from the row:
      CheckIn c = new CheckIn(day, hour, weather, temp, mood);

      // -- x position: day 1 on the left, day 37 on the right
      float x = map(day, 1, 37, 100, width - 40);

      // -- y position: one row for each time of day
      float y = 150;
      if (hour == 15) {
        y = 260;
      } else if (hour == 19) {
        y = 370;
      }

      c.coords = new PVector(x, y);

      // -- add the object to the ArrayList of CheckIn objects
      checkIns.add(c);
    }
    thisRow++; // <-- keep a count of which row we are on
  }
}


void draw() {
  background(20, 25, 45);   // dark night-sky blue

  // -- title:
  fill(255);
  textSize(26);
  text("My Mood vs The Weather", width/2, 40);
  textSize(14);
  fill(180);
  text("37 days  -  111 check-ins  -  333 readings", width/2, 72);

  // -- labels for each row:
  textSize(16);
  fill(200);
  text("9am", 45, 150);
  text("3pm", 45, 260);
  text("7pm", 45, 370);

  // -- loop through the CheckIns in the ArrayList and draw the ones that are shown:
  int count = 0;
  for (CheckIn c : checkIns) {
    if (c.isShown()) {
      c.draw();
      count++;
    }
  }

  // -- say what is being shown and how many:
  fill(255);
  textSize(16);
  text("Showing: " + showOnly + "  (" + count + " check-ins)", width/2, 100);

  // -- if the mouse is over a check-in that is shown, show its data:
  for (CheckIn c : checkIns) {
    if (c.isShown() && dist(mouseX, mouseY, c.coords.x, c.coords.y) < 15) {
      fill(255);
      textSize(18);
      text("Day " + c.day + "   " + c.hour + ":00   " + c.weather
           + "   " + c.temp + "C   mood " + c.mood + "/10", width/2, 450);
    }
  }

  drawKey();
}


// -- the key at the bottom explains how to read the sketch
void drawKey() {
  textSize(14);
  fill(200);
  text("Size = mood (bigger = happier)", 200, 520);
  text("Red = 10C and above (warm)   Blue = 9C and below (cold)", 560, 520);
  text("Hover over a shape to see its data", 960, 520);
  text("Keys:  s = sunny   c = cloudy   r = raining   h = happy   d = sad   a = show all", 600, 590);

  // -- one example of each weather shape:
  noStroke();
  fill(255);
  ellipse(380, 555, 20, 20);
  text("Sunny", 430, 555);
  rect(560, 555, 20, 20);
  text("Cloudy", 610, 555);
  triangle(730, 545, 750, 545, 740, 565);
  text("Raining (shakes)", 815, 555);
}


// -- press a key to choose which check-ins are shown
void keyPressed() {
  if (key == 's') {
    showOnly = "sunny";
  } else if (key == 'c') {
    showOnly = "cloudy";
  } else if (key == 'r') {
    showOnly = "raining";
  } else if (key == 'h') {
    showOnly = "happy";
  } else if (key == 'd') {
    showOnly = "sad";
  } else if (key == 'a') {
    showOnly = "all";
  }
}


void mouseClicked () {
  int r = int(random(11111, 99999));
  save("canvas" + r + ".png");
}
