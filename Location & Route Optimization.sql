-- 4. Location & Route Optimization

-- •	Top pick up and drop locations by bookings
-- Top 5 Pickup Location 
select Pickup_Location, count(*) as Total_rides
from uber_ride_bookings
group by Pickup_Location
order by total_rides desc
limit 5;
-- Top 5 Drop Location
select Drop_Location, count(*) as Total_rides
from uber_ride_bookings
group by Drop_Location
order by total_rides desc
limit 5;

-- •	Most popular pickup - drop routes
select Pickup_Location, Drop_Location, count(*) as total_rides
from uber_ride_bookings
where Booking_Status = "Completed"
group by Pickup_Location, Drop_Location
order by total_rides desc
limit 5; -- It gives us the top 5 routes of rides

-- •	Cancellation rate by pickup location
with cancellation_table as 
					(
					select * 
					from uber_ride_bookings 
					where Booking_Status = "cancelled by customer" 
						or Booking_Status = "cancelled by driver" 
)
select Pickup_Location, count(*) as count
from cancellation_table
group by Pickup_Location
order by count desc;