Table table;
ArrayList<Planet> planets = new ArrayList<Planet>();

void setup(){
size(800,800);
table = loadTable("mood.csv", "header");

for(int i = 0; i < table.getRowCount(); i++){
TableRow row = table.getRow(i);

float hour = parseHour(row.getString("hour"));
float mood = row.getFloat("mood");
float water = row.getFloat("water");
String activity = row.getString("activity");

planets.add(new Planet(hour, mood, water, activity,i));
}
println("loaded" + planets.size() + "data items");
}
void draw(){
background(10,10,30);
planetInfo();

translate(width/2,height/2);


noStroke();
fill(255,220,90);
ellipse(0,0,40,40);


for(Planet p : planets){
p.move();
p.display();
}
}


void planetInfo(){
fill(255);
textAlign(LEFT,TOP);
textSize(13);
text("distance from sun = time of day",20,20);
text("size + colour = water | colour + speed = mood", 20, 40);
text("hover a planet to see the activity",20,60);
text("data item: " + planets.size(), 20, 80);
}

float parseHour(String text){
text = text.trim().toLowerCase();
boolean isPm = text.endsWith("pm");
float hour = float(text.replace("am", "").replace("pm",""));

if(isPm && hour < 12) hour = hour + 12;
if(!isPm && hour == 12) hour = 0;
return hour;
}




class Planet { // the data
float hour;
float mood;
float water;
String activity;



float orbitRadius; // how it looks and moves
float size;
float speed;
float angle;
color colour;

// constructor runs once of each new planet
Planet(float hour, float mood, float water, String activity, int index){
this.hour = hour;
this.mood = mood;
this.water = water;
this.activity = activity;


orbitRadius = map(hour,0,24,60,380);
size = map(water,0,3,8,30);
speed = map(mood,0,10,0.002,0.02);
colour = lerpColor(color(120,0,0),color(40,120,255),water/2.0);

angle = index * 1.3;


}

void move(){
angle = angle + speed;

}


void display(){
float x = cos(angle) * orbitRadius;
float y = sin(angle) * orbitRadius;


noFill();
stroke(255,30);
ellipse(0,0, orbitRadius * 2, orbitRadius * 2);


noStroke();
fill(colour);
ellipse(x,y,size,size);

if(dist(mouseX,mouseY,x+width/2, y+height/2) < size/2){
fill(255);
textAlign(CENTER,CENTER);
textSize(12);
text(activity + "(mood"+ int(mood) + ")",x,y-size);
}
}
}








  
 



  
