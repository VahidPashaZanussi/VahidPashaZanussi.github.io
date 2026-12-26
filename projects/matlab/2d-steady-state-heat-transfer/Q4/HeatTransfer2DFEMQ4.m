%  Analysis of 2D heat transfer using FEM (Q4 Element)

clear
close all
clc

Nodes=load('NodesQ4.txt');
Elements=load('ElementsQ4.txt');
xNodes=Nodes(:,2); yNodes=Nodes(:,3);
Lx=abs(max(xNodes)-min(xNodes));
Ly=abs(max(yNodes)-min(yNodes));

nN=size(Nodes,1);      % Number of Nodes
nE=size(Elements,1);   % Number of Elements

% Plot Mesh of Geometry of plate
figure('color','white','units','inches','position',[2 1 12 7]);
axis off
axis equal
hold on
for e=1:nE
    indice=Elements(e,2:5);
    x=Nodes(indice,2);
    y=Nodes(indice,3);
    patch(x,y,'w','LineWidth',1.5)
end

for n=1:nN
    x=Nodes(n,2);
    y=Nodes(n,3);
    plot(x,y,'o','MarkerEdgeColor',[0.2 0.2 0.2],'MarkerFaceColor',[0.8 0.8 0.8],'MarkerSize',3)
end

kxx=10;  kyy=10;
C=[kxx 0; 0 kyy];

GDof=nN;
K=zeros(GDof);
F=zeros(GDof,1);

GaussPoints=[-0.577350269189626 -0.577350269189626;
    0.577350269189626 -0.577350269189626;
    0.577350269189626  0.577350269189626;
    -0.577350269189626  0.577350269189626];
GaussWeights=[ 1;1;1;1];

for i=1:nE
    eNodes=Elements(i,2:5);
    ndof=length(eNodes);
    
    Ke=zeros(ndof);
    for q=1:size(GaussWeights,1)
        xi=GaussPoints(q,1);
        eta=GaussPoints(q,2);
        
        % shape functions and derivatives
        N=0.25*[ (1-xi)*(1-eta);(1+xi)*(1-eta);
            (1+xi)*(1+eta);(1-xi)*(1+eta)];
        dNdxi=0.25*[-(1-eta); 1-eta; 1+eta; -(1+eta)];
        dNdeta=0.25*[-(1-xi); -(1+xi); 1+xi; 1-xi];
        
        % Jacobian matrix, inverse of Jacobian, xy derivatives
        JacobianMatrix=Nodes(eNodes,[2 3])'*[dNdxi dNdeta];
        invJacobian=inv(JacobianMatrix);
        dNdxy=(invJacobian*[dNdxi'; dNdeta'])';
        
        
        %  B matrix
        B=zeros(2,ndof);
        B(1,:) = dNdxy(:,1)';
        B(2,:) = dNdxy(:,2)';
        
        Ke=Ke+B'*C*B*GaussWeights(q)*det(JacobianMatrix);
    end
    % Assembeling Stiffness Matrix
    K(eNodes,eNodes)=K(eNodes,eNodes)+Ke;
end
rNodes=sqrt((xNodes-0.4).^2 + (yNodes-0.1).^2);

LeftNodes=find(xNodes==min(xNodes));
BottomNodes1=find(yNodes==min(yNodes) & xNodes<=0.3+0.00001);
BottomNodes2a=find(xNodes>=0.3-0.00001 & xNodes<=0.3+0.00001 & yNodes<=0.1);
BottomNodes2b=find(rNodes<=0.1+0.00001);
BottomNodes2c=find(xNodes>=0.5-0.00001 & xNodes<=0.5+0.00001 & yNodes<=0.1);
BottomNodes3=find(yNodes==min(yNodes) & xNodes>=0.5-0.00001 & xNodes<=0.8+0.00001);
BottomNodes=unique([BottomNodes1; BottomNodes2a; BottomNodes2b; BottomNodes2c;
    BottomNodes3]);
RightNodes=find(xNodes==max(xNodes));
TopNodes=find(yNodes>=max(yNodes)-0.00001);

figure('color','white','units','inches','position',[2 1 12 7]);
axis equal
axis off
title('Boundary Nodes')
for i=1:length(LeftNodes)
    x=xNodes(LeftNodes(i)); y=yNodes(LeftNodes(i));
    hold on
     plot(x,y,'o','MarkerEdgeColor','k','MarkerFaceColor',[0.8 0.8 0.8],'MarkerSize',3)
end

for i=1:length(BottomNodes)
    x=xNodes(BottomNodes(i)); y=yNodes(BottomNodes(i));
    hold on
     plot(x,y,'o','MarkerEdgeColor','k','MarkerFaceColor',[0.8 0.8 0.8],'MarkerSize',3)
end

for i=1:length(RightNodes)
    x=xNodes(RightNodes(i)); y=yNodes(RightNodes(i));
    hold on
     plot(x,y,'o','MarkerEdgeColor','k','MarkerFaceColor',[0.8 0.8 0.8],'MarkerSize',3)
end

for i=1:length(TopNodes)
    x=xNodes(TopNodes(i)); y=yNodes(TopNodes(i));
    hold on
     plot(x,y,'o','MarkerEdgeColor','k','MarkerFaceColor',[0.8 0.8 0.8],'MarkerSize',3)
end

for i=1:length(BottomNodes)
    m=BottomNodes(i);
    K(m,:)=0;
    K(m,m)=1;
    F(m)=300;
end

sY1=find(yNodes(Elements(:,4))>=0.4-1e-5);
sY2=find(yNodes(Elements(:,2))>=0.4-1e-5);
sY=unique([sY1; sY2]);
figure('color','white','units','inches','position',[2 1 12 7]);
axis off
axis equal
hold on

for i=1:numel(sY)
    e=sY(i);
    indice=Elements(e,2:5);
    x=Nodes(indice,2);
    y=Nodes(indice,3);
    patch(x,y,'w','LineWidth',1.5)
end

H=zeros(GDof);  P=zeros(GDof,1);
h=10;  Tamb=20;
for i=1:numel(sY)
    e=sY(i);
    eNodes=Elements(e,2:5);
    bNodes=find(yNodes(eNodes)>=0.4-0.00001);
    eDofs=eNodes(bNodes);
    Lx=xNodes(eDofs(2)) - xNodes(eDofs(1)); 
    Ly=yNodes(eDofs(2)) - yNodes(eDofs(1));
    Ls=sqrt( Lx^2 + Ly^2 );
    He = zeros(4);   Pe = zeros(4,1);
    He(bNodes,bNodes)=h*Ls/6 *[2 1; 1 2];
    Pe(bNodes)=h*Tamb*Ls/2 *[1 1];

    H(eNodes,eNodes) = H(eNodes,eNodes) + He;
    P(eNodes) = P(eNodes) + Pe;
end

T = (K+H)\(F+P);


% Printing Results
file1=fopen('Nodes_Temprature_Q4.txt','w');
fprintf(file1,'\r\nTemprature at Nodes \r\n\r\n  Node     Temperature  \r\n');
fprintf(file1,'---------------------------\r\n');
for i=1:nN
    fprintf(file1,'%5d \t %10.4f \r\n',i,T(i));
end

X = zeros(4,nE);
Y = zeros(4,nE);
Tp = zeros(4,nE);

for i = 1:nE
    eNodes=Elements(i,2:5);
    X(:,i) = xNodes(eNodes);
    Y(:,i) = yNodes(eNodes);
    Tp(:,i) = T(eNodes);
end

figure('color','white','units','inches','position',[2 1 12 7]);
fill(X,Y,Tp)
shading interp
colormap jet
colorbar;  xlabel('x');  ylabel('y');  title('Temprature')
axis equal; xlim([0 0.8]); ylim([0 0.4])








