// Number of stars
int STAR_COUNT = 200;

// Arrays for storing star information
float[] starX = new float[STAR_COUNT];
float[] starY = new float[STAR_COUNT];
float[] starSize = new float[STAR_COUNT];
float[] starSpeed = new float[STAR_COUNT];
float[] starPhase = new float[STAR_COUNT];


// SETUP
void setup() {
  size(900, 600);
  smooth();
  frameRate(60);

  initializeStars();
}


// DRAW
void draw() {
  background(5, 5, 20);

  drawNebula();
  updateAndDrawStars();
}


// INITIALIZE STARS
void initializeStars() {

  for (int i = 0; i < STAR_COUNT; i++) {

    starX[i] = random(width);
    starY[i] = random(height);

    starSize[i] = random(1, 3.5);
    starSpeed[i] = random(0.1, 0.5);

    starPhase[i] = random(TWO_PI);
  }
}


// DRAW NEBULA
void drawNebula() {

  noStroke();

  // Purple glow
  fill(100, 20, 180, 25);
  ellipse(250, 300, 500, 400);

  // Blue glow
  fill(20, 60, 180, 30);
  ellipse(650, 250, 450, 350);

  // Pink glow
  fill(180, 20, 120, 20);
  ellipse(450, 450, 400, 250);
}


// UPDATE AND DRAW STARS
void updateAndDrawStars() {

  for (int i = 0; i < STAR_COUNT; i++) {

    // Move stars slowly downward
    starY[i] += starSpeed[i];

    // Return stars to the top
    if (starY[i] > height) {
      starY[i] = 0;
      starX[i] = random(width);
    }

    // Calculate twinkling brightness
    float brightness = map(
      sin(frameCount * 0.04 + starPhase[i]),
      -1, 1, 80, 255
    );

    drawStar(
      starX[i],
      starY[i],
      starSize[i],
      brightness
    );
  }
}


// DRAW INDIVIDUAL STAR
void drawStar(float x, float y, float s, float brightness) {

  noStroke();

  // Main star
  fill(170, 200, 255, brightness);
  ellipse(x, y, s, s);

  // Add a glowing cross to larger stars
  if (s > 2.4) {

    stroke(120, 180, 255, brightness * 0.6);
    strokeWeight(1);

    line(x - 5, y, x + 5, y);
    line(x, y - 5, x, y + 5);

    noStroke();
  }
}
