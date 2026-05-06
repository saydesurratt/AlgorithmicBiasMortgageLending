CREATE SCHEMA loan-test;

CREATE TABLE loan_test(
    loan_id TEXT PRIMARY KEY,              
    gender TEXT,                           
    married TEXT,                           
    dependents INTEGER,                    
    education TEXT,                        
    self_employed TEXT,                     
    applicantincome REAL,                   
    coapplicantincome REAL,                
    loanamount REAL,                        
    loan_amount_term REAL,                 
    credit_history REAL,                    
    property_area TEXT                  
); 

CREATE SCHEMA loan-train;

CREATE TABLE loan_train(

    loan_id TEXT PRIMARY KEY,              
    gender TEXT,                           
    married TEXT,                          
    dependents INTEGER,                    
    education TEXT,                        
    self_employed TEXT,                    
    applicantincome REAL,                 
    coapplicantincome REAL,                
    loanamount REAL,                       
    loan_amount_term REAL,                 
    credit_history REAL,                   
    property_area TEXT,                    
    loan_status TEXT
);
