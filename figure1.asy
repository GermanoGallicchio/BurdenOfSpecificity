unitsize(1mm);
pen[] colorMap = {RGB(33, 102, 172), 
                RGB(146, 197, 222), 
                RGB(247, 247, 247), 
                RGB(244, 165, 130), 
                RGB(178, 24, 43)};
pen thicker = linewidth(2);
pen thinner = linewidth(0.5) + gray(0.5);
real pWidth = 22; // panel width
real cWidth = pWidth/5;
real[][] M_C = {{1,0.5,0,-0.5,-1},
              {0,0,0,0,0},
              {0.5,0.5,0.5,0.5,0.5},
              {0,0,0,0,0},
              {0,0,0,0,0}};
real[][] M_D = {{0.5,0,0,0,0.5},
              {0,0,0,0,0},
              {0,0,0.5,0,0},
              {0,0,0,0,0},
              {0.5,0,0,0,0.5}};

// paths
path boxCanvas = box((-50,-50), (50,50));
path boxSquare = box((0,0), (pWidth,pWidth));
path boxCCell = box((2*cWidth,2*cWidth), (3*cWidth,3*cWidth));

for (int yIdx = 0; yIdx < 5; ++yIdx) {
  for (int xIdx = 0; xIdx < 5; ++xIdx) {
    
    real y_a = (5-1-yIdx)*cWidth;
    real y_b = (5-yIdx)*cWidth;
    real x_a = xIdx*cWidth;
    real x_b = (xIdx+1)*cWidth;
    path boxCell = box((x_a,y_a),(x_b,y_b));
    int colorIdx = 2+(round(2*M_D[yIdx][xIdx]));
	filldraw(boxCell,colorMap[colorIdx], thinner);
  }
}
  
draw(boxCanvas);
draw(boxSquare);
draw(boxCCell,thicker);



//label("$d_1$", (pWidth/2,0), S);
//label("$d_2$", (0,pWidth/2), W);
label("\textbf{C}", (0,pWidth),NE);
