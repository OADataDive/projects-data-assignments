#===========================Comments about the code==================================
#I have created a class called Frequenza that has:
# attributes:
#            1) file_to_process: Path of the file to be processed
#            2) file_to_write: Path of the file to write the results
# methods:
#           1) read_file():
#                   Reads the content of the file specified in 'file_to_process'.
#                   Open and close the file in read mode returning the file's content.
#                   This function handle the case where the file does not exist.
#           2) clean_file():
#                   Cleans the file content by keeping only specified characters.
#                   Iterate over each allowed characters in lowercase content.
#                   If the character is valid add this character to cleaned string
#                   otherwise replace it with a empty string
#           3) sorted_dict(x):
#                   A function that takes a dictionary as input and returns a new
#                   dictionary with its items sorted by values in descending order.
#                   We iterate over dictionary x in order to find the item with the
#                   maximum value in each iteration and move it to empty dictionary,
#                   and then we remove it from x. This continues until x becomes empty.
#           4) guess6():
#                   Analyzes the frequency of each character in the cleaned file content after
#                   calling clean_file() method and return the dictionary sorted by frequency
#                   in descending order applying sorted_dict(x) method.More precise we iterate
#                   over the small letters of italian alphabet including letters with accent
#                   and numbers an we counts the occurences of these letters in the cleaned file content.
#           5) write_to_file():
#                   Writes the top 6 character frequencies to the specified output file.
#                   It calculate character frequencies using guess6() method and open and close
#                   the output file for writing printing only the top 6 characters.
# and constructor of python:
#           1) __init__(self, file_to_process, file_to_write):
#                    Initializes the class with file paths for processing and writing.
#
#           2) __repr__(self):
#                    Provides a string representation of the Frequenza object.


#============================== Testing of the code===========================================
# I have created an instance of Frequenza class having as arguments the path where
# i want to test the code and a file with extension csv where the content are the first six more
# frequent letters. The path of input file is "./divinaCommedia.txt" and the output file
# "progetto_Asllani.csv" contains: e, a, i, o, n, r as expected

class Frequenza:

    def __init__(self, file_to_process, file_to_write):
        self.file_to_process = file_to_process
        self.file_to_write = file_to_write


    def read_file(self):
        try:
            with open(self.file_to_process, 'r') as readfile:
                return readfile.read()
        except FileNotFoundError as error:
            raise error


    def clean_file(self):
        content = self.read_file()
        str_nb = 'abcdefghijklmnopqrstuvwxyzèòàùìé0123456789'
        cleaned_str = ''
        for char in content.lower():
            if char in str_nb:
                cleaned_str += char
            else:
                cleaned_str += ' '
        return cleaned_str

    def sorted_dict(self,x):
        sort_dict = {}

        while x:
            max_item = max(x.items(), key=lambda x: x[1])
            key, value = max_item
            sort_dict[key] = value
            del x[key]

        return sort_dict


    def guess6(self):
        file_process = self.clean_file()
        str_nb = 'abcdefghijklmnopqrstuvwxyzèòàùìé0123456789'
        empty_dict = {}


        for letter in str_nb:
            count = 0

            for char in file_process:
                if char == letter:
                    count += 1
            empty_dict[letter] = count


        return self.sorted_dict(empty_dict)



    def write_to_file(self):
        frequencies = self.guess6()
        with open(self.file_to_write, 'w') as writefile:
            writefile.write(', '.join(list(frequencies.keys())[:6]))


    def __repr__(self):
        return f"Frequenza(file_to_process='{self.file_to_process}', file_to_write='{self.file_to_write}')"

# Usage example
file_input = "./divinaCommedia.txt"
file_output = "progetto_Asllani.csv"  # Assuming .csv is the correct file extension.
frequenza_obj = Frequenza(file_input, file_output)  # Create an instance of Frequenza.
frequenza_obj.write_to_file()  # Write the character frequencies to the output file.
print(frequenza_obj)  # Print the string representation of the Frequenza object.
