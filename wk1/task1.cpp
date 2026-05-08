/*Task 1: Running a C++ Program
in Visual Studio
1. Source Code (task1.cpp)
#include <iostream>
using namespace std;
int main() {
int number;
cout << "Enter an integer: ";
cin >> number;
cout << "You entered: " << number << endl;
return 0;
}
2. Create Project
Name it Task1.
3. Add Code
Open task1.cpp, paste the code, and press Ctrl + S to save.
4. Build the Solution
Press Ctrl + B to build the solution. This creates task1.exe.
5. Open Integrated Terminal
Go to View → Terminal.
6. Navigate to Build Folder
Type: cd Debug OR cd x64\Debug
7. Run the Program
Type: task1.exe OR .\task1.exe
Example Output
Enter an integer: 7
You entered: 7
*/
#include <iostream>
using namespace std;
int main() {
    int number;
    cout << "Enter an integer: ";
    cin >> number;
    cout << "You entered: " << number << endl;
    return 0;
}