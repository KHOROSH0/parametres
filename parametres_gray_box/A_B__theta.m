function [A,B] = A_B__theta(a,b,K,B_)
    B = B_;
    A = [0 1; -b -a] + eye(2,2);;
end