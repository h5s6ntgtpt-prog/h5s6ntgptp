% Load the Excel file
file_path = 'C:/Users/pc/Desktop/bbb.xlsx'; % Your actual file path
data = readtable(file_path);

% Extract D* values (second column, which is column 2 in the table)
D_star_values = data{1:end, 2}; 

% Remove rows where D* <= 1
valid_rows = D_star_values > 1;
D_star_values = D_star_values(valid_rows);  % Keep only valid D* values greater than 1

% Initialize an array to store θc values
theta_c_values = zeros(size(D_star_values));

% Calculate θc for each D* value
for i = 1:length(D_star_values)
    D_star = D_star_values(i);
    if D_star > 0 && D_star <= 4
        theta_c_values(i) = 0.24 * D_star^(-1);
    elseif D_star > 4 && D_star <= 10
        theta_c_values(i) = 0.14 * D_star^(-0.64);
    elseif D_star > 10 && D_star <= 20
        theta_c_values(i) = 0.04 * D_star^(-0.1);
    elseif D_star > 20 && D_star <= 150
        theta_c_values(i) = 0.13 * D_star^(0.29);
    else
        theta_c_values(i) = 0.055;
    end
end

data{valid_rows, 3} = theta_c_values;  % Write θc values in the third column for valid rows

% Write the modified data back to the same Excel file
writetable(data, file_path);

disp('Calculation complete and file saved.');