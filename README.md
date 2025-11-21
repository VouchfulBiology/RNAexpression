# RNAexpression
Pythonic Approach to analyse RNA Expression

## Building the Executable

### Option 1: Using the Build Script (Recommended)

**For Linux/Mac:**
```bash
./build.sh
```

**For Windows:**
```batch
build.bat
```

The executable will be created in the `dist/` directory.

### Option 2: Manual Build

1. Install required dependencies:
```bash
pip install -r requirements.txt
```

2. Build the executable:
```bash
pyinstaller --clean --onefile RNAexpression.spec
```

3. Find your executable in the `dist/` directory:
   - Linux/Mac: `dist/RNAexpression`
   - Windows: `dist/RNAexpression.exe`

### Running the Executable

Simply double-click the executable or run it from the command line:
```bash
./dist/RNAexpression  # Linux/Mac
dist\RNAexpression.exe  # Windows
```

## Setting Up the Analysis Workflow:
Create 1 CSV file for input (the program will prompt you for the file path)
These files serve as inputs to the program and data here should be considered transient 

## Conducting the Analysis 

Copy and paste your results from the BioRad Machine onto your input
A CSV File with calculations will be created 

## Plotting the Relative Gene Expression Results

Run plotting module (Ensure that validation.csv is in the same virtual environment)
Answer the questions as needed
Save as the image that is output

## Input formatting
The program is optimised for the Cq results file from a Biorad machine but should be able to accept other machines with minor adjustments to column names 
An example data has been provided for input to the Analyser module as well as example plotting inputs for the plotting module 

Take note that the example data is not real and are not results of actual scientific experiments.

Target Name should include the Target Gene (What primer targets) name 
Sample Name should include the sample name

## Contributing
Contributions are what make the open source community such an amazing place to be learn, inspire, and create. Any contributions you make are greatly appreciated.

Fork the Project Create your Feature Branch (git checkout -b feature/AmazingFeature)

Commit your Changes (git commit -m 'Add some AmazingFeature')

Push to the Branch (git push origin feature/AmazingFeature)

Open a Pull Request
