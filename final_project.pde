int bulletX=0;
int bulletY=-100;
int speedofbullet=25;
float starX=random(0,333);    float starX2=random(333,666);     float starX3=random(666,980);
float starY=35;               float starY2=35;                  float starY3=35;
float starSpeed=random(1,5);  float starSpeed2=random(1,5);     float starSpeed3=random(1,5);
float starAngle=0;            float starAngle2=0;               float starAngle3=0;
float EnemyX =random(0,1000); float EnemyY=-100;                float EnemySpeed=2;  
int score = 0;
void setup() {
  size(1000, 800);
}
void draw() {
  background(0);
  drawplane();
  drawbullet();
  drawstar();
  drawstar2();
  drawstar3();
  drawEnemy();
  for(int x =50;x <1000;x =x +50)
  {strokeWeight(5);
  noStroke();
  fill(100, 0, 0);;
  circle(x,20,10);}
  fill(255);
  textSize(26);
  text(score,40,60);
}
void drawplane(){
   int planeY=mouseY;
   int planeX=mouseX;
   if(planeY<400){planeY=400;}
   fill(0, 255, 255);
   noStroke();
   triangle(planeX, planeY-40, planeX-20, planeY+100, planeX+20, planeY+100);//middle
   triangle(planeX-20, planeY+50, planeX-20, planeY+100, planeX-70, planeY+100);//left
   triangle(planeX+20, planeY+50, planeX+20, planeY+100, planeX+70, planeY+100);//right
   println("X: " + mouseX + " Y: " + mouseY);
}
void drawbullet(){
stroke(255, 255, 0);
    strokeWeight(5);
  line(bulletX,bulletY,bulletX,bulletY-10);
  bulletY=bulletY-speedofbullet;
  if(mousePressed){
    bulletX=mouseX;
    bulletY=max(400,mouseY);} 
  }
void drawstar(){push();
translate(starX,starY);
rotate(starAngle);
translate(-starX, -starY);
fill(255);
stroke(255, 255, 255);
rectMode(CENTER);
rect(starX,starY, 6, 6);//middle rect
triangle(starX-3, starY-3, starX+3, starY-3, starX, starY-12);//top tip
triangle(starX-3, starY+3, starX+3, starY+3, starX, starY+12);//bottom tip
triangle(starX-3, starY-3, starX-3, starY+3, starX-12, starY);//left tip
triangle(starX+3, starY-3,starX+3, starY+3, starX+12, starY);//right tip
starY=starY+starSpeed;if(starY>800){starY=-20;starX=random(0,333);}
starAngle=starAngle+0.015;
pop();
}
void drawstar2(){
push();
translate(starX2,starY2);
rotate(starAngle2);
translate(-starX2, -starY2);
fill(255);
stroke(255, 255, 255);
rectMode(CENTER);
rect(starX2,starY2, 6, 6);//middle rect
triangle(starX2-3, starY2-3, starX2+3, starY2-3, starX2, starY2-12);//top tip
triangle(starX2-3, starY2+3, starX2+3, starY2+3, starX2, starY2+12);//bottom tip
triangle(starX2-3, starY2-3, starX2-3, starY2+3, starX2-12, starY2);//left tip
triangle(starX2+3, starY2-3,starX2+3, starY2+3, starX2+12, starY2);//right tip
starY2=starY2+starSpeed2;if(starY2>800){starY2=-20;starX2=random(333,666);}
starAngle2=starAngle2+0.015;
pop();
}
void drawstar3(){
  push();
  translate(starX3,starY3);
  rotate(starAngle3);
  translate(-starX3, -starY3);
  fill(255);
  stroke(255, 255, 255);
  rectMode(CENTER);
rect(starX3,starY3, 6, 6);//middle rect
triangle(starX3-3, starY3-3, starX3+3, starY3-3, starX3, starY3-12);//top tip
triangle(starX3-3, starY3+3, starX3+3, starY3+3, starX3, starY3+12);//bottom tip
triangle(starX3-3, starY3-3, starX3-3, starY3+3, starX3-12, starY3);//left tip
triangle(starX3+3, starY3-3,starX3+3, starY3+3, starX3+12, starY3);//right tip
starY3=starY3+starSpeed3;if(starY3>800){starY3=-20;starX3=random(666,1000);}
starAngle3=starAngle3+0.02;
  pop();
}
void drawEnemy() {
  fill(255, 0, 0);
  stroke(255, 0, 0);
  strokeWeight(6);
  ellipse(EnemyX,EnemyY, 55, 40);
  fill(64, 64, 64);
  strokeWeight(3);
  ellipse(EnemyX,EnemyY, 50, 35);
  fill(255);
  ellipse(EnemyX,EnemyY, 10,10);
  EnemyY=EnemyY+EnemySpeed;
  if(EnemyY>800){EnemyY=-100;EnemyX=random(0,950);}
  if(bulletX>EnemyX-27.5 && bulletX<EnemyX+27.5 && bulletY>EnemyY-20 && bulletY<EnemyY+20){score=score+1;
     EnemyY=-100;EnemyX=random(0,950);}
  if(score>5){EnemySpeed=3.5;}
  if(score>10){EnemySpeed=4.5;}
  if(score>15){EnemySpeed=6;}
  if(score>20){EnemySpeed=7.5;}
  if(score>25){EnemySpeed=9;}
}
