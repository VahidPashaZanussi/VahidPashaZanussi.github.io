
def NonlinMultiReg (X_Train, Y_Train, X_Test, Y_Test, Directory):

    # Step 1: import necessary libs 
    import os
    import matplotlib.pyplot as plt
    from sklearn.preprocessing import PolynomialFeatures  
    from sklearn. tree import DecisionTreeRegressor   
    from sklearn.linear_model import LinearRegression  
    from sklearn.pipeline import make_pipeline
        
    # Step 2: determine the model by user 
    print ('\n\n Model ---------------------------------------------------- \n')
    model = int (input ("Please determine your desired model by entering its corresponding number: \n\t1. DecisionTreeRegressor\n\t2. Polynomial\n\n\t\tYour choice: "))
    print ('\n ---------------------------------------------------- \n')  

    if model == 1:
        print ('\n\n Maximum Depth ---------------------------------------------------- \n')
        MaxDepthInp = input ("Please enter an integer value for the Maximum Depth in the interval [1, inf] (Default: None): ")
        print ('\n ---------------------------------------------------- \n')

        if MaxDepthInp == 'None':
            MaxDepth = None
        else:
            MaxDepth = int (MaxDepthInp)

        NonLinear_Model = DecisionTreeRegressor (max_depth = MaxDepth)
        Model = 'DecisionTreeRegressor(max_depth='+MaxDepthInp+')'

    elif model == 2:    
        print ('\n\n Degree of the Polynomial ---------------------------------------------------- \n')
        Degree = input ("Please enter the degree of the polynomial: ")
        print ('\n ---------------------------------------------------- \n')
        NonLinear_Model = make_pipeline (PolynomialFeatures(int (Degree)), LinearRegression()) 
        Model = 'make_pipeline(PolynomialFeatures(degree='+Degree+'), '+'LinearRegression())'

    # Step 3: train the model  
    NonLinear_Model.fit(X_Train, Y_Train)  

    # Step 4: model's predictions 
    Y_Train_pred = NonLinear_Model.predict(X_Train)  
    Y_Test_pred = NonLinear_Model.predict(X_Test)   

    # Create a single figure with two 3D subplots side by side
    fig, axes = plt.subplots(1, 2, subplot_kw={'projection': '3d'}, figsize=(15, 10))

    # First plot: Training data
    axes[0].scatter(X_Train[:, 0], X_Train[:, 1], Y_Train, color='blue', label='Actual Values', marker='o')
    axes[0].scatter(X_Train[:, 0], X_Train[:, 1], Y_Train_pred, color='red', label='Predicted Values', marker='x')
    #axes[0].plot(X_Train[:, 0], X_Train[:, 1], Y_Train, 'b--', label='True 3D Curve', linewidth=2)
    #axes[0].plot(X_Train[:, 0], X_Train[:, 1], Y_Train_pred, 'r-.', label='Predicted 3D Curve', linewidth=2)
    axes[0].set_xlabel('X_Train [:, 0]', fontsize=18)
    axes[0].set_ylabel('X_Train [:, 1]', fontsize=18)
    axes[0].set_zlabel('Actual & Precited Y_Train', fontsize=18)
    axes[0].set_title('Actual vs Predicted Train Data', fontsize=25)
    axes[0].legend(fontsize=14)

    # Second plot: Test data
    axes[1].scatter(X_Test[:, 0], X_Test[:, 1], Y_Test, color='blue', label='Actual Values', marker='o')
    axes[1].scatter(X_Test[:, 0], X_Test[:, 1], Y_Test_pred, color='red', label='Predicted Values', marker='x')
    #axes[1].plot(X_Test[:, 0], X_Test[:, 1], Y_Test, 'b--', label='True 3D Curve', linewidth=2)
    #axes[1].plot(X_Test[:, 0], X_Test[:, 1], Y_Test_pred, 'r-.', label='Predicted 3D Curve', linewidth=2)
    axes[1].set_xlabel('X_Test [:, 0]', fontsize=18)
    axes[1].set_ylabel('X_Test [:, 1]', fontsize=18)
    axes[1].set_zlabel('Actual & Precited Y_Test', fontsize=18)
    axes[1].set_title('Actual vs Predicted Test Data', fontsize=25)
    axes[1].legend(fontsize=14) 

    Path = os.path.dirname(Directory)
    Dir = os.path.dirname(Path)
    directory = str (Dir)

    SaveFigPath = directory + '\Figures and Reports\\Multiple Nonlinear Regression.png'
    plt.savefig(SaveFigPath)

    plt.tight_layout()
    #plt.show()

    return Y_Train_pred, Y_Test_pred, 'Multiple Nonlinear Regression (MNR)', Model