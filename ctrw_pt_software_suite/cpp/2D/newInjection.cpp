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

vector<double> sCoord;
vector<double> dR;
vector<double> IV;
vector<int> BTC;





// Ficken
double lamda_s = 0;  // 1/ mean step size
double lamda_t = 0;  // 1/mean step duration
double delta_T = 0; // mean time step
double epsilon = 0.01; // mean particle step size [mm]

// Non Ficken
double beta;
double tau1;
double tau2; //sec
double normalize;



int  dimx;
int  dimy;
int numdims;
double M_PI = 3.14159265359;
long idum = (-9456);

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])

{
    
    double particles_per_iteration          = (double)mxGetScalar(prhs[0]);
    double particle                         = (double)mxGetScalar(prhs[1]);
    int imobilized                          = (int)mxGetScalar(prhs[2]);
    double inlet_s                          = (double)mxGetScalar(prhs[9]);
    
    
    
    
    //************************************************************************************************************************************

        
//         mexPrintf(" flag_B_particle %d\n ",flag_B_particle);
        mxArray *a_in_m, *aa_in_m, *aaa_in_m;
        
        const mwSize *dims;
        double *a, *c, *d, *aa, *aaa;
        
//         int dimx, dimy, numdims;
        a_in_m   = mxDuplicateArray(prhs[13]);
        aa_in_m  = mxDuplicateArray(prhs[14]);
        aaa_in_m = mxDuplicateArray(prhs[15]);
        
        dims = mxGetDimensions(prhs[13]);
        numdims = mxGetNumberOfDimensions(prhs[13]);
        dimy = (int)dims[0]; dimx = (int)dims[1];
        
        
        a   = mxGetPr(a_in_m);
        aa  = mxGetPr(aa_in_m);
        aaa = mxGetPr(aaa_in_m);
        
        for(int i=0; i<(dimx) ; i++) {
            
            double xtemp  = (double)a[(i)*dimy];
            double ytemp  = (double)aa[(i)*dimy];
            double ztemp  = (double)aaa[(i)*dimy];
            
            sCoord.push_back(xtemp);
            dR.push_back(ytemp);
            IV.push_back(ytemp);
                
        }
    
    
//************************************************************* Function Decleration ***********************************************************************
//************************************************************************************************************************************
        void moveNew(double delta_T, vector<double> &xCoord,vector<double> &dR, vector<double> &IV, long *idum,
                int time, int space,double epsilon, double lamda_s, double lamda_t,
                double beta, double tau1, double tau2, double normalize, double delta_t, vector<int> &btc,
                double btc_location,double real_cell_length);

        
        
//************************************************************************************************************************************
//************************************************************************************************************************************
//******************************************************************  Main Code *************************************************

    
        distributionParameters_1D(Time, Space, v_psi, d_psi, beta, Tau,
                &lamda_s, &lamda_t, &tau1, &normalize, epsilon, &delta_T,gamma_par_1,gamma_par_2,&tau2);
        
//     mexPrintf("%f %f %f %f %e %f %f %d %d\n ",v_psi, d_psi, beta, tau1, tau2, normalize,lamda_s, Time, Space);
        moveNew(delta_T, sCoord, dR, IV, &idum, Time, Space,epsilon, lamda_s, lamda_t,
                beta, tau1, tau2, normalize, delta_t,BTC, btc_location,real_column_length);
        
        
        
        
        int  xlength = sCoord.size();  
        int  ylength = 3;  
        

        


        vector< vector<double> > dataV;
        dataV.resize(xlength, vector<double>(ylength));
        
        for( int i=0; i<xlength; i++ ) {
            
                dataV[i][0] = sCoord[i];  
                dataV[i][1] = dR[i];   
                dataV[i][2] = IV[i];
     
        }      

        mxArray *c_out_m;   
        c_out_m = plhs[0] = mxCreateDoubleMatrix(xlength, 1,mxREAL);
        
        mxArray *d_out_m;   
        d_out_m = plhs[1] = mxCreateDoubleMatrix(xlength, 1,mxREAL);
        
        
        c = mxGetPr(c_out_m);
        d = mxGetPr(d_out_m);
        
        
        
        mexPrintf("%d\n",xlength);
        mexPrintf("%d\n",ylength);
        int r = 0;
    
        for(int i=0;i<xlength;i++)
        {
            for(int j=0;j<1;j++)
            {
//                 double temp = dataV[i][j];
//                 mexPrintf("%f\n",temp);
                c[i] = dataV[i][0]; //adds 5 to every element in a
                d[i] = dataV[i][2]; //adds 5 to every element in a
               
            }
        }

        

    return;
}
#endif


