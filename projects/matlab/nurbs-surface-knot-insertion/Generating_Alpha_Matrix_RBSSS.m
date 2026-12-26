function AlphaMatrix=Generating_Alpha_Matrix_RBSSS(Degree,NoClp,RefinedNoClp,OrigKnotVec,RefinedKnotVec)


UNewX=unique(OrigKnotVec);

AlphaU=cell(1,Degree+1);
AlphaU{1,1}=zeros(NoClp+1,RefinedNoClp);
for i=1:numel(UNewX)-1
    
    r=1;
    for j=1:numel(RefinedKnotVec)
      
        if RefinedKnotVec(j)>=UNewX(i) && RefinedKnotVec(j)<UNewX(i+1)
            
            OneU(r,r)=j;
            NumU(r,r)=find(UNewX(i)==OrigKnotVec,1,'last');
            AlphaU{1,1}(NumU(r,r),OneU(r,r))=1;
            r=r+1;
        end
        
    end
    
end


for t=2:Degree+1
    
    AlphaU{1,t}=zeros(NoClp+1,RefinedNoClp);
    
    for r=1:RefinedNoClp
        
        
        for i=1:NoClp
            
            if OrigKnotVec(i+t-1)-OrigKnotVec(i)==0 
               
                FP=0;
                
            else
                
                FP=(RefinedKnotVec(r+t-1)-OrigKnotVec(i))/(OrigKnotVec(i+t-1)-OrigKnotVec(i));
                
            end
            
            if OrigKnotVec(i+t)-OrigKnotVec(i+1)==0
               
                SP=0;
                
            else
                
                SP=(OrigKnotVec(i+t)-RefinedKnotVec(r+t-1))/(OrigKnotVec(i+t)-OrigKnotVec(i+1));
                
            end
            
            AlphaU{1,t}(i,r)=FP*AlphaU{1,t-1}(i,r)+SP*AlphaU{1,t-1}(i+1,r);
            
        end
       
                
    end
    
    
end

AlphaUDeg_p=AlphaU{1,Degree+1}';

AlphaMatrix=AlphaUDeg_p(1:RefinedNoClp,1:NoClp);