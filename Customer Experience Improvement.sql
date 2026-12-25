-- 5. Customer Experience Improvement

-- •	Average VTAT and CTAT by vehicle type 
select 
	Vehicle_Type,
    round(avg(Waiting_time),2) as avg_wait_time,
	round(avg(Trip_duration),2) as avg_trip_time
from uber_ride_bookings
group by Vehicle_Type; -- refer data cleaning sql file to know what happend to vtat and ctat columns & these avg times are in minutes as given in the dataset information

-- •	Customer ratings by vehicle type
select Vehicle_Type,
	avg(Customer_ratings) as avg_cust_rating
from uber_ride_bookings
where Customer_ratings <> 0
group by Vehicle_Type
order by avg_cust_rating desc; -- here we removed the customer ratings that have not been rated.

-- •	Incomplete rides and their reasons
select Incomplete_rides_reason, sum(Incomplete_rides) as Rides_count
from uber_ride_bookings
where Incomplete_rides_reason <> 'NA'
group by Incomplete_rides_reason
order by rides_count desc; -- Mostly rides becomes incomplete on the customer demand.