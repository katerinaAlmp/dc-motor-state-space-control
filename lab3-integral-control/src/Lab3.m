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
zData = [];

%%
Tm = 0.58;
km = 221;
ku = 1/36; 
k0 = 0.24;
kt = 0.0038;

A = [0 (k0*ku)/kt; 0 -1/Tm];
B = [0; (kt*km)/Tm];
C = [1 0];
D = [0];

theta_ref = 5;

A_new = [A zeros(size(A,1),1); C 0];
B_new = [B; 0];
B_ref = [zeros(size(A,1),1); -1];

%επιλεγμενοι πολοι
p = [-4 -4.01 -4.02];
Kp = place(A_new, B_new, p);


K = Kp(1:end-1);    %απο το πρωτο στοιχειο του πινακα Κp μεχρι το προτελευταιο
Ki = Kp(end);       %το τελευταιο στοιχειο του Κp

%%
y_r = 2;
z = 0;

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
    e = C*x - theta_ref; 
    z = z + e*(toc - t); %dz=e

    u = -K*x - Ki*z;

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
    zData = [zData z];

end 

% OUTPUT ZERO CONTROL SIGNAL TO STOP MOTOR  %
analogWrite(a, 6, 0);
analogWrite(a, 9, 0);

disp(['End of control Loop. Press enter to see diagramms']);
pause();

%%
figure(1);
plot(timeData, positionData);
xlabel('χρονος');
ylabel('θεση');
title('position');

figure(2);
plot(timeData,velocityData);
xlabel('χρονος');
ylabel('ταχυτητα');
title('velocity');

figure(3);
plot(timeData, uData);
xlabel('χρονος');
ylabel('ελεγχος');
title('εισοδος ελεγχου');

figure(4);
plot(timeData, positionData);
hold on;
plot (timeData, theta_ref*ones(size(timeData)));
xlabel('χρονος');
ylabel('θεση');
legend('Πραγματικη θεση', 'Επιθυμητη θεση')
title('Συγκριση πραγματικησ και επιθυμητησ θεσης');

figure(5);
plot(timeData, zData);
xlabel('χρονος');
ylabel('z');
title('ολοκληρωση');
