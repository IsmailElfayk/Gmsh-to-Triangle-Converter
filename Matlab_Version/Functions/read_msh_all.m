function [nodes, elements] = read_msh_all(filename)
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file: %s', filename);
    end

    nodes = [];
    elements = [];
    inside_nodes = false;
    inside_elements = false;

    while ~feof(fid)
        line = strtrim(fgetl(fid));

        % Lire les nœuds
        if strcmp(line, '$Nodes')
            num_nodes = str2double(strtrim(fgetl(fid)));
            nodes = zeros(num_nodes, 4);  % id x y z
            for i = 1:num_nodes
                data = sscanf(fgetl(fid), '%f');
                nodes(i, :) = data(:)';
            end
            % fin des noeuds
            while ~strcmp(strtrim(fgetl(fid)), '$EndNodes'), end
        end

        % Lire les éléments
        if strcmp(line, '$Elements')
            num_elements = str2double(strtrim(fgetl(fid)));

            % Lire chaque ligne d'élément
            raw_elements = cell(num_elements,1);
            max_cols = 0;

            for i = 1:num_elements
                data = sscanf(fgetl(fid), '%f')';
                raw_elements{i} = data;
                max_cols = max(max_cols, numel(data));
            end

            % Créer une matrice uniforme
            elements = zeros(num_elements, max_cols);
            for i = 1:num_elements
                row = raw_elements{i};
                elements(i, 1:numel(row)) = row;
            end

            while ~strcmp(strtrim(fgetl(fid)), '$EndElements'), end
        end
    end

    fclose(fid);
end