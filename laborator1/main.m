clc; clear; close all;
addpath("functions")
addpath("data")
load('data/tests.mat');

%{
se seteaza parametrii aici
-metoda:JACOBI,JOR,SSOR,GS,SOR,GSB,SORB,SGS
-omega
-numarul maxim de iteratii:ITMAX
-Toleranta in functie de opt care poate fi 0 sau 1 pentru comparatia cu
rezidu sau increment
%}

omega = 1
OPT = 1
ITMAX = 1000
scheme = "SSOR"
TOL = 10^-14 




%datele sunt salvate intr-un struct(de la 1 la 5)
disp()
A = tests(5).A
b = tests(5).b

x0 = zeros(length(b), 1)
xoptim = tests(5).x_exact

%
x = solver(A, b, x0, omega, ITMAX, TOL, OPT, scheme);

