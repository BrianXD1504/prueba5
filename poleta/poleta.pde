ArrayList<Ball> balls;


void setup() {
size(600, 400);
balls = new ArrayList<Ball>();
// Empieza con una pelota de ejemplo
balls.add(new Ball(width/2, height/2, 30));
}


void draw() {
background(220);
for (Ball b : balls) {
b.update();
b.display();
}
fill(0);
text("Click para agregar una pelota holi", 10, height - 10);
}


void mousePressed() {
balls.add(new Ball(mouseX, mouseY, int(random(15,40))));
}
class Ball {
float x, y;
float vx, vy;
float r;
color c;


Ball(float x_, float y_, float r_) {
x = x_;
y = y_;
r = r_;
vx = random(-3, 3);
vy = random(-2, 2);
c = color(random(50,255), random(50,255), random(50,255));
}


void update() {
x += vx;
y += vy;
vy += 0.1; // gravedad


if (x - r < 0 || x + r > width) {
vx *= -1;
}


if (y + r > height) {
y = height - r;
vy *= -0.8;
if (abs(vy) < 0.5) vy = 0;
}
}


void display() {
noStroke();
fill(c);
ellipse(x, y, r*2, r*2);
}
}
