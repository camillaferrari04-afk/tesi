from mip import *

# ------------------------  Example data  ------------------------

V = 4                                   #capacity
jobs = [1, 2, 3, 4, 5, 6]               #jobs
w = [20, 20, 11, 10, 10, 20]            #weight for job 
v = [1, 1, 3, 3, 2, 2]                  #size for job (<V for each job)
phi = [0, 0, 0, 0, 1, 1]                #family for job: 0=A, 1=B
q = [1, 1]                              #family processing time


# ------------------------  Data  ------------------------
n = len(jobs)                           #number of jobs
m = max(phi) + 1
F = range(m)                            #number of families, starting from 0
Omega = range(n)                        #number of batches, starting from 0
Omega_star=range(n + 1)                 #number of batches + dummy batch

N=[[] for _ in F]                       #matrix of jobs divided into families(constraint 3)
for i in range(n):
    N[phi[i]].append(i) 
                       

# ------------------------  Variables  ------------------------
model = Model(sense=MINIMIZE, solver_name="GRB")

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
model.optimize(max_seconds=120)

if model.num_solutions:
    print(f"\nObjective value: {model.objective_value}")
    for i in range(n):
        print(f"Job {jobs[i]} (Family {phi[i]}, size {v[i]}) ends at {C[i].x}")