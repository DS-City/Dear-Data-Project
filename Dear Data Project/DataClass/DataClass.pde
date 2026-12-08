import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;

Star[] stars;
Table table;

String[] contexts = {"LeetCode Practice", "Dear Data Project", "Hobby Project", "Creative Coding"};

int getIndex(String[] array, String context) {
  for (int i = 0; i < array.length; i++) {
    if (array[i].equals(context)) {
      return i;
    }
  }
  return -1;
}

float bandHeight;

float margin = 50;

void setup() {
  randomSeed(5);
  size(1600, 1000);
  bandHeight = height/4.0;


  table = loadTable("DearDataProjectData.csv", "header");
  stars = new Star[table.getRowCount()];

  int i = 0;

  TableRow lastRow = table.getRow(table.getRowCount() - 1);
  TableRow firstRow = table.getRow(0);

  DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
  String minDate = firstRow.getString("DATE");
  String maxDate = lastRow.getString("DATE");
  LocalDate parsedMinDate = LocalDate.parse(minDate, formatter);
  LocalDate parsedMaxDate = LocalDate.parse(maxDate, formatter);
  long dateRangeAsDays = ChronoUnit.DAYS.between(parsedMinDate, parsedMaxDate);

  for (TableRow row : table.rows()) {
    String language;
    float duration;
    String date;
    String context;
    int bandNumber;
    float bandCenter;
    float rating;

    stars[i] = new Star();
    date = row.getString("DATE");
    context = row.getString("CONTEXT");
    rating = row.getFloat("RATING");
    bandNumber = getIndex(contexts, context);
    bandCenter = (bandNumber * bandHeight) + bandHeight/2;


    LocalDate parsedDate = LocalDate.parse(date, formatter);
    long daysFromMin = ChronoUnit.DAYS.between(parsedMinDate, parsedDate);
    float minMaxNormalisedDate = (float) daysFromMin / dateRangeAsDays;

    language = row.getString("LANGUAGE");
    duration = row.getFloat("DURATION");

    stars[i].setSize(sqrt(duration));
    stars[i].setPosition(width, minMaxNormalisedDate, bandCenter, margin);
    stars[i].setBrightness(rating);

    switch(language) {
    case "Java":
      stars[i].setColor(#007396);
      break;
    case "Rust":
      stars[i].setColor(#D34516);
      break;
    case "Python":
      stars[i].setColor(#FFD43B);
      break;
    case "Typescript":
      stars[i].setColor(#6366F1);
      break;
    }
    i++;
  }
}

void drawKey() {
  float x = width - 150;
  float y = height - margin - 100;
  textAlign(CENTER, CENTER);
  fill(#007396);
  text("Java", x + 60, y + 24 * 0 + 6);
  rect(x, y + 24 * 0, 14, 14);
  fill(#D34516);
  text("Rust", x + 60, y + 24 * 1 + 6);
  rect(x, y + 24 * 1, 14, 14);
  fill(#FFD43B);
  text("Python", x + 60, y + 24 * 2 + 6);
  rect(x, y + 24 * 2, 14, 14);
  fill(#6366F1);
  text("Typescript", x + 60, y + 24 * 3 + 6);
  rect(x, y + 24 * 3, 14, 14);
  fill(250);
  text("Size = Duration", x + 60, y - 24);
  text("Brightness = enjoyment (1 - 5)", x + 60, y - 24 * 2);
}

void drawBandLabel(String label, float bandY) {
  fill(150, 160, 190, 160);
  noStroke();
  textAlign(LEFT, CENTER);
  textSize(14);
  text(label, margin, bandY);
}

void drawBandBracket(float bandTop, float bandBottom) {
  float x = 25;
  float bracketWidth = 8;
  float padding = 10;
  stroke(150, 160, 190, 120);
  strokeWeight(1.5);
  noFill();
  beginShape();
  vertex(x + bracketWidth, bandTop + padding);
  vertex(x, bandTop + padding);
  vertex(x, bandBottom - padding);
  vertex(x + bracketWidth, bandBottom - padding);
  endShape();
}

void draw() {
  background(3, 4, 10);
  blendMode(ADD);
  for (int i = 0; i < stars.length; i++) {
    stars[i].displayStar();
  }
  blendMode(BLEND);

  for (int i = 0; i < contexts.length; i++) {
    float bandTop = i * bandHeight;
    float bandBottom = bandTop + bandHeight;
    float bandCenter = bandTop + bandHeight / 2;
    drawBandBracket(bandTop, bandBottom);
    drawBandLabel(contexts[i], bandCenter);
  }
  drawKey();
}
