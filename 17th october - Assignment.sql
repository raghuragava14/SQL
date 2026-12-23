select * FROM class_room

#Select Distinct & Renaming/Alias: Write a query to retrieve all unique course identifiers from the class_room table, and use an alias to rename the output column to Unique_Courses. 
select Distinct course as Unique_Courses
from class_room;

#Filtering, Logical Operators & Order By: Retrieve the s_name and roll_num of students who are female (gender = 'F') AND have an 'A' or 'A+' grade. Order the resulting list by their roll_num in descending order.
select s_name, roll_num
from class_room
where gender = 'F' 
    AND grade IN ('A', 'A+')
order by roll_num DESC;

#Filtering (NULL values) & Logical Operators: Identify all students who have missing information by writing a query to find records where stdnt_add IS NULL OR class_rep IS NULL. 
select *
from class_room
where stud_address IS NULL OR class_rep IS NULL;

#Working with Dates & Mathematical Operators: Calculate the total number of days each student has been enrolled. Subtract their admission_year from the CURRENT_DATE and display their s_name, admission_year, and the calculated result aliased as Days_Enrolled.
select s_name,
        admission_year,
        (current_date - admission_year) as Days_Enrolled
from class_room;

#Working with Dates & Ordering: Fetch the names and courses of students who are not class representatives (class_rep = 'No'). Include an additional column in your SELECT statement that displays the CURRENT_TIME_STAMP to log exactly when the record was pulled, and sort the output alphabetically by s_name.
select s_name,
       course,
       (current_timestamp) as Record_Pulled_At
from class_room
where class_rep = 'No'
order by s_name;