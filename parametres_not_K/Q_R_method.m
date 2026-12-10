function [Q,R] = Q_R_method(A)
    theta = atan2(A(2,1),A(1,1));
    Q_for_QR = [cos(theta), -sin(theta); sin(theta), cos(theta)];
    R_for_QR = Q_for_QR'*A;
end