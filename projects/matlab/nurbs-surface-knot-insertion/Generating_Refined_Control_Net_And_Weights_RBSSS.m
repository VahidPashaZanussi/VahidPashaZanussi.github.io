function [RefinedWeightingFactors,RefinedControlNet,AlphaMatrixX,AlphaMatrixY]=Generating_Refined_Control_Net_And_Weights_RBSSS(p,q,n,m,nRefined,mRefined,Xnew,Ynew,...
            RefinedX,RefinedY,WeightingFactors,B)

%%%%%%%%% Subdivision in the xi direction        
if nRefined ~= n      
    
    Degree = p;
    NoClp = n;
    RefinedNoClp = nRefined;
    OrigKnotVec = Xnew;
    RefinedKnotVec = RefinedX;


    AlphaMatrixX = Generating_Alpha_Matrix_RBSSS(Degree,NoClp,RefinedNoClp,OrigKnotVec,RefinedKnotVec); %%%% Generating Alpha Matrix

    RefinedWeightsX = zeros(nRefined,m);
    RefinedClpX = zeros(nRefined,3*m);
    for j = 1:m

        RefinedWeightsX(1:nRefined,j) = AlphaMatrixX*WeightingFactors(1:n,j);
        RefinedClpX(1:nRefined,(j-1)*3+1:j*3) = AlphaMatrixX*B(1:n,(j-1)*3+1:j*3);

    end

else
    
    RefinedWeightsX = WeightingFactors;
    RefinedClpX = B;
    AlphaMatrixX = eye (n);
    
end


%%%%%%%%% Subdivision in the eta direction  
if mRefined ~= m
    
    Degree = q;
    NoClp = m;
    RefinedNoClp = mRefined;
    OrigKnotVec = Ynew;
    RefinedKnotVec = RefinedY;


    AlphaMatrixY = Generating_Alpha_Matrix_RBSSS(Degree,NoClp,RefinedNoClp,OrigKnotVec,RefinedKnotVec); %%%% Generating Alpha Matrix

    
    RefinedWeightingFactors = zeros(nRefined,mRefined);
    RefinedControlNet = zeros(nRefined,3*m);
    for i = 1:nRefined

        RefinedWeightingFactors (i,1:mRefined) = AlphaMatrixY*RefinedWeightsX(i,1:m)';

        xClpXY = AlphaMatrixY*RefinedClpX(i,1:3:end)';
        yClpXY = AlphaMatrixY*RefinedClpX(i,2:3:end)';
        zClpXY = AlphaMatrixY*RefinedClpX(i,3:3:end)';

        ClpXY = zeros(1,3*mRefined);
        for j = 1:mRefined

            ClpXY((j-1)*3+1:3*j) = [xClpXY(j) yClpXY(j) zClpXY(j)];

        end

         RefinedControlNet (i,1:3*mRefined) = ClpXY;

    end

else
   
    RefinedWeightingFactors = RefinedWeightsX;
    RefinedControlNet = RefinedClpX;
    AlphaMatrixY = eye (m);
    
end
