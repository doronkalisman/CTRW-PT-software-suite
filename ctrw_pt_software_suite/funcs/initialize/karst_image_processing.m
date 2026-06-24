function image_data = image_processing(fileName)

% image of the catchment
catch_image=imread(fileName);
BW_img = im2bw(catch_image);

% location of the spring
yspring=450; 
xspring=777;

%scale of the image
fourk_pix = 1891-1472;       % pixels in 4000 meters
pixel_size = 4000/fourk_pix; % pixel size in meters

pixel_distances=zeros(size(BW_img,1),size(BW_img,2));

for indx=1:size(BW_img,2)
   for indy=1:size(BW_img,1) 
      if BW_img(indy,indx)==0
          pixel_distances(indy,indx)=((indx-xspring)^2+(indy-yspring)^2)^0.5;
      end
    end
end

mm_distances = pixel_distances.*pixel_size*1000; % mm
mm_distances(mm_distances==0) = nan;

image_data.distances = mm_distances;
image_data.max_distance = max(image_data.distances,[],'all'); % maximum distance in mm

distance_vec=reshape(image_data.distances,1,[]); % reshape the matrix to a vector of distances

% create histograms
% histfit(distance_vec);
% h=histogram(distance_vec);
% counts = h.Values;

% normalized histogram
% h_new = histogram('BinCounts', h.Values.*(2-(2.*h.BinEdges(1:end-1))/image_data.max_distance),'BinEdges', h.BinEdges);

% gamma distribution
kernel_pdf_data = fitdist(distance_vec','Normal'); % fit the data to a Kernel PDF
image_data.kernel_pdf_data = kernel_pdf_data;
% image_data.kernel_pdf_data.a=4;
% image_data.kernel_pdf_data.b=350000;
% 

% x_values = 0:1000:image_data.max_distance;
% y = pdf(image_data.kernel_pdf_data,x_values);
% figure(3);
% plot(x_values,y);

end