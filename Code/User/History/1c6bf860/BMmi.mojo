# Import základních knihoven
import numpy as np

# Sigmoidní aktivace
fn sigmoid(x: Float) -> Float:
    return 1.0 / (1.0 + exp(-x))

fn sigmoid_derivative(x: Float) -> Float :
    return x * (1.0 - x)

# Tréninková data (XOR)
let inputs = np.array([[0.0, 0.0],
                       [0.0, 1.0],
                       [1.0, 0.0],
                       [1.0, 1.0]])

let outputs = np.array([[0.0],
                        [1.0],
                        [1.0],
                        [0.0]])

# Parametry sítě
let input_layer_neurons = 2
let hidden_layer_neurons = 2
let output_neurons = 1
let lr = 0.5

# Náhodné váhy
var hidden_weights = np.random.rand(input_layer_neurons, hidden_layer_neurons)
var hidden_bias = np.random.rand(1, hidden_layer_neurons)
var output_weights = np.random.rand(hidden_layer_neurons, output_neurons)
var output_bias = np.random.rand(1, output_neurons)

# Trénování sítě
for _ in range(10000):
    # Forward pass
    let hidden_layer_input = np.dot(inputs, hidden_weights) + hidden_bias
    let hidden_layer_output = sigmoid(hidden_layer_input)
    
    let output_layer_input = np.dot(hidden_layer_output, output_weights) + output_bias
    let predicted_output = sigmoid(output_layer_input)
    
    # Backpropagation
    let error = outputs - predicted_output
    let d_predicted_output = error * sigmoid_derivative(predicted_output)
    
    let error_hidden_layer = np.dot(d_predicted_output, output_weights.T)
    let d_hidden_layer = error_hidden_layer * sigmoid_derivative(hidden_layer_output)
    
    # Aktualizace vah a biasů
    output_weights += np.dot(hidden_layer_output.T, d_predicted_output) * lr
    output_bias += np.sum(d_predicted_output, axis=0, keepdims=True) * lr
    hidden_weights += np.dot(inputs.T, d_hidden_layer) * lr
    hidden_bias += np.sum(d_hidden_layer, axis=0, keepdims=True) * lr

# Výsledek
print("Predikce po tréninku:")
print(predicted_output)
