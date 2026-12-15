% locate the time step when the winning population reaches a certain value

function [index]=find_reach_threshold_time(r1,r2,thr) % thr: threshold
    r1=r1(100:end);r2=r2(100:end);
    if mean(r1(end-30:end))-mean(r2(end-30:end))>1.5
        thr_index=find(r1>=thr);
        index=thr_index(1);
        index=index+99;
    elseif mean(r2(end-30:end))-mean(r1(end-30:end))>1.5
        thr_index=find(r2>=thr);
        index=thr_index(1);
        index=index+99;
    end
end