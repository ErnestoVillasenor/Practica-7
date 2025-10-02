function dx = Mse(t, x)
    Ra = 2;      
    La = 0.023;   
    Kt = 0.01;    
    Ke = 0.01;   
    J = 0.001;    
    b = 0.0012;   
    Va = 5;  

    dx = zeros(2,1);
    dx(1) = (Va - Ra * x(1) - Ke * x(2)) / La;
    dx(2) = (Kt * x(1) - b * x(2)) / J;
end

[t, x] = ode45(@Mse, [0 10], [0; 0]);

figure;
plot(t, x(:,1), 'b', 'LineWidth', 1.5);
hold on;
plot(t, x(:,2), 'r', 'LineWidth', 1.5);
hold off;

xlabel('Tiempo (s)');
ylabel('Magnitud');
title('Motor DC');
legend('Corriente(A)', 'Velocidad Angular (rad/s)');
grid on;