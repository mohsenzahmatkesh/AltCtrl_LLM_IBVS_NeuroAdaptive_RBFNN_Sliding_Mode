d_base = load('NoNN_NoLPF_Kp_15_Kd_7.5_Kq_0.8_z_2.mat'); % IBVS-SMC
d_prop = load('NN_LPF_Kp_15_Kd_7.5_Kq_0.8_z_2.mat');     % OBS-RBFNN-IBVS-SMC

for ch = {'u1', 'u2', 'u3', 'u4'}
    c = ch{1};
    m_base = max(abs(d_base.(c)(:)));
    m_prop = max(abs(d_prop.(c)(:)));
    fprintf('%s | IBVS-SMC = %.4f | OBS-RBFNN-IBVS-SMC = %.4f | Reduction = %.1f%%\n', ...
            c, m_base, m_prop, 100 * (m_base - m_prop) / m_base);
end