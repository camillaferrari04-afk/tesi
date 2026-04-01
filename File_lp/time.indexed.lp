\ LP format - for model browsing. Use MPS format to capture full model detail.
Minimize
  20 x_job1_time0 + 40 x_job1_time1 + 60 x_job1_time2 + 80 x_job1_time3
   + 100 x_job1_time4 + 120 x_job1_time5 + 20 x_job2_time0
   + 40 x_job2_time1 + 60 x_job2_time2 + 80 x_job2_time3 + 100 x_job2_time4
   + 120 x_job2_time5 + 11 x_job3_time0 + 22 x_job3_time1 + 33 x_job3_time2
   + 44 x_job3_time3 + 55 x_job3_time4 + 66 x_job3_time5 + 10 x_job4_time0
   + 20 x_job4_time1 + 30 x_job4_time2 + 40 x_job4_time3 + 50 x_job4_time4
   + 60 x_job4_time5 + 10 x_job5_time0 + 20 x_job5_time1 + 30 x_job5_time2
   + 40 x_job5_time3 + 50 x_job5_time4 + 60 x_job5_time5 + 20 x_job6_time0
   + 40 x_job6_time1 + 60 x_job6_time2 + 80 x_job6_time3 + 100 x_job6_time4
   + 120 x_job6_time5
Subject To
 constr_2_0: y_fam0_time0 + y_fam1_time0 <= 1
 constr_2_1: y_fam0_time1 + y_fam1_time1 <= 1
 constr_2_2: y_fam0_time2 + y_fam1_time2 <= 1
 constr_2_3: y_fam0_time3 + y_fam1_time3 <= 1
 constr_2_4: y_fam0_time4 + y_fam1_time4 <= 1
 constr_2_5: y_fam0_time5 + y_fam1_time5 <= 1
 constr_3_00: x_job1_time0 + x_job2_time0 + 3 x_job3_time0 + 3 x_job4_time0
   - 4 y_fam0_time0 <= 0
 constr_3_10: x_job1_time1 + x_job2_time1 + 3 x_job3_time1 + 3 x_job4_time1
   - 4 y_fam0_time1 <= 0
 constr_3_20: x_job1_time2 + x_job2_time2 + 3 x_job3_time2 + 3 x_job4_time2
   - 4 y_fam0_time2 <= 0
 constr_3_30: x_job1_time3 + x_job2_time3 + 3 x_job3_time3 + 3 x_job4_time3
   - 4 y_fam0_time3 <= 0
 constr_3_40: x_job1_time4 + x_job2_time4 + 3 x_job3_time4 + 3 x_job4_time4
   - 4 y_fam0_time4 <= 0
 constr_3_50: x_job1_time5 + x_job2_time5 + 3 x_job3_time5 + 3 x_job4_time5
   - 4 y_fam0_time5 <= 0
 constr_3_01: 2 x_job5_time0 + 2 x_job6_time0 - 4 y_fam1_time0 <= 0
 constr_3_11: 2 x_job5_time1 + 2 x_job6_time1 - 4 y_fam1_time1 <= 0
 constr_3_21: 2 x_job5_time2 + 2 x_job6_time2 - 4 y_fam1_time2 <= 0
 constr_3_31: 2 x_job5_time3 + 2 x_job6_time3 - 4 y_fam1_time3 <= 0
 constr_3_41: 2 x_job5_time4 + 2 x_job6_time4 - 4 y_fam1_time4 <= 0
 constr_3_51: 2 x_job5_time5 + 2 x_job6_time5 - 4 y_fam1_time5 <= 0
 constr_1_0: x_job1_time0 + x_job1_time1 + x_job1_time2 + x_job1_time3
   + x_job1_time4 + x_job1_time5 = 1
 constr_1_1: x_job2_time0 + x_job2_time1 + x_job2_time2 + x_job2_time3
   + x_job2_time4 + x_job2_time5 = 1
 constr_1_2: x_job3_time0 + x_job3_time1 + x_job3_time2 + x_job3_time3
   + x_job3_time4 + x_job3_time5 = 1
 constr_1_3: x_job4_time0 + x_job4_time1 + x_job4_time2 + x_job4_time3
   + x_job4_time4 + x_job4_time5 = 1
 constr_1_4: x_job5_time0 + x_job5_time1 + x_job5_time2 + x_job5_time3
   + x_job5_time4 + x_job5_time5 = 1
 constr_1_5: x_job6_time0 + x_job6_time1 + x_job6_time2 + x_job6_time3
   + x_job6_time4 + x_job6_time5 = 1
Bounds
Binaries
 x_job1_time0 x_job1_time1 x_job1_time2 x_job1_time3 x_job1_time4
 x_job1_time5 x_job2_time0 x_job2_time1 x_job2_time2 x_job2_time3
 x_job2_time4 x_job2_time5 x_job3_time0 x_job3_time1 x_job3_time2
 x_job3_time3 x_job3_time4 x_job3_time5 x_job4_time0 x_job4_time1
 x_job4_time2 x_job4_time3 x_job4_time4 x_job4_time5 x_job5_time0
 x_job5_time1 x_job5_time2 x_job5_time3 x_job5_time4 x_job5_time5
 x_job6_time0 x_job6_time1 x_job6_time2 x_job6_time3 x_job6_time4
 x_job6_time5 y_fam0_time0 y_fam0_time1 y_fam0_time2 y_fam0_time3
 y_fam0_time4 y_fam0_time5 y_fam1_time0 y_fam1_time1 y_fam1_time2
 y_fam1_time3 y_fam1_time4 y_fam1_time5
End
