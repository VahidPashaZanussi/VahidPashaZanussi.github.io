function [RefinedClp,RefinedWeights]=Degree_Elevation_RBSSolidDE(Clp,Weights,NoClp,RefinedNoClp)

ControlNet=zeros(NoClp,3);
for i=1:NoClp
    
    ControlNet(i,:) = Clp((i-1)*3+1:i*3);
    
end


while RefinedNoClp-NoClp~=0

    RefinedB=zeros(NoClp+1,3);
    RefinedWeights=zeros(NoClp+1,1);


    RefinedB(1,:)=ControlNet(1,:);
    RefinedWeights(1)=Weights(1);

    for i=2:NoClp

        Alpha=(i-1)/NoClp;

        Numerator=Alpha*Weights(i-1)*ControlNet(i-1,:)+(1-Alpha)*Weights(i)*ControlNet(i,:);
        Denominator=Alpha*Weights(i-1)+(1-Alpha)*Weights(i);
        RefinedB(i,:)=Numerator/Denominator;

        RefinedWeights(i)=Denominator;

    end

    RefinedB(NoClp+1,:)=ControlNet(NoClp,:);
    RefinedWeights(NoClp+1)=Weights(NoClp);
    
    ControlNet=RefinedB;
    Weights=RefinedWeights;
    
    [NoClp,~]=size(ControlNet);

end


RefinedWeights=RefinedWeights';

RefinedClp=zeros(1,3*RefinedNoClp);
for i=1:RefinedNoClp
    
   RefinedClp((i-1)*3+1:i*3) = RefinedB(i,:);
    
end