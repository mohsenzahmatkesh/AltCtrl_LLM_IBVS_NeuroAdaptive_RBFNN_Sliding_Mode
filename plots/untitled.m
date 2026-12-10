close all;
figure;
% High-resolution window for massive font sizes (identical to other plots)
set(gcf, 'Position', [100, 100, 1500, 1100]);
tl = tiledlayout(2, 1, 'TileSpacing', 'compact', 'Padding', 'compact');

% --- Reshape 24008x1 flattened logs into 3001x8 ---
D_true = reshape(dist_signal, 8, []).';
D_hat  = reshape(d_hat_out, 8, []).';
t_obs  = linspace(tout(1), tout(end), size(D_true, 1)).';

d_true_norm = vecnorm(D_true, 2, 2);
d_hat_norm  = vecnorm(D_hat, 2, 2);

% --- Same color palette as Image_Error_Comparison ---
colors_x = [0 0.447 0.741; 0 0 1; 0.3 0.75 0.93; 0 0.2 0.5];
colors_y = [0.85 0.325 0.098; 1 0 0; 0.635 0.078 0.184; 1 0.5 0];

% --- Tile 1: (a) Visual Residual Observer ---
nexttile(tl, 1);
hold on;
h1 = plot(t_obs, d_true_norm, 'k--', 'LineWidth', 2);
h2 = plot(t_obs, d_hat_norm,  'Color', colors_x(1,:), 'LineWidth', 2);
hold off;

xlim([0 3]);
ylim([0 2500]);
grid on;
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 38);
title('$\mathrm{(a)~Visual~Residual~Observer}$', 'Interpreter', 'latex', 'FontSize', 28);
ylabel('$\|\mathbf{d}_v\|_2$', 'Interpreter', 'latex', 'FontSize', 38);
legend([h1, h2], {'$\|\mathbf{d}_v\|_2$', '$\|\hat{\mathbf{d}}_v\|_2$'}, ...
    'Orientation', 'horizontal', 'Interpreter', 'latex', 'FontSize', 38, ...
    'Box', 'off', 'Location', 'northeast');

% --- Tile 2: (b) Sliding Manifold Convergence ---
s1_v = s1(:);
s2_v = s2(:);
s3_v = s3(:);
s4_v = s4(:);
t_s  = linspace(tout(1), tout(end), numel(s1_v)).';

nexttile(tl, 2);
hold on;
hs1 = plot(t_s, s1_v, 'Color', colors_x(1,:), 'LineWidth', 2);
hs2 = plot(t_s, s2_v, 'Color', colors_x(2,:), 'LineWidth', 2);
hs3 = plot(t_s, s3_v, 'Color', colors_y(1,:), 'LineWidth', 2);
hs4 = plot(t_s, s4_v, 'Color', colors_y(2,:), 'LineWidth', 2);
hold off;

xlim([0 30]);
ylim([-0.05 0.1]);
grid on;
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 38);
title('$\mathrm{(b)~Sliding~Manifold~Convergence}$', 'Interpreter', 'latex', 'FontSize', 28);
ylabel('$s_j$', 'Interpreter', 'latex', 'FontSize', 38);
xlabel('$\mathrm{Time~(s)}$', 'Interpreter', 'latex', 'FontSize', 38);
legend([hs1, hs2, hs3, hs4], {'$s_\phi$', '$s_\theta$', '$s_\psi$', '$s_z$'}, ...
    'Orientation', 'horizontal', 'Interpreter', 'latex', 'FontSize', 38, ...
    'Box', 'off', 'Location', 'northeast');

% --- Zoomed Inset inside Tile 1 (matching LineWidth and title FontSize) ---
ax_inset = axes('Position', [0.24, 0.61, 0.64, 0.19]);
box on; hold on;
plot(ax_inset, t_obs, d_true_norm, 'k--', 'LineWidth', 2);
plot(ax_inset, t_obs, d_hat_norm,  'Color', colors_x(1,:), 'LineWidth', 2);
hold off;
xlim(ax_inset, [0.2 10]);
ylim(ax_inset, [0 8]);
grid(ax_inset, 'on');
set(ax_inset, 'TickLabelInterpreter', 'latex', 'FontSize', 28);
title(ax_inset, '$\mathrm{Zoomed~Tracking~(0.2\mbox{--}10\,s)}$', 'Interpreter', 'latex', 'FontSize', 28);

outname = '/home/mohsen/AltCtrl_LLM_IBVS_NeuroAdaptive_RBFNN_Sliding_Mode/plots/Observer_And_Sliding_Surface.eps';
print(gcf, outname, '-depsc', '-r300');