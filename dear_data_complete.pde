Table table;
ArrayList<Planet> planets = new Arraylist<Planet>();

void setup(){
size(800,800);
table = loadTable("mood.csv", "header");

for(int i = 0; i < table.getRowCount(); i++){
TableRow row = table.getRow(i);

float hour = parseHour(row.getString("hour"));
float mood = row.getFloat("mood");
float water = row.getFloat("water");
String actitvty= row.getString("activity");

planets.add(new Planet(hour, mood, water, activity,i));
}
println("loaded" + planets.size() + "data items");
}
void draw(){
background(10,10,30);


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
text("size = water | colour + speed = mood", 20, 40);


  
