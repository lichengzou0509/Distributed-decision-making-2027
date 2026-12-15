
Nareas=length(areaList);
to_show=length(to_choose);

save_winning_onset=zeros(1,40);
save_winning_rate=zeros(1,40);
save_reaching_time=0.00001.*ones(1,40);
save_reaching_rate=zeros(1,40);

for kkk=1:to_show
  k=to_choose(kkk);
  winning_onset=NaN; winning_rate=NaN; reaching_time=NaN;
  Tmin=dt;Tmax=triallength;
  time=Tmin:dt:Tmax;
  
  % firing rate of E,I
  r1=rate(1,Tmin/dt:Tmax/dt,k);r1_=r1(1:10:end);
  r2=rate(2,Tmin/dt:Tmax/dt,k);r2_=r2(1:10:end);

  % winning onset
  maximum=max(mean(r1(end-50:1:end)),mean(r2(end-50:1:end)));
  winning_step=find_winning_time(r1_,r2_,0.5);

  % generate winning onset and winning rate
  if r1(end)- r2(end)>2
      winning_onset=time(8000+winning_step*10-9);
      winning_rate=r1(8000+winning_step*10-9);
  end
  if r2(end) - r1(end)>2
      winning_onset=time(8000+winning_step*10-9);
      winning_rate=r2(8000+winning_step*10-9);
  end
  save_winning_onset(k)=winning_onset;
  save_winning_rate(k)=winning_rate;

  % plot threshold reaching time
  if k==27
      thre_=maximum-(maximum-winning_rate)/10;
  elseif k==15
      thre_=maximum-(maximum-winning_rate)/10;
  else
      thre_=maximum-(maximum-winning_rate)/3;
  end
  
  reaching_step=find_reach_threshold_time(r1_,r2_,thre_);
  if r1(end)- r2(end)>2
      reaching_time=time(reaching_step*10-9);
  end
  if r2(end) - r1(end)>2
      reaching_time=time(reaching_step*10-9);
  end

  save_reaching_time(k)=reaching_time;
  save_reaching_rate(k)=thre_;

end

save_ramping_speed=(save_reaching_rate-save_winning_rate)./(save_reaching_time-save_winning_onset);




