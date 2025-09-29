-- WHERE : Menampilkan data berdasarkan suatu kondisi
-- where diikuti condition 
-- Operator perbandingan di query language : 
-- = equal, <> not equal, =! not equal, > more than, < less than, >= more than or equal, <= less than or eequal
-- Menampilkan data karyawan yang gajinya lebih besar dari 8000
select *
from learningdqlab.live_session.employees
where salary > 8000; 

-- Like 
-- Tampilkan data karyawan yang first_name diawali dengan huruf "a"
select *
from learningdqlab.live_session.employees
where first_name like 'A%'; 
-- 'A%' artinya diawali A dan terserah apapun yang mengikutinya
-- '%A' artinya diakhiri A dan terserah apapun yang didepannya
-- Besar kecilnya huruf diperhatikan
select *
from learningdqlab.live_session.employees
where first_name like '%a';

-- Tampilkan data karyawan yang first_name diawali huruf K dan diakhiri huruf o
select *
from learningdqlab.live_session.employees
where last_name like 'K%o';

-- Memuat huruf k : '%k%'
select *
from learningdqlab.live_session.employees
where last_name like '%k%';

-- BETWEEN...AND... untuk menampilkan data pada rentang waktu tertentu
-- YEAR() untuk mengekstrak tahun dari data tanggal
-- Tampilkan data karyawan yang di hire tahun 1995
select *
from learningdqlab.live_session.employees
where hire_date between '1995-01-01' and '1995-12-31'; 

-- EXTRACK mengekstrack komponen dari suatu data tanggal
-- untuk mengambil tahun
select *
from learningdqlab.live_session.employees
where extract (year from hire_date) = 1995; 

-- untuk mengambil bulan
select *
from learningdqlab.live_session.employees
where extract (month from hire_date) = 03;

-- operator logika 
-- or digunakan jika salah satu kondisi terpenuhi 
-- and digunakan pada kondisi semua harus terpenuhi 
-- urutan penyebutan kondisi tidak mempengaruhi
-- tampilkan data karyawan yang di hire tahun 1995 dan first_name berawalan huruf 'A'
select *
from learningdqlab.live_session.employees
where extract (year from hire_date) = 1995
and first_name like 'A%'; 

-- tampilkan data tanggungan (dependents) karyawan yang first_name diawali huruf S dan relationship adalah child
select *
from learningdqlab.live_session.dependents
where first_name like 'S%' and relationship = 'Child';

-- Agregat function : mengonversi data menjadi sebuah nilai
-- avg : rata-rata dari data set
-- count : jumlah item dari data set
-- max : nilai maximum dari data set
-- min : nilai minimum dari data set
-- sum : total dari data set

-- berapa jumlah karyawan 
select count(employee_id)
from learningdqlab.live_session.employees; 

-- berapa rata-rata gaji karyawan di able employee
select avg (salary)
from learningdqlab.live_session.employees; 

-- berapa rata-rata gaji berdasarkan department_id
select (department_id), avg (salary) as rata_rata_gaji
from learningdqlab.live_session.employees
group by (department_id);

-- berapa jumlah karyawan berdasarkan first_name
select (first_name), count (employee_id) as jumlah_karyawan
from learningdqlab.live_session.employees
group by(first_name); 

-- group by : dikelompokkan berdasarkan
-- having
-- order by : diurutkan berdasarkan
-- limit : jumlah baris
-- deparment_id berapa yang rata-rata gajinya paling tinggi
-- tampilkan pula jumlah karyawannya
select (department_id), avg(salary) as rata_rata_gaji, count (employee_id) as jumlah_karyawan
from learningdqlab.live_session.employees
group by(department_id)
order by avg (salary) desc;

-- tampilkan total gaji, rata-rata gaji, jumlah karyawan, untuk masing-masing department 
-- hanya untuk karyawan yang namanya berawalan huruf 'A' atau 'J'
-- data diurutkan berdasarkan jumlah karyawan
select (department_id), 
  sum (salary) as total_gaji, 
  avg (salary) as rata_rata_gaji, 
  count (employee_id) as jumlah_karyawan 
from learningdqlab.live_session.employees
where first_name like 'A%' or first_name like 'J%'
group by department_id
order by jumlah_karyawan desc;

-- tampilkan deparment_id yang rata-rata gajinya lebih dari 9000
select (department_id),  
  avg (salary) as rata_rata_gaji
from learningdqlab.live_session.employees
group by department_id
having avg (salary) > 9000; 

-- tampilkan department_id yang jumlah karyawan lebih dari tiga
-- diurutkan dari yang paling banyak karyawannya
select (department_id),  
  count (employee_id) as jumlah_karyawan
from learningdqlab.live_session.employees
group by department_id
having count (employee_id) > 3
order by jumlah_karyawan desc; 

-- distinct : untuk mengambil nilai unik dari data 
select first_name
from learningdqlab.live_session.employees
order by first_name; 
-- ada beberapa first_name yang muncul dua kali
select distinct first_name
from learningdqlab.live_session.employees
order by first_name; 
-- maka tidak ada first_name yang muncul dua kali

-- jika hanya ingin mengambil jumlah first_name unik 
select count (distinct first_name)
from learningdqlab.live_session.employees; 

-- where : membatasi jumlah baris berdasarkan kondisi logika
-- case when : mengelompokkan data berdasarkan kondisi logika
