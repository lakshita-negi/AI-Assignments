clc;
clear;

% STEP 1: Training Data

X = [1 2 3 4 5];       % Input
T = [2 4 6 8 10];      % Target (y = 2x)

X = X';                % Convert to column
T = T';

% STEP 2: Network Parameters

input_neurons = 1;
hidden_neurons = 3;
output_neurons = 1;

learning_rate = 0.1;
epochs = 5000;

% STEP 3: Initialize Weights & Biases

W1 = rand(hidden_neurons, input_neurons);
b1 = rand(hidden_neurons, 1);

W2 = rand(output_neurons, hidden_neurons);
b2 = rand(output_neurons, 1);

% STEP 4: Activation Function

sigmoid = @(x) 1./(1+exp(-x));
sigmoid_derivative = @(x) x.*(1-x);

linear = @(x) x;
linear_derivative = @(x) 1;

% STEP 5: Output Before Training

disp("Output before training");

for i = 1:length(X)

    z1 = W1 * X(i) + b1;
    a1 = sigmoid(z1);

    z2 = W2 * a1 + b2;
    y = linear(z2);

    fprintf("Input: %d Output: %.3f\n", X(i), y);
end

% STEP 6: Training Using Backpropagation

for epoch = 1:epochs

    for i = 1:length(X)

        % Forward Pass
        z1 = W1 * X(i) + b1;
        a1 = sigmoid(z1);

        z2 = W2 * a1 + b2;
        y = linear(z2);

        % Error
        error = T(i) - y;

        % Backpropagation
        delta_output = error * linear_derivative(z2);

        delta_hidden = (W2' * delta_output) .* sigmoid_derivative(a1);

        % Weight & Bias Update
        W2 = W2 + learning_rate * delta_output * a1';
        b2 = b2 + learning_rate * delta_output;

        W1 = W1 + learning_rate * delta_hidden * X(i);
        b1 = b1 + learning_rate * delta_hidden;

    end
end

% STEP 7: Output After Training

disp(" ");
disp("Output After Training");

for i = 1:length(X)

    z1 = W1 * X(i) + b1;
    a1 = sigmoid(z1);

    z2 = W2 * a1 + b2;
    y = linear(z2);

    fprintf("Input: %d Output: %.3f Target: %d\n", X(i), y, T(i));
end