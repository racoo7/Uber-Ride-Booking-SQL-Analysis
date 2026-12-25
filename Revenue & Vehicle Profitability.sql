-- 2.	Revenue & Vehicle Profitability

-- •	Revenue by vehicle type
select Vehicle_Type, sum(Booking_value) as Total_revenue
from uber_ride_bookings
group by vehicle_type
order by total_revenue desc; -- Auto gave the highest revenue from the list of 7 different vehicles

-- •	Average booking value by vehicle type
select Vehicle_Type, 
	round(avg(Booking_value),2) as avg_booking_value
from uber_ride_bookings
group by vehicle_type
order by avg_booking_value desc; -- average booking value of all the vehicle types are quite same.