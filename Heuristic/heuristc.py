# Heuristic approach, construction of batches based on the ratio of total weight to processing time for each family.
# Good solution in a reasonable time frame, especially for larger instances. 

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


#---------------------------HEURISTIC MODEL---------------------------

for ist in instances:
    # Extraction of the datas for each instance
    V = ist['V']               #capacity
    jobs = ist['jobs']         #jobs
    w = ist['w']               #weight for job
    v = ist['v']               #size for job (<V for each job)
    phi = ist['phi']           #family for job: 0=A, 1=B...
    q = ist['q']               #family processing time
    
    print(f"Calculating {ist['name']} with Python-MIP...")

    # ------------------------  Data ------------------------

    n = len(jobs)
    F = range(max(phi) + 1)

    # ------------------------  Heuristic ------------------------
    start_t = time.time()
    jobleft = list(range(n)) 
    batchsorted = [] 

    while len(jobleft) > 0:
        bestratio = -1
        bestbatch = []
        bestfam = None

        for j in F:
            idx_fam_j = [i for i in jobleft if phi[i] == j]
            
            if not idx_fam_j:
                continue
                
            knap = Model(solver_name="GRB")
            knap.verbose = 0
            x = {i: knap.add_var(var_type=BINARY) for i in idx_fam_j}
            
            knap += xsum(v[i] * x[i] for i in idx_fam_j) <= V
            knap.objective = maximize(xsum(w[i] * x[i] for i in idx_fam_j))
            knap.optimize()
            
            if knap.num_solutions:
                if knap.num_solutions:
                    if q[j] > 0:
                        ratio = knap.objective_value / q[j]
                    else:
                        ratio = knap.objective_value * 999999 # If processing time is zero -> max priority

                if ratio > bestratio:
                    bestratio = ratio
                    bestfam = j
                    bestbatch = [i for i in idx_fam_j if x[i].x > 0.5]

        if bestbatch:
            batchsorted.append((bestfam, bestbatch))
            for i in bestbatch:
                jobleft.remove(i)
        else:
            break 

    completition_time = 0
    tot_obj = 0

    for i, (fam, job) in enumerate(batchsorted):
        completition_time += q[fam]
        
        weigthbatch = 0
        for i in job:
            weigthbatch += w[i]
        
        tot_obj += weigthbatch * completition_time

    # Computes time of optimization
    end_t = time.time()
    calc_time = round(end_t - start_t, 2)

    #---------------------------PRINTS THE RESULTS IN results_heuristic.txt---------------------------

    # Format: instance name - objective value - computation time
    with open('results_heuristic.txt', 'a') as f_res:
        f_res.write(f"{ist['set']} - {ist['name']} - {tot_obj}  - {calc_time}s\n")