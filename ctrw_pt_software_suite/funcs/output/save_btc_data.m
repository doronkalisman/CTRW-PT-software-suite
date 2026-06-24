function save_btc_data(defs,outputs)
    to_save = outputs.A.BTC;
    save(strcat(defs.A_btc_data_dir,'A_btc.mat'),'to_save');
    to_save = outputs.A.BTC_rel;
    save(strcat(defs.A_btc_data_dir,'A_btc_rel.mat'),'to_save');
    to_save = outputs.A.cu_BTC;
    save(strcat(defs.A_btc_data_dir,'A_cu_btc.mat'),'to_save');
    to_save = outputs.A.cu_BTC_rel;
    save(strcat(defs.A_btc_data_dir,'A_cu_btc_rel.mat'),'to_save');
    to_save = outputs.B.BTC;
    save(strcat(defs.B_btc_data_dir,'B_btc.mat'),'to_save');
    to_save = outputs.B.BTC_rel;
    save(strcat(defs.B_btc_data_dir,'B_btc_rel.mat'),'to_save');
    to_save = outputs.B.cu_BTC;
    save(strcat(defs.B_btc_data_dir,'B_cu_btc.mat'),'to_save');
    to_save = outputs.B.cu_BTC_rel;
    save(strcat(defs.B_btc_data_dir,'B_cu_btc_rel.mat'),'to_save');
    to_save = outputs.C.BTC;
    save(strcat(defs.C_btc_data_dir,'C_btc.mat'),'to_save');
    to_save = outputs.C.BTC_rel;
    save(strcat(defs.C_btc_data_dir,'C_btc_rel.mat'),'to_save');
    to_save = outputs.C.cu_BTC;
    save(strcat(defs.C_btc_data_dir,'C_cu_btc.mat'),'to_save');
    to_save = outputs.C.cu_BTC_rel;
    save(strcat(defs.C_btc_data_dir,'C_cu_btc_rel.mat'),'to_save');
end

