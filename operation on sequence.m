%% Main value
x1 = [1,2,3,4,5,6];
x2 = [1,2,4,5,6,7];

t = 0:1:5;



%% Addition Operation
z = x1 + x2;

subplot(4,3,1);
stem(t,x1);
title('x1 plot');
xlabel('time');
ylabel('Value');


subplot(4,3,2);
stem(t,x2);
title('x2 plot');
xlabel('time');
ylabel('Value');

subplot(4,3,3);
stem(t,z);
title('Addition plot');
xlabel('time');
ylabel('Value');


%% Multiplication

zz = x1.*x2;

subplot(4,3,4);
stem(t,zz);
title('Multiplication plot');
xlabel('time');
ylabel('Value');

%% Folding

% top to down
foldX1 = -x1;
foldX2 = -x2;


subplot(4,3,5);
stem(t,foldX1);
title('folding x1 plot');
xlabel('time');
ylabel('Value');


subplot(4,3,6);
stem(t,foldX2);
title('folding x2 plot');
xlabel('time');
ylabel('Value');


%fold with reverse time

foldX11 = -x1;
foldX22 = -x2;
foldT = -t;


subplot(4,3,7);
stem(foldT,foldX11);
title('folding x11 plot');
xlabel('time');
ylabel('Value');


subplot(4,3,8);
stem(foldT,foldX22);
title('folding x22 plot');
xlabel('time');
ylabel('Value');

%% Shifting

%right
rightShift = t+1;


subplot(4,3,9);
stem(rightShift,x1);
title('right shift plot');
xlabel('time');
ylabel('Value');


%left

leftShift = t-1;


subplot(4,3,10);
stem(leftShift,x2);
title('left shift plot');
xlabel('time');
ylabel('Value');