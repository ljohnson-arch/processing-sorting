import java.util.Arrays;

float[] numbers = new float[100];

void setup() {
  size(600, 400);
  frameRate(4);
  
  for (int i = 0; i < numbers.length; i++) {
    numbers[i] = (float)Math.random();
  }
  
  // print(Arrays.toString(numbers));
}

void draw() {
  drawBars();
  
  // sorting algorithm here (just one step)
 
  for(int i = 0; i < numbers.length - 1; i++){
    if (numbers[i] > numbers[i + 1]){
      float temp = numbers[i];
       numbers[i] = numbers[i + 1];
      numbers[i + 1] = temp;
     
    }
  }
  
}

void drawBars() {
  background(200);
  fill(40);
  for (int i = 0; i < numbers.length; i++) {
    float spacing = (float)width / numbers.length; 
    rect(i * spacing, height, spacing, -numbers[i] * height);
  }
}
