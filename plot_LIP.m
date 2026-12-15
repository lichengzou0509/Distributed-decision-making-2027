% Plot LIP activity for Fig 3A (easy: contrast 0.9, hard: contrast 0.01)
% close all;
Nareas=length(areaList);

k=35;

dark_brown = [0.4, 0.26, 0.13];light_brown = [0.87, 0.72, 0.53];
dark_green = [0.0, 0.5, 0.0];light_green = [0.56, 0.93, 0.56];

if contrast==0.9
  figure('Position',[50,50,500,400]);
  Tmin=dt;Tmax=triallength;
  
  % firing rate of E,I
  r1=rate(1,Tmin/dt:Tmax/dt,k);
  r2=rate(2,Tmin/dt:Tmax/dt,k);
  r3=rate(3,Tmin/dt:Tmax/dt,k);
  
  % plot winning time and rate
  time=Tmin:dt:Tmax;
  time1=dt:dt:30;

  plot(time(1:10:end)-4,r1(1:10:end),'Color',dark_brown,'LineWidth',1.0);hold on;
  plot(time(1:10:end)-4,r2(1:10:end),'Color',light_brown,'LineWidth',1.0);hold on;
  set(gca,'FontSize',8,'LineWidth',1,'TickLength',[0.01 0.01])
  
  stra=char(areaList(k));
  stra2=sprintf('%s',stra);
  title(stra2, 'FontSize', 8, 'FontWeight', 'normal')
  if k==1
      hleg=legend('Excit. A','Excit. B');
      set(hleg,'FontSize',12,'box','off');
  end
  maxi=1.3*max([r1(1000:end) r2(1000:end)]);
  topyaxis=max(maxi,2);topyaxis=max(topyaxis,20);
  ylim([-5 topyaxis]);%ylim([0 20]);
  if k==1
      ylim([-5 110]);
  elseif ismember(k, [7, 10, 4, 5, 18])
      ylim([-0.1 5]);
  end
  topxaxis=par.triallength;%topxaxis=15;
  format short g;
  set(gca,'box','off');
  ylabel('Rate (sp/s)');
  xlabel('Time (s)');
  
  if k==35
      ylim([-1 40]);
  end

elseif contrast==0.01
  Tmin=dt;Tmax=triallength;
  
  % firing rate of E,I
  r1=rate(1,Tmin/dt:Tmax/dt,k);
  r2=rate(2,Tmin/dt:Tmax/dt,k);
  r3=rate(3,Tmin/dt:Tmax/dt,k);
  
  % plot winning time and rate
  time=Tmin:dt:Tmax;
  time1=dt:dt:30;

  hold on;

  plot(time(1:10:end)-4,r1(1:10:end),'Color',dark_green,'LineWidth',1.0);hold on;
  plot(time(1:10:end)-4,r2(1:10:end),'Color',light_green,'LineWidth',1.0);hold on;
  set(gca,'FontSize',8,'LineWidth',1,'TickLength',[0.01 0.01])

  maxi=1.3*max([r1(1000:end) r2(1000:end)]);
  topyaxis=max(maxi,2);topyaxis=max(topyaxis,20);
  ylim([-5 topyaxis]);%ylim([0 20]);

  topxaxis=par.triallength;%topxaxis=15;
  format short g;
  set(gca,'box','off');
  ylabel('Rate (sp/s)');
  xlabel('Time (s)');
  
  if k==35
      ylim([-1 40]);
  end

  xlim([3.8-4,6-4]);
  set(gcf, 'Units', 'centimeters');
  set(gcf, 'Position', [5, 5, 4.25, 3.7]);
end