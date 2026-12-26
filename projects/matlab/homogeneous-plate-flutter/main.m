tic
 
clc;
clear;
close all;
 
%%%%%%%%%%%%%%%%%%%%%%%%%% INPUTS %%%%%%%%%%%%%%%%%%%%%%%%%%
 
E=70e9;   %%%    Elastic Modulus
rhoS=2700;   %%%    Density Of Panel
v=0.35;   %%%    Poisson Ratio
c=0.3;   %%%    Length Of Panel
h=0.002;   %%%    Thickness Of Panel
rhoA=1.225;   %%%    Density Of Flow
SV=344;   %%%    Speed Of Sound
 
n=input(['Enter the number of function for Galerkin method : ',...
'\n\n                                                                      ']);
m=n;
 
% n=2;
% m=2;
 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 
if n<23
   x=8;
   
    elseif n>=23 && n<37
           x=7;
 
    elseif n>=37 && n<60
           x=6;
 
    elseif n>=60 && n<109
           x=5;
 
    else
        x=4;
    
end
 
Start_Mach=sqrt(2)+10^(-x);
Delta_Mach=0.05;
End_Mach=10;
 
mach=Start_Mach:Delta_Mach:End_Mach;
NM=length(mach);
 
Mach=zeros(1,NM);Velocity=zeros(1,NM);B=zeros(1,NM);
I=cell(1,NM);O=cell(1,NM);M_Star=cell(1,NM);K_Star=cell(1,NM);
M=cell(1,NM);C=cell(1,NM);K=cell(1,NM);CA=cell(1,NM);KA=cell(1,NM);
P=cell(1,NM);row=cell(1,NM);col=cell(1,NM);
 
%%%%%%%%%%%%%%%%%%%%%%%%%%%% CALCULATIONS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 
r=1;s=1;z=1;t=1;y=1;
for mach=Start_Mach:Delta_Mach:End_Mach
 
    Mach(r)=mach;
    U=Mach(r)*SV;
    Velocity(r)=Mach(r)*SV;
      
    D=E*h^3/(12*(1-v^2));
    B(r)=sqrt(abs(Mach(r)^2-1));
    
    for i=1:m
        for j=1:n
            if i~=j
                
                K{r}(i,j)=rhoA*Velocity(r)^2/B(r)*i*j*(1-(-1)^(i+j))/(i^2-j^2);
              
             elseif i==j
                
                M{r}(j,j)=1/2*c*rhoS*h;
                C{r}(j,j)=1/2*rhoA*Velocity(r)*c/B(r)*(Mach(r)^2-2)/(Mach(r)^2-1);
                K{r}(j,j)=D*(j*pi)^4/(2*c^3);
                
            end
        end
    end
    
    I{r}=eye(m,n);
    O{r}=zeros(m,n);
    
    M_Star{r}=[M{r} C{r};O{r} I{r}];
    K_Star{r}=[O{r} K{r};-I{r} O{r}];
    
    P{r}=eig(-K_Star{r},M_Star{r});
    
       [row{r},col{r}]=size(P{r});
        
         g=1;
        for a=1:row{r}*col{r}
 
            if imag(P{r}(a))>=0
 
                Imagine_P(t,g)=imag(P{r}(a));
                Real_P(t,g)=real(P{r}(a));
 
                if Real_P(t,g)>=0
                    
                  Flutter_Velocitys(y)=U;
                  Flutter_Machs(y)=Velocity(r)/SV;
                   y=y+1;
                   
                end
                g=g+1;
            end 
             
        end 
        
        for a=1:row{r}*col{r}
            if imag(P{r}(a))>=0
                SIM=size(Imagine_P);
                for i=1:SIM(1)
                   Imagine_P(i,:)=sort(Imagine_P(i,:)); 
                end
 
                SRE=size(Real_P);
                for i=1:SRE(1)
                   Real_P(i,:)=sort(Real_P(i,:)); 
                end
            end
        end
        Real_P=double(Real_P);
        Imagine_P=double(Imagine_P);
 
     
   t=t+1;
   r=r+1; 
 
end   
 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 
%%%%%%%%%%%%%%%%%%%%%% OUTPUTS,RESULTS AND GRAFS %%%%%%%%%%%%%%%%%%%%%%
 
Flutter_Mach=min(Flutter_Machs);
Nmach=find(Mach==Flutter_Mach);
Imagine_Flutter=Imagine_P(Nmach);
 
disp('Flutter Mach = ');disp(['                   ',num2str(Flutter_Mach)]);
disp('Flutter Velocity = ');disp(['                   ',num2str(min(Flutter_Velocitys))]);        
disp('Flutter Frequency = ');disp(['                   ',num2str(Imagine_Flutter)]);
 
 
O=zeros(1,length(Mach)+1);
line=[0 Mach];
 
plot(line,O,'k');
hold on
 
 
for i=1:2%SIM(2)
   
    plot(Mach,Imagine_P(:,i));
    hold on
    plot(line,O,'k');
    X=min(Flutter_Machs);
    Y=Imagine_Flutter;
    plot(X,Y,'o','MarkerFaceColor','k');
    xlabel('Mach');ylabel('Imaginary Term (Frequency)');title(['Panel Flutter with ',num2str(n),' Shape Mode'],'fontsize',10);
    text(min(Flutter_Machs),Imagine_Flutter(1),'\leftarrowFlutter','fontsize',15,'color','k');
       
end
grid minor
 
figure
plot(line,O,'k');
hold on
 
for i=1:SRE(2)
   
    plot(Mach,Real_P(:,i));
    hold on
    plot(line,O,'k');
    X=min(Flutter_Machs);
    Y=0;
    plot(X,Y,'o','MarkerFaceColor','k');
    xlabel('Mach');ylabel(' Real Term (Damping) ');title(['Panel Flutter with ',num2str(n),' Shape Mode'],'fontsize',10);
    text(min(Flutter_Machs),0,'\leftarrowFlutter','fontsize',15,'color','k');
    
end
grid minor
 
toc
