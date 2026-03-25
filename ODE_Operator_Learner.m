% This experiment learns the transport operator for the 
% one-dimensional ODE
% dx(t)/dt = -x(t)^3 = f(x(t)).    (*)
% This is achieved by using random sampled points (x(t),x(t+dt)) to learn
% the transport flow map T(x;dt) = x + f(x)*dt, utilising regression to estimate
% f as a general third-order polynomial. We then apply the learnt operator 
% to push forwards an initial distribution of x points, and compare this 
% with the true pushforward through (*).

rng('default')

% Parameters:
dt = 2^-10; % Time increment.
N  = 10000; % Number of sampled points.

% True drift function:
f = @(x) -x.^3;

% Sample initial data from a distribution. 
x = randn(N,1); % Initial points.
y = x + f(x)*dt; % Next states of the initial points.

% Learn f_estimate for f using least-squares regression
X = [ones(N,1),x,x.^2,x.^3];
theta = X\((y-x)/dt);
f_estimate = @(x) theta(1) + theta(2)*x + theta(3)*x.^2 + theta(4)*x.^3;
fprintf('Learnt drift: f_estimate(x) = %.4f + %.4f x  + %.4f x^2 + %.4f x^3\n',theta(1),theta(2),theta(3),theta(4))

% Simulate pushforward distribution:
y_estimate = x + f_estimate(x)*dt;

% Plot the distributions for comparison:
figure(1);
sgtitle('Learning the Transport Operator for $\dot{x}=-x^3$','Interpreter','latex','FontSize',16)

subplot(2,2,1)
histogram(y,-4:0.05:4,'Normalization','pdf','FaceColor',[0 0 1],'EdgeColor',[0 0 1])
title('True Pushforward','Interpreter','latex','FontSize',14)
xlabel('$y=x(t)+f(x(t))\Delta t$','Interpreter','latex','FontSize',12)
ylabel('Density','Interpreter','latex','FontSize',12)

subplot(2,2,2)
histogram(y_estimate,-4:0.05:4,'Normalization','pdf','FaceColor',[0 0 1],'EdgeColor',[0 0 1])
title('Learnt Pushforward','Interpreter','latex','FontSize',14)
xlabel('$\hat{y}=x(t)+\hat{f}(x(t))\Delta t$','Interpreter','latex','FontSize',12)
ylabel('Density','Interpreter','latex','FontSize',12)

subplot(2,2,3)
histogram(y-y_estimate,-4:0.05:4,'Normalization','pdf','FaceColor',[0 0 1],'EdgeColor',[0 0 1])
title('Difference','Interpreter','latex','FontSize',14)
xlabel('$y-\hat{y}$','Interpreter','latex','FontSize',12)
ylabel('Density','Interpreter','latex','FontSize',12)

% Save the figure:
if N == 10000
    saveas(gcf,'ODE_Operator_Learner_10000.eps','epsc')
end