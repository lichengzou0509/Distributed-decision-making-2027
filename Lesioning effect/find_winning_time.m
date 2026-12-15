% locate the time step where one population wins
function [index]=find_winning_time(r1,r2,diff)
N=length(r1);
m=1;
% if mean(r1(end-30:end))-mean(r2(end-30:end))>0.3
if mean(r1(end-30:end))-mean(r2(end-30:end))>2
    i=1;m=1;
    while m
         difference_list=r1(800+i:1:800+i+300)-r2(800+i:1:800+i+300);
         q=find(difference_list<diff);
         if q
             m=1;
         else
             m=0;
         end
         i=i+1;
    end
 index=i-1;    
% elseif mean(r2(end-30:end))-mean(r1(end-30:end))>0.3
elseif mean(r2(end-30:end))-mean(r1(end-30:end))>2
    i=1;m=1;
    while m
         difference_list=r2(800+i:1:800+i+300)-r1(800+i:1:800+i+300);
         q=find(difference_list<diff);
         if q
             m=1;
         else
             m=0;
         end
         i=i+1;
    end
 index=i-1;
else
    index=0;
end

