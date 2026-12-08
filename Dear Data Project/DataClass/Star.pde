class Star
{
  PVector position;
  String colorKey;
  color starColor;
  float starSize;
  PVector starPosition;
  float brightness;
  float phase;

  Star()
  {
    starPosition = new PVector(0, height/2.0);
    phase = random(TWO_PI);
  }

  void setBrightness(float rating) {
    brightness = 0.25 + 0.75 * (rating - 1) / 4.0;
  }

  void drawGlow() {
    noStroke();
    float coreSize = starSize * 15;
    int layers = 30;
    float pulse = 1.0 + 0.4 * sin(frameCount * 0.24 + phase);
    for (int i = 0; i < layers; i++) {
      float ringSize = coreSize + i;
      float alpha = 12 * brightness * pulse * (1 - i / (float) layers);
      fill(red(starColor), green(starColor), blue(starColor), alpha);
      ellipse(starPosition.x, starPosition.y, ringSize, ringSize);
    }
  }

  void setColor(color newColor) {
    starColor = newColor;
  }

  void setSize(float size) {
    starSize = size;
  }

  void setPosition(int width, float normalisedDate, float bandYPos, float margin) {
    starPosition.x = margin + (width - 2 * margin) * normalisedDate;
    starPosition.y = bandYPos + random(-50, 50) + random(-50, 50);
  }

  void displayStar() {
    drawGlow();
    color core = lerpColor(starColor, color(255), 0.4);
    fill(red(core) * brightness, green(core) * brightness, blue(core) * brightness);
    noStroke();
    ellipse(starPosition.x, starPosition.y, starSize * 10 * 0.8, starSize * 10 * 0.8);
  }
}
