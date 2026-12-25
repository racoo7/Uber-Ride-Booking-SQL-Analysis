-- 1.	Ride Booking Performance Optimization
-- •	Completed vs cancelled vs incomplete bookings
select Booking_Status, count(*) as Total_rides
from uber_ride_bookings
group by Booking_Status;

-- •	Booking performance by vehicle type
select vehicle_type, count(*) as Total_Bookings
from uber_ride_bookings
group by vehicle_type
order by total_bookings desc;

-- •	Booking trends by month/time
-- Trend by month
select month(date), monthname(date), count(*) as Total_Bookings 
from uber_ride_bookings
group by month(date),monthname(date)
order by month(date); -- Every Month has around same bookings
-- Trend by Hours
select hour(time) as hours, count(*) as Total_Bookings
from uber_ride_bookings
group by hour(time)
order by total_bookings desc; -- Peak hours are evening 5 to 7

