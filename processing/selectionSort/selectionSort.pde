import java.util.Arrays;

float[] numbers = new float[100];
 int minIdx = 0;
int count = 0;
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
  if(count < numbers.length - 1){
  float min = 100;
   
  for(int i = count; i < numbers.length; i++){
    if (numbers[i] < min){
        min = numbers[i];
        minIdx = i;
    }
     
  }
 float temp = numbers[minIdx];
   numbers[minIdx] = numbers[count];
   numbers[count] = temp;
  count++;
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
