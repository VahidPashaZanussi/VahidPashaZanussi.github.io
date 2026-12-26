function [RefinedControlNet,RefinedWeightingFactors]=Generating_Refined_ControlNet_And_Weights_RBSCDE(B,WeightingFactors,n,Refinedn)

ControlNet=zeros(n,2);
for i=1:n
    
    ControlNet(i,:) = B((i-1)*2+1:i*2);
    
end


while Refinedn-n~=0

    RefinedB=zeros(n+1,2);
    RefinedWeightingFactors=zeros(n+1,1);


    RefinedB(1,:)=ControlNet(1,:);
    RefinedWeightingFactors(1)=WeightingFactors(1);

    for i=2:n

        Alpha=(i-1)/n;

        Numerator=Alpha*WeightingFactors(i-1)*ControlNet(i-1,:)+(1-Alpha)*WeightingFactors(i)*ControlNet(i,:);
        Denominator=Alpha*WeightingFactors(i-1)+(1-Alpha)*WeightingFactors(i);
        RefinedB(i,:)=Numerator/Denominator;

        RefinedWeightingFactors(i)=Denominator;

    end

    RefinedB(n+1,:)=ControlNet(n,:);
    RefinedWeightingFactors(n+1)=WeightingFactors(n);
    
    ControlNet=RefinedB;
    WeightingFactors=RefinedWeightingFactors;
    
    [n,~]=size(ControlNet);

end


RefinedWeightingFactors=RefinedWeightingFactors';

RefinedControlNet=zeros(1,2*Refinedn);
for i=1:Refinedn
    
   RefinedControlNet((i-1)*2+1:i*2) = RefinedB(i,:);
    
end