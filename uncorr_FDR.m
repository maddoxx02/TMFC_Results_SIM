
function thres_2 = uncorr_FDR(matrix, alpha, threshold)


    p2 = p(isfinite(p));  % Toss NaN's
    p2 = sort(p(:));
    V = length(p);
    I = (1:V)';

    cVID = 1;
    cVN = sum(1./(1:V));
    q = threshold;
    pID = p(max(find(p<=I/V*q/cVID)));
    if isempty(pID), pID=0; end
    pN = p(max(find(p<=I/V*q/cVN)));
    if isempty(pN), pN=0; end


     thres_2 = p<pID;
     figure
     imagesc(thres_2)

 
end