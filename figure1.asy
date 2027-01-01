texpreamble("\usepackage[T1]{fontenc}\usepackage{helvet}\renewcommand{\familydefault}{\sfdefault}\DeclareSymbolFont{operators}{OT1}{phv}{m}{n}");
import stats;

unitsize(1mm);
real hatchLag = 2.5; // spacing between diagonal lines in the hatched pattern

// color map from color brewer https://colorbrewer2.org/?type=diverging&scheme=RdBu&n=5
pen[] colorMap = {RGB(5, 113, 176), 
                RGB(146, 197, 222), 
                RGB(247, 247, 247), 
                RGB(244, 165, 130), 
                RGB(202, 0, 32)};

// some line types
pen thicker  = linewidth(1) + black;
pen thinner  = linewidth(0.3) + gray(0.6);


// a test matrix, jsut for debugging to check all colors are fine
real[][] M_test = {{1,0.5,0,-0.5,-1},
              {1,0.5,0,-0.5,-1},
              {0.5,0.5,0.5,0.5,0.5},
              {1,0.5,0,-0.5,-1},
              {1,0.5,0,-0.5,-1}};

// central cell as a matrix
real[][] M_center = {{0.5}};

// matrix A
real[][] M_A = {{0,0,0,0,0},
              {0,0,0,0,0},
              {0,0,0.5,0,0},
              {0,0,0,0,0},
              {0,0,0,0,0}};
real M_A_center = M_A[2][2];
if (M_A_center!=M_center[0][0]) {
	write("matrix A center differs from 0.5");
}

// matrix B
real[][] M_B = {{1,1,1,1,1},
              {1,1,1,1,1},
              {1,1,1,1,1},
              {1,1,1,1,1},
              {1,1,1,1,1}};
M_B = M_B /2;
real M_B_center = M_B[2][2];
if (M_B_center!=M_A_center) {
	write("matrix B center differs from matrix A center");
}

// matrix C
real[][] M_C = {{0,0,0,0,0},
              {0,0,0,0,0},
              {0.5,0.5,0.5,0.5,0.5},
              {0,0,0,0,0},
              {0,0,0,0,0}};
real M_C_center = M_C[2][2];
if (M_C_center!=M_A_center) {
	write("matrix C center differs from matrix A center");
}

// matrix D
real[][] M_D = {{0.5,0,0,0,0.5},
              {0,0,0,0,0},
              {0,0,0.5,0,0},
              {0,0,0,0,0},
              {0.5,0,0,0,0.5}};
real M_D_center = M_D[2][2];
if (M_D_center!=M_A_center) {
	write("matrix D center differs from matrix A center");
}


// matrix E
real[][] M_E = {{0, 1, 1, 0},
				{0, 1, 1, 0},
				{0, 1, 1, 0},
				{0, 1, 1, 0}};
real M_E_center = mean(concat(... M_E));
if (M_E_center!=M_A_center) {
	write("matrix E center differs from matrix A center");
}

// matrix F
real[][] M_F = {{1, 0, 0, 1},
				{1, 0, 0, 1},
				{1, 0, 0, 1},
				{1, 0, 0, 1}};
real M_F_center = mean(concat(... M_F));
if (M_F_center!=M_A_center) {
	write("matrix F center differs from matrix A center");
}

// matrix G
real[][] M_G = {{1, 1, 1, 1},
				{1, -1, -1, 1},
				{1, -1, -1, 1},
				{1, 1, 1, 1}};
real M_G_center = mean(concat(... M_G));
if (M_G_center!=M_A_center) {
	write("matrix G center differs from matrix A center");
}








// function to draw the grid
void drawSquareMatrix(real[][] squareMatrix, pair xy_0, real pWidth, pen[] palette){
	// xy_0 // origin
	// pWidth // width/height of the matrix
  	real nCells = squareMatrix.length; // num of rows of hopefully square matrix
  	real cWidth = pWidth/squareMatrix.length; // width/height of each cell


  	// grid coordinates
  	real y_a = xy_0.y;
	real y_b = xy_0.y+pWidth;
	real x_a = xy_0.x;
	real x_b = xy_0.x+pWidth;
	path boxGrid = box((x_a,y_a),(x_b,y_b));


	draw(boxGrid,thinner);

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



// function to draw the grid, hatched
void drawSquareMatrixHatched(pair xy_0, real pWidth){
	// xy_0 // origin
	// pWidth // width/height of the matrix


  	// grid coordinates
  	real y_a = xy_0.y;
	real y_b = xy_0.y+pWidth;
	real x_a = xy_0.x;
	real x_b = xy_0.x+pWidth;

	picture p;
	path boxGridHatched = box((x_a,y_a),(x_b,y_b));


  	// draw perimeter and/or diagonal lines (hatched profile)
	for (real lIdx = -pWidth; lIdx < pWidth; lIdx += hatchLag) {
		draw(p,(lIdx+x_a,y_a)--(lIdx+x_b,y_b), thinner);
	}
	clip(p,boxGridHatched);
	add(p);
	draw(boxGridHatched,thinner);

}


// function to draw the outline of cell(s)
void drawOutline(pair xy_0, pair idx, real cWidth, real nCells) {
	// xy_0 is the bottom left origin of the matrix
	// idx is the position of the cell
	// nCells is how many cells should be covered
	// cWidth is how big one unit is within the matrix
  	real y_a = xy_0.y + idx.y*cWidth;
  	real y_b = xy_0.y+cWidth*nCells + idx.y*cWidth;
  	real x_a = xy_0.x + idx.x*cWidth;
  	real x_b = xy_0.x+cWidth*nCells + idx.x*cWidth;
  	path boxCCell = box((x_a,y_a), (x_b,y_b));
	// draw central cell thicker
  	draw(boxCCell,thicker);
}




real pWidth_broad = 25; // width of bigger grids A, B, C, D and outline of E, F, G
real pWidth_narrow = pWidth_broad / M_A.length; // width of smaller grids E, F, G


// matrix A
pair matrixPos = (-60,-10);
real[][] squareMatrix = M_center;
drawSquareMatrixHatched(matrixPos, pWidth_broad);
drawSquareMatrix(squareMatrix, matrixPos+(2,2)*pWidth_narrow, pWidth_narrow, colorMap);
drawOutline(matrixPos,(2,2),pWidth_narrow/squareMatrix.length, 1);
label("\textbf{A}", (matrixPos.x,matrixPos.y+pWidth_broad),NE);
label("\textit{d}$_1$", (matrixPos.x+pWidth_broad/2,matrixPos.y), S);
label("\textit{d}$_2$", (matrixPos.x,matrixPos.y+pWidth_broad/2), W);

//arrow, broader
pair a = (-60+pWidth_broad+pWidth_broad*0.10 , -10+pWidth_broad/2+pWidth_broad*0.20);
pair b = (0 - pWidth_broad*0.10 ,10+pWidth_broad/2 -pWidth_broad*0.10);
draw(a--b, linewidth(0.5), Arrow(5));
label(rotate(degrees(b-a))*"\shortstack{part of a\\[3pt]broader profile}", (a+b)/2,  fontsize(12));



//arrow, narrower
pair a = (-60+pWidth_broad+pWidth_broad*0.10 , -10+pWidth_broad/2-pWidth_broad*0.20);
pair b = (0 - pWidth_broad*0.10 ,-30+pWidth_broad/2 +pWidth_broad*0.10);
draw(a--b, linewidth(0.5), Arrow(5));
label(rotate(degrees(b-a))*"\shortstack{summary of a\\[3pt]narrower profile}", (a+b)/2,  fontsize(12));




// matrix B
pair matrixPos = (0,10);
real[][] squareMatrix = M_B;
//drawSquareMatrixHatched(matrixPos, pWidth_broad);
drawSquareMatrix(squareMatrix, matrixPos, pWidth_broad, colorMap);
drawOutline(matrixPos,(2,2),pWidth_broad/squareMatrix.length, 1);
label("\textbf{B}", (matrixPos.x,matrixPos.y+pWidth_broad),NE);



// matrix C
pair matrixPos = (30,10);
real[][] squareMatrix = M_C;
//drawSquareMatrixHatched(matrixPos, pWidth_broad);
drawSquareMatrix(squareMatrix, matrixPos, pWidth_broad, colorMap);
drawOutline(matrixPos,(2,2),pWidth_broad/squareMatrix.length, 1);
label("\textbf{C}", (matrixPos.x,matrixPos.y+pWidth_broad),NE);

// matrix D
pair matrixPos = (60,10);
real[][] squareMatrix = M_D;
//drawSquareMatrixHatched(matrixPos, pWidth_broad);
drawSquareMatrix(squareMatrix, matrixPos, pWidth_broad, colorMap);
drawOutline(matrixPos,(2,2),pWidth_broad/squareMatrix.length, 1);
label("\textbf{D}", (matrixPos.x,matrixPos.y+pWidth_broad),NE);

// label, broader
pair labelPos = (60+pWidth_broad + 0.10*pWidth_broad,10+pWidth_broad/2);
label(rotate(90)*"Broader", labelPos, E, fontsize(12));


// matrix E
pair matrixPos = (0,-30);
real[][] squareMatrix = M_E;
drawSquareMatrixHatched(matrixPos, pWidth_broad);
drawSquareMatrix(squareMatrix, matrixPos+(2,2)*pWidth_narrow, pWidth_narrow, colorMap);
drawOutline(matrixPos,(2,2),pWidth_narrow, 1);
label("\textbf{E}", (matrixPos.x,matrixPos.y+pWidth_broad),NE);

// matrix F
pair matrixPos = (30,-30);
real[][] squareMatrix = M_F;
drawSquareMatrixHatched(matrixPos, pWidth_broad);
drawSquareMatrix(squareMatrix, matrixPos+(2,2)*pWidth_narrow, pWidth_narrow, colorMap);
drawOutline(matrixPos,(2,2),pWidth_narrow, 1);
label("\textbf{F}", (matrixPos.x,matrixPos.y+pWidth_broad),NE);

// matrix G
pair matrixPos = (60,-30);
real[][] squareMatrix = M_G;
drawSquareMatrixHatched(matrixPos, pWidth_broad);
drawSquareMatrix(squareMatrix, matrixPos+(2,2)*pWidth_narrow, pWidth_narrow, colorMap);
drawOutline(matrixPos,(2,2),pWidth_narrow, 1);
label("\textbf{G}", (matrixPos.x,matrixPos.y+pWidth_broad),NE);



// label, narrower
pair labelPos = (60+pWidth_broad + 0.10*pWidth_broad,-30+pWidth_broad/2);
label(rotate(90)*"Narrower", labelPos, E, fontsize(12));



// vertical colorbar
real[] ticks = {-1, -0.5, 0, 0.5, 1};

for (int tickIdx = 0; tickIdx < ticks.length; ++tickIdx) {

	real M_one[][] = {{ticks[tickIdx]}};
	drawSquareMatrix(M_one, (98,-10+pWidth_narrow*tickIdx), pWidth_narrow, colorMap);

	label("$" + string(ticks[tickIdx]) + "$", (103,-10+pWidth_narrow*tickIdx+pWidth_narrow/2), E, fontsize(12));
}
label(rotate(90)*"effect (a.u.)", (116.5, -10+pWidth_broad/2), E, fontsize(12));


// hatched cell legend
pair matrixPos = (98,-20);
drawSquareMatrixHatched(matrixPos, pWidth_narrow);

label("not",      (103,-20+pWidth_narrow), E, fontsize(12));
label("examined", (103,-20), E, fontsize(12));

postscript("[ /Title (Figure 1) /Author (Germano Gallicchio) /Creator (Asymptote " + VERSION + ") /DOCINFO pdfmark");
