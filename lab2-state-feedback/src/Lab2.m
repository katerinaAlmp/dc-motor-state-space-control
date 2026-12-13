% delete(instrfind({'Port'}, {'COM4'}));
% a = arduino('COM4');

V_7805 = 5.4;
Vref_arduino = 4.96;

analogWrite(a, 6, 0);
analogWrite(a, 9, 0);

positionData = [];
velocityData = [];
uData = [];
timeData = [];
%%
%paradeigma 
Tm = 0.606;
km = 209.663;
ku = 1/36; 
k0 = 0.241;
kt = 0.0011;

A = [0 (k0*ku)/kt; 0 -1/Tm];
B = [0; (kt*km)/Tm];
C = [1 0];
D = [0];

theta_ref = 5;

%για το τελευταιο ερωτημα 
%omega1 = 6*pi/5;
%omega2 = 0.4*pi;
%omega3 = 0.1*pi;

%επιλεγμενοι πολοι
p = [-2 -2.01];

K = place(A,B,p);
N = 1 / (-C*inv(A-B*K)*B);

%%
y_r = 2;

% Set initial time to zero
t=0;

% CLOSE ALL PREVIOUS FIGURES FROM SCREEN
close all

% WAIT A KEY TO PROCEED
disp(['Connect cable from Arduino to Input Power Amplifier and then press enter to start controller']);
pause()

% START CLOCK
tic
 
while(t<5)  
    
	velocity = analogRead(a, 3);
	position = analogRead(a, 5);

	theta = 3 * Vref_arduino * position / 1023;

	vtacho = 2 * (2 * velocity * Vref_arduino / 1023 - V_7805);
    
    x = [theta; vtacho];

    %theta_ref = 5+2*sin(omega1*t);
    
    u = -K*x + N*theta_ref;

    if u > 0
		analogWrite(a, 6, 0);
		analogWrite(a, 9, min(round(u / 2 * 255 / Vref_arduino), 255));
	else
		analogWrite(a, 9, 0);
		analogWrite(a, 6, min(round(-u / 2 * 255 / Vref_arduino), 255));
    end
	
    % Set time to current time
	t = toc;

	% Update matrices with information    
	timeData = [timeData t];
	positionData = [positionData theta];
	velocityData = [velocityData vtacho];
    uData = [uData u];

end 

% OUTPUT ZERO CONTROL SIGNAL TO STOP MOTOR  %
analogWrite(a, 6, 0);
analogWrite(a, 9, 0);

disp(['End of control Loop. Press enter to see diagramms']);
pause();

%% 
figure(1);
plot(timeData,positionData);
xlabel('χρόνος');
ylabel('θέση');
title('position');

figure(2);
plot(timeData,velocityData);
xlabel('χρόνος');
ylabel('ταχύτητα');
title('velocity');

figure(3);
plot(timeData, uData);
xlabel('χρόνος');
ylabel('έλεγχος');
title('είσοδος ελέγχου');

theta_ref =@(t) 5+2*sin(omega1*t);
figure(4);
plot(timeData, positionData);
hold on;
plot(timeData, theta_ref*ones(size(timeData)));
%plot (timeData,arrayfun(theta_ref,timeData));
xlabel('χρόνος');
ylabel('θέση');
legend('Πραγματική θέση', 'Επιθυμητή θέση')
title('Σύγκριση πραγματικής και επιθυμητής θέσης');
