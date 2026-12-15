% parameters for the model:

function [par]=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal,to_keep)

%parameters to scale mfr properly:
SF1=0.5;SF2=2.; %condition: SF1*SF2=1
Sp=0.03566198; %spontaneous state in local area


Nareas=length(Areas);
% We put all the relevant parameters in the parameter structure "par":
par.dt=0.5e-3;par.triallength=10.;par.transient=1.;
par.gamma=0.641*SF2;par.gammai=SF2;
%time constants, in seconds:
taua=0.002;taur=taua;taug=0.005;taun=0.06; %tauNMDA=60ms, tauGABA=5ms
par.tau=[taur taur taur taun taun taug]; % r1,r2,r3(=rI),S1,S2,S3
par.tstep=((par.dt)./(par.tau))';
par.tstep=par.tstep*ones(1,Nareas);% to cover all areas

% noise of background current
sig_background=1*0.01.*[1 1 0 0 0 0]; %noise on r1 and r2
%sig_background=1*0.03.*[1 1 0 0 0 0]; %noise on r1 and r2
par.tstep2=(((par.dt.*sig_background.*sig_background)./(par.tau)).^(0.5))';
par.tstep2=par.tstep2*ones(1,Nareas);% to cover all areas

par.binx=20;par.eta=0.5;
par.G=G;


%f-I curve parameters:
par.ae=SF1*270;par.be=SF1*108;par.de=SF2*0.154;
par.invgi=SF1*0.5;par.c1=615;par.c0=177;par.r0=SF1*11.;

%----------
% local synaptic couplings (Jns and Jnie are set with the gradient):
% NMDA:
Jns=0.3213*0;      % EE self-population coupling
Jnc=0.0107;      % EE cross-population coupling
Jnie=0.15*0;        % E to I coupling
% AMPA:
Jas=0.*taua;          % EE self-population coupling
Jac=0.*taua;          % EE cross-population coupling
Jaie=0.*taua;         % E to I coupling
%GABA:
Jgei=0*-0.31;       % I to E coupling
Jgii=-0.10;      % I to I coupling


J=zeros(3,6);
%we assign the weights:
J(1,1)=Jas;J(1,2)=Jac;J(1,3)=0;J(1,4)=Jns;J(1,5)=Jnc;J(1,6)=Jgei;
J(2,1)=Jac;J(2,2)=Jas;J(2,3)=0;J(2,4)=Jnc;J(2,5)=Jns;J(2,6)=Jgei;
J(3,1)=Jaie;J(3,2)=Jaie;J(3,3)=0;J(3,4)=Jnie;J(3,5)=Jnie;J(3,6)=Jgii;
par.J=J;

%gradients:
gi=1/(par.invgi);c1=par.c1;gammai=par.gammai;
% Jnsmin=0.21;
Jnsmin=0.225;
Jnsmax=0.42; %all areas monostable [0.21 0.42]

%%------------------------------------------------------

%SPINE COUNT DATA (Elston, several papers):
spinec=[643 1201 2429 2100 3000 -10 -10 2077 3200 3200 -10 4812 -10 -10 4812 8337 6488 ... %46d
    2572 -10 -10 7800 6600 2294 -10 7800 7800 7260 7800 7000 8337 -10 6841 6500 ...
    -10 2316 -10 8337 -10 6825 6488]; %24c
spinec(35)=-10;spinec(35)=-10;
%age factor:
AF=ones(1,40);
AF([4 5 17 21 22 26 39 40])=AF([4 5 17 21 22 26 39 40]).*1.15; %5yo, 15% increase
AF([9 10 23])=AF([9 10 23]).*1.30; %10yo, 30% increase
par.spine=spinec;
spinec=spinec.*AF; %age correction successful
indice=find(spinec<0); %areas with no spine count data (spinec<0)
spinec(indice)=0;
par.spineaf=spinec;hierVals2=spinec./max(spinec);

%now the ones based on hierarchical positions:
hierVals2(indice)=hierVals(indice);hierVals2=hierVals2';

%%------------------------------------------------------

%gradient with real spine count and hierarchycal values:
Jnsgrad=(Jnsmin+hierVals2*(Jnsmax-Jnsmin))';

%NMDA gradient
% h_nmda=(nmda-min(nmda))./(max(nmda)-min(nmda));
% nmda_lip=Jnsgrad(35)+Jnc+0.25;
% nmda_min=0.35;nmda_max=(nmda_lip-nmda_min)./h_nmda(35)+nmda_min;
% 
% nmda_grad=nmda_min+(nmda_max-nmda_min).*h_nmda;
% Jniegrad=nmda_grad-Jnsgrad-0.0107;

% logistic function to infer Jie
Jniegrad=myfit_parietal(nmda)'-Jnsgrad-0.0107;

par.Jnsgrad=Jnsgrad;par.Jniegrad=Jniegrad;

%GABA gradient
zeta=c1*taug*gammai./(gi-taug*gammai*c1.*Jgii);
I0i=0.26;
beta=taug*gammai*(c1*I0i+gi*par.r0-par.c0)./(gi-taug*gammai*par.c1.*Jgii);

E_I_ratio=nmda./gaba;
gaba_grad=-(Jnsgrad+Jniegrad+Jnc)./E_I_ratio;
Jneigrad=gaba_grad-Jgii/2;

par.zeta=zeta;par.beta=beta;
par.Jnsgrad=Jnsgrad;par.Jniegrad=Jniegrad;par.Jgii=Jgii;par.Jneigrad=Jneigrad;

%background inputs
I0e=0.3294-((Jnsgrad-Jnsgrad(35))+2*(Jneigrad.*Jniegrad-Jniegrad(35)*Jneigrad(35))*zeta).*Sp-(Jneigrad-Jneigrad(35))*beta;
par.I0e=I0e;


par.inputbg=zeros(3,Nareas);
par.inputbg(1,:)=I0e;par.inputbg(2,:)=I0e;
par.inputbg(3,:)=I0i;


%-----------
% inter-areal projections:

flnM=fln(Areas,Areas);
slnM=sln(Areas,Areas);
flnM=1.2.*flnM.^(0.3); % range compression
%we properly normalize the FLNs entering each area:
norm=sum(flnM,2);
for i=1:Nareas
    flnM(i,:)=flnM(i,:)/norm(i,1);
end

par.flnM=flnM;par.slnM=slnM;
%we transform the NxN distance matrix into NxN delay matrix:
% wires=wiring(Areas,Areas);
% par.delay=round(1+wires./(1500*par.dt)); %v=1.5m/s
%delays given now in units of dt=0.5ms


%W(areapost,areapre), E/I balance:
par.We=par.G*flnM;zeta2=2.*c1*taug*gammai.*Jneigrad./(c1*taug*gammai*Jgii-gi);
par.Wi=(1./zeta2).*par.We;
par.Wi=1.2.*par.We;

%let's introduce a gradient for the long-range projections We, Wi as well.
%this gradient will have the same slope as for the local case, and the
%strongest value will be as in the nongradient case:
slopee=(Jnsgrad/max(Jnsgrad))';
slopei=(Jniegrad/max(Jniegrad))';
egrad=slopee*ones(1,Nareas);igrad=slopei*ones(1,Nareas);
par.We=par.We.*egrad;par.Wi=par.Wi.*igrad; %done


%FB is biased towards being net inhibitory, FF towards net excitatory
%The deviation is assumed to be proportional to SLN.
lambdae=sln;
lambdai=ones(Nareas,Nareas)-sln;

frontal=[10 9 14 31 19 13 20 34 38 36 33 22 21 26 25 17 40]; %areas in frontal lobe

%%We cap the inhibitory long-range strength to FEF from frontal
%%areas.
for i=1:2 %we consider as targets 8m and 8l
    for j=1:length(frontal)
        x=frontal(i);
        y=frontal(j);
        maxi=0.1; %this means long-range inhibition to FEF tops at maxi
        %lambdai(x,y)
        if lambdai(x,y)>maxi
            lambdai(x,y)=maxi;
        end
    end
end

a = zeros(Nareas, Nareas);
a(:, to_keep) = par.We(:, to_keep);

par.We=a;

par.We=par.We.*lambdae;par.Wi=par.Wi.*lambdai;