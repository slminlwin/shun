  %play_rigid_EC_feedback_screening_v1.1
%2025/8/13 edited by Hyosun --
% -------edit pattern duration
%2025/08/12 edited by Jehyoung --------- screening exp for feedback neurons
%EDR duration tim t : 1790s                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
%%%%%%%%list of patterns to be created in this script%%%%%%%%%%
%pattern01_uniform_field_rowCompressed_gs2 
%pattern02_starf_yr_gs05
%pattern03_blank
%pattern04~07_bar_R/L_12p_4/8pwidth
%pattern08~09_bar_r/l_10s0
%pattern10~11_grating_R/L_12p_4pwidth
%pattern12~13_igrat_R/L
%pattern14~15_starfield_R/L
%pattern16~21_spot_R/L_fview12p_2/4/6pwidth
%pattern22~27_spot_up_R/L_24p_2/4/6pwidth
%pattern28~35_looming_R/L_15/30/45/60deg_rv20
%pattern36~41_looming_R/L_45deg_rv10/40/80
%pattern42~43_spot_r/l_10s33333333333333333333


tic;
disp('(t=0) play_rigid_EC_feedback_screening_v2 started');


PWMVoltage=0;

nBlock=6;
%idxBlock_RunClosedLoopAfter=4;

Panel_com('set_ao',[4  32767*sign((PWMVoltage>0)-0.5)]);

%flashing the display
for j=1:4
    Panel_com('all_on');
    pause(0.25);
    Panel_com('all_off');
    pause(0.25);
end
Panel_com('set_pattern_id',1);

pause(2);


%%%%%%%%%%% pattern id %%%%%%%%%%%%%%%
patID_to_be_tested=4:55; % blank 포함하면 3부터! 안 포함하면 4부터!
%%%%%%%%%%% 10s pattern id %%%%%%%%%%%
longPatIdx=[8,9,42,43,48,49,54,55];

Dur=ones(1,patID_to_be_tested(end))*3;
Dur(longPatIdx)=10;



for idx_block=1:nBlock
    Panel_com('set_mode',[0 0]);
    
    
    play_order=randperm(length(patID_to_be_tested));
    % play_order=1:length(patID_to_be_tested);

    for idx=play_order
        Panel_com('set_pattern_id',1);
        Panel_com('set_position',[1 1]);
        Panel_com('set_pattern_id',patID_to_be_tested(idx));
        Panel_com('send_gain_bias',[50 0 0 0]);
        Panel_com('start');
        Panel_com('set_ao',[4  -sign((PWMVoltage>0)-.5)*patID_to_be_tested(idx)/60*32767]);

        pause(Dur(patID_to_be_tested(idx)));
        
        Panel_com('stop');
        pause(0.03);
        Panel_com('set_ao',[4  32767*sign((PWMVoltage>0)-.5)]);
        pause(0.03)
        Panel_com('set_pattern_id',1);
        pause(1.44);
  end
    
    disp(['(t=' num2str(round(toc)                                                         ) 's) ' num2str(idx_block) ' cycle has ended']);  %block ?? ????? 
    
  

    %closed-loop grating session
    % if(sum(idx_block==idxBlock_RunClosedLoopAfter)>0)
    %     5sec: turn grating clockwise
    %     Panel_com('set_pattern_id',2);
    %     Panel_com('set_position',[1 3]);
    % 
    %     Panel_com('send_gain_bias',[-50 0 0 0]);
    %     Panel_com('set_mode',[1 0]);
    %     Panel_com('start');
    %     Panel_com('set_ao',[4  0]);
    %     disp(['(t=' num2str(round(toc)) 's) ' 'closed-loop grating session started']);
    %     pause(20);
    %     Panel_com('stop');
    %     Panel_com('set_pattern_id',1)
    % end
end

disp('play_rigid_EC_feedback_screening_v2 has ended');