function y = ackerman(A,B,C,D,p)
lambdas = eig(A)
C_ = [B A*B, A^2*B];
C_rank = rank(C_);
A_size = size(A);
if C_rank ~= A_size(1)
    error("System is not contrallable")
else
    fprintf('systme is contralable\n')
end
[a,b] = ss2tf(A,B,C,D);
syms s
poles_new = poly(p);
alpha_s = poly2sym(poly(p),s)
alpha_A = poles_new(1)*A^3 + poles_new(2)*A^2 + poles_new(3)*A + poles_new(4)*eye(3)
e_t3 = [0 0 1];
F = -e_t3*inv(C_)*alpha_A
X_new = (A+B*F)
desired_poles = eig(X_new)

sys = ss(X_new,B, F,0)
x0 = [1;1;1]
[U,T,X] = initial(sys,x0);

subplot(2,2,1)
plot(T,X(:,1))
ylabel('x1')

subplot(2,2,2)
plot(T,X(:,2))
ylabel('x2')

subplot(2,2,3)
plot(T,X(:,3))
ylabel('x3')

subplot(2,2,4)
plot(T,U)
ylabel('u')
