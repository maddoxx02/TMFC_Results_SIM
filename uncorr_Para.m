function thres_1 = uncorr_Para(matrix,alpha)

 
N = length(matrix);
% ----------------------------------------------------------------------
% To Store final Result
thres_1 = [];

% Performing T-Test on data
for i=1:N
    for j = 1:N
        [h,p(i,j)] = ttest(matrix(i,j,:));        
    end
end

% Comparison with  (0.001)
thres_1 = p<alpha;
% ----------------------------------------------------------------------

end