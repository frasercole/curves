
import java.util.Map;
import themidibus.*; //Import the library
import javax.sound.midi.MidiMessage; //Import the MidiMessage classes http://java.sun.com/j2se/1.5.0/docs/api/javax/sound/midi/MidiMessage.html
import javax.sound.midi.SysexMessage;
import javax.sound.midi.ShortMessage;
 
import ddf.minim.analysis.*;
import ddf.minim.*;
AudioPlayer player;

Minim minim;
//AudioPlayer jingle;
AudioInput input;
FFT fft;
int[][] colo=new int[300][3];
//AudioIn in;


MidiBus myBus; // The MidiBus
MidiMessage myMidiMessage; //The MidiMessage;
int contoller_1 = 1;
int contoller_2 = 2;
int contoller_3 = 3;
int contoller_4 = 4;
int contoller_5 = 5;
int contoller_6 = 6;
int contoller_7 = 7;
int contoller_8 = 8;
int contoller_9 = 9;
int contoller_10 = 10;
int contoller_11 = 11;
int contoller_12 = 12;
int contoller_18 = 12;
//int contoller_10 = 10;
int contoller_19 = 19;
int ctlchannel = 0;

int thiswidth = 500;
int thisheight = 500;

/*int left_x = int(thiswidth * -0.5);
  int right_x = int(thiswidth * 1.5);
  int top_y = int(thisheight * -0.5);
  int bottom_y = int(thisheight * 1.5); 
  */
int left_x = int(thiswidth * -0.6);
  int right_x = int(thiswidth * 1.6);
  int top_y = int(thisheight * -0.6);
  int bottom_y = int(thisheight * 1.6); 

  int startingx = 0;
  int startingy = 0;
  
  int turnon = 0;
  
  int lod = 4;
  float falloff = -0.01;
  float falloff_step = 0.005;
  float step_multiplier = 19.0;
 float modded_step_multiplier = 10.0;
 
  int thisbackground = 0;
  int thiscolor = 0;
  
  int counter = 0;
    int padding = -1;
  float strokeweight = 0.6;
  float viz_strokeweight = 1.0;
  int alphamin = 90;
  int alphamax = 120;
  
  int loops = 1000; //how many curves
  
  int looplimit = 1000;
  int addloops = 0;
  int startwithloops = 10000;
  boolean savemovie = false;
  String name = "curves8";
  int frames = 40000;
  int framecount = 0;
  
  float resolution = (thiswidth * .01); 
  int num_columns = int((right_x - left_x) / resolution);
  int num_rows = int((bottom_y - top_y) / resolution);
  
  int num_steps = 500; //how long the curves
  int stepslimit = 50;
  int addsteps = 0;
  int startwithsteps = 500;
  int bgfactor;
  
  int bright = 80;
  
  
  float[][] grid =  new float[num_columns][num_rows];
  int[][] points = new int[loops][2];
  int[][] colorset = new int[loops][4];
  
  float default_angle = PI * 0.25;
  int[][] colors = new int[8][3];
//int[][] colors = {{10,20,30},{30,40,50},{50,60,70},{70,80,90},{900,100,110},{110,120,130},{130,140,150},{150,160,170}};
//int[][] colors = {{232,231,215},{250,137,15},{30,40,50},{50,60,70},{70,80,90},{900,100,110},{110,120,130},{130,140,150},{150,160,170}};
int[][] backgrounds = {{232,231,215},{250,137,15},{30,40,50},{50,60,70},{70,80,90},{900,100,110},{110,120,130},{130,140,150},{150,160,170}};
  int ctl_red = 256;
  int ctl_green = 256;
  int ctl_blue = 256;
PImage myImage;


void setup() {
  
  setcolors(0);
  
  println(ctl_red);
  
  background(232,231,215);
  //getBackground(0);
  //getPoints();
  println("Getting colors using " + loops + " loops");
  getColors();

  
  
  
  println("num_columns: " + num_columns + " and num_rows: " + num_rows);
  
  
  int width = thiswidth;
  int height = thisheight;
  frameRate(190);

  size(500, 500);
//size(1024, 400);
//  fullScreen();


    myImage = loadImage("fraser.jpg");
    image(myImage,0,0);
    myImage.loadPixels();
  
  //MINIM
  minim = new Minim(this);
  
   player = minim.loadFile("L.O.U.-Matchring24.mp3", 1024);
  player.loop();
  
  
  //input = minim.getLineIn();
  //input = groove.output;
  //fft = new FFT(input.bufferSize(), input.sampleRate());
   
//    fft = groove;

  
  //set up MidiBus
  MidiBus.list(); // List all available Midi devices on STDOUT. This will show each device's index and name.
  // conditional setups based on what's plugged in
  String[] inputs = MidiBus.availableInputs();
  println("available inputs: " + MidiBus.availableInputs().length);
  boolean uc_found = false;
  for (int n = 0; n < MidiBus.availableInputs().length; n++){
    if (inputs[n].indexOf("Port 1") > -1){
     uc_found = true;
    } 
  }
  if (uc_found == true) {
      myBus = new MidiBus(this, "Port 1", "IAC Bus 2"); // For controller changes
      println("Port 1 found, using UC");
      contoller_1 = 26;
      contoller_2 = 27;
      contoller_3 = 28; //do not use
      contoller_4 = 29;
      contoller_5 = 30;
      contoller_6 = 43;
      contoller_7 = 44;
      contoller_8 = 45;
      contoller_9 = 57;
      contoller_10 = 58;
      contoller_11 = 59;
      contoller_12 = 60;
      contoller_18 = 46;
      contoller_19 = 19;
  } else {
      myBus = new MidiBus(this, "MPK Mini Mk II", "IAC Bus 2"); // For controller changes
      println("Using MPK Mini Mk II");
      // uses default controller values set above
  }
  
  
  
  

    // println ("col-length: " + grid[].length);

  
//    column=0; column < num_columns; column++) {
//    for (row = 0; row < num_rows; row++) {
//        grid[column][row] = default_angle;
//    }
//}
//draw_curve();

}

void draw() {
  
  setcolors(0);
  //getColors(); 
  
  
  if (addloops > 0) {
      looplimit = loops;
    } else {
      looplimit = loops;
    }
    getPoints();
    if (addsteps == 0) {
      stepslimit = startwithsteps;
    } else {
      //stepslimit = num_steps;
    }
    //println("looplimit= " + looplimit);
    
   
    //image(myImage,0,0);
    //getColor();

    buildGrid();
    
    boolean refresh = true;
   // println ((random(127))/bgfactor/2);
    if ((random(127))/bgfactor > .999999) {
         getBackground(0);
    } else {
     //don't refresh the background. 
    }
    
      
      
      for (counter=0; counter < looplimit; counter++) {
          draw_curve(counter);
          //println (counter);
      }
     
    //image(myImage,0,0);
    //println ("frame: " + framecount);
 
 
    
     
     
    if (framecount >= (frames-1)) {
         noLoop();
      }
    if (addloops > 0  && (loops + addloops) <= looplimit) {
       //loops = loops + addloops; 
      startwithloops = looplimit;
    }
    if (addsteps > 0  && (stepslimit + addsteps) <= num_steps) {
       //stepslimit = stepslimit + addsteps; 
       //startwithsteps = stepslimit;
    }
    
    //MINIM SOUND VISUALIZER
          strokeWeight(viz_strokeweight);
          stroke(0);
          
          
            for(int i = 0; i < player.bufferSize() - 1; i++)
            {
              float x1 = map( i, 0, player.bufferSize(), 0, width );
              float x2 = map( i+1, 0, player.bufferSize(), 0, width );
  strokeWeight(viz_strokeweight * (player.left.level()) *20);
              line( x1, thisheight *.4 + player.left.get(i)*50, x2, thisheight *.4 + player.left.get(i+1)*50 );
              line( x1, thisheight *.6 + player.right.get(i)*50, x2, thisheight *.6 + player.right.get(i+1)*50 );
            }
            
            // draw a line to show where in the song playback is currently located
            float posx = map(player.position(), 0, player.length(), 0, width);
            stroke(0,200,0);
            line(posx, 0, posx, height);
  
  rect( 0, 0, player.left.level()*width, 100 );
  rect( 0, 100, player.right.level()*width, 100 );
  
  //modded_step_multiplier = step_multiplier * (player.left.level()*10);
  
  modded_step_multiplier = step_multiplier;
          //fft.forward(input.mix);
          
          //float high = 0;
          //int spot = 0;
          
         // for (int i=0; i< fft.specSize(); i++)
         // {
          //   ellipse (i, 200, 7, fft.getBand(i) * 100);
          //   println(fft.getBand(i));
          // if (fft.getBand(i) > high) {
          //   spot = i;
          // }
        //  }
       //   ellipse (spot, 200, 7, high * 10);
       
     //END MINIM
    
    
    
    framecount++;
    if (savemovie) {
       saveFrame(name + "/curves-####.png");
    }
}

void getPoints() {
  for (int idx = 0; idx < loops; idx++) {
     points[idx][0] = int(random(thiswidth));
     points[idx][1] = int(random(thisheight));
     }
  

  
  /*
fill(0, 408, 612);
textSize(128);
text("word", 1, 1, 500); 

    myImage.loadPixels();
  int idx = 0;   
  for (int row = 0; row < 500; row++) {
    for (int col = 0; col < 500; col++) {
       float b = brightness((col)+(row)*80);
 //      println (row + ", " + col + ": " + b);
        if (idx == int(loops) -1) {
         break;
       } else {
         if(b > 100) {
           points[idx][0] = col*loops;
           points[idx][1] = row*loops;
           
           //println (points[idx][0] + ", " + points[idx][1]);
           //println ("MOUSE: " + mouseX+ ", " + mouseY);
          }
          idx++;
       }


     }  
  }
     */
     
     
     /*
         float b = 1.0;
         b = brightness((x - left_x)/60+((y - top_y)/80)*num_columns);
         turnon = (b > mouseX ? 0 : 1);
    
        if (turnon == 1) {
          stroke(256,0,0);
        } 
        */
}

void draw_curve(int index) {
    // starting point
    int x = points[index][0];
    int y = points[index][1];
/*    //println (x + " , " + y);
//int x = int(random(thiswidth));
//int y = int(random(thisheight));
// int x = startingx;
//int y = startingy;
x =  x + (thiswidth & x);
y =  y + (thisheight & y);
println (x + " , " + y);
startingx = x;
startingy = y;*/


getColor();
//stroke(100,60,70);

////////////STROKE WEIGHT
strokeWeight(strokeweight);

noFill();
float step_length = (modded_step_multiplier/1000) * width;
beginShape();


for (int n=0; n < num_steps; n++) {
  

         
    curveVertex(x, y);
    int x_offset = x - left_x;
    int y_offset = y - top_y;
    int column_index = int(x_offset / resolution);
    int row_index = int(y_offset / resolution);
    
    
    
    // NOTE: normally you want to check the bounds here
    if(column_index > 0 && column_index < num_columns && row_index > 0 && row_index < num_rows) {
      float grid_angle = grid[column_index][row_index];
      boolean check = checkProximity(column_index,row_index);
      if (!check) {
        break;
      }
      grid[column_index][row_index] = -1.0;
      float x_step = step_length * cos(grid_angle)/.3;
      float y_step = step_length * sin(grid_angle)/.3;
      x = int(x + x_step);
      y = int(y + y_step);
    } else {
      //println("break!");
      break;
    }
}
endShape();
  
}

boolean checkProximity(int column_index, int row_index) {
  //int padding = 1;
  int mincol = column_index - padding;
  int maxcol = column_index + padding;
  int minrow = row_index - padding;
  int maxrow = row_index + padding;
  for (int c = mincol; c <= maxcol; c++) {
    for (int r = minrow; r <= maxrow; r++) {
       if (c < num_columns &&
           c > 0 &&
           r < num_rows &&
           r > 0 &&
           grid[c][r] < 0.0) {
          return false;
        }
    }
  }
  return true;
}

void buildGrid(){
    ////////////PERLIN NOISE DETAIL
   // noiseDetail(3,0.70);
   if(framecount == 0) {
   }
   falloff = falloff + falloff_step;
    noiseDetail(lod,falloff);
      //println("myImage has " + myImage.pixels.length + " pixels");
    for (int col = 0; col < num_columns; col++) {
     //println ("col: " + col);
     for (int row = 0; row < num_rows; row++) {
      //float angle = (row / float(num_rows)) * PI;
      //if(framecount == 0) {
         //turnon = get(10,10);
         //turnon = abs(round(brightness(col+row*num_columns)));
        // b = brightness((col/60)+(row/80)*num_columns);
        // turnon = (b > 180 ? 1 : 0);
         
        // turnon = (b > mouseX ? 0 : 1);
         //turnon = abs(b);
        // println("turnon: " + turnon);
         //if (turnon > 180) { turnon = 1; } else {turnon = 0;}
        //  println("new_turnon: " + turnon);
      // }
      float scaled_x = col * 0.005;
      float scaled_y = row * 0.005;
      // get our noise value, between 0.0 and 1.0
      float noise_val = noise(scaled_x, scaled_y);
      // translate the noise value to an angle (betwen 0 and 2 * PI)
      float angle = map(noise_val, 0.0, 1.0, 0.0, PI * 2.0);
      //float angle2 = map((-1*noise_val), 0.0, 1.0, 0.0, PI * 2.0);
      
      //if(framecount == 0 ) {
      //   if ( turnon != 0) {
           grid[col][row] = angle ;
           //println("turnon: " + turnon + "! Turning on pixel at " + col + ", " + row);
      //   } else {      
         //grid[col][row] = angle2;
      //   grid[col][row] = 0.0;
         
           //println("turnon: " + turnon + "! Not turning on pixel at " + col + ", " + row);
      //   }
       
      //println ("row: " + row);
      //println (col + ", " + row + ": " + grid[col][row]);
     }
  }  
}

void getColor() {
    //if (thiscolor < 0) { thiscolor = 0 ;}
    //if (thiscolor > (colors.length)-1) { thiscolor = colors.length-1 ;}
    //  thiscolor = int(random(0,colors.length-1));
    //  int thisalpha = int(random(alphamin,alphamax));
    //  if (thiscolor == thisbackground) {
    //      getColor();
    //  }
    //noStroke();
    int thisalpha = alphamax;
    
     //   println("Setting the color for counter " + counter);
    stroke(colorset[counter][0], colorset[counter][1], colorset[counter][2], colorset[counter][3]);
    //stroke(colors[4][0], colors[4][1], colors[4][2], thisalpha);
    //fill(colors[thiscolor][0], colors[thiscolor][1], colors[thiscolor][2]);
  }


  
void getBackground(int bg) {
    //if (thiscolor < 0) { thiscolor = 0 ;}
    //if (thiscolor > (colors.length)-1) { thiscolor = colors.length-1 ;}
    //thisbackground = int(random(0,colors.length-1));
    
    thisbackground = bg;
    
    background (backgrounds[bg][0], backgrounds[bg][1], backgrounds[bg][2]);
    //background (colors[thisbackground][0], colors[thisbackground][1], colors[thisbackground][2]);
    //background (colors[thisbackground][0], colors[thisbackground][1], colors[thisbackground][2]);
  }
  
void getColors() {
    for (int idx = 0; idx < loops; idx++) {
        int currcolor = int(random(0,colors.length-1));
        //make sure we aren't using the background color
        while (currcolor == thisbackground) { 
          currcolor = int(random(0,colors.length-1));
        } 
        //println("Setting a color for idx " + colors[currcolor][0]);
        //text(100,100,colors[currcolor][0] + ", " + colors[currcolor][1] + ", " + colors[currcolor][3]);
        textSize(50);
        //text("      ",100,100);
        //text("      ",180,180);
        //text(colors[1][0],100,100);
        //text(colors[1][1],140,140);
        //text(colors[1][2],180,180);
        colorset[idx][0] = colors[currcolor][0];
        colorset[idx][1] = colors[currcolor][1];
        colorset[idx][2] = colors[currcolor][2];
        colorset[idx][3] = int(random(alphamin,alphamax));
        
     }
     
        //println("colorset.size = " + colorset.length);
        //println("colorset[9][0] = " + colorset[9][0]);
}


void setcolors(int pallette) {
  //set pallette
  if (pallette == 0) {
    //colors = {10,20,30},{30,40,50},{50,60,70},{70,80,90},{900,100,110},{110,120,130},{130,140,150},{150,160,170};
    println ("set ctl_red " + ctl_red);
    colors[0] = new int[]{ctl_red,0,0};
    colors[1] = new int[]{0,ctl_green,0};
    colors[2] = new int[]{0,0,ctl_blue};
    colors[3] = new int[]{256,256,256};
    colors[4] = new int[]{ctl_red,0,0};
    colors[5] = new int[]{0,ctl_green,0};
    colors[6] = new int[]{0,0,ctl_blue};
    colors[3] = new int[]{256,256,256};
    text ("set pallette 0" + colors[0][1],200, 200 );
    getColors();
  } 
  if (pallette == 1) {
    //colors = {10,20,30},{30,40,50},{50,60,70},{70,80,90},{900,100,110},{110,120,130},{130,140,150},{150,160,170};
    //{{232,231,215},{250,137,15},{30,40,50},{50,60,70},{70,80,90},{900,100,110},{110,120,130},{130,140,150},{150,160,170}}
    //println ("set pallette" + pallette);
    colors[0] = new int[]{232,231,215};
    colors[1] = new int[]{250,137,15};
    colors[2] = new int[]{30,40,50};
    colors[3] = new int[]{50,60,70};
    colors[4] = new int[]{900,100,110};
    colors[5] = new int[]{110,120,130};
    colors[6] = new int[]{130,140,150};
    colors[7] = new int[]{150,160,170};
    //println ("set pallette" + pallette);
  } else if (pallette == 2) {
   // colors = {{232,231,215},{250,137,15},{30,40,50},{50,60,70},{70,80,90},{900,100,110},{110,120,130},{130,140,150},{150,160,170}};
    colors[0] = new int[]{100,0,127};
    colors[1] = new int[]{0,110,127};
    colors[2] = new int[]{100,100,127};
    colors[3] = new int[]{50,0,0};
    colors[4] = new int[]{0,50,0};
    colors[5] = new int[]{50,50,50};
    colors[6] = new int[]{90,30,127};
    colors[7] = new int[]{30,90,127}; 
    //println ("set pallette" + pallette);
  } else {
   // colors = {{232,231,215},{250,137,15},{30,40,50},{50,60,70},{70,80,90},{900,100,110},{110,120,130},{130,140,150},{150,160,170}};
    colors[0] = new int[]{100,0,127};
    colors[1] = new int[]{0,130,127};
    colors[2] = new int[]{100,100,127};
    colors[3] = new int[]{50,0,0};
    colors[4] = new int[]{0,50,0};
    colors[5] = new int[]{50,50,50};
    colors[6] = new int[]{90,30,127};
    colors[7] = new int[]{30,90,127}; 
    //println ("set pallette" + pallette);
  }
    
}



void controllerChange(int channel, int number, int value) {
  // Receive a controllerChange
  println();
  println("Controller Change:");
  println("--------");
  println("Channel:"+channel);
  println("Number:"+number);
  println("Value:"+value);

  if (channel == ctlchannel && number == contoller_1) {
    println ("falloff_step: " + falloff_step);
    float newfloat;
    newfloat = (value-64)/10.0;
    println ("Changing falloff_step to " + newfloat);
    falloff_step = newfloat;
    println ("new falloff_step: " + falloff_step);
  }
  if (channel == ctlchannel && number == contoller_2) {
   float newfloat;
   newfloat = (value)/10.0;
   strokeweight = newfloat;
    println ("new strokeweight: " + strokeweight);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_3) {
   int newint = round(value * 4);
   println(newint);
   if (newint == 0) { newint = 1;}
   // if (newint <= looplimit) { 
        loops = newint;
   //     addloops = newint;
        //looplimit = newint;
   // } else {
      //loops = looplimit;
  //  }
   //strokeweight = newfloat;
    println ("new loops: " + loops);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_4) {
   int newint = round(value);
   
   println(newint);
   println("stepslimit: " + stepslimit);
  newint = round(newint * (500/127));
    //if (newint <= stepslimit) { 
        num_steps = newint;
        //addloops = newint;
        //looplimit = newint;
        addsteps = 1;
    //} else {
    //  num_steps = stepslimit;
    //}
   //strokeweight = newfloat;
    println ("new steps: " + num_steps);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_5) {
   int newint = value;
   newint = newint + 1;
   println(newint);
   println("step_multiplier: " + step_multiplier);
   //newint = newint/127;
    println ("newint: " + newint);
    if (newint <= 127 && newint >0) { 
        step_multiplier = newint;
        //addloops = newint;
        //looplimit = newint;
        //addsteps = 1;
    } else {
      //step_multiplier = 1;
    }
   //strokeweight = newfloat;
    println ("new step_multiplier: " + step_multiplier);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_6) {
   int newint = value;
   newint = (newint -67)/60;
   println(newint);
   println("padding: " + padding);
        padding = newint;

   //strokeweight = newfloat;
    println ("new padding: " + padding);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_7) {
   int newint = value;
   println(newint);
   println("padding: " + padding);
        bgfactor = newint;

   //strokeweight = newfloat;
    println ("new bgfactor: " + padding);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_9) {
   int newint = value;
   ctl_red = newint*2;
   //strokeweight = newfloat;
    println ("ctl_red: " + ctl_red);
    //setcolors(0);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_10) {
   int newint = value;
   ctl_green = newint*2;
   //strokeweight = newfloat;
    println ("ctl_green: " + ctl_green);
    //setcolors(0);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_11) {
   int newint = value;
   ctl_blue = newint*2;
   //strokeweight = newfloat;
    println ("ctl_blue: " + ctl_blue);
    //setcolors(0);
   println("****************************************");
  }
  if (channel == ctlchannel && number == contoller_12) {
   float newfalloff = -0.001;
   newfalloff = value;
    //newfalloff = (value/63)-1;
    //newfalloff = newfalloff * .1;
   //strokeweight = newfloat;
    println ("newfalloff: " + newfalloff);
    falloff = newfalloff;
    //setcolors(0);
   println("****************************************");
  }
}
