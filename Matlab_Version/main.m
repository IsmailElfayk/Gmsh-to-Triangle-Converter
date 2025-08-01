addpath("./Functions")
[nodes, elements] = read_msh_all('maillage.msh');


edge = [];
ele = [];

% for i=1:size(elements,1)
%     if elements(i,2) == 1
%         edge = [edge; elements(i,6:7) 0];
%     end
%     if elements(i,2) == 2
%         ele = [ele;  elements(i,6:8)];
%         A = elements(i,6); 
%         B = elements(i,7); 
%         C = elements(i,8);
%         a=0;
%         b=0;
%         c=0;
%         for j=1:size(edge,1)
%           if ~isequal([A B], edge(j,1:2)) && ~isequal([B A], edge(j,1:2)) 
%             if a == 0 && j==size(edge,1)
%                 edge = [edge; A B 0];
%             end
%           else
%             a=1;
%           end
% 
%           if ~isequal([A C], edge(j,1:2)) && ~isequal([C A], edge(j,1:2))
%             if b == 0 && j==size(edge,1)
%                 edge = [edge; A C 0];
%             end
%           else
%             b=1;
%           end
% 
%           if ~isequal([C B], edge(j,1:2)) && ~isequal([B C], edge(j,1:2)) 
%             if c == 0 && j==size(edge,1)
%                 edge = [edge; C B 0];
%             end
%           else
%             c=1;
%           end
%         end
%     end
% 
% end

for i = 1:size(elements,1)
    i;
    if elements(i,2) == 1
        edge = [edge; elements(i,6:7) 0];
    end

    if elements(i,2) == 2
        ele = [ele; elements(i,6:8)];
        A = elements(i,6); 
        B = elements(i,7); 
        C = elements(i,8);

        % Liste des arêtes du triangle
        triangle_edges = [A B; A C; B C];

        for k = 1:3
            v1 = triangle_edges(k,1);
            v2 = triangle_edges(k,2);
            sorted_new = sort([v1 v2]);
            found = false;
            for j = 1:size(edge,1)
                if isequal(sorted_new, sort(edge(j,1:2)))
                    found = true;
                    break;
                end
            end
            if ~found
                edge = [edge; v1 v2 0];  % Marqué 0 par défaut
            end
        end
    end
end


neigh = [];

for i = 1:size(ele,1)
    i;
    A = ele(i,1); B = ele(i,2); C = ele(i,3);

    % Arête AB
    x = otherTriNum(i, A, B, ele);
    if x == 0
        x = -1;
        sortedAB = sort([A B]);  % [min max]
        for j = 1:size(edge,1)
            if isequal(sortedAB, sort(edge(j,1:2)))
                edge(j,3) = 1;
                break;
            end
        end
    end

    % Arête AC
    y = otherTriNum(i, A, C, ele);
    if y == 0
        y = -1;
        sortedAC = sort([A C]);
        for j = 1:size(edge,1)
            if isequal(sortedAC, sort(edge(j,1:2)))
                edge(j,3) = 1;
                break;
            end
        end
    end

    % Arête CB
    z = otherTriNum(i, C, B, ele);
    if z == 0
        z = -1;
        sortedCB = sort([C B]);
        for j = 1:size(edge,1)
            if isequal(sortedCB, sort(edge(j,1:2)))
                edge(j,3) = 1;
                break;
            end
        end
    end

    neigh = [neigh; x y z];

end

% Affichage du résultat
% Exportation
folder_name = 'Triangle_Files';
base_filename = 'maillage';
export_triangle_format(folder_name, base_filename, nodes, edge, ele, neigh);
