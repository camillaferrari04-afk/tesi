# Preprocessing of the batches, decrasing the overall nuber of constraints. 
# The preprocessing consists in setting an upper bound on the number of batches for each family, based on the size of the jobs and the capacity of the batch.
# Results suggest a decrease on the computation time for small batches.
# However, with the big batches, many feasible solutions become N/A, because the preprocessing cuts out 'escaping not optimal paths' to the model.

import time
import ast
import math
from mip import *

#---------------------------INSTANCES LOADING---------------------------

# Loads instances from the file, returns a list of dictionaries
def load_instances(filename):
    instances = []
    try:
        with open(filename, 'r') as f:
            blocks = f.read().split("-" * 50)
            
        for block in blocks:
            lines = block.strip().split('\n')
            if len(lines) < 6: continue  
            
            dati = {}
            for line in lines:
                if ":" in line:
                    chiave, valore = line.split(":", 1)
                    dati['name'] = valore.strip()
                    dati['set'] = dati['name'].split('_')[0]
                elif "=" in line: 
                    chiave, valore = line.split("=", 1)
                    dati[chiave.strip()] = ast.literal_eval(valore.strip())
            
            if all(k in dati for k in ['name', 'V', 'jobs', 'w', 'v', 'phi', 'q']):
                instances.append(dati)
        
        return instances
    except FileNotFoundError:
        print(f"Error: file {filename} not found.")
        return []

#Loading of the instances from the file 'instances.txt'
instances = load_instances('instances.txt')
print(f"Loaded {len(instances)} instances successfully.")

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
    
    N=[[] for _ in F]                       #matrix of jobs divided into families(constraint 3)
    for i in range(n):
        N[phi[i]].append(i) 

    B = []                                  
    for j in F:                             #max number of batches for each family, based on the biggest size of the jobs
        sorted_sizes = sorted([v[i] for i in N[j]], reverse=True)
    
        Nb_j = 0
        tot_vol = 0
        for vol in sorted_sizes:
            if tot_vol + vol <= V:
                tot_vol += vol
                Nb_j += 1
            else:
                break
    
        # If job too big to fit in the batch(shouldn't happen since v[i]<V for each job)
        Nb_j = max(1, Nb_j)
        
        B_j = math.ceil(len(N[j]) / Nb_j)
        B.append(B_j)                                   
    total_batches = sum(B)                              #total max batches
    Omega = range(total_batches)                        #number of batches, starting from 0
    Omega_star=range(total_batches + 1)                 #number of batches + dummy batch         

    print(f"  -> Preprocessing: Total batches reduced from {n} to {total_batches}")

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
        if k< total_batches-1:
            model += u[k]>= u[k+1], f'constr_12_{k}'                                                 #not strictly necessary(12)
        model += xsum(v[i]*(x[i][k]-x[i][k+1]) for i in range(n)) <= V, f'constr_8_{k}'              #max capacity(8)

    #This constraint gets changed with the preprocessing, the number of  max batches is reduced to B[j]
    for j in F:
        model += xsum(y[j][k] for k in Omega) <= B[j], f'constr_3_{j}'                         #assign |Nj| batches to each family(3)

    for i in range(n):                       
        model += x[i][0] == 1, f'constr_4_{i}'                                                       #each job assigned to only one batch(4)
        model += x[i][total_batches] == 0, f'constr_5_{i}'                                                       #each job assigned to only one batch(5)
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

    #---------------------------PRINTS THE RESULTS IN results_ab_greedy.txt---------------------------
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
    with open('results_ab_greedy.txt', 'a') as f_res:
        f_res.write(f"{ist['set']} - {ist['name']} - {obj_val} - {status_instance} - {calc_time}s - {best_bound}\n")