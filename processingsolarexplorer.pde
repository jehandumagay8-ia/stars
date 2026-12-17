int numberOfStars = 200;
int numberOfPlanets = 8;
int numberOfShootingStars = 4;

float[] starX = new float[numberOfStars];
float[] starY = new float[numberOfStars];
float[] starSize = new float[numberOfStars];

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

float[] orbitRadius = {65, 95, 130, 165, 210, 255, 295, 335};
float[] planetSize = {9, 14, 16, 12, 32, 27, 21, 20};
float[] planetSpeed = {0.025, 0.018, 0.014, 0.011, 0.006, 0.004, 0.003, 0.002};

float[] planetAngle = new float[numberOfPlanets];
float[] planetX = new float[numberOfPlanets];
float[] planetY = new float[numberOfPlanets];

color[] planetColors = {
color(160,150,140), color(230,180,100),
color(50,150,255), color(230,80,50),
color(220,160,110), color(220,190,130),
color(100,220,220), color(60,90,255)
};

float[] shootingX = new float[numberOfShootingStars];
float[] shootingY = new float[numberOfShootingStars];
float[] shootingSpeed = new float[numberOfShootingStars];

float sunX, sunY;
float sunSize = 55;

float playerX = 450, playerY = 620;
float playerSpeed = 3.2;

boolean moveUp, moveDown, moveLeft, moveRight;
boolean sunSelected = false;

int selectedPlanet = -1;
int galaxyTheme = 1;

String statusMessage = "Explore space and discover the planets!";


// SETUP
void setup() {
size(900, 700);

sunX = width / 2;
sunY = height / 2;

for (int i = 0; i < numberOfStars; i++) {
starX[i] = random(width);
starY[i] = random(height);
starSize[i] = random(1, 4);
}

for (int i = 0; i < numberOfPlanets; i++) {
planetAngle[i] = random(TWO_PI);
}

for (int i = 0; i < numberOfShootingStars; i++) {
shootingX[i] = random(width);
shootingY[i] = random(height);
shootingSpeed[i] = random(4, 8);
}
}


// MAIN DRAW
void draw() {
drawBackground();
drawStars();
drawShootingStars();
drawOrbits();
drawSun();
drawPlanets();
updatePlayer();
drawAstronaut();
drawInterface();
}


// BACKGROUND AND THEMES
void drawBackground() {
if (galaxyTheme == 1) background(8, 5, 30);
else if (galaxyTheme == 2) background(5, 25, 35);
else background(35, 8, 25);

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


// STARS
void drawStars() {
for (int i = 0; i < numberOfStars; i++) {
starY[i] += 0.2;

if (starY[i] > height) {
starY[i] = 0;
starX[i] = random(width);
}

noStroke();
fill(255);
ellipse(starX[i], starY[i], starSize[i], starSize[i]);
}
}


// SHOOTING STARS
void drawShootingStars() {
for (int i = 0; i < numberOfShootingStars; i++) {
stroke(120, 220, 255);
strokeWeight(2);
line(shootingX[i], shootingY[i],
shootingX[i] - 35, shootingY[i] - 20);

shootingX[i] += shootingSpeed[i];
shootingY[i] += shootingSpeed[i] * 0.5;

if (shootingX[i] > width + 50 || shootingY[i] > height + 50) {
shootingX[i] = random(-200, 0);
shootingY[i] = random(-100, height / 2);
}
}
noStroke();
}


// ORBITS
void drawOrbits() {
noFill();
strokeWeight(1);

if (galaxyTheme == 1) stroke(130, 100, 200, 90);
else if (galaxyTheme == 2) stroke(80, 200, 200, 90);
else stroke(220, 100, 150, 90);

for (int i = 0; i < numberOfPlanets; i++) {
ellipse(sunX, sunY, orbitRadius[i] * 2, orbitRadius[i] * 2);
}
noStroke();
}


// SUN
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
ellipse(sunX, sunY, sunSize + 15, sunSize + 15);
noStroke();
}
}


// PLANETS
void drawPlanets() {
for (int i = 0; i < numberOfPlanets; i++) {
planetAngle[i] += planetSpeed[i];

planetX[i] = sunX + cos(planetAngle[i]) * orbitRadius[i];
planetY[i] = sunY + sin(planetAngle[i]) * orbitRadius[i];

boolean nearby = dist(playerX, playerY, planetX[i], planetY[i]) < 85;

// Planet glow
noStroke();
fill(planetColors[i], 45);
ellipse(planetX[i], planetY[i],
planetSize[i] * 2.5, planetSize[i] * 2.5);

// Saturn rings
if (i == 5) {
noFill();
stroke(220, 200, 150);
strokeWeight(3);
ellipse(planetX[i], planetY[i],
planetSize[i] * 2.2, planetSize[i] * 1.1);
}

// Planet body
noStroke();
fill(planetColors[i]);
ellipse(planetX[i], planetY[i], planetSize[i], planetSize[i]);

// Highlight
if (nearby || selectedPlanet == i) {
noFill();
stroke(255);
strokeWeight(2);
ellipse(planetX[i], planetY[i],
planetSize[i] + 12, planetSize[i] + 12);
}
}
noStroke();
}


// ASTRONAUT MOVEMENT
void updatePlayer() {
float dx = 0, dy = 0;

if (moveUp) dy--;
if (moveDown) dy++;
if (moveLeft) dx--;
if (moveRight) dx++;

float movementLength = sqrt(dx * dx + dy * dy);

if (movementLength > 0) {
playerX += dx / movementLength * playerSpeed;
playerY += dy / movementLength * playerSpeed;
}

playerX = constrain(playerX, 20, width - 20);
playerY = constrain(playerY, 20, height - 20);
}


// ASTRONAUT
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


// INFORMATION PANEL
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

if (sunSelected) {
textSize(19);
text("THE SUN", 35, height - 92);
textSize(12);
text("The star at the center of our solar system.",
35, height - 65);
}
else if (selectedPlanet >= 0) {
textSize(19);
text(planetNames[selectedPlanet], 35, height - 92);
textSize(12);
text(planetInfo[selectedPlanet], 35, height - 65);
}
else {
textSize(14);
text("MISSION STATUS", 35, height - 92);
textSize(12);
text(statusMessage, 35, height - 65);
}

fill(180);
textSize(11);
text("Player position: " + int(playerX) + ", " + int(playerY),
20, height - 8);
}


// MOUSE INPUT
void mousePressed() {
float d = dist(mouseX, mouseY, sunX, sunY);

if (d < sunSize / 2 + 10) {
if (dist(playerX, playerY, sunX, sunY) < 100) {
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
d = dist(mouseX, mouseY, planetX[i], planetY[i]);

if (d < planetSize[i] / 2 + 12) {
if (dist(playerX, playerY, planetX[i], planetY[i]) < 85) {
selectedPlanet = i;
sunSelected = false;
statusMessage = "Planet discovered: " + planetNames[i];
}
else {
statusMessage = "Travel closer to " + planetNames[i] + " to explore it.";
}
return;
}
}

selectedPlanet = -1;
sunSelected = false;
statusMessage = "Continue exploring space!";
}


// KEYBOARD INPUT
void keyPressed() {
if (key == 'w' || key == 'W' || (key == CODED && keyCode == UP))
moveUp = true;

if (key == 's' || key == 'S' || (key == CODED && keyCode == DOWN))
moveDown = true;

if (key == 'a' || key == 'A' || (key == CODED && keyCode == LEFT))
moveLeft = true;

if (key == 'd' || key == 'D' || (key == CODED && keyCode == RIGHT))
moveRight = true;

if (key >= '1' && key <= '3')
galaxyTheme = key - '0';
}


// RELEASE KEY
void keyReleased() {
if (key == 'w' || key == 'W' || (key == CODED && keyCode == UP))
moveUp = false;

if (key == 's' || key == 'S' || (key == CODED && keyCode == DOWN))
moveDown = false;

if (key == 'a' || key == 'A' || (key == CODED && keyCode == LEFT))
moveLeft = false;

if (key == 'd' || key == 'D' || (key == CODED && keyCode == RIGHT))
moveRight = false;
}

  


 






  
    
  




