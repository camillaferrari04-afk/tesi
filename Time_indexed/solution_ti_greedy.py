# Preprocessing of the batches, decrasing the overall nuber of constraints. 
# The preprocessing consists in setting an upper bound on the number of batches for each family, based on the size of the jobs and the capacity of the batch.
# Based on this number, we can decrease the time horizon of the model.
# Results show that the preprocessing has a much better performance in this model than in the assignment-based model,
# both stabilizing the biggest feasible solutions and accelerating the optimization process.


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

    # ------------------------  Data  ------------------------
    n = len(jobs)                           #number of jobs
    m = max(phi) + 1
    F = range(m)                            #number of families, starting from 0

    N=[[] for _ in F]                       #matrix of jobs divided into families(constraint 3)
    for i in range(n):
        N[phi[i]].append(i) 

    B = []                                  # Calculation of max batches to change the time horizon
    for j in F:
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

    Hmax = sum(B[j] * q[j] for j in F)      #New max horizon based on max batches B
    Hj = [Hmax - q[j]+1 for j in F]

    # ------------------------  Variables  ------------------------

    # Create binary variables x[i][t]: 
    # if job i starts at period t --> 1, 
    # otherwise --> 0 
    x = [[model.add_var(var_type=BINARY, name=f"x_job{i+1}_time{t}") for t in range(Hj[phi[i]])] for i in range(n)]

    # Create binary variables y[j][t]: 
    # if family j starts at period t --> 1, 
    # otherwise --> 0 
    y = [[model.add_var(var_type=BINARY, name=f"y_fam{j}_time{t}") for t in range(Hj[j])] for j in F]


    # ------------------------  Constraints  ------------------------
    for t in range(Hmax):
        model += xsum(xsum(y[j][tau] for tau in range(max(t-q[j]+1,0), min(t+1, abs(Hj[j])))) for j in F) <= 1, f'constr_2_{t}'       #(19)

    for j in F:
        for t in range(Hj[j]):
            model += xsum(v[i]*x[i][t] for i in N[j]) <= V*y[j][t], f'constr_3_{t}{j}'                                          #(20)

    for i in range(n):                       
        model += xsum(x[i][t] for t in range(Hj[phi[i]]))==1, f'constr_1_{i}'                                                  #(18)

    for j in F:                                                                                                                #constraint added for max Bj
        model += xsum(y[j][t] for t in range(Hj[j])) <= B[j], f'max_batches_{j}'


    # ------------------------  Objective Function  ------------------------
    model.objective = minimize(xsum(w[i]*(xsum(x[i][t]*(t+q[phi[i]]) for t in range(Hj[phi[i]]))) for i in range(n)))


    # ------------------------  Generating lp file  ------------------------
    #model.write("time.indexed.lp") 

    # ------------------------  Optimization and printing  ------------------------
    model.emphasis = 1 
    model.cuts = 2     
    model.preprocess = 1  
    model.heuristics = 0.5 
    model.optimize(max_seconds=model.max_seconds)

    
    # Computes time of optimization
    end_t = time.time()
    calc_time = round(end_t - start_t, 2)

    #---------------------------PRINTS THE RESULTS IN results_ti_greedy.txt---------------------------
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
    with open('results_ti_greedy.txt', 'a') as f_res:
        f_res.write(f"{ist['set']} - {ist['name']} - {obj_val} - {status_instance} - {calc_time}s - {best_bound}\n")