Nareas=length(areaList);
chosenones=[9:11,13,14,16,17,19:22,24,25,28:40];
chosenones=35;
to_show=length(chosenones);

save_reaching_time=zeros(1,40);

Tmin=dt;Tmax=triallength;
total_rate_1=zeros(1,length(Tmin/dt:Tmax/dt));
total_rate_2=zeros(1,length(Tmin/dt:Tmax/dt));

for kkk=1:to_show
  k=chosenones(kkk);    
  time=Tmin:dt:Tmax;
  
  % firing rate of E,I
  r1=rate(1,Tmin/dt:Tmax/dt,k);
  r2=rate(2,Tmin/dt:Tmax/dt,k);

  total_rate_1=total_rate_1+r1;
  total_rate_2=total_rate_2+r2;
end

thre_=12;
mean_rate_1=total_rate_1/to_show;mean_rate_1_=mean_rate_1(1:10:end);
mean_rate_2=total_rate_2/to_show;mean_rate_2_=mean_rate_2(1:10:end);
reaching_step=find_reach_threshold_time(mean_rate_1_,mean_rate_2_,thre_);

if mean_rate_1(end)- mean_rate_2(end)>10
    reaching_time=time(reaching_step*10-9);
end
if mean_rate_2(end) - mean_rate_1(end)>10
    reaching_time=time(reaching_step*10-9);
end
