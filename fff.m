function y_m=fff(t,u,y)
n = 5;
eta = 0.1;


y_m = zeros(1,size(t,2));
o1 =zeros(n,1);

v = [3 3 3 3 3];
w1 = unifrnd(-1,1,[n 1]);
c = [-1 -0.5 0 0.5 1]';

error = zeros(size(t,2),1);

for i = 2:size(t,2)
   
    
    input = [u(i)];
    
    for k = 1: n
        
        o1(k,1) = exp(-0.5 * ( norm(input - c(k,:)) / v(k)));
        
    end
    
    net2 = w1' * o1 ;
    o2 = net2;
    
    y_m(i) = o2;
    
    e = y(i) - y_m(i);
    
    error(i) = abs(e);
    
    ck = c;
    vk = v;
    
    for k = 1:n
        
        c(k,:) = ck(k,:) + eta * e * w1(k) * ((input - ck(k,:)) ./ vk(k)^2) * o1(k);
        v(k) = vk(k) + eta * e * w1(k) * ((norm(input - ck(k,:)))^2 / vk(k)^3) * o1(k);
        
    end
    
    w1 = w1 + eta * e * o1;

end
end