function [RefinedWeightingFactors,RefinedControlNet]=Generating_Refined_Control_Net_And_Weights_RBSSolidDE(n,m,l,...
                nRefined,mRefined,lRefined,WeightingFactors,B)

%%%%%%%%% Degree Elevation in the xi direction 
if nRefined ~= n
    
    RefinedWeightsX = zeros (nRefined*l,m);
    RefinedConNetX = zeros (nRefined*l,3*m);
    
    for k = 1:l
        
        for j = 1:m

            NoClp = n;
            RefinedNoClp = nRefined;    
            ClpX = B ((k-1)*n+1:k*n,(j-1)*3+1:j*3);

            Clp = zeros (1,3*n);
            for i = 1:n

                Clp (1,(i-1)*3+1:i*3) = ClpX (i,1:3);

            end

            Weights = WeightingFactors ((k-1)*n+1:k*n,j)';


            [RefinedClp,RefinedWeightsXY] = Degree_Elevation_RBSSolidDE(Clp,Weights,NoClp,RefinedNoClp); %%%% Degree Elevation


            ClpX = zeros (nRefined,3);
            for i = 1:nRefined

                ClpX (i,1:3) = RefinedClp (1,(i-1)*3+1:i*3);

            end

            RefinedConNetX ((k-1)*nRefined+1:k*nRefined,(j-1)*3+1:j*3) = ClpX;
            RefinedWeightsX ((k-1)*nRefined+1:k*nRefined,j) = RefinedWeightsXY';


        end
        
    end
    
else
    
    RefinedConNetX = B;
    RefinedWeightsX = WeightingFactors;
    
end


%%%%%%%%% Degree Elevation in the eta direction 
if mRefined ~= m
    
    RefinedWeightsXY = zeros (nRefined*l,mRefined);
    RefinedClpXY = zeros (nRefined*l,3*mRefined);
    for k = 1:l
        
        for i = 1:nRefined

            NoClp = m;
            RefinedNoClp = mRefined;    
            Clp = RefinedConNetX ((k-1)*nRefined+i,1:3*m);
            Weights = RefinedWeightsX ((k-1)*nRefined+i,1:m);


            [RefinedClp,RefinedWeights] = Degree_Elevation_RBSSolidDE(Clp,Weights,NoClp,RefinedNoClp); %%%% Degree Elevation


            RefinedWeightsXY ((k-1)*nRefined+i,1:mRefined) = RefinedWeights;
            RefinedClpXY ((k-1)*nRefined+i,1:3*mRefined) = RefinedClp;

        end
        
    end
    
else
    
    RefinedWeightsXY = RefinedWeightsX;
    RefinedClpXY = RefinedConNetX;
    
end


%%%%%%%%% Degree Elevation in the zeta direction 
if lRefined ~= l
    
    RefinedWeightingFactors = zeros(nRefined*lRefined,mRefined);
    RefinedControlNet = zeros(nRefined*lRefined,3*mRefined);
    for j = 1:mRefined
        
        for i = 1:nRefined
            
            NoClp = l;
            RefinedNoClp = lRefined;    
            ClpXYZ = RefinedClpXY(i:nRefined:(l-1)*nRefined+i,(j-1)*3+1:j*3);
            
            Clp = zeros(1, 3*l);
            for k = 1:l
                
                Clp(1,(k-1)*3+1:3*k) = ClpXYZ (k,:);
                
            end
            
            Weights = RefinedWeightsXY(i:nRefined:(l-1)*nRefined+i,j);
            
            [RefinedClp,RefinedWeights] = Degree_Elevation_RBSSolidDE(Clp,Weights,NoClp,RefinedNoClp); %%%% Degree Elevation
            
            RefinedClpXYZ = zeros(lRefined,3);
            for k = 1:lRefined
               
                RefinedClpXYZ(k,1:3) = RefinedClp ((k-1)*3+1:k*3);
                
            end
            
            RefinedWeightingFactors (i:nRefined:(lRefined-1)*nRefined+i,j) = RefinedWeights';
            RefinedControlNet (i:nRefined:(lRefined-1)*nRefined+i,(j-1)*3+1:j*3) = RefinedClpXYZ;

        end
        
    end 
    
else
    
    RefinedWeightingFactors = RefinedWeightsXY;
    RefinedControlNet = RefinedClpXY;
    
end