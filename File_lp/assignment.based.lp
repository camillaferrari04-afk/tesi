\ LP format - for model browsing. Use MPS format to capture full model detail.
Minimize
  20 C_job1 + 20 C_job2 + 11 C_job3 + 10 C_job4 + 10 C_job5 + 20 C_job6
Subject To
 constr_2_0: y_fam0_batch0 + y_fam1_batch0 = 1
 constr_11_0: - x_job1_batch0 + x_job1_batch1 - x_job2_batch0
   + x_job2_batch1 - x_job3_batch0 + x_job3_batch1 - x_job4_batch0
   + x_job4_batch1 - x_job5_batch0 + x_job5_batch1 - x_job6_batch0
   + x_job6_batch1 + u_batch0 <= 0
 constr_12_0: u_batch0 - u_batch1 >= 0
 constr_8_0: x_job1_batch0 - x_job1_batch1 + x_job2_batch0 - x_job2_batch1
   + 3 x_job3_batch0 - 3 x_job3_batch1 + 3 x_job4_batch0 - 3 x_job4_batch1
   + 2 x_job5_batch0 - 2 x_job5_batch1 + 2 x_job6_batch0 - 2 x_job6_batch1
   <= 4
 constr_2_1: y_fam0_batch1 + y_fam1_batch1 = 1
 constr_11_1: - x_job1_batch1 + x_job1_batch2 - x_job2_batch1
   + x_job2_batch2 - x_job3_batch1 + x_job3_batch2 - x_job4_batch1
   + x_job4_batch2 - x_job5_batch1 + x_job5_batch2 - x_job6_batch1
   + x_job6_batch2 + u_batch1 <= 0
 constr_12_1: u_batch1 - u_batch2 >= 0
 constr_8_1: x_job1_batch1 - x_job1_batch2 + x_job2_batch1 - x_job2_batch2
   + 3 x_job3_batch1 - 3 x_job3_batch2 + 3 x_job4_batch1 - 3 x_job4_batch2
   + 2 x_job5_batch1 - 2 x_job5_batch2 + 2 x_job6_batch1 - 2 x_job6_batch2
   <= 4
 constr_2_2: y_fam0_batch2 + y_fam1_batch2 = 1
 constr_11_2: - x_job1_batch2 + x_job1_batch3 - x_job2_batch2
   + x_job2_batch3 - x_job3_batch2 + x_job3_batch3 - x_job4_batch2
   + x_job4_batch3 - x_job5_batch2 + x_job5_batch3 - x_job6_batch2
   + x_job6_batch3 + u_batch2 <= 0
 constr_12_2: u_batch2 - u_batch3 >= 0
 constr_8_2: x_job1_batch2 - x_job1_batch3 + x_job2_batch2 - x_job2_batch3
   + 3 x_job3_batch2 - 3 x_job3_batch3 + 3 x_job4_batch2 - 3 x_job4_batch3
   + 2 x_job5_batch2 - 2 x_job5_batch3 + 2 x_job6_batch2 - 2 x_job6_batch3
   <= 4
 constr_2_3: y_fam0_batch3 + y_fam1_batch3 = 1
 constr_11_3: - x_job1_batch3 + x_job1_batch4 - x_job2_batch3
   + x_job2_batch4 - x_job3_batch3 + x_job3_batch4 - x_job4_batch3
   + x_job4_batch4 - x_job5_batch3 + x_job5_batch4 - x_job6_batch3
   + x_job6_batch4 + u_batch3 <= 0
 constr_12_3: u_batch3 - u_batch4 >= 0
 constr_8_3: x_job1_batch3 - x_job1_batch4 + x_job2_batch3 - x_job2_batch4
   + 3 x_job3_batch3 - 3 x_job3_batch4 + 3 x_job4_batch3 - 3 x_job4_batch4
   + 2 x_job5_batch3 - 2 x_job5_batch4 + 2 x_job6_batch3 - 2 x_job6_batch4
   <= 4
 constr_2_4: y_fam0_batch4 + y_fam1_batch4 = 1
 constr_11_4: - x_job1_batch4 + x_job1_batch5 - x_job2_batch4
   + x_job2_batch5 - x_job3_batch4 + x_job3_batch5 - x_job4_batch4
   + x_job4_batch5 - x_job5_batch4 + x_job5_batch5 - x_job6_batch4
   + x_job6_batch5 + u_batch4 <= 0
 constr_12_4: u_batch4 - u_batch5 >= 0
 constr_8_4: x_job1_batch4 - x_job1_batch5 + x_job2_batch4 - x_job2_batch5
   + 3 x_job3_batch4 - 3 x_job3_batch5 + 3 x_job4_batch4 - 3 x_job4_batch5
   + 2 x_job5_batch4 - 2 x_job5_batch5 + 2 x_job6_batch4 - 2 x_job6_batch5
   <= 4
 constr_2_5: y_fam0_batch5 + y_fam1_batch5 = 1
 constr_11_5: - x_job1_batch5 + x_job1_batch6 - x_job2_batch5
   + x_job2_batch6 - x_job3_batch5 + x_job3_batch6 - x_job4_batch5
   + x_job4_batch6 - x_job5_batch5 + x_job5_batch6 - x_job6_batch5
   + x_job6_batch6 + u_batch5 <= 0
 constr_8_5: x_job1_batch5 - x_job1_batch6 + x_job2_batch5 - x_job2_batch6
   + 3 x_job3_batch5 - 3 x_job3_batch6 + 3 x_job4_batch5 - 3 x_job4_batch6
   + 2 x_job5_batch5 - 2 x_job5_batch6 + 2 x_job6_batch5 - 2 x_job6_batch6
   <= 4
 constr_3_0: y_fam0_batch0 + y_fam0_batch1 + y_fam0_batch2 + y_fam0_batch3
   + y_fam0_batch4 + y_fam0_batch5 = 4
 constr_3_1: y_fam1_batch0 + y_fam1_batch1 + y_fam1_batch2 + y_fam1_batch3
   + y_fam1_batch4 + y_fam1_batch5 = 2
 constr_4_0: x_job1_batch0 = 1
 constr_5_0: x_job1_batch6 = 0
 constr_13_0: - t_job1_batch0_fam0 - t_job1_batch0_fam1
   - t_job1_batch1_fam0 - t_job1_batch1_fam1 - t_job1_batch2_fam0
   - t_job1_batch2_fam1 - t_job1_batch3_fam0 - t_job1_batch3_fam1
   - t_job1_batch4_fam0 - t_job1_batch4_fam1 - t_job1_batch5_fam0
   - t_job1_batch5_fam1 + C_job1 >= 0
 constr_6_0_0: x_job1_batch0 - x_job1_batch1 >= 0
 constr_10_0_0: - x_job1_batch0 + x_job1_batch1 + u_batch0 >= 0
 constr_7_0_0: - x_job1_batch0 + x_job1_batch1 + y_fam0_batch0 >= 0
 constr_14_0_0_0: - x_job1_batch0 + t_job1_batch0_fam0 <= 0
 constr_15_0_0_0: - y_fam0_batch0 + t_job1_batch0_fam0 <= 0
 constr_16_0_0_0: - x_job1_batch0 - y_fam0_batch0 + t_job1_batch0_fam0
   >= -1
 constr_14_0_0_1: - x_job1_batch0 + t_job1_batch0_fam1 <= 0
 constr_15_0_0_1: - y_fam1_batch0 + t_job1_batch0_fam1 <= 0
 constr_16_0_0_1: - x_job1_batch0 - y_fam1_batch0 + t_job1_batch0_fam1
   >= -1
 constr_6_0_1: x_job1_batch1 - x_job1_batch2 >= 0
 constr_10_0_1: - x_job1_batch1 + x_job1_batch2 + u_batch1 >= 0
 constr_7_0_1: - x_job1_batch1 + x_job1_batch2 + y_fam0_batch1 >= 0
 constr_14_0_1_0: - x_job1_batch1 + t_job1_batch1_fam0 <= 0
 constr_15_0_1_0: - y_fam0_batch1 + t_job1_batch1_fam0 <= 0
 constr_16_0_1_0: - x_job1_batch1 - y_fam0_batch1 + t_job1_batch1_fam0
   >= -1
 constr_14_0_1_1: - x_job1_batch1 + t_job1_batch1_fam1 <= 0
 constr_15_0_1_1: - y_fam1_batch1 + t_job1_batch1_fam1 <= 0
 constr_16_0_1_1: - x_job1_batch1 - y_fam1_batch1 + t_job1_batch1_fam1
   >= -1
 constr_6_0_2: x_job1_batch2 - x_job1_batch3 >= 0
 constr_10_0_2: - x_job1_batch2 + x_job1_batch3 + u_batch2 >= 0
 constr_7_0_2: - x_job1_batch2 + x_job1_batch3 + y_fam0_batch2 >= 0
 constr_14_0_2_0: - x_job1_batch2 + t_job1_batch2_fam0 <= 0
 constr_15_0_2_0: - y_fam0_batch2 + t_job1_batch2_fam0 <= 0
 constr_16_0_2_0: - x_job1_batch2 - y_fam0_batch2 + t_job1_batch2_fam0
   >= -1
 constr_14_0_2_1: - x_job1_batch2 + t_job1_batch2_fam1 <= 0
 constr_15_0_2_1: - y_fam1_batch2 + t_job1_batch2_fam1 <= 0
 constr_16_0_2_1: - x_job1_batch2 - y_fam1_batch2 + t_job1_batch2_fam1
   >= -1
 constr_6_0_3: x_job1_batch3 - x_job1_batch4 >= 0
 constr_10_0_3: - x_job1_batch3 + x_job1_batch4 + u_batch3 >= 0
 constr_7_0_3: - x_job1_batch3 + x_job1_batch4 + y_fam0_batch3 >= 0
 constr_14_0_3_0: - x_job1_batch3 + t_job1_batch3_fam0 <= 0
 constr_15_0_3_0: - y_fam0_batch3 + t_job1_batch3_fam0 <= 0
 constr_16_0_3_0: - x_job1_batch3 - y_fam0_batch3 + t_job1_batch3_fam0
   >= -1
 constr_14_0_3_1: - x_job1_batch3 + t_job1_batch3_fam1 <= 0
 constr_15_0_3_1: - y_fam1_batch3 + t_job1_batch3_fam1 <= 0
 constr_16_0_3_1: - x_job1_batch3 - y_fam1_batch3 + t_job1_batch3_fam1
   >= -1
 constr_6_0_4: x_job1_batch4 - x_job1_batch5 >= 0
 constr_10_0_4: - x_job1_batch4 + x_job1_batch5 + u_batch4 >= 0
 constr_7_0_4: - x_job1_batch4 + x_job1_batch5 + y_fam0_batch4 >= 0
 constr_14_0_4_0: - x_job1_batch4 + t_job1_batch4_fam0 <= 0
 constr_15_0_4_0: - y_fam0_batch4 + t_job1_batch4_fam0 <= 0
 constr_16_0_4_0: - x_job1_batch4 - y_fam0_batch4 + t_job1_batch4_fam0
   >= -1
 constr_14_0_4_1: - x_job1_batch4 + t_job1_batch4_fam1 <= 0
 constr_15_0_4_1: - y_fam1_batch4 + t_job1_batch4_fam1 <= 0
 constr_16_0_4_1: - x_job1_batch4 - y_fam1_batch4 + t_job1_batch4_fam1
   >= -1
 constr_6_0_5: x_job1_batch5 - x_job1_batch6 >= 0
 constr_10_0_5: - x_job1_batch5 + x_job1_batch6 + u_batch5 >= 0
 constr_7_0_5: - x_job1_batch5 + x_job1_batch6 + y_fam0_batch5 >= 0
 constr_14_0_5_0: - x_job1_batch5 + t_job1_batch5_fam0 <= 0
 constr_15_0_5_0: - y_fam0_batch5 + t_job1_batch5_fam0 <= 0
 constr_16_0_5_0: - x_job1_batch5 - y_fam0_batch5 + t_job1_batch5_fam0
   >= -1
 constr_14_0_5_1: - x_job1_batch5 + t_job1_batch5_fam1 <= 0
 constr_15_0_5_1: - y_fam1_batch5 + t_job1_batch5_fam1 <= 0
 constr_16_0_5_1: - x_job1_batch5 - y_fam1_batch5 + t_job1_batch5_fam1
   >= -1
 constr_4_1: x_job2_batch0 = 1
 constr_5_1: x_job2_batch6 = 0
 constr_13_1: - t_job2_batch0_fam0 - t_job2_batch0_fam1
   - t_job2_batch1_fam0 - t_job2_batch1_fam1 - t_job2_batch2_fam0
   - t_job2_batch2_fam1 - t_job2_batch3_fam0 - t_job2_batch3_fam1
   - t_job2_batch4_fam0 - t_job2_batch4_fam1 - t_job2_batch5_fam0
   - t_job2_batch5_fam1 + C_job2 >= 0
 constr_6_1_0: x_job2_batch0 - x_job2_batch1 >= 0
 constr_10_1_0: - x_job2_batch0 + x_job2_batch1 + u_batch0 >= 0
 constr_7_1_0: - x_job2_batch0 + x_job2_batch1 + y_fam0_batch0 >= 0
 constr_14_1_0_0: - x_job2_batch0 + t_job2_batch0_fam0 <= 0
 constr_15_1_0_0: - y_fam0_batch0 + t_job2_batch0_fam0 <= 0
 constr_16_1_0_0: - x_job2_batch0 - y_fam0_batch0 + t_job2_batch0_fam0
   >= -1
 constr_14_1_0_1: - x_job2_batch0 + t_job2_batch0_fam1 <= 0
 constr_15_1_0_1: - y_fam1_batch0 + t_job2_batch0_fam1 <= 0
 constr_16_1_0_1: - x_job2_batch0 - y_fam1_batch0 + t_job2_batch0_fam1
   >= -1
 constr_6_1_1: x_job2_batch1 - x_job2_batch2 >= 0
 constr_10_1_1: - x_job2_batch1 + x_job2_batch2 + u_batch1 >= 0
 constr_7_1_1: - x_job2_batch1 + x_job2_batch2 + y_fam0_batch1 >= 0
 constr_14_1_1_0: - x_job2_batch1 + t_job2_batch1_fam0 <= 0
 constr_15_1_1_0: - y_fam0_batch1 + t_job2_batch1_fam0 <= 0
 constr_16_1_1_0: - x_job2_batch1 - y_fam0_batch1 + t_job2_batch1_fam0
   >= -1
 constr_14_1_1_1: - x_job2_batch1 + t_job2_batch1_fam1 <= 0
 constr_15_1_1_1: - y_fam1_batch1 + t_job2_batch1_fam1 <= 0
 constr_16_1_1_1: - x_job2_batch1 - y_fam1_batch1 + t_job2_batch1_fam1
   >= -1
 constr_6_1_2: x_job2_batch2 - x_job2_batch3 >= 0
 constr_10_1_2: - x_job2_batch2 + x_job2_batch3 + u_batch2 >= 0
 constr_7_1_2: - x_job2_batch2 + x_job2_batch3 + y_fam0_batch2 >= 0
 constr_14_1_2_0: - x_job2_batch2 + t_job2_batch2_fam0 <= 0
 constr_15_1_2_0: - y_fam0_batch2 + t_job2_batch2_fam0 <= 0
 constr_16_1_2_0: - x_job2_batch2 - y_fam0_batch2 + t_job2_batch2_fam0
   >= -1
 constr_14_1_2_1: - x_job2_batch2 + t_job2_batch2_fam1 <= 0
 constr_15_1_2_1: - y_fam1_batch2 + t_job2_batch2_fam1 <= 0
 constr_16_1_2_1: - x_job2_batch2 - y_fam1_batch2 + t_job2_batch2_fam1
   >= -1
 constr_6_1_3: x_job2_batch3 - x_job2_batch4 >= 0
 constr_10_1_3: - x_job2_batch3 + x_job2_batch4 + u_batch3 >= 0
 constr_7_1_3: - x_job2_batch3 + x_job2_batch4 + y_fam0_batch3 >= 0
 constr_14_1_3_0: - x_job2_batch3 + t_job2_batch3_fam0 <= 0
 constr_15_1_3_0: - y_fam0_batch3 + t_job2_batch3_fam0 <= 0
 constr_16_1_3_0: - x_job2_batch3 - y_fam0_batch3 + t_job2_batch3_fam0
   >= -1
 constr_14_1_3_1: - x_job2_batch3 + t_job2_batch3_fam1 <= 0
 constr_15_1_3_1: - y_fam1_batch3 + t_job2_batch3_fam1 <= 0
 constr_16_1_3_1: - x_job2_batch3 - y_fam1_batch3 + t_job2_batch3_fam1
   >= -1
 constr_6_1_4: x_job2_batch4 - x_job2_batch5 >= 0
 constr_10_1_4: - x_job2_batch4 + x_job2_batch5 + u_batch4 >= 0
 constr_7_1_4: - x_job2_batch4 + x_job2_batch5 + y_fam0_batch4 >= 0
 constr_14_1_4_0: - x_job2_batch4 + t_job2_batch4_fam0 <= 0
 constr_15_1_4_0: - y_fam0_batch4 + t_job2_batch4_fam0 <= 0
 constr_16_1_4_0: - x_job2_batch4 - y_fam0_batch4 + t_job2_batch4_fam0
   >= -1
 constr_14_1_4_1: - x_job2_batch4 + t_job2_batch4_fam1 <= 0
 constr_15_1_4_1: - y_fam1_batch4 + t_job2_batch4_fam1 <= 0
 constr_16_1_4_1: - x_job2_batch4 - y_fam1_batch4 + t_job2_batch4_fam1
   >= -1
 constr_6_1_5: x_job2_batch5 - x_job2_batch6 >= 0
 constr_10_1_5: - x_job2_batch5 + x_job2_batch6 + u_batch5 >= 0
 constr_7_1_5: - x_job2_batch5 + x_job2_batch6 + y_fam0_batch5 >= 0
 constr_14_1_5_0: - x_job2_batch5 + t_job2_batch5_fam0 <= 0
 constr_15_1_5_0: - y_fam0_batch5 + t_job2_batch5_fam0 <= 0
 constr_16_1_5_0: - x_job2_batch5 - y_fam0_batch5 + t_job2_batch5_fam0
   >= -1
 constr_14_1_5_1: - x_job2_batch5 + t_job2_batch5_fam1 <= 0
 constr_15_1_5_1: - y_fam1_batch5 + t_job2_batch5_fam1 <= 0
 constr_16_1_5_1: - x_job2_batch5 - y_fam1_batch5 + t_job2_batch5_fam1
   >= -1
 constr_4_2: x_job3_batch0 = 1
 constr_5_2: x_job3_batch6 = 0
 constr_13_2: - t_job3_batch0_fam0 - t_job3_batch0_fam1
   - t_job3_batch1_fam0 - t_job3_batch1_fam1 - t_job3_batch2_fam0
   - t_job3_batch2_fam1 - t_job3_batch3_fam0 - t_job3_batch3_fam1
   - t_job3_batch4_fam0 - t_job3_batch4_fam1 - t_job3_batch5_fam0
   - t_job3_batch5_fam1 + C_job3 >= 0
 constr_6_2_0: x_job3_batch0 - x_job3_batch1 >= 0
 constr_10_2_0: - x_job3_batch0 + x_job3_batch1 + u_batch0 >= 0
 constr_7_2_0: - x_job3_batch0 + x_job3_batch1 + y_fam0_batch0 >= 0
 constr_14_2_0_0: - x_job3_batch0 + t_job3_batch0_fam0 <= 0
 constr_15_2_0_0: - y_fam0_batch0 + t_job3_batch0_fam0 <= 0
 constr_16_2_0_0: - x_job3_batch0 - y_fam0_batch0 + t_job3_batch0_fam0
   >= -1
 constr_14_2_0_1: - x_job3_batch0 + t_job3_batch0_fam1 <= 0
 constr_15_2_0_1: - y_fam1_batch0 + t_job3_batch0_fam1 <= 0
 constr_16_2_0_1: - x_job3_batch0 - y_fam1_batch0 + t_job3_batch0_fam1
   >= -1
 constr_6_2_1: x_job3_batch1 - x_job3_batch2 >= 0
 constr_10_2_1: - x_job3_batch1 + x_job3_batch2 + u_batch1 >= 0
 constr_7_2_1: - x_job3_batch1 + x_job3_batch2 + y_fam0_batch1 >= 0
 constr_14_2_1_0: - x_job3_batch1 + t_job3_batch1_fam0 <= 0
 constr_15_2_1_0: - y_fam0_batch1 + t_job3_batch1_fam0 <= 0
 constr_16_2_1_0: - x_job3_batch1 - y_fam0_batch1 + t_job3_batch1_fam0
   >= -1
 constr_14_2_1_1: - x_job3_batch1 + t_job3_batch1_fam1 <= 0
 constr_15_2_1_1: - y_fam1_batch1 + t_job3_batch1_fam1 <= 0
 constr_16_2_1_1: - x_job3_batch1 - y_fam1_batch1 + t_job3_batch1_fam1
   >= -1
 constr_6_2_2: x_job3_batch2 - x_job3_batch3 >= 0
 constr_10_2_2: - x_job3_batch2 + x_job3_batch3 + u_batch2 >= 0
 constr_7_2_2: - x_job3_batch2 + x_job3_batch3 + y_fam0_batch2 >= 0
 constr_14_2_2_0: - x_job3_batch2 + t_job3_batch2_fam0 <= 0
 constr_15_2_2_0: - y_fam0_batch2 + t_job3_batch2_fam0 <= 0
 constr_16_2_2_0: - x_job3_batch2 - y_fam0_batch2 + t_job3_batch2_fam0
   >= -1
 constr_14_2_2_1: - x_job3_batch2 + t_job3_batch2_fam1 <= 0
 constr_15_2_2_1: - y_fam1_batch2 + t_job3_batch2_fam1 <= 0
 constr_16_2_2_1: - x_job3_batch2 - y_fam1_batch2 + t_job3_batch2_fam1
   >= -1
 constr_6_2_3: x_job3_batch3 - x_job3_batch4 >= 0
 constr_10_2_3: - x_job3_batch3 + x_job3_batch4 + u_batch3 >= 0
 constr_7_2_3: - x_job3_batch3 + x_job3_batch4 + y_fam0_batch3 >= 0
 constr_14_2_3_0: - x_job3_batch3 + t_job3_batch3_fam0 <= 0
 constr_15_2_3_0: - y_fam0_batch3 + t_job3_batch3_fam0 <= 0
 constr_16_2_3_0: - x_job3_batch3 - y_fam0_batch3 + t_job3_batch3_fam0
   >= -1
 constr_14_2_3_1: - x_job3_batch3 + t_job3_batch3_fam1 <= 0
 constr_15_2_3_1: - y_fam1_batch3 + t_job3_batch3_fam1 <= 0
 constr_16_2_3_1: - x_job3_batch3 - y_fam1_batch3 + t_job3_batch3_fam1
   >= -1
 constr_6_2_4: x_job3_batch4 - x_job3_batch5 >= 0
 constr_10_2_4: - x_job3_batch4 + x_job3_batch5 + u_batch4 >= 0
 constr_7_2_4: - x_job3_batch4 + x_job3_batch5 + y_fam0_batch4 >= 0
 constr_14_2_4_0: - x_job3_batch4 + t_job3_batch4_fam0 <= 0
 constr_15_2_4_0: - y_fam0_batch4 + t_job3_batch4_fam0 <= 0
 constr_16_2_4_0: - x_job3_batch4 - y_fam0_batch4 + t_job3_batch4_fam0
   >= -1
 constr_14_2_4_1: - x_job3_batch4 + t_job3_batch4_fam1 <= 0
 constr_15_2_4_1: - y_fam1_batch4 + t_job3_batch4_fam1 <= 0
 constr_16_2_4_1: - x_job3_batch4 - y_fam1_batch4 + t_job3_batch4_fam1
   >= -1
 constr_6_2_5: x_job3_batch5 - x_job3_batch6 >= 0
 constr_10_2_5: - x_job3_batch5 + x_job3_batch6 + u_batch5 >= 0
 constr_7_2_5: - x_job3_batch5 + x_job3_batch6 + y_fam0_batch5 >= 0
 constr_14_2_5_0: - x_job3_batch5 + t_job3_batch5_fam0 <= 0
 constr_15_2_5_0: - y_fam0_batch5 + t_job3_batch5_fam0 <= 0
 constr_16_2_5_0: - x_job3_batch5 - y_fam0_batch5 + t_job3_batch5_fam0
   >= -1
 constr_14_2_5_1: - x_job3_batch5 + t_job3_batch5_fam1 <= 0
 constr_15_2_5_1: - y_fam1_batch5 + t_job3_batch5_fam1 <= 0
 constr_16_2_5_1: - x_job3_batch5 - y_fam1_batch5 + t_job3_batch5_fam1
   >= -1
 constr_4_3: x_job4_batch0 = 1
 constr_5_3: x_job4_batch6 = 0
 constr_13_3: - t_job4_batch0_fam0 - t_job4_batch0_fam1
   - t_job4_batch1_fam0 - t_job4_batch1_fam1 - t_job4_batch2_fam0
   - t_job4_batch2_fam1 - t_job4_batch3_fam0 - t_job4_batch3_fam1
   - t_job4_batch4_fam0 - t_job4_batch4_fam1 - t_job4_batch5_fam0
   - t_job4_batch5_fam1 + C_job4 >= 0
 constr_6_3_0: x_job4_batch0 - x_job4_batch1 >= 0
 constr_10_3_0: - x_job4_batch0 + x_job4_batch1 + u_batch0 >= 0
 constr_7_3_0: - x_job4_batch0 + x_job4_batch1 + y_fam0_batch0 >= 0
 constr_14_3_0_0: - x_job4_batch0 + t_job4_batch0_fam0 <= 0
 constr_15_3_0_0: - y_fam0_batch0 + t_job4_batch0_fam0 <= 0
 constr_16_3_0_0: - x_job4_batch0 - y_fam0_batch0 + t_job4_batch0_fam0
   >= -1
 constr_14_3_0_1: - x_job4_batch0 + t_job4_batch0_fam1 <= 0
 constr_15_3_0_1: - y_fam1_batch0 + t_job4_batch0_fam1 <= 0
 constr_16_3_0_1: - x_job4_batch0 - y_fam1_batch0 + t_job4_batch0_fam1
   >= -1
 constr_6_3_1: x_job4_batch1 - x_job4_batch2 >= 0
 constr_10_3_1: - x_job4_batch1 + x_job4_batch2 + u_batch1 >= 0
 constr_7_3_1: - x_job4_batch1 + x_job4_batch2 + y_fam0_batch1 >= 0
 constr_14_3_1_0: - x_job4_batch1 + t_job4_batch1_fam0 <= 0
 constr_15_3_1_0: - y_fam0_batch1 + t_job4_batch1_fam0 <= 0
 constr_16_3_1_0: - x_job4_batch1 - y_fam0_batch1 + t_job4_batch1_fam0
   >= -1
 constr_14_3_1_1: - x_job4_batch1 + t_job4_batch1_fam1 <= 0
 constr_15_3_1_1: - y_fam1_batch1 + t_job4_batch1_fam1 <= 0
 constr_16_3_1_1: - x_job4_batch1 - y_fam1_batch1 + t_job4_batch1_fam1
   >= -1
 constr_6_3_2: x_job4_batch2 - x_job4_batch3 >= 0
 constr_10_3_2: - x_job4_batch2 + x_job4_batch3 + u_batch2 >= 0
 constr_7_3_2: - x_job4_batch2 + x_job4_batch3 + y_fam0_batch2 >= 0
 constr_14_3_2_0: - x_job4_batch2 + t_job4_batch2_fam0 <= 0
 constr_15_3_2_0: - y_fam0_batch2 + t_job4_batch2_fam0 <= 0
 constr_16_3_2_0: - x_job4_batch2 - y_fam0_batch2 + t_job4_batch2_fam0
   >= -1
 constr_14_3_2_1: - x_job4_batch2 + t_job4_batch2_fam1 <= 0
 constr_15_3_2_1: - y_fam1_batch2 + t_job4_batch2_fam1 <= 0
 constr_16_3_2_1: - x_job4_batch2 - y_fam1_batch2 + t_job4_batch2_fam1
   >= -1
 constr_6_3_3: x_job4_batch3 - x_job4_batch4 >= 0
 constr_10_3_3: - x_job4_batch3 + x_job4_batch4 + u_batch3 >= 0
 constr_7_3_3: - x_job4_batch3 + x_job4_batch4 + y_fam0_batch3 >= 0
 constr_14_3_3_0: - x_job4_batch3 + t_job4_batch3_fam0 <= 0
 constr_15_3_3_0: - y_fam0_batch3 + t_job4_batch3_fam0 <= 0
 constr_16_3_3_0: - x_job4_batch3 - y_fam0_batch3 + t_job4_batch3_fam0
   >= -1
 constr_14_3_3_1: - x_job4_batch3 + t_job4_batch3_fam1 <= 0
 constr_15_3_3_1: - y_fam1_batch3 + t_job4_batch3_fam1 <= 0
 constr_16_3_3_1: - x_job4_batch3 - y_fam1_batch3 + t_job4_batch3_fam1
   >= -1
 constr_6_3_4: x_job4_batch4 - x_job4_batch5 >= 0
 constr_10_3_4: - x_job4_batch4 + x_job4_batch5 + u_batch4 >= 0
 constr_7_3_4: - x_job4_batch4 + x_job4_batch5 + y_fam0_batch4 >= 0
 constr_14_3_4_0: - x_job4_batch4 + t_job4_batch4_fam0 <= 0
 constr_15_3_4_0: - y_fam0_batch4 + t_job4_batch4_fam0 <= 0
 constr_16_3_4_0: - x_job4_batch4 - y_fam0_batch4 + t_job4_batch4_fam0
   >= -1
 constr_14_3_4_1: - x_job4_batch4 + t_job4_batch4_fam1 <= 0
 constr_15_3_4_1: - y_fam1_batch4 + t_job4_batch4_fam1 <= 0
 constr_16_3_4_1: - x_job4_batch4 - y_fam1_batch4 + t_job4_batch4_fam1
   >= -1
 constr_6_3_5: x_job4_batch5 - x_job4_batch6 >= 0
 constr_10_3_5: - x_job4_batch5 + x_job4_batch6 + u_batch5 >= 0
 constr_7_3_5: - x_job4_batch5 + x_job4_batch6 + y_fam0_batch5 >= 0
 constr_14_3_5_0: - x_job4_batch5 + t_job4_batch5_fam0 <= 0
 constr_15_3_5_0: - y_fam0_batch5 + t_job4_batch5_fam0 <= 0
 constr_16_3_5_0: - x_job4_batch5 - y_fam0_batch5 + t_job4_batch5_fam0
   >= -1
 constr_14_3_5_1: - x_job4_batch5 + t_job4_batch5_fam1 <= 0
 constr_15_3_5_1: - y_fam1_batch5 + t_job4_batch5_fam1 <= 0
 constr_16_3_5_1: - x_job4_batch5 - y_fam1_batch5 + t_job4_batch5_fam1
   >= -1
 constr_4_4: x_job5_batch0 = 1
 constr_5_4: x_job5_batch6 = 0
 constr_13_4: - t_job5_batch0_fam0 - t_job5_batch0_fam1
   - t_job5_batch1_fam0 - t_job5_batch1_fam1 - t_job5_batch2_fam0
   - t_job5_batch2_fam1 - t_job5_batch3_fam0 - t_job5_batch3_fam1
   - t_job5_batch4_fam0 - t_job5_batch4_fam1 - t_job5_batch5_fam0
   - t_job5_batch5_fam1 + C_job5 >= 0
 constr_6_4_0: x_job5_batch0 - x_job5_batch1 >= 0
 constr_10_4_0: - x_job5_batch0 + x_job5_batch1 + u_batch0 >= 0
 constr_7_4_0: - x_job5_batch0 + x_job5_batch1 + y_fam1_batch0 >= 0
 constr_14_4_0_0: - x_job5_batch0 + t_job5_batch0_fam0 <= 0
 constr_15_4_0_0: - y_fam0_batch0 + t_job5_batch0_fam0 <= 0
 constr_16_4_0_0: - x_job5_batch0 - y_fam0_batch0 + t_job5_batch0_fam0
   >= -1
 constr_14_4_0_1: - x_job5_batch0 + t_job5_batch0_fam1 <= 0
 constr_15_4_0_1: - y_fam1_batch0 + t_job5_batch0_fam1 <= 0
 constr_16_4_0_1: - x_job5_batch0 - y_fam1_batch0 + t_job5_batch0_fam1
   >= -1
 constr_6_4_1: x_job5_batch1 - x_job5_batch2 >= 0
 constr_10_4_1: - x_job5_batch1 + x_job5_batch2 + u_batch1 >= 0
 constr_7_4_1: - x_job5_batch1 + x_job5_batch2 + y_fam1_batch1 >= 0
 constr_14_4_1_0: - x_job5_batch1 + t_job5_batch1_fam0 <= 0
 constr_15_4_1_0: - y_fam0_batch1 + t_job5_batch1_fam0 <= 0
 constr_16_4_1_0: - x_job5_batch1 - y_fam0_batch1 + t_job5_batch1_fam0
   >= -1
 constr_14_4_1_1: - x_job5_batch1 + t_job5_batch1_fam1 <= 0
 constr_15_4_1_1: - y_fam1_batch1 + t_job5_batch1_fam1 <= 0
 constr_16_4_1_1: - x_job5_batch1 - y_fam1_batch1 + t_job5_batch1_fam1
   >= -1
 constr_6_4_2: x_job5_batch2 - x_job5_batch3 >= 0
 constr_10_4_2: - x_job5_batch2 + x_job5_batch3 + u_batch2 >= 0
 constr_7_4_2: - x_job5_batch2 + x_job5_batch3 + y_fam1_batch2 >= 0
 constr_14_4_2_0: - x_job5_batch2 + t_job5_batch2_fam0 <= 0
 constr_15_4_2_0: - y_fam0_batch2 + t_job5_batch2_fam0 <= 0
 constr_16_4_2_0: - x_job5_batch2 - y_fam0_batch2 + t_job5_batch2_fam0
   >= -1
 constr_14_4_2_1: - x_job5_batch2 + t_job5_batch2_fam1 <= 0
 constr_15_4_2_1: - y_fam1_batch2 + t_job5_batch2_fam1 <= 0
 constr_16_4_2_1: - x_job5_batch2 - y_fam1_batch2 + t_job5_batch2_fam1
   >= -1
 constr_6_4_3: x_job5_batch3 - x_job5_batch4 >= 0
 constr_10_4_3: - x_job5_batch3 + x_job5_batch4 + u_batch3 >= 0
 constr_7_4_3: - x_job5_batch3 + x_job5_batch4 + y_fam1_batch3 >= 0
 constr_14_4_3_0: - x_job5_batch3 + t_job5_batch3_fam0 <= 0
 constr_15_4_3_0: - y_fam0_batch3 + t_job5_batch3_fam0 <= 0
 constr_16_4_3_0: - x_job5_batch3 - y_fam0_batch3 + t_job5_batch3_fam0
   >= -1
 constr_14_4_3_1: - x_job5_batch3 + t_job5_batch3_fam1 <= 0
 constr_15_4_3_1: - y_fam1_batch3 + t_job5_batch3_fam1 <= 0
 constr_16_4_3_1: - x_job5_batch3 - y_fam1_batch3 + t_job5_batch3_fam1
   >= -1
 constr_6_4_4: x_job5_batch4 - x_job5_batch5 >= 0
 constr_10_4_4: - x_job5_batch4 + x_job5_batch5 + u_batch4 >= 0
 constr_7_4_4: - x_job5_batch4 + x_job5_batch5 + y_fam1_batch4 >= 0
 constr_14_4_4_0: - x_job5_batch4 + t_job5_batch4_fam0 <= 0
 constr_15_4_4_0: - y_fam0_batch4 + t_job5_batch4_fam0 <= 0
 constr_16_4_4_0: - x_job5_batch4 - y_fam0_batch4 + t_job5_batch4_fam0
   >= -1
 constr_14_4_4_1: - x_job5_batch4 + t_job5_batch4_fam1 <= 0
 constr_15_4_4_1: - y_fam1_batch4 + t_job5_batch4_fam1 <= 0
 constr_16_4_4_1: - x_job5_batch4 - y_fam1_batch4 + t_job5_batch4_fam1
   >= -1
 constr_6_4_5: x_job5_batch5 - x_job5_batch6 >= 0
 constr_10_4_5: - x_job5_batch5 + x_job5_batch6 + u_batch5 >= 0
 constr_7_4_5: - x_job5_batch5 + x_job5_batch6 + y_fam1_batch5 >= 0
 constr_14_4_5_0: - x_job5_batch5 + t_job5_batch5_fam0 <= 0
 constr_15_4_5_0: - y_fam0_batch5 + t_job5_batch5_fam0 <= 0
 constr_16_4_5_0: - x_job5_batch5 - y_fam0_batch5 + t_job5_batch5_fam0
   >= -1
 constr_14_4_5_1: - x_job5_batch5 + t_job5_batch5_fam1 <= 0
 constr_15_4_5_1: - y_fam1_batch5 + t_job5_batch5_fam1 <= 0
 constr_16_4_5_1: - x_job5_batch5 - y_fam1_batch5 + t_job5_batch5_fam1
   >= -1
 constr_4_5: x_job6_batch0 = 1
 constr_5_5: x_job6_batch6 = 0
 constr_13_5: - t_job6_batch0_fam0 - t_job6_batch0_fam1
   - t_job6_batch1_fam0 - t_job6_batch1_fam1 - t_job6_batch2_fam0
   - t_job6_batch2_fam1 - t_job6_batch3_fam0 - t_job6_batch3_fam1
   - t_job6_batch4_fam0 - t_job6_batch4_fam1 - t_job6_batch5_fam0
   - t_job6_batch5_fam1 + C_job6 >= 0
 constr_6_5_0: x_job6_batch0 - x_job6_batch1 >= 0
 constr_10_5_0: - x_job6_batch0 + x_job6_batch1 + u_batch0 >= 0
 constr_7_5_0: - x_job6_batch0 + x_job6_batch1 + y_fam1_batch0 >= 0
 constr_14_5_0_0: - x_job6_batch0 + t_job6_batch0_fam0 <= 0
 constr_15_5_0_0: - y_fam0_batch0 + t_job6_batch0_fam0 <= 0
 constr_16_5_0_0: - x_job6_batch0 - y_fam0_batch0 + t_job6_batch0_fam0
   >= -1
 constr_14_5_0_1: - x_job6_batch0 + t_job6_batch0_fam1 <= 0
 constr_15_5_0_1: - y_fam1_batch0 + t_job6_batch0_fam1 <= 0
 constr_16_5_0_1: - x_job6_batch0 - y_fam1_batch0 + t_job6_batch0_fam1
   >= -1
 constr_6_5_1: x_job6_batch1 - x_job6_batch2 >= 0
 constr_10_5_1: - x_job6_batch1 + x_job6_batch2 + u_batch1 >= 0
 constr_7_5_1: - x_job6_batch1 + x_job6_batch2 + y_fam1_batch1 >= 0
 constr_14_5_1_0: - x_job6_batch1 + t_job6_batch1_fam0 <= 0
 constr_15_5_1_0: - y_fam0_batch1 + t_job6_batch1_fam0 <= 0
 constr_16_5_1_0: - x_job6_batch1 - y_fam0_batch1 + t_job6_batch1_fam0
   >= -1
 constr_14_5_1_1: - x_job6_batch1 + t_job6_batch1_fam1 <= 0
 constr_15_5_1_1: - y_fam1_batch1 + t_job6_batch1_fam1 <= 0
 constr_16_5_1_1: - x_job6_batch1 - y_fam1_batch1 + t_job6_batch1_fam1
   >= -1
 constr_6_5_2: x_job6_batch2 - x_job6_batch3 >= 0
 constr_10_5_2: - x_job6_batch2 + x_job6_batch3 + u_batch2 >= 0
 constr_7_5_2: - x_job6_batch2 + x_job6_batch3 + y_fam1_batch2 >= 0
 constr_14_5_2_0: - x_job6_batch2 + t_job6_batch2_fam0 <= 0
 constr_15_5_2_0: - y_fam0_batch2 + t_job6_batch2_fam0 <= 0
 constr_16_5_2_0: - x_job6_batch2 - y_fam0_batch2 + t_job6_batch2_fam0
   >= -1
 constr_14_5_2_1: - x_job6_batch2 + t_job6_batch2_fam1 <= 0
 constr_15_5_2_1: - y_fam1_batch2 + t_job6_batch2_fam1 <= 0
 constr_16_5_2_1: - x_job6_batch2 - y_fam1_batch2 + t_job6_batch2_fam1
   >= -1
 constr_6_5_3: x_job6_batch3 - x_job6_batch4 >= 0
 constr_10_5_3: - x_job6_batch3 + x_job6_batch4 + u_batch3 >= 0
 constr_7_5_3: - x_job6_batch3 + x_job6_batch4 + y_fam1_batch3 >= 0
 constr_14_5_3_0: - x_job6_batch3 + t_job6_batch3_fam0 <= 0
 constr_15_5_3_0: - y_fam0_batch3 + t_job6_batch3_fam0 <= 0
 constr_16_5_3_0: - x_job6_batch3 - y_fam0_batch3 + t_job6_batch3_fam0
   >= -1
 constr_14_5_3_1: - x_job6_batch3 + t_job6_batch3_fam1 <= 0
 constr_15_5_3_1: - y_fam1_batch3 + t_job6_batch3_fam1 <= 0
 constr_16_5_3_1: - x_job6_batch3 - y_fam1_batch3 + t_job6_batch3_fam1
   >= -1
 constr_6_5_4: x_job6_batch4 - x_job6_batch5 >= 0
 constr_10_5_4: - x_job6_batch4 + x_job6_batch5 + u_batch4 >= 0
 constr_7_5_4: - x_job6_batch4 + x_job6_batch5 + y_fam1_batch4 >= 0
 constr_14_5_4_0: - x_job6_batch4 + t_job6_batch4_fam0 <= 0
 constr_15_5_4_0: - y_fam0_batch4 + t_job6_batch4_fam0 <= 0
 constr_16_5_4_0: - x_job6_batch4 - y_fam0_batch4 + t_job6_batch4_fam0
   >= -1
 constr_14_5_4_1: - x_job6_batch4 + t_job6_batch4_fam1 <= 0
 constr_15_5_4_1: - y_fam1_batch4 + t_job6_batch4_fam1 <= 0
 constr_16_5_4_1: - x_job6_batch4 - y_fam1_batch4 + t_job6_batch4_fam1
   >= -1
 constr_6_5_5: x_job6_batch5 - x_job6_batch6 >= 0
 constr_10_5_5: - x_job6_batch5 + x_job6_batch6 + u_batch5 >= 0
 constr_7_5_5: - x_job6_batch5 + x_job6_batch6 + y_fam1_batch5 >= 0
 constr_14_5_5_0: - x_job6_batch5 + t_job6_batch5_fam0 <= 0
 constr_15_5_5_0: - y_fam0_batch5 + t_job6_batch5_fam0 <= 0
 constr_16_5_5_0: - x_job6_batch5 - y_fam0_batch5 + t_job6_batch5_fam0
   >= -1
 constr_14_5_5_1: - x_job6_batch5 + t_job6_batch5_fam1 <= 0
 constr_15_5_5_1: - y_fam1_batch5 + t_job6_batch5_fam1 <= 0
 constr_16_5_5_1: - x_job6_batch5 - y_fam1_batch5 + t_job6_batch5_fam1
   >= -1
Bounds
 u_batch0 <= 1
 u_batch1 <= 1
 u_batch2 <= 1
 u_batch3 <= 1
 u_batch4 <= 1
 u_batch5 <= 1
 t_job1_batch0_fam0 <= 1
 t_job1_batch0_fam1 <= 1
 t_job1_batch1_fam0 <= 1
 t_job1_batch1_fam1 <= 1
 t_job1_batch2_fam0 <= 1
 t_job1_batch2_fam1 <= 1
 t_job1_batch3_fam0 <= 1
 t_job1_batch3_fam1 <= 1
 t_job1_batch4_fam0 <= 1
 t_job1_batch4_fam1 <= 1
 t_job1_batch5_fam0 <= 1
 t_job1_batch5_fam1 <= 1
 t_job2_batch0_fam0 <= 1
 t_job2_batch0_fam1 <= 1
 t_job2_batch1_fam0 <= 1
 t_job2_batch1_fam1 <= 1
 t_job2_batch2_fam0 <= 1
 t_job2_batch2_fam1 <= 1
 t_job2_batch3_fam0 <= 1
 t_job2_batch3_fam1 <= 1
 t_job2_batch4_fam0 <= 1
 t_job2_batch4_fam1 <= 1
 t_job2_batch5_fam0 <= 1
 t_job2_batch5_fam1 <= 1
 t_job3_batch0_fam0 <= 1
 t_job3_batch0_fam1 <= 1
 t_job3_batch1_fam0 <= 1
 t_job3_batch1_fam1 <= 1
 t_job3_batch2_fam0 <= 1
 t_job3_batch2_fam1 <= 1
 t_job3_batch3_fam0 <= 1
 t_job3_batch3_fam1 <= 1
 t_job3_batch4_fam0 <= 1
 t_job3_batch4_fam1 <= 1
 t_job3_batch5_fam0 <= 1
 t_job3_batch5_fam1 <= 1
 t_job4_batch0_fam0 <= 1
 t_job4_batch0_fam1 <= 1
 t_job4_batch1_fam0 <= 1
 t_job4_batch1_fam1 <= 1
 t_job4_batch2_fam0 <= 1
 t_job4_batch2_fam1 <= 1
 t_job4_batch3_fam0 <= 1
 t_job4_batch3_fam1 <= 1
 t_job4_batch4_fam0 <= 1
 t_job4_batch4_fam1 <= 1
 t_job4_batch5_fam0 <= 1
 t_job4_batch5_fam1 <= 1
 t_job5_batch0_fam0 <= 1
 t_job5_batch0_fam1 <= 1
 t_job5_batch1_fam0 <= 1
 t_job5_batch1_fam1 <= 1
 t_job5_batch2_fam0 <= 1
 t_job5_batch2_fam1 <= 1
 t_job5_batch3_fam0 <= 1
 t_job5_batch3_fam1 <= 1
 t_job5_batch4_fam0 <= 1
 t_job5_batch4_fam1 <= 1
 t_job5_batch5_fam0 <= 1
 t_job5_batch5_fam1 <= 1
 t_job6_batch0_fam0 <= 1
 t_job6_batch0_fam1 <= 1
 t_job6_batch1_fam0 <= 1
 t_job6_batch1_fam1 <= 1
 t_job6_batch2_fam0 <= 1
 t_job6_batch2_fam1 <= 1
 t_job6_batch3_fam0 <= 1
 t_job6_batch3_fam1 <= 1
 t_job6_batch4_fam0 <= 1
 t_job6_batch4_fam1 <= 1
 t_job6_batch5_fam0 <= 1
 t_job6_batch5_fam1 <= 1
Binaries
 x_job1_batch0 x_job1_batch1 x_job1_batch2 x_job1_batch3 x_job1_batch4
 x_job1_batch5 x_job1_batch6 x_job2_batch0 x_job2_batch1 x_job2_batch2
 x_job2_batch3 x_job2_batch4 x_job2_batch5 x_job2_batch6 x_job3_batch0
 x_job3_batch1 x_job3_batch2 x_job3_batch3 x_job3_batch4 x_job3_batch5
 x_job3_batch6 x_job4_batch0 x_job4_batch1 x_job4_batch2 x_job4_batch3
 x_job4_batch4 x_job4_batch5 x_job4_batch6 x_job5_batch0 x_job5_batch1
 x_job5_batch2 x_job5_batch3 x_job5_batch4 x_job5_batch5 x_job5_batch6
 x_job6_batch0 x_job6_batch1 x_job6_batch2 x_job6_batch3 x_job6_batch4
 x_job6_batch5 x_job6_batch6 y_fam0_batch0 y_fam0_batch1 y_fam0_batch2
 y_fam0_batch3 y_fam0_batch4 y_fam0_batch5 y_fam1_batch0 y_fam1_batch1
 y_fam1_batch2 y_fam1_batch3 y_fam1_batch4 y_fam1_batch5
End
