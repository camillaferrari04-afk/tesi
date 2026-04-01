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

Hmax=0
N=[[] for _ in F]                       #matrix of jobs divided into families(constraint 3)
for i in range(n):
    N[phi[i]].append(i) 
    Hmax+=q[phi[i]]                     #time horizon

Hj=[]                                   #max relevant staring period for family
for j in F:
    Hj.append(Hmax-q[j]+1)
     

# ------------------------  Variables  ------------------------
model = Model(sense=MINIMIZE, solver_name="GRB")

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


# ------------------------  Objective Function  ------------------------
model.objective = minimize(xsum(w[i]*(xsum(x[i][t]*(t+q[phi[i]]) for t in range(Hj[phi[i]]))) for i in range(n)))


# ------------------------  Generating lp file  ------------------------
#model.write("time.indexed.lp")


# ------------------------  Optimization and printing  ------------------------
model.optimize(max_seconds=120)

if model.num_solutions:
    print(f"\nObjective value: {model.objective_value}")
    for i in range(n):
        for t in range(Hmax):
            if x[i][t].x > 0.99:
                print(f"Job {jobs[i]} (Famiglia {phi[i]}, size {v[i]}) finisce al tempo: {t + q[phi[i]]}")