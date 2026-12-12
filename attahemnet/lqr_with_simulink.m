model = 'lqr_simulink'
load_system(model)
set_param(model,'StopTime','5');
styles = {'-.','--','-'};
legendLabels = strings(length(R),1);
Q = eye(3);
for i  = 1: length(Q11)
        Q(1,1) = Q11(i);
        K = lqr(A,B,Q,R(i));
        set_param([model '/lqr_block'],...
                         'Gain',mat2str(-K,6));
        simOut = sim(model);
        results = simOut;

        subplot(2,2,1)
        plot(x1.Time, x1.Data,'LineStyle', styles{i})
        legendLabels(i) = "Q11 = " + Q11(i) + "; R = " + R(i);
        grid on
        hold on
        ylabel('x1')
        ylim([-.5 2.5])
        xlim([0 5])


        subplot(2,2,2)
        plot(x2.Time, x2.Data,'LineStyle', styles{i})
        grid on
        hold on
        ylabel('x2')
        ylim([-1.5 1.25])
        xlim([0 5])

        subplot(2,2,3)
        plot(x3.Time, x3.Data,'LineStyle', styles{i})
        grid on
        hold on
        ylabel('x3')
        ylim([-3.5 1])
        xlim([0 5])

        subplot(2,2,4)
        plot(u.Time, u.Data,'LineStyle', styles{i})
        grid on
        hold on
        ylim([-30 5])
        xlim([0 5])
        ylabel('u')
        xlabel('Time (seconds)')
end
subplot(2,2,1)
legend(legendLabels, 'Location', 'best')

