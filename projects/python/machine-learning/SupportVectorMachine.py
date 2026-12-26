
def SupportVectorMachine (X_Train, Y_Train, X_Test):
    # Step 1: import necessary lib
    from sklearn import svm

    # Step 2: create a model 
    print ('\n\n Kernel ---------------------------------------------------- \n')
    KernelNo = int (input ("Using the list below, please determine your desired kernel by entering its corresponding number:\n\n\t1. rbf (radius-based function)  <----  Default\n\t2. poly\n\t3. linear\n\t4. sigmoid\n\t5. precomputed (only usable for square matrix)\n\n\t\t\t\t Your choice: ")) 
    print ('\n ---------------------------------------------------- \n')  

    if KernelNo == 1:
        Kernel = 'rbf'
    elif KernelNo == 2:
        Kernel = 'poly'
    elif KernelNo == 3:
        Kernel = 'linear'
    elif KernelNo == 4:
        Kernel = 'sigmoid'
    elif KernelNo == 5:
        Kernel = 'precomputed'
    else:
        print ("Error! Please enter a correct number!")

    SVM_Model = svm. SVC (kernel=Kernel)
    Model = 'svm.SVC(kernel=\''+str(Kernel)+'\')'

    # Step 3: train the model
    SVM_Model. fit (X_Train, Y_Train)

    # Step 4: model's predictions
    Y_Train_pred = SVM_Model. predict (X_Train)
    Y_Test_pred = SVM_Model. predict (X_Test)

    return Y_Train_pred, Y_Test_pred, 'Support Vector Machine (SVM)', Model