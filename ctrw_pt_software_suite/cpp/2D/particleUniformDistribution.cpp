#include <iostream>
#include <cmath>
#include <sstream>
#include <string>
#include <memory>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include "Functions.h"
#include <vector>
#include <sys/stat.h>
#include <fstream>
#include <mex.h>
#include <math.h>
#include <iomanip>
#include <iostream>
#include <cmath>
#include <sstream>
#include <string>
#include <memory>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <vector>
#include <sys/stat.h>
#include <fstream>
#include "matrix.h"
#include <algorithm>
#include <functional>
#include <random>


#ifndef CPPONLY

/* Definitions to keep compatibility with earlier versions of ML */
#ifndef MWSIZE_MAX
typedef int mwSize;
typedef int mwIndex;
typedef int mwSignedIndex;

#if (defined(_LP64) || defined(_WIN64)) && !defined(MX_COMPAT_32)
/* Currently 2^48 based on hardware limitations */
# define MWSIZE_MAX    281474976710655UL
# define MWINDEX_MAX   281474976710655UL
# define MWSINDEX_MAX  281474976710655L
# define MWSINDEX_MIN -281474976710655L
#else
# define MWSIZE_MAX    2147483647UL
# define MWINDEX_MAX   2147483647UL
# define MWSINDEX_MAX  2147483647L
# define MWSINDEX_MIN -2147483647L
#endif
#define MWSIZE_MIN    0UL
#define MWINDEX_MIN   0UL
#endif




using namespace std;
//









double M_PI = 3.14159265359;
long idum = (-9456);

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])

{
    
    int numberOfPoints                               = (int)mxGetScalar(prhs[0]);
    double a_x                                       = (double)mxGetScalar(prhs[1]);
    double b_x                                       = (double)mxGetScalar(prhs[2]);
    double a_y                                       = (double)mxGetScalar(prhs[3]);
    double b_y                                       = (double)mxGetScalar(prhs[4]);
    double binSize                                   = (double)mxGetScalar(prhs[5]);
    
    
    double keeperX;
    double keeperY;


//************************************************************************************************************************************
//************************************************************************************************************************************
//******************************************************************  Main Code *************************************************

    
        vector< vector<double> > particlesCoord;
        particlesCoord.resize(numberOfPoints, vector<double>(2));

       
        vector<double> xVector;
        vector<double> yVector;
//         mexPrintf("%f\n",b_y );

        srand((unsigned)time(NULL));
       
        for (int i = 0; i < numberOfPoints*10; i++){
            double x = (b_x - a_x) * ( (double)rand() / (double)RAND_MAX ) + a_x;
            double y = (b_y - a_y) * ( (double)rand() / (double)RAND_MAX ) + a_y;
            xVector.push_back(x);
            yVector.push_back(y);  
        }

        
        keeperX = xVector[0];
        keeperX = yVector[0];
        
        int counter = 2;
        
        for (int k = 1; k < 10; k++) {
            double thisX = xVector[k];
            double thisY = yVector[k];
            double distances = sqrt(((thisX-keeperX) * (thisX-keeperX)) + ((thisY - keeperY) * (thisY - keeperY)));
            mexPrintf("%f\n",distances );      
        }
        

       

        
//         for( int i=0; i<xlength; i++ ) {
//             
//             
//             
//             
//             
//                 particlesCoord[i][0] = xCoord[i];
//                 particlesCoord[i][1] = yCoord[i];
// 
// //                 mexPrintf("[%d] %e\n", i, dataV[i][4]);
//      
//         }      

//         mxArray *c_out_m;
//         c_out_m = plhs[0] = mxCreateDoubleMatrix(xlength, 2,mxREAL);
//         
//         mxArray *d_out_m;
//         d_out_m = plhs[1] = mxCreateDoubleMatrix(xlength, 1,mxREAL);
//         
//         mxArray *e_out_m;  
//         e_out_m = plhs[2] = mxCreateDoubleMatrix(xlength, 1,mxREAL);
//         
//         mxArray *f_out_m;  
//         f_out_m = plhs[3] = mxCreateDoubleMatrix(xlength, 1,mxREAL);
//         
//         mxArray *g_out_m;  
//         g_out_m = plhs[4] = mxCreateDoubleMatrix(xlength, 1,mxREAL);
//         
//         
//         c = mxGetPr(c_out_m);
//         d = mxGetPr(d_out_m);
//         e = mxGetPr(e_out_m);
//         f = mxGetPr(f_out_m);
// //         g = mxGetPr(g_out_m);
//         
// //         mexPrintf(" %d\n", xlength);
//         int p = 0;
//         int pp = xlength;
//         for(int i=0;i<xlength;i++)
//         {
//             for(int j=0;j<2;j++)
//             {
//                 if (j  % 2 ==  0) {
//                     c[p] = dataV[i][0];
//                     e[i] = dataV[i][2];
//                     d[i] = dataV[i][3];
//                     f[i] = dataV[i][4];
//                     p++;
// //                      mexPrintf("%d %d %f\n",i,j, c[i*2+j]);
//                     
//                 }
//                 else {
//                     c[pp] = dataV[i][1];
//                     pp++;
// //                     mexPrintf("%d %d %f\n",i,j, c[i*2+j]);
//                 }
// 
// 
//             }
//         }
// 
// 

    return;
}
#endif
























