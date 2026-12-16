
int numberOfStars = 200;

float[] starX = new float[numberOfStars];
float[] starY = new float[numberOfStars];
float[] starSize = new float[numberOfStars];


int numberOfPlanets = 8;

String[] planetNames = {
  "Mercury", "Venus", "Earth", "Mars",
  "Jupiter", "Saturn", "Uranus", "Neptune"
};

String[] planetInfo = {
  "The smallest planet and closest to the Sun.",
  "Venus has a thick atmosphere and extreme heat.",
  "Earth is our home planet and has liquid water.",
  "Mars is known as the Red Planet.",
  "Jupiter is the largest planet in our solar system.",
  "Saturn is famous for its beautiful rings.",
  "Uranus is an ice giant with a blue-green color.",
  "Neptune is a distant and very cold ice giant."
};

float[] orbitRadius = {
  65, 95, 130, 165, 210, 255, 295, 335
};

float[] planetSize = {
  9, 14, 16, 12, 32, 27, 21, 20
};

float[] planetAngle = new float[numberOfPlanets];

float[] planetSpeed = {
  0.025, 0.018, 0.014, 0.011,
  0.006, 0.004, 0.003, 0.002
};

float[] planetX = new float[numberOfPlanets];
float[] planetY = new float[numberOfPlanets];

color[] planetColors = new color[numberOfPlanets];

int selectedPlanet = -1;


float sunX;
float sunY;
float sunSize = 55;


float playerX = 450;
float playerY = 620;

float playerSpeed = 3.2;

boolean moveUp = false;
boolean moveDown = false;
boolean moveLeft = false;
boolean moveRight = false;

int selectedObject = -1;
boolean sunSelected = false;

String statusMessage = "Explore space and discover the planets!";


int numberOfShootingStars = 4;

float[] shootingX = new float[numberOfShootingStars];
float[] shootingY = new float[numberOfShootingStars];
float[] shootingSpeed = new float[numberOfShootingStars];


int galaxyTheme = 1;



void setup() {
  size(900, 700);

  sunX = width / 2;
  sunY = height / 2;

  initializeStars();
  initializePlanets();
  initializeShootingStars();
}



void draw() {

  drawGalaxyBackground();

  updateAndDrawStars();
  drawShootingStars();

  drawOrbits();
  drawSun();

  updateAndDrawPlanets();

  updatePlayer();
  drawAstronaut();

  drawInterface();
}



void initializeStars() {

  for (int i = 0; i < numberOfStars; i++) {

    starX[i] = random(width);
    starY[i] = random(height);
    starSize[i] = random(1, 4);
  }
}



void initializePlanets() {

  planetColors[0] = color(160, 150, 140);
  planetColors[1] = color(230, 180, 100);
  planetColors[2] = color(50, 150, 255);
  planetColors[3] = color(230, 80, 50);
  planetColors[4] = color(220, 160, 110);
  planetColors[5] = color(220, 190, 130);
  planetColors[6] = color(100, 220, 220);
  planetColors[7] = color(60, 90, 255);

  for (int i = 0; i < numberOfPlanets; i++) {
    planetAngle[i] = random(TWO_PI);
  }
}



void initializeShootingStars() {

  for (int i = 0; i < numberOfShootingStars; i++) {

    shootingX[i] = random(width);
    shootingY[i] = random(height);

    shootingSpeed[i] = random(4, 8);
  }
}



void drawGalaxyBackground() {

  if (galaxyTheme == 1) {
    background(8, 5, 30);
  }
  else if (galaxyTheme == 2) {
    background(5, 25, 35);
  }
  else {
    background(35, 8, 25);
  }

  drawNebula();
}



void drawNebula() {

  noStroke();

  if (galaxyTheme == 1) {

    fill(80, 20, 130, 35);
    ellipse(200, 200, 400, 300);

    fill(20, 70, 150, 35);
    ellipse(700, 500, 450, 350);
  }

  else if (galaxyTheme == 2) {

    fill(0, 120, 130, 40);
    ellipse(200, 200, 400, 300);

    fill(20, 100, 100, 40);
    ellipse(700, 500, 450, 350);
  }

  else {

    fill(150, 20, 80, 40);
    ellipse(200, 200, 400, 300);

    fill(130, 30, 50, 40);
    ellipse(700, 500, 450, 350);
  }
}



void updateAndDrawStars() {

  for (int i = 0; i < numberOfStars; i++) {

    starY[i] += 0.2;

    if (starY[i] > height) {
      starY[i] = 0;
      starX[i] = random(width);
    }

    noStroke();
    fill(255);

    ellipse(
      starX[i],
      starY[i],
      starSize[i],
      starSize[i]
    );
  }
}



void drawOrbits() {

  noFill();
  strokeWeight(1);

  if (galaxyTheme == 1) {
    stroke(130, 100, 200, 90);
  }
  else if (galaxyTheme == 2) {
    stroke(80, 200, 200, 90);
  }
  else {
    stroke(220, 100, 150, 90);
  }

  for (int i = 0; i < numberOfPlanets; i++) {

    ellipse(
      sunX,
      sunY,
      orbitRadius[i] * 2,
      orbitRadius[i] * 2
    );
  }

  noStroke();
}



void drawSun() {

  noStroke();

  fill(255, 120, 20, 35);
  ellipse(sunX, sunY, sunSize * 2.5, sunSize * 2.5);

  fill(255, 160, 20, 65);
  ellipse(sunX, sunY, sunSize * 1.8, sunSize * 1.8);

  fill(255, 190, 40);
  ellipse(sunX, sunY, sunSize, sunSize);

  fill(255, 230, 120);
  ellipse(sunX, sunY, sunSize * 0.65, sunSize * 0.65);

  if (sunSelected) {

    noFill();
    stroke(255);
    strokeWeight(2);

    ellipse(
      sunX,
      sunY,
      sunSize + 15,
      sunSize + 15
    );

    noStroke();
  }
}



void updateAndDrawPlanets() {

  for (int i = 0; i < numberOfPlanets; i++) {

    planetAngle[i] += planetSpeed[i];

    planetX[i] = sunX +
      cos(planetAngle[i]) * orbitRadius[i];

    planetY[i] = sunY +
      sin(planetAngle[i]) * orbitRadius[i];

    
    float distanceToPlayer = dist(
      playerX, playerY,
      planetX[i], planetY[i]
    );

    boolean nearby = distanceToPlayer < 85;

    
    noStroke();
    fill(planetColors[i], 45);

    ellipse(
      planetX[i],
      planetY[i],
      planetSize[i] * 2.5,
      planetSize[i] * 2.5
    );

   
    if (i == 5) {

      noFill();
      stroke(220, 200, 150);
      strokeWeight(3);

      ellipse(
        planetX[i],
        planetY[i],
        planetSize[i] * 2.2,
        planetSize[i] * 1.1
      );

      noStroke();
    }

    
    fill(planetColors[i]);

    ellipse(
      planetX[i],
      planetY[i],
      planetSize[i],
      planetSize[i]
    );


    if (nearby || selectedPlanet == i) {

      noFill();
      stroke(255);
      strokeWeight(2);

      ellipse(
        planetX[i],
        planetY[i],
        planetSize[i] + 12,
        planetSize[i] + 12
      );

      noStroke();
    }
  }
}



void updatePlayer() {

  float dx = 0;
  float dy = 0;

  if (moveUp) {
    dy -= 1;
  }

  if (moveDown) {
    dy += 1;
  }

  if (moveLeft) {
    dx -= 1;
  }

  if (moveRight) {
    dx += 1;
  }

  
  float movementLength = sqrt(dx * dx + dy * dy);

  if (movementLength > 0) {

    dx = dx / movementLength;
    dy = dy / movementLength;

    playerX += dx * playerSpeed;
    playerY += dy * playerSpeed;
  }

  
  playerX = constrain(playerX, 20, width - 20);
  playerY = constrain(playerY, 20, height - 20);
}



void drawAstronaut() {

  pushMatrix();

  translate(playerX, playerY);

  
  noStroke();
  fill(110, 130, 160);
  rect(-15, -2, 9, 22, 4);

  
  stroke(210);
  strokeWeight(4);

  line(-5, 12, -8, 22);
  line(5, 12, 8, 22);


  line(-7, 0, -16, 7);
  line(7, 0, 16, 7);

  
  noStroke();
  fill(230);
  rect(0, 4, 20, 23, 6);

  
  fill(60, 170, 255);
  rect(0, 3, 8, 10, 2);

  
  fill(240);
  ellipse(0, -11, 27, 27);

  
  fill(20, 45, 85);
  ellipse(0, -11, 19, 18);

  
  fill(100, 210, 255);
  ellipse(-5, -15, 5, 4);

  popMatrix();

  
  fill(255);
  textAlign(CENTER);
  textSize(11);

  text("YOU", playerX, playerY + 35);

  textAlign(LEFT);
}



void drawShootingStars() {

  for (int i = 0; i < numberOfShootingStars; i++) {

    stroke(120, 220, 255);
    strokeWeight(2);

    line(
      shootingX[i],
      shootingY[i],
      shootingX[i] - 35,
      shootingY[i] - 20
    );

    shootingX[i] += shootingSpeed[i];
    shootingY[i] += shootingSpeed[i] * 0.5;

    if (shootingX[i] > width + 50 ||
        shootingY[i] > height + 50) {

      shootingX[i] = random(-200, 0);
      shootingY[i] = random(-100, height / 2);
    }
  }

  noStroke();
}



void drawInterface() {

  fill(255);
  textSize(19);

  text("SOLAR EXPLORER", 20, 30);

  textSize(12);

  text("WASD or ARROW KEYS: Move", 20, 53);
  text("Click a nearby planet to explore it.", 20, 72);
  text("Press 1, 2, or 3 to change the theme.", 20, 91);

  
  fill(15, 10, 45, 230);
  rect(20, height - 125, 440, 105, 12);

  fill(255);
  textSize(14);

  if (sunSelected) {

    textSize(19);
    text("THE SUN", 35, height - 92);

    textSize(12);
    text(
      "The star at the center of our solar system.",
      35, height - 65
    );
  }

  else if (selectedPlanet >= 0) {

    textSize(19);

    text(
      planetNames[selectedPlanet],
      35, height - 92
    );

    textSize(12);

    text(
      planetInfo[selectedPlanet],
      35, height - 65
    );
  }

  else {

    text("MISSION STATUS", 35, height - 92);

    textSize(12);
    text(statusMessage, 35, height - 65);
  }

  textSize(11);
  fill(180);

  text(
    "Player position: " +
    int(playerX) + ", " + int(playerY),
    20, height - 8
  );
}



void mousePressed() {

 
  float sunDistance = dist(
    mouseX, mouseY,
    sunX, sunY
  );

  if (sunDistance < sunSize / 2 + 10) {

    float playerDistance = dist(
      playerX, playerY,
      sunX, sunY
    );

    if (playerDistance < 100) {

      sunSelected = true;
      selectedPlanet = -1;

      statusMessage = "You are exploring the Sun.";
    }
    else {

      statusMessage = "Move closer to the Sun first.";
    }

    return;
  }

  
  for (int i = 0; i < numberOfPlanets; i++) {

    float clickDistance = dist(
      mouseX, mouseY,
      planetX[i], planetY[i]
    );

    if (clickDistance < planetSize[i] / 2 + 12) {

      float playerDistance = dist(
        playerX, playerY,
        planetX[i], planetY[i]
      );

      if (playerDistance < 85) {

        selectedPlanet = i;
        sunSelected = false;

        statusMessage = "Planet discovered: " + planetNames[i];
      }
      else {

        statusMessage = "Travel closer to " +
          planetNames[i] + " to explore it.";
      }

      return;
    }
  }

  
  selectedPlanet = -1;
  sunSelected = false;

  statusMessage = "Continue exploring space!";
}



void keyPressed() {

  
  if (key == 'w' || key == 'W') {
    moveUp = true;
  }

  if (key == 's' || key == 'S') {
    moveDown = true;
  }

  if (key == 'a' || key == 'A') {
    moveLeft = true;
  }

  if (key == 'd' || key == 'D') {
    moveRight = true;
  }


  if (key == CODED) {

    if (keyCode == UP) {
      moveUp = true;
    }

    if (keyCode == DOWN) {
      moveDown = true;
    }

    if (keyCode == LEFT) {
      moveLeft = true;
    }

    if (keyCode == RIGHT) {
      moveRight = true;
    }
  }

  // Galaxy themes
  if (key == '1') {
    galaxyTheme = 1;
  }

  else if (key == '2') {
    galaxyTheme = 2;
  }

  else if (key == '3') {
    galaxyTheme = 3;
  }
}



void keyReleased() {

  if (key == 'w' || key == 'W') {
    moveUp = false;
  }

  if (key == 's' || key == 'S') {
    moveDown = false;
  }

  if (key == 'a' || key == 'A') {
    moveLeft = false;
  }

  if (key == 'd' || key == 'D') {
    moveRight = false;
  }

  if (key == CODED) {

    if (keyCode == UP) {
      moveUp = false;
    }

    if (keyCode == DOWN) {
      moveDown = false;
    }

    if (keyCode == LEFT) {
      moveLeft = false;
    }

    if (keyCode == RIGHT) {
      moveRight = false;
    }
  }
}
