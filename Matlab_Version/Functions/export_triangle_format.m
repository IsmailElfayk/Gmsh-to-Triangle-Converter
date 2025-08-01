function export_triangle_format(folder_name, base_filename, nodes, edge, ele, neigh)
    % Crée le dossier s'il n'existe pas
    if ~exist(folder_name, 'dir')
        mkdir(folder_name);
    end

    % 1. Sauvegarde du fichier .node
    node_filename = fullfile(folder_name, [base_filename '.node']);
    fid = fopen(node_filename, 'w');
    fprintf(fid, '%d 2 0 1\n', size(nodes,1));
    for i = 1:size(nodes,1)
        fprintf(fid, '\t%d\t %.16f %.16f %.16f\n', nodes(i,1), nodes(i,2), nodes(i,3), nodes(i,4));
    end
    fclose(fid);

    % 2. Sauvegarde du fichier .edge
    edge_filename = fullfile(folder_name, [base_filename '.edge']);
    fid = fopen(edge_filename, 'w');
    fprintf(fid, '%d 1\n', size(edge,1));
    for i = 1:size(edge,1)
        fprintf(fid, '\t%d\t %d %d %d\n', i, edge(i,1), edge(i,2), edge(i,3));
    end
    fclose(fid);

    % 3. Sauvegarde du fichier .ele
    ele_filename = fullfile(folder_name, [base_filename '.ele']);
    fid = fopen(ele_filename, 'w');
    fprintf(fid, '%d 3 0\n', size(ele,1));
    for i = 1:size(ele,1)
        fprintf(fid, '\t%d\t %d %d %d\n', i, ele(i,1), ele(i,2), ele(i,3));
    end
    fclose(fid);

    % 4. Sauvegarde du fichier .neigh
    neigh_filename = fullfile(folder_name, [base_filename '.neigh']);
    fid = fopen(neigh_filename, 'w');
    fprintf(fid, '%d 3\n', size(neigh,1));
    for i = 1:size(neigh,1)
        fprintf(fid, '\t%d %d %d %d\n', i, neigh(i,1), neigh(i,2), neigh(i,3));
    end
    fclose(fid);

    fprintf('Export terminé dans le dossier : %s\n', folder_name);
end
