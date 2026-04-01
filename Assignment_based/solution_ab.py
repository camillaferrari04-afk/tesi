import random
import time
from mip import *

#---------------------------INSTANCES GENERATION---------------------------
V_max = 10
n_options = [20, 40, 60, 80, 100]
v_ranges = [(1, 10), (2, 4), (4, 8)]

#This function generates random data for an instance based on it's type (K2008, K2008u, H2017)
def generation_data_instances(id_ist, set_type):
    if set_type == "K2008":
        n = random.choice([20, 40, 60, 80, 100])
        m = random.choice([2, 4, 6, 10])
        V_max = 10
        v_range = random.choice([(1, 10), (2, 4), (4, 8)])
        q_fam = [random.randint(10*i, 10*i + 10) for i in range(m)]
        
    elif set_type == "K2008u":
        n = random.choice([120, 150])
        m = random.choice([2, 4, 6, 10])
        V_max = 10
        v_range = random.choice([(1, 10), (2, 4), (4, 8)])
        q_fam = [1 for _ in range(m)] # qj = 1 fisso
        
    elif set_type == "H2017":
        n = random.choice([80, 100])
        m = random.choice([3, 5])
        V_max = 50
        v_range = (1, 50)
        q_fam = [random.randint(1, 15) for _ in range(m)]

    
    jobs_list = list(range(n))
    w_list = [random.randint(1, 10) for _ in range(n)]

    v_list = [min(random.randint(v_range[0], v_range[1]), V_max) for _ in range(n)]    
    phi_list = [random.randint(0, m - 1) for _ in range(n)]

    return {
        'name': f"{set_type}_inst{id_ist}_n{n}_m{m}",
        'V': V_max,
        'jobs': jobs_list,
        'w': w_list,
        'v': v_list,
        'phi': phi_list,
        'q': q_fam,
        'n': n,
        'm': m,
        'set': set_type
    }

#Generation of 33 instances for each set (99 total)
instances_K2008 = [generation_data_instances(i, "K2008") for i in range(1, 34)]
instances_K2008u = [generation_data_instances(i, "K2008u") for i in range(1, 34)]
instances_H2017 = [generation_data_instances(i, "H2017") for i in range(1, 34)]

instances = instances_K2008 + instances_K2008u + instances_H2017

#All instances are saved in the file 'instances.txt', so that they can be reused by the other models
with open('instances.txt', 'w') as f:
    for ist in instances:
        f.write(f"NAME: {ist['name']}\n")
        f.write(f"V = {ist['V']}\n")
        f.write(f"jobs = {ist['jobs']}\n")
        f.write(f"w = {ist['w']}\n")
        f.write(f"v = {ist['v']}\n")
        f.write(f"phi = {ist['phi']}\n")
        f.write(f"q = {ist['q']}\n")
        f.write("-" * 50 + "\n\n")

print(f"Generated {len(instances)} instances in 'istanze_ab.txt'")

#---------------------------OPTIMISATION MODEL---------------------------
for ist in instances:
    # Extraction of the data for each instance
    V = ist['V']               #capacity
    jobs = ist['jobs']         #jobs
    w = ist['w']               #weight for job
    v = ist['v']               #size for job (<V for each job)
    phi = ist['phi']           #family for job: 0=A, 1=B...
    q = ist['q']               #family processing time
    
    print(f"Calculating {ist['name']} with Python-MIP...")

    #Model initialization
    model = Model(sense=MINIMIZE, solver_name="GRB")
    model.max_seconds = 300
    start_t = time.time()

    # ------------------------  DATA  ------------------------
    n = len(jobs)                           #number of jobs
    m = max(phi) + 1
    F = range(m)                            #number of families, starting from 0
    Omega = range(n)                        #number of batches, starting from 0
    Omega_star=range(n + 1)                 #number of batches + dummy batch

    N=[[] for _ in F]                       #matrix of jobs divided into families(constraint 3)
    for i in range(n):
        N[phi[i]].append(i) 
                        

    # ------------------------  Variables  ------------------------
    
    # Create binary variables x[i][k]: 
    # if job i is assigned to one of the batches k, k + 1, . . . , n --> 1, 
    # if job i is assigned to one of the batches 1, 2, . . . , k − 1 --> 0 
    x = [[model.add_var(var_type=BINARY, name=f"x_job{i}_batch{k}") for k in Omega_star] for i in jobs]

    # Create binary variables y[j][k]: 
    # if family j is assigned to batch k --> 1, 
    # otherwise --> 0 
    y = [[model.add_var(var_type=BINARY, name=f"y_fam{j}_batch{k}") for k in Omega] for j in F]

    # Create countinuous variables u[k] between 0 and 1: 
    # if one or more job assigned to k --> 1, 
    # otherwise --> 0 
    u = [model.add_var(var_type=CONTINUOUS, lb=0, ub=1, name=f"u_batch{k}") for k in Omega]

    # Create countinuous variables t[i][k][j] between 0 and 1: 
    # if x==1 and y==1 --> 1, 
    # otherwise --> 0 
    t = [[[model.add_var(var_type=CONTINUOUS, lb=0, ub=1, name=f"t_job{i}_batch{k}_fam{j}") for j in F] for k in Omega] for i in jobs]

    # Create countinuous variable C[i] with lower bound 0:
    C = [model.add_var(lb=0.0, var_type=CONTINUOUS, name=f"C_job{i}") for i in jobs]


    # ------------------------  Constraints  ------------------------

    for k in Omega:
        model += xsum(y[j][k] for j in F) == 1, f'constr_2_{k}'                                      #each batch associated with 1 family(2)
        model += u[k]<= xsum(x[i][k]-x[i][k+1] for i in range(n)), f'constr_11_{k}'                  #uk = 0 if no job(11)
        if k<n-1:
            model += u[k]>= u[k+1], f'constr_12_{k}'                                                 #not strictly necessary(12)
        model += xsum(v[i]*(x[i][k]-x[i][k+1]) for i in range(n)) <= V, f'constr_8_{k}'              #max capacity(8)

    for j in F:
        model += xsum(y[j][k] for k in Omega) == len(N[j]), f'constr_3_{j}'                          #assign |Nj| batches to each family(3)

    for i in range(n):                       
        model += x[i][0] == 1, f'constr_4_{i}'                                                       #each job assigned to only one batch(4)
        model += x[i][n] == 0, f'constr_5_{i}'                                                       #each job assigned to only one batch(5)
        model += C[i]>= xsum(xsum(q[j]*t[i][k][j] for j in F) for k in Omega), f'constr_13_{i}'      #(13)
        
        for k in Omega:
            model += x[i][k] >= x[i][k+1], f'constr_6_{i}_{k}'                                       #each job assigned to only one batch(6)
            model += u[k]>= x[i][k]-x[i][k+1], f'constr_10_{i}_{k}'                                  #uk = 1 if at least one job(10)
            model  += y[phi[i]][k]>= x[i][k]-x[i][k+1], f'constr_7_{i}_{k}'                          #(7)

            for j in F:
                model +=t[i][k][j]<=x[i][k], f'constr_14_{i}_{k}_{j}'                                #(14)
                model +=t[i][k][j]<=y[j][k], f'constr_15_{i}_{k}_{j}'                                #(15)
                model +=t[i][k][j]>=x[i][k]+y[j][k]-1, f'constr_16_{i}_{k}_{j}'                      #(16)


    # ------------------------  Objective Function  ------------------------
    model.objective = minimize(xsum(C[i]*w[i] for i in range(n)))


    # ------------------------  Generating lp file  ------------------------
    #model.write("assignment.based.lp")


    # ------------------------  Optimization and printing  ------------------------
    model.emphasis = 1 
    model.cuts = 2  
    model.preprocess = 1  
    model.heuristics = 0.5   
    model.optimize(max_seconds=model.max_seconds)
    
    # Computes time of optimization
    end_t = time.time()
    calc_time = round(end_t - start_t, 2)

    #---------------------------PRINTS THE RESULTS IN results_ab.txt---------------------------
    obj_val = "N/A"
    status_instance = "No Solution"
    best_bound = "N/A"
    
    if model.num_solutions:
        obj_val = model.objective_value
        best_bound = model.objective_bound
        if model.status == OptimizationStatus.OPTIMAL:
            status_instance = "Optimal"
        else:
            status_instance = "Feasible"
    
    # Format: instance name - objective value - status of the solution - computation time - best bound
    with open('results_ab.txt', 'a') as f_res:
        f_res.write(f"{ist['set']} - {ist['name']} - {obj_val} - {status_instance} - {calc_time}s - {best_bound}\n")