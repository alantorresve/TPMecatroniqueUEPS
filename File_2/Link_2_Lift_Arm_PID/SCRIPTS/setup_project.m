function setup_project(projectRoot)
% Relink packaged CAD files using supported Simulink parameters.
if nargin < 1, projectRoot = fileparts(fileparts(mfilename('fullpath'))); end
models = {'Lift_Arm','Lift_Arm_Hydraulic','Lift_Arm_PID'};
for k=1:numel(models)
    n=models{k}; f=fullfile(projectRoot,'MODELS',[n '.slx']);
    assert(isfile(f),'Missing %s',f);
    load_system(f);
    blocks=find_system(n,'LookUnderMasks','all','FollowLinks','off','Type','Block');
    changed=0;
    for j=1:numel(blocks)
        params=get_param(blocks{j},'ObjectParameters');
        if ~isfield(params,'ExtGeomFileName'), continue; end
        old=get_param(blocks{j},'ExtGeomFileName');
        [~,base,ext]=fileparts(old);
        if ~isempty(base) && strcmpi(ext,'.STEP')
            candidate=fullfile(projectRoot,'CAD',[base ext]);
            assert(isfile(candidate),'Missing CAD dependency: %s',candidate);
            set_param(blocks{j},'ExtGeomFileName',candidate);
            changed=changed+1;
        end
    end
    save_system(n,f);
    fprintf('%s: relinked %d CAD references\n',n,changed);
end
end

