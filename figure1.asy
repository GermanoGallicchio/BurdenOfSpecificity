unitsize(1mm);

// color map from color brewer https://colorbrewer2.org/?type=diverging&scheme=RdBu&n=5
pen[] colorMap = {RGB(5, 113, 176), 
                RGB(146, 197, 222), 
                RGB(247, 247, 247), 
                RGB(244, 165, 130), 
                RGB(202, 0, 32)};

pen thicker = linewidth(1) + black;
pen thinner = linewidth(0.3) + gray(0.5);

// data
real[][] M_test = {{1,0.5,0,-0.5,-1},
              {1,0.5,0,-0.5,-1},
              {0.5,0.5,0.5,0.5,0.5},
              {1,0.5,0,-0.5,-1},
              {1,0.5,0,-0.5,-1}};
real[][] M_C = {{0,0,0,0,0},
              {0,0,0,0,0},
              {0.5,0.5,0.5,0.5,0.5},
              {0,0,0,0,0},
              {0,0,0,0,0}};
real[][] M_D = {{0.5,0,0,0,0.5},
              {0,0,0,0,0},
              {0,0,0.5,0,0},
              {0,0,0,0,0},
              {0.5,0,0,0,0.5}};


void drawSquareMatrix(real[][] squareMatrix, pair xy_0, real pWidth, pen[] palette){
	// xy_0 // origin
	// pWidth // width/height of the matrix
  	real nCells = squareMatrix.length; // num of rows of hopefully square matrix
  	real cWidth = pWidth/squareMatrix.length; // width/height of each cell

  	// paths
	//path boxCanvas = box((-50,-50), (50,50));
	//path boxSquare = box((xy_0.x,xy_0.y), (pWidth,pWidth));
	
  

  	// draw each cell
	for (int yIdx = 0; yIdx < nCells; ++yIdx) {
  		for (int xIdx = 0; xIdx < nCells; ++xIdx) {
    
    		real y_a = xy_0.y+(nCells-1-yIdx)*cWidth;
    		real y_b = xy_0.y+(nCells-yIdx)*cWidth;
    		real x_a = xy_0.x+xIdx*cWidth;
    		real x_b = xy_0.x+(xIdx+1)*cWidth;
    		path boxCell = box((x_a,y_a),(x_b,y_b));
    		int colorIdx = 2+(round(2*squareMatrix[yIdx][xIdx]));
			filldraw(boxCell,palette[colorIdx], thinner);
  		}
    }
  
  	
}

void drawOutline(pair xy_0, real cWidth) {
  	real y_a = xy_0.y;
  	real y_b = xy_0.y+cWidth;
  	real x_a = xy_0.x;
  	real x_b = xy_0.x+cWidth;
  	path boxCCell = box((x_a,y_a), (x_b,y_b));
  // draw central cell thicker
  	draw(boxCCell,thicker);
}


drawSquareMatrix(M_C, (0,0), 22, colorMap);
drawOutline((22/5,22/5),22/M_C.length);
drawSquareMatrix(M_D, (30,0), 22, colorMap);
  
//draw(boxCanvas);





//label("$d_1$", (pWidth/2,0), S);
//label("$d_2$", (0,pWidth/2), W);
//label("\textbf{C}", (0,pWidth),NE);
