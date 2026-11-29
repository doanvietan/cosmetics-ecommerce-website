-- ====================================================================
-- SEED DATA FOR THEFACE COSMETICS E-COMMERCE DATABASE (dacs2)
-- ====================================================================

USE dacs2;

-- 1. DANH MỤC SẢN PHẨM (categories)
INSERT INTO categories (category_id, name, description) VALUES
(1, 'Son môi', 'Các dòng son lì, son tint, son dưỡng môi mềm mọng từ các thương hiệu hàng đầu thế giới.')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);
INSERT INTO categories (category_id, name, description) VALUES
(2, 'Trang điểm & Bút kẻ mày', 'Sản phẩm định hình chân mày, mascara, eyeliner và phấn trang điểm chuyên nghiệp.')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);
INSERT INTO categories (category_id, name, description) VALUES
(3, 'Sữa rửa mặt', 'Sữa rửa mặt tạo bọt, dạng gel làm sạch sâu bụi bẩn, bã nhờn và dịu nhẹ cho mọi làn da.')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);
INSERT INTO categories (category_id, name, description) VALUES
(4, 'Serum & Tinh chất', 'Tinh chất đặc trị mụn, mờ thâm nám tàn nhang, cấp nước HA và tái sinh làn da căng bóng.')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);
INSERT INTO categories (category_id, name, description) VALUES
(5, 'Kem dưỡng & Phục hồi', 'Kem dưỡng ẩm đa tầng, phục hồi hàng rào bảo vệ da và làm dịu da nhạy cảm kích ứng.')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);
INSERT INTO categories (category_id, name, description) VALUES
(6, 'Kem chống nắng', 'Kem chống nắng quang phổ rộng SPF50+ PA++++ kiềm dầu, chống tia UVA/UVB và ánh sáng xanh.')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);
INSERT INTO categories (category_id, name, description) VALUES
(7, 'Toner & Nước hoa hồng', 'Nước hoa hồng cân bằng độ pH, se khít lỗ chân lông và chuẩn bị nền ẩm cho các bước dưỡng sau.')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);
INSERT INTO categories (category_id, name, description) VALUES
(8, 'Tẩy trang & Mặt nạ', 'Nước tẩy trang micellar water làm sạch sâu và các dòng mặt nạ cấp ẩm nuôi dưỡng da.')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);

-- 2. SẢN PHẨM (products)
INSERT INTO products (product_id, product_name, product_description, product_price, product_quantity, product_sold_quantity, product_image, product_brand, product_origin, discount_percent, is_active, category_id) VALUES
(1, 'Bút kẻ mày CICILIA Hàn Quốc', 'Bút kẻ mày 2 đầu CICILIA giúp định hình hàng chân mày tự nhiên, sắc nét, bền màu suốt ngày dài.', 45000, 40, 68, 'CICILIA-1.webp', 'CICILIA', 'Hàn Quốc', 10, 1, 2),
(2, 'Sữa rửa mặt Compliment No Problem BHA 3 in 1', 'Sữa rửa mặt dạng gel Compliment No Problem chứa Salicylic Acid (BHA) làm sạch sâu lỗ chân lông, kiềm dầu và ngừa mụn viêm.', 95000, 115, 85, 'Compliment-1.webp', 'Compliment', 'Nga', 15, 1, 3),
(3, 'Son dưỡng không màu DHC Medicated Lip Cream', 'Son dưỡng môi DHC số 1 Nhật Bản chiết xuất dầu olive nguyên chất, vitamin E và cam thảo, làm mềm môi và trị thâm.', 165000, 95, 120, 'DHC-1.webp', 'DHC', 'Nhật Bản', 10, 1, 1),
(4, 'Sữa rửa mặt Hada Labo Gokujyun Face Wash', 'Sữa rửa mặt tạo bọt Hada Labo Nhật Bản chứa Super Hyaluronic Acid cấp ẩm sâu, cân bằng độ ẩm và độ pH 5.5 chuẩn.', 99000, 140, 145, 'Hada-Labo-1.webp', 'Hada Labo', 'Nhật Bản', 12, 1, 3),
(5, 'Son bùn lì INTO YOU Lip Mud Siêu Mịn', 'Son kem bùn lì INTO YOU kết cấu mịn như nhung, che rãnh môi hoàn hảo, bảng màu hot trend tôn da châu Á.', 135000, 85, 92, 'INTO-1.webp', 'INTO YOU', 'Nội địa Trung', 15, 1, 1),
(6, 'Sữa rửa mặt La Roche-Posay Effaclar Gel', 'Sữa rửa mặt tạo bọt dịu nhẹ cho da dầu nhạy cảm La Roche-Posay Effaclar làm sạch sâu bã nhờn, kháng khuẩn với kẽm PCA.', 385000, 60, 175, 'La-Roche-1.webp', 'La Roche-Posay', 'Pháp', 10, 1, 3),
(7, 'Bút kẻ mày 2 đầu Lemonade Want It Got It', 'Bút kẻ mày Lemonade 2 đầu: 1 đầu chì dẹp định hình góc cạnh, 1 đầu mascara chải sợi mày tơi đều tự nhiên.', 159000, 50, 45, 'Lemonade-1.webp', 'Lemonade', 'Việt Nam', 20, 1, 2),
(8, 'Son thỏi TheFace LUXURY Matte Velvet', 'Dòng son thỏi cao cấp TheFace LUXURY mang lại cảm giác mượt mà sang trọng, bền màu 8 tiếng không khô môi.', 290000, 70, 54, 'LUXURY-1.webp', 'TheFace Luxury', 'Hàn Quốc', 20, 1, 1),
(9, 'Serum La Roche-Posay Effaclar Ultra Concentrated', 'Serum đặc trị mụn, mờ vết thâm với phức hợp 3 Acid: LHA, Salicylic Acid, Glycolic Acid kết hợp cùng Niacinamide làm dịu.', 850000, 45, 62, 'La-Roche-2.webp', 'La Roche-Posay', 'Pháp', 15, 1, 4),
(10, 'Kem dưỡng ẩm Hada Labo Advanced Nourish Cream', 'Kem dưỡng ẩm chuyên sâu 4 loại Hyaluronic Acid, khóa ẩm 24 giờ, chống mất nước và củng cố hàng rào bảo vệ da.', 220000, 80, 74, 'Hada-Labo-2.webp', 'Hada Labo', 'Nhật Bản', 10, 1, 5),
(11, 'Serum Compliment Salicylic Acid 2% BHA', 'Tinh chất BHA 2% Compliment tẩy tế bào chết hóa học, gom cồi mụn ẩn, se khít lỗ chân lông và kiểm soát dầu nhờn.', 125000, 90, 88, 'Compliment-2.webp', 'Compliment', 'Nga', 10, 1, 4),
(12, 'Kem dưỡng phục hồi La Roche-Posay Cicaplast Baume B5+', 'Kem dưỡng phục hồi da tổn thương sau mụn, peel da, laser với Madecassoside và Panthenol 5% làm dịu kích ứng tức thì.', 360000, 110, 195, 'La-Roche-3.webp', 'La Roche-Posay', 'Pháp', 10, 1, 5),
(13, 'Son dưỡng có màu DHC Color Lip Cream Pink', 'Son dưỡng ẩm DHC lên màu hồng tự nhiên nhẹ nhàng, vừa dưỡng môi căng mọng vừa làm sáng bừng gương mặt không cần makeup.', 185000, 65, 83, 'DHC-2.webp', 'DHC', 'Nhật Bản', 15, 1, 1),
(14, 'Nước hoa hồng Hada Labo Gokujyun Hydrating Lotion', 'Toner cấp ẩm số 1 Nhật Bản, kết cấu lỏng nhẹ như nước, thẩm thấu nhanh, không cồn, không hương liệu, dịu nhẹ tối đa.', 195000, 75, 96, 'Hada-Labo-3.webp', 'Hada Labo', 'Nhật Bản', 10, 1, 7),
(15, 'Kem chống nắng La Roche-Posay Anthelios UVMune 400', 'Kem chống nắng quang phổ rộng bảo vệ da trước tia UVA siêu dài, kiềm dầu 12 tiếng, không nhờn rít, không để lại vệt trắng.', 425000, 130, 210, 'La-Roche-4.webp', 'La Roche-Posay', 'Pháp', 12, 1, 6),
(16, 'Son tint bóng INTO YOU Watery Glow Glass', 'Son tint bóng hiệu ứng đôi môi thủy tinh căng mọng ngọt ngào, chất son nhẹ tênh mỏng nhẹ không gây dính môi.', 155000, 70, 78, 'INTO-2.webp', 'INTO YOU', 'Nội địa Trung', 10, 1, 1),
(17, 'Bút kẻ mắt dạ Lemonade SuperTiger Waterproof', 'Kẻ mắt nước Lemonade đầu bút siêu mảnh 0.05mm, mực ra đều nét, chống lem, kháng nước và mồ hôi tối ưu suốt 24 giờ.', 175000, 55, 64, 'Lemonade-2.webp', 'Lemonade', 'Việt Nam', 15, 1, 2),
(18, 'Toner Compliment Tea Tree & Zinc Kháng Viêm', 'Nước hoa hồng tràm trà Compliment kết hợp Zinc PCA kháng viêm, kiểm soát bã nhờn, làm dịu các nốt mụn sưng đỏ.', 110000, 80, 51, 'Compliment-3.webp', 'Compliment', 'Nga', 10, 1, 7),
(19, 'Phấn nước che khuyết điểm LUXURY Cushion SPF50+', 'Phấn nước cao cấp TheFace LUXURY mang lại lớp nền căng bóng mỏng nhẹ chuẩn Hàn Quốc, che phủ 95% khuyết điểm thâm mụn.', 340000, 45, 38, 'LUXURY-2.webp', 'TheFace Luxury', 'Hàn Quốc', 20, 1, 2),
(20, 'Mặt nạ ngủ phục hồi chuyên sâu DHC Night Care Mask', 'Mặt nạ ngủ ban đêm DHC cung cấp collagen và squalane thực vật, phục hồi độ ẩm và tái tạo làn da săn chắc sau giấc ngủ.', 260000, 50, 42, 'DHC-3.webp', 'DHC', 'Nhật Bản', 15, 1, 8)
ON DUPLICATE KEY UPDATE
product_name=VALUES(product_name), product_description=VALUES(product_description),
product_price=VALUES(product_price), product_quantity=VALUES(product_quantity),
product_sold_quantity=VALUES(product_sold_quantity), product_image=VALUES(product_image),
product_brand=VALUES(product_brand), product_origin=VALUES(product_origin),
discount_percent=VALUES(discount_percent), category_id=VALUES(category_id);

-- 3. THUỘC TÍNH SẢN PHẨM CHO AI & RECOMMENDATION (product_attributes)
INSERT INTO product_attributes (product_id, skin_types, skin_concerns, ingredients, ingredient_keywords, usage_instructions, age_suitable, brand, origin_country, product_type, tags) VALUES
(1, 'da_dau,da_kho,da_thuong,da_hon_hop', '', 'Sáp ong tự nhiên, Dầu hạt thầu dầu, Bột khoáng CI 77499, Vitamin E', 'lành tính, lâu trôi, tự nhiên, vitamin E', 'Vặn nhẹ đầu chì 1-2mm, vẽ viền chân mày và phẩy sợi nhẹ nhàng.', 'under_18,18_25,26_35,36_45,over_45', 'CICILIA', 'Hàn Quốc', 'tool', 'makeup,kẻ mày,bền màu'),
(2, 'da_dau,da_hon_hop', 'mun,lo_chan_long,nhon', 'Aqua, Sodium Laureth Sulfate, Salicylic Acid (BHA), Melaleuca Alternifolia Leaf Oil, Zinc PCA, Glycerin', 'BHA, Salicylic Acid, Tea tree, Tràm trà, Kẽm PCA, kiềm dầu, giảm mụn', 'Lấy lượng gel vừa đủ thoa đều lên mặt ướt, massage 1 phút rồi rửa sạch.', 'under_18,18_25,26_35', 'Compliment', 'Nga', 'cleanser', 'sữa rửa mặt,bán chạy,trị mụn,da dầu'),
(3, 'da_kho,da_thuong,da_nhay_cam,da_hon_hop', 'kho_bong_troc,nhay_cam', 'Olea Europaea Fruit Oil, Lanolin, Cera Alba, Euphorbia Cerifera Wax, Stearyl Glycyrrhetinate, Tocopherol', 'Dầu olive, Vitamin E, cam thảo, không màu, không cồn, không hương liệu, lành tính', 'Thoa trực tiếp lên môi bất kỳ khi nào môi khô rát hoặc dùng làm lót trước son màu.', 'under_18,18_25,26_35,36_45,over_45', 'DHC', 'Nhật Bản', 'lipstick', 'son dưỡng,trị thâm môi,dưỡng ẩm'),
(4, 'da_kho,da_thuong,da_nhay_cam', 'kho_bong_troc,nhay_cam', 'Water, Glycerin, Sodium Cocoyl Glycinate, Hydroxypropyl Starch Phosphate, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid', 'Hyaluronic Acid, HA, cấp ẩm, không cồn, không hương liệu, dịu nhẹ, cân bằng pH', 'Lấy 1 lượng kem nhỏ, tạo bọt mịn với nước rồi massage khắp mặt.', 'under_18,18_25,26_35,36_45,over_45', 'Hada Labo', 'Nhật Bản', 'cleanser', 'sữa rửa mặt,cấp ẩm,dịu nhẹ'),
(5, 'da_dau,da_kho,da_thuong,da_hon_hop', '', 'Dimethicone, Dimethicone Crosspolymer, Polyglyceryl-2 Triisostearate, Tocopheryl Acetate, CI 77891', 'son bùn, lì mượt, che rãnh môi, vitamin E', 'Dùng cọ lấy son tán từ lòng môi ra viền môi để tạo hiệu ứng mờ lì ombre.', 'under_18,18_25,26_35', 'INTO YOU', 'Nội địa Trung', 'lipstick', 'son lì,hot trend,trẻ trung'),
(6, 'da_dau,da_nhay_cam,da_hon_hop', 'mun,nhay_cam,lo_chan_long,nhon', 'Aqua, Dipropylene Glycol, Sodium Laureth Sulfate, Zinc PCA, Citric Acid, Nước khoáng nhiệt La Roche-Posay', 'Nước khoáng La Roche-Posay, Kẽm PCA, kiểm soát dầu, giảm kích ứng, lành tính', 'Tạo bọt với nước, nhẹ nhàng làm sạch da mặt sáng và tối.', 'under_18,18_25,26_35,36_45', 'La Roche-Posay', 'Pháp', 'cleanser', 'dược mỹ phẩm,da dầu mụn,bán chạy'),
(7, 'da_dau,da_kho,da_thuong,da_hon_hop', '', 'Hydrogenated Soybean Oil, Iron Oxides, Copernicia Cerifera Wax, Synthetic Fluorphlogopite', 'Lemonade, 2 đầu, kháng nước, mascara chân mày', 'Dùng đầu chì định hình khung, dùng đầu chuốt chải đều các sợi lông mày.', 'under_18,18_25,26_35', 'Lemonade', 'Việt Nam', 'tool', 'trang điểm,chân mày,tiện lợi'),
(8, 'da_dau,da_kho,da_thuong,da_hon_hop', '', 'Caprylic/Capric Triglyceride, Isononyl Isononanoate, Camellia Japonica Seed Oil, Collagen thủy phân', 'Son thỏi hi-end, dầu hoa trà, collagen, chống lão hóa môi, sang trọng', 'Thoa trực tiếp lên môi từ 1-2 lớp tùy độ đậm nhạt mong muốn.', '18_25,26_35,36_45,over_45', 'TheFace Luxury', 'Hàn Quốc', 'lipstick', 'son cao cấp,sang trọng,bền màu'),
(9, 'da_dau,da_hon_hop,da_nhay_cam', 'mun,tham_nam,lo_chan_long', 'Aqua, Alcohol Denat, Hydroxyethylpiperazine Ethane Sulfonic Acid, Glycolic Acid, Niacinamide, Salicylic Acid (BHA), LHA', 'Niacinamide, Salicylic Acid, Glycolic Acid, LHA, trị mụn, mờ thâm, se khít chân lông', 'Nhỏ 3-4 giọt lên mặt mỗi tối, vỗ nhẹ cho tinh chất thẩm thấu đều.', '18_25,26_35,36_45', 'La Roche-Posay', 'Pháp', 'serum', 'serum mụn,mờ thâm,dược mỹ phẩm'),
(10, 'da_kho,da_thuong,da_nhay_cam', 'kho_bong_troc,lao_hoa', 'Water, Dipropylene Glycol, Squalane, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid, Nano HA, Ceramide', 'Hyaluronic Acid, Nano HA, Squalane, Ceramide, khóa ẩm, phục hồi, chống lão hóa', 'Chấm kem lên 5 điểm khuôn mặt, thoa đều và vỗ nhẹ mỗi sáng và tối.', '18_25,26_35,36_45,over_45', 'Hada Labo', 'Nhật Bản', 'moisturizer', 'kem dưỡng ẩm,khóa ẩm,căng bóng'),
(11, 'da_dau,da_hon_hop', 'mun,lo_chan_long,nhon', 'Aqua, Propylene Glycol, Salicylic Acid 2%, Hamamelis Virginiana (Witch Hazel) Leaf Extract, Allantoin', 'BHA 2%, Salicylic Acid, Chiết xuất phỉ Witch Hazel, Allantoin, đẩy mụn, kiềm dầu', 'Dùng bông tẩy trang thấm tinh chất thoa đều lên vùng da dầu mụn 2-3 lần/tuần.', 'under_18,18_25,26_35', 'Compliment', 'Nga', 'serum', 'BHA,đẩy mụn,tẩy da chết'),
(12, 'da_nhay_cam,da_kho,da_thuong,da_hon_hop', 'nhay_cam,kho_bong_troc,mun', 'Aqua, Hydrogenated Polyisobutene, Dimethicone, Glycerin, Butyrospermum Parkii Butter, Panthenol 5% (Vitamin B5), Madecassoside', 'Vitamin B5, Panthenol 5%, Madecassoside, Rau má, Bơ hạt mỡ, phục hồi da, làm dịu', 'Thoa một lớp mỏng lên vùng da kích ứng, đỏ rát hoặc toàn mặt 2 lần mỗi ngày.', 'under_18,18_25,26_35,36_45,over_45', 'La Roche-Posay', 'Pháp', 'moisturizer', 'B5 phục hồi,lành tính,cấp cứu da'),
(13, 'da_kho,da_thuong,da_nhay_cam,da_hon_hop', 'kho_bong_troc', 'Olea Europaea (Olive) Fruit Oil, Squalane, Camellia Sinensis Leaf Extract, CI 45410', 'Dầu olive, Squalane, tinh chất trà xanh, son dưỡng hồng tự nhiên, dưỡng ẩm', 'Thoa lên môi trước khi ra ngoài hoặc sau các bước dưỡng ẩm môi.', 'under_18,18_25,26_35,36_45', 'DHC', 'Nhật Bản', 'lipstick', 'son dưỡng màu,hồng hào,mềm mọng'),
(14, 'da_kho,da_thuong,da_nhay_cam,da_hon_hop', 'kho_bong_troc,nhay_cam,khong_deu_mau', 'Water, Butylene Glycol, Glycerin, Hydrolyzed Hyaluronic Acid, Sodium Acetylated Hyaluronate, Sodium Hyaluronate', '4 loại Hyaluronic Acid, không cồn, không hương liệu, không dầu khoáng, cấp nước tức thì', 'Đổ 3-4 giọt ra lòng bàn tay rồi vỗ nhẹ lên mặt cho đến khi thẩm thấu hết.', 'under_18,18_25,26_35,36_45,over_45', 'Hada Labo', 'Nhật Bản', 'toner', 'toner dưỡng ẩm,lotion,vỗ ẩm'),
(15, 'da_dau,da_hon_hop,da_nhay_cam', 'nhon,nhay_cam,khong_deu_mau', 'Aqua, Silica, Diisopropyl Sebacate, Triasorb, Mexoryl 400, Tocopherol, Airlicium (kiềm dầu)', 'Mexoryl 400, Airlicium, chống tia UVA siêu dài, kiềm dầu 12h, chống nước, màng lọc độc quyền', 'Thoa đều lên mặt trước khi ra ngoài 20 phút, thoa lại sau mỗi 2-3 tiếng.', 'under_18,18_25,26_35,36_45,over_45', 'La Roche-Posay', 'Pháp', 'sunscreen', 'kem chống nắng,quang phổ rộng,kiềm dầu'),
(16, 'da_dau,da_kho,da_thuong,da_hon_hop', '', 'Water, Diphenyl Dimethicone, Bis-Diglyceryl Polyacyladipate-2, Octyldodecanol, Glycerin', 'Son bóng thủy tinh, dưỡng ẩm nhẹ, bắt sáng, không bết dính', 'Thoa một lớp mỏng nhẹ lên toàn bộ môi, mím nhẹ để tạo độ căng bóng.', 'under_18,18_25,26_35', 'INTO YOU', 'Nội địa Trung', 'lipstick', 'son tint bóng,căng mọng,trẻ trung'),
(17, 'da_dau,da_kho,da_thuong,da_hon_hop', '', 'Water, Acrylates Copolymer, Carbon Black, Butylene Glycol, Phenoxyethanol', 'Đầu cọ 0.05mm, mực đen tuyền, kháng nước waterproof, siêu sắc nét', 'Lắc nhẹ bút trước khi vẽ, kẻ sát mí mắt từ khóe mắt kéo dài về đuôi.', 'under_18,18_25,26_35,36_45', 'Lemonade', 'Việt Nam', 'tool', 'eyeliner,chống trôi,sắc nét'),
(18, 'da_dau,da_hon_hop', 'mun,nhon,lo_chan_long', 'Aqua, Melaleuca Alternifolia Leaf Extract (Tràm trà), Zinc PCA, Panthenol, Allantoin, Glycerin', 'Chiết xuất tràm trà, Kẽm Zinc PCA, kháng khuẩn mụn, cân bằng dầu, se lỗ chân lông', 'Thấm toner ra bông tẩy trang rồi lau nhẹ toàn mặt theo chiều nâng cơ.', 'under_18,18_25,26_35', 'Compliment', 'Nga', 'toner', 'nước hoa hồng,tràm trà,trị mụn'),
(19, 'da_dau,da_hon_hop,da_thuong', 'tham_nam,khong_deu_mau', 'Water, Titanium Dioxide, Cyclopentasiloxane, Ethylhexyl Methoxycinnamate, Niacinamide, Adenosine', 'Titanium Dioxide, Niacinamide, Adenosine, Cushion che khuyết điểm, chống nắng SPF50+', 'Dùng bông mút dặm nhẹ lấy lượng phấn vừa đủ, vỗ đều lên mặt từ trong ra ngoài.', '18_25,26_35,36_45', 'TheFace Luxury', 'Hàn Quốc', 'foundation', 'phấn nước,cushion,lớp nền đẹp'),
(20, 'da_kho,da_thuong,da_lao_hoa', 'kho_bong_troc,lao_hoa,nhay_cam', 'Water, Squalane, Butylene Glycol, Soluble Collagen, Ceramide NP, Royal Jelly Extract (Sữa ong chúa)', 'Collagen thủy phân, Squalane, Ceramide NP, Sữa ong chúa, phục hồi ban đêm', 'Thoa một lớp dày hơn kem dưỡng thông thường trước khi đi ngủ, rửa sạch vào sáng hôm sau.', '26_35,36_45,over_45', 'DHC', 'Nhật Bản', 'mask', 'mặt nạ ngủ,chống lão hóa,nuôi dưỡng')
ON DUPLICATE KEY UPDATE
skin_types=VALUES(skin_types), skin_concerns=VALUES(skin_concerns),
ingredients=VALUES(ingredients), ingredient_keywords=VALUES(ingredient_keywords),
usage_instructions=VALUES(usage_instructions), age_suitable=VALUES(age_suitable),
brand=VALUES(brand), origin_country=VALUES(origin_country),
product_type=VALUES(product_type), tags=VALUES(tags);

-- 4. TÀI KHOẢN NGƯỜI DÙNG (users)
INSERT INTO users (user_id, user_name, email, password, phone_number, address, role) VALUES
(7, 'linh_dan', 'linhdan@gmail.com', '1234', '0912345678', '124 Nguyễn Huệ, Quận 1, TP. Hồ Chí Minh', 'user'),
(8, 'minh_anh', 'minhanh@gmail.com', '1234', '0987654321', '45 Xuân Thủy, Cầu Giấy, Hà Nội', 'user'),
(9, 'thu_ha', 'thuha@gmail.com', '1234', '0905123456', '89 Bạch Đằng, Hải Châu, Đà Nẵng', 'user'),
(10, 'ngoc_mai', 'ngocmai@gmail.com', '1234', '0934567890', '12 Đại Lộ Hòa Bình, Ninh Kiều, Cần Thơ', 'user'),
(11, 'quoc_bao', 'quocbao@gmail.com', '1234', '0978112233', '67 Lê Lợi, TP. Huế', 'user'),
(12, 'phuong_thao', 'phuongthao@gmail.com', '1234', '0966889900', '28 Điện Biên Phủ, Bình Thạnh, TP. Hồ Chí Minh', 'user')
ON DUPLICATE KEY UPDATE email=VALUES(email), phone_number=VALUES(phone_number), address=VALUES(address);

-- 5. HỒ SƠ DA CÁ NHÂN (skin_profiles)
INSERT INTO skin_profiles (user_id, skin_type, skin_concerns, age_range, budget_range, allergies, preferences) VALUES
(1, 'da_dau', 'mun,lo_chan_long,nhon', '18_25', 'medium', 'Cồn khô, Hương liệu nhân tạo', 'Dược mỹ phẩm, Chiết xuất thiên nhiên'),
(3, 'da_hon_hop', 'tham_nam,lo_chan_long,khong_deu_mau', '18_25', 'medium', 'Paraben', 'Thuần chay, Cấp ẩm sâu'),
(6, 'da_kho', 'kho_bong_troc,lao_hoa', '26_35', 'high', 'Hương liệu', 'Cấp ẩm sâu, Chống lão hóa'),
(7, 'da_nhay_cam', 'nhay_cam,mun,kho_bong_troc', '18_25', 'high', 'Cồn khô, Paraben, Sulfate, Hương liệu', 'Dược mỹ phẩm lành tính, Không mùi nhân tạo'),
(8, 'da_dau', 'mun,nhon,lo_chan_long', 'under_18', 'low', 'Dầu khoáng', 'Trị mụn, Kiềm dầu, Bình dân'),
(9, 'da_thuong', 'khong_deu_mau,lao_hoa', '26_35', 'high', 'Không có', 'Chống nắng phổ rộng, Dưỡng sáng da'),
(10, 'da_kho', 'kho_bong_troc,lao_hoa', '36_45', 'premium', 'Cồn khô, Silicone', 'Hi-End cao cấp, Phục hồi chuyên sâu'),
(11, 'da_dau', 'lo_chan_long,nhon', '18_25', 'medium', 'Hương liệu', 'Làm sạch sâu, Tối giản'),
(12, 'da_hon_hop', 'mun,tham_nam', '18_25', 'medium', 'Paraben', 'Chiết xuất rau má, Tràm trà')
ON DUPLICATE KEY UPDATE
skin_type=VALUES(skin_type), skin_concerns=VALUES(skin_concerns),
age_range=VALUES(age_range), budget_range=VALUES(budget_range),
allergies=VALUES(allergies), preferences=VALUES(preferences);
