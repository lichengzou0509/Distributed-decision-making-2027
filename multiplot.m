function multiplot(plot_figure, areaList, dt, triallength, rate, par)
    %plot, 40-areas; optionally to change the numbers
    % close all;
    
    Nareas=length(areaList);
    
    blue1=[.1 .6 .8];purple1=[.6 0 .5];
    
    if plot_figure == 6
        chosenones=[1 8 35 27 33 40];
        figure('Position',[50,50,800,400]);
        hold on;
    elseif plot_figure == 20
        chosenones=1:20;
        figure('Position',[50,50,800,400]);
        hold on;
    elseif plot_figure == 40
        chosenones=1:40;
        figure('Units', 'pixels', 'Position', [100, 100, 1200, 2500]);
        hold on;
    end
    
    to_show=length(chosenones);
    save_winning_onset=zeros(1,to_show);
    
    for kkk=1:to_show
      if plot_figure == 6
          subplot(2,3,kkk)
      elseif plot_figure == 20
          subplot(4,5,kkk)
      elseif plot_figure == 40
          subplot(8,5,kkk)
      end
    
      k=chosenones(kkk);
    
      Tmin=dt;Tmax=triallength;
      
      % firing rate of E,I
      r1=rate(1,Tmin/dt:Tmax/dt,k);
      r2=rate(2,Tmin/dt:Tmax/dt,k);
      r3=rate(3,Tmin/dt:Tmax/dt,k);
      
      % plot winning time and rate
      time=Tmin:dt:Tmax;
      time1=dt:dt:30;
    
      plot(time(1:10:end)-4,r1(1:10:end),'Color',blue1,'LineWidth',2.0);hold on;
      plot(time(1:10:end)-4,r2(1:10:end),'Color',purple1,'LineWidth',2.0);hold on;
      set(gca,'FontSize',18,'LineWidth',3,'TickLength',[0.01 0.01])
      
      stra=char(areaList(k));
      stra2=sprintf('%s',stra);
      title(stra2, 'FontSize', 18, 'FontWeight', 'normal')
      if k==1
          hleg=legend('Excit. A','Excit. B');
          set(hleg,'FontSize',12,'box','off');
      end
      maxi=1.3*max([r1(1000:end) r2(1000:end)]);
      topyaxis=max(maxi,2);topyaxis=max(topyaxis,20);
      ylim([-5 topyaxis]);%ylim([0 20]);
      if k==1
          ylim([-5 110]);
      elseif ismember(k, [7, 4, 5, 18])
          ylim([-0.1 5]);
      end
      topxaxis=par.triallength;%topxaxis=15;
      format short g;
      set(gca,'box','off');
      if kkk==1 || kkk==4
          ylabel('Rate (sp/s)');
      end
    
      if plot_figure == 6
          subplot(2,3,kkk)
          xlim([-0.1 1.6]);
          if kkk>3
              xlabel('Time (s)');
          end
      elseif plot_figure == 20
          subplot(4,5,kkk)
          xlim([-0.1 3.1]);
      elseif plot_figure == 40
          subplot(8,5,kkk)
          xlim([-0.1 2.1]);
      end
      
    end
end