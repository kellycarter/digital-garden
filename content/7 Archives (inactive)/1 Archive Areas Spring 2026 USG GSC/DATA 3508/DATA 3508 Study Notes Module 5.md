- Module 5 Introduction, Learning Objectives
	- Obtain fluency in **Python syntax and control structures** as they apply to data analysis tasks.
	- Demonstrate the ability to manipulate data using **Python’s standard libraries like NumPy and pandas**, performing operations such as sorting, filtering, and aggregating data.

- **Chapter 11 Associative arrays in Python (1 of 3)**
	- Python code: import pandas as pd
	- The Pandas Series
		- Conceptually, a set of key-value pairs. Usually keys are homogeneous, and values are usually homogenous, but keys and values might be different types. Any of the three (which 3 are being referred to here???) atomic types are permissible for either.
		- Creating Series
			- Way 1: create an empty Series
				my_new_series = pd.Series()
			- Way 2:
				pd.Series(\[ *values list* \], index=\[ *keys list* \])
			- Way 3: "wrapping" an array: 
				- my_numpy_array = np.array(\['Ghost', 'Pumpkin', 'Vampire', 'Witch'\])
				- my_pandas_enhanced_thang = pd.Series(my_numpy_array)
			- Way 4:
				- pd.read.csv()

- **Chapter 12 Associative arrays in Python (2 of 3)**
	- Accessing individual elements
		- print( len(alter_egos) )
		- superhero = alter_ego\['Peter'\]
		- print("Pssst...Peter is really{}.".format(superhero))
		- (more similar examples...)
		- del alter_egos\['Tony'\]
		- Accessing by position
			- Ignore the key and instead use the *number* of the key/value pair.
		- Accessing a value by position
			- a_hero = alter_egos.iloc\[1\]
		- Accessing a key by position
			- a_secret_hero = alter_egos.index\[1\]
	- Vectorized arithmetic operators
		- You can apply arithmetic operators like + and * to an entire Series at a time.
		- new_salaries = salaries + raises   # salaries and raises are both similar Series
		- \# In example above, matching Series pairs get added arithmetically, unmatching ones get appended with NaN for sum value (see textbook for clarity)
		- \# But, can use something like fill_value=0 as a parameter to overcome the NaN value.
	- Copying Series
		- Like with NumPy arrays, assignments point both arrays to the same data.
		- good_guys = slayers.copy()   \# How you make a copy of a Series
	- Sorting Series
		- Note: unlike NumPy arrays, you can sort by either key or value.
		- print( anti_vamps.sort_index() )
		- print( anti_vamps.sort_values() )

- **Chapter 13 Associative arrays in Python (3 of 3)**
	- Useful methods for associative arrays:
		- .min(), .max() -- These give you the min and max *values* in the array.
		- .idxmin(), .idxmax() -- These give you the *keys (indexes)* of the min and max values.
		- To get min (or max) key instead of value, use code like *array_name*.index.min(), remembering that for strings, min/max works alphabetically.
	- Queries
		- Queries return all values that **match** search criteria. Query operations are also called **filtering**.
		- Use code like: ***query_response* = *array_name*\[ *array_name* > 5 \]** -- note that *query_response* is also a **Series**, only filtered.
		- For a query that filters by a Series *index* instead of *value*, use code like: ***query_response* = *array_name*\[ *array_name.index* > 5 \]**
		- Query operators
			- >   <   >=   <=   ==   !=
			- &   |   ~
		- Compound queries
			- Example, AND: \[ (*series_name* > 5) **&** (*series_name* < 14) \]
			- Example, OR: \[ (*series_name* > 5) **|** (*series_name* < 14) \]
			- Example, NOT: \[ **~**(*series_name* > 5) & (*series_name* < 14) \]
		- Queries on strings
			- alter_egos = pd.Series( \['Hulk','Spidey','Iron Man','Thor'\], index=\['Bruce','Peter','Tony','Thor\'] )
			- four_letter_names = alter_egos\[alter_egos.**str**.len() == 4\] print(four_letter_names)

|Function|Description|
|---|---|
|ser.str.len()|Set a condition on the length of a string.|
|ser.str.startswith(str)|Request only strings that begin with certain let-ter(s).|
|ser.str.endswith(str)|Request only strings that end with certain let-ter(s).|
|ser.str.contains(str)|Request only strings that contain certain letter(s) somewhere in them.|
|ser.str.isupper()|Request only strings that are in all upper-case.
|ser.str.islower()||Request only strings that are in all lower-case.|
	* Last word (some additional explanation about Series syntax...)

- **Video: title (0:00)**
	- 

- **Video: title (0:00)**
	- 

- **Video: title (0:00)**
	- 

SIMPLE MARKDOWN TABLE EXAMPLE
| Header 1 | Header 2 | Header 3 |
|---|---|---|
| Row 1, Col 1 | Row 1, Col 2 | Row 1, Col 3 |
| Row 2, Col 1 | Row 2, Col 2 | Row 2, Col 3 |

| Header 1     | Header 2     | Header 3     |
| ------------ | ------------ | ------------ |
| Row 1, Col 1 | Row 1, Col 2 | Row 1, Col 3 |
| Row 2, Col 1 | Row 2, Col 2 | Row 2, Col 3 |
