% delete(instrfind({'Port'}, {'COM4'}));
% a = arduino('COM4');

V_7805 = 5.4;
Vref_arduino = 4.96;

analogWrite(a, 6, 0);
analogWrite(a, 9, 0);

%%
positionData = [];
velocityData = [];
timeData = [];
theta_hatData = [];
vtacho_hatData = [];
uData = [];

Tm = 0.606;
km = 209.663;
ku = 1/36; 
k0 = 0.241;
kt = 0.0011;

A = [0 (k0*ku)/kt; 0 -1/Tm]; %αν πρεπει να το αλλαξω σε (-) ειναι στο 2ο στοιχειο του Α 
B = [0; (kt*km)/Tm];
C = [1 0];
D = [0];

%επιθυμητο χαρακτηριστικο πολυωνυμο 
desired_poles = [-14 -12];
p_d = poly(desired_poles);

%χαρακτηριστικο πολυωνυμο συστηματος 
p = poly(A);

%πινακας παρατηρησιμοτητας
W = [C; C*A];
W_inv = inv(W);
W_bar = inv([1 0; p(2) 1]);

%βρισκω τον πινακα L συμφωνα με το θεωρημα 
diff_p = p_d(2:end) - p(2:end);
L = W_inv*W_bar*diff_p';

%για τα κερδη
desired_poles_K = [-8 -8.01];
K = place(A, B, desired_poles_K);
Kr = 1 / (-C*inv(A-B*K)*B);

%%
u = 7;      %-(1ο)
position = analogRead(a, 5);
theta = 3 * Vref_arduino * position / 1023;
x_hat = [theta; 0];

%y_r = 2;      %-(2ο)
%theta_ref = 5;      %-(2o)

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
    y = C*x;

    %u = -K*x_hat + Kr*theta_ref;     %-(2ο);
    %u = min(10, max(-10, u));
    %παρατηρητης
    x_hat_dot = A*x_hat + B*u + L*(y - C*x_hat);
    x_hat = x_hat + x_hat_dot*(toc-t);

    theta_hat = x_hat(1);
    vtacho_hat = x_hat(2);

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
    theta_hatData = [theta_hatData theta_hat];
    vtacho_hatData = [vtacho_hatData vtacho_hat];
    uData = [uData u];

end 

% OUTPUT ZERO CONTROL SIGNAL TO STOP MOTOR  %
analogWrite(a, 6, 0);
analogWrite(a, 9, 0);

disp(['End of control Loop. Press enter to see diagramms']);
pause();

%%
figure(1);
plot(timeData, positionData);
title('Πραγματικη θεση');

figure(2);
plot(timeData, velocityData);
title('Πραγματικη ταχυτητα');

figure(3);
plot(timeData, uData);
title('εισοδος ελεγχου');

figure(4);
plot(timeData, positionData);
hold on;
plot(timeData, theta_hatData);  
xlabel('χρονος');
ylabel('θεση');
legend('Πραγματικη θεση', 'Εκτιμωμενη θεση');
title('Συγκριση πραγματικησ και εκτιμωμενησ θεσης');

figure(5);
plot(timeData, velocityData);
hold on;
plot(timeData, vtacho_hatData);
xlabel('χρονοσ');
ylabel('ταχυτητα');
legend('Πραγματικη ταχυτητα', 'Εκτιμωμενη ταχυτητα');
title('Συγκριση πραγματικησ και εκτιμωμενησ ταχυτητα');

figure(6);
plot(timeData, positionData);
hold on;
plot(timeData, theta_ref*ones(size(timeData)));
%plot(timeData, theta_ref);
xlabel('χρονος');
ylabel('θεση');
legend('Πραγματικη θεση', 'Επιθυμητη θεση');
title('Συγκριση πραγματικησ και επιθυμητησ θεσης');

