fileList = {
    'NN_LPF_Kp_15_Kd_7.5_Kq_0.8_z_2.mat',     % OBS-RBFNN-IBVS-SMC
    'NN_NoLPF_Kp_15_Kd_7.5_Kq_0.8_z_2.mat',  % RBFNN-IBVS-SMC
    'NoNN_LPF_Kp_15_Kd_7.5_Kq_0.8_z_2.mat',  % OBS-IBVS-SMC
    'NoNN_NoLPF_Kp_15_Kd_7.5_Kq_0.8_z_2.mat' % IBVS-SMC
};
names = {'OBS-RBFNN-IBVS-SMC', 'RBFNN-IBVS-SMC', 'OBS-IBVS-SMC', 'IBVS-SMC'};
err_vars = {'x1_err','x2_err','x3_err','x4_err','y1_err','y2_err','y3_err','y4_err'};

for i = 1:4
    d = load(fileList{i});
    t = d.tout(:);
    
    e_sum = zeros(size(t));
    for k = 1:8
        e_sum = e_sum + abs(d.(err_vars{k})(:));
    end
    itae_full = trapz(t, t .* e_sum);
    
    idx_ss = t >= 5;
    itae_ss = trapz(t(idx_ss), t(idx_ss) .* e_sum(idx_ss));
    
    U = [d.u1(:), d.u2(:), d.u3(:), d.u4(:)];
    isu = trapz(t, sum(U.^2, 2));
    tv  = sum(sum(abs(diff(U, 1, 1))));
    
    fprintf('%-20s | ITAE = %.4f | ITAE_ss = %.4f | ISU = %.4f | TV = %.4f\n', ...
            names{i}, itae_full, itae_ss, isu, tv);
end