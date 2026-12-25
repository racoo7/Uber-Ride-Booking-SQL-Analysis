-- 3. Ride Cancellation Reduction
-- •	Customer vs driver cancellation rate
select concat(round(sum(Cancelled_Rides_by_Customer)/count(*) * 100.0,0), '%') as Customer_Cancellation_Rate,
	concat(round(sum(Cancelled_rides_by_driver)/count(*) * 100.0,0), '%') as Driver_Cancellation_Rate
from uber_ride_bookings; -- Around 7% customers cancels the and drivers cancellation rate is 18%

-- •	Top cancellation reasons
-- Customers
select Customer_Cancellation_reason, count(*) as Total_count
from uber_ride_bookings
group by Customer_Cancellation_reason
having Customer_Cancellation_reason <> 'NA'
order by total_count desc
limit 1;

-- Drivers
select Driver_cancellation_reason, count(*) as count
from uber_ride_bookings
group by Driver_cancellation_reason
having Driver_cancellation_reason <> 'NA'
order by count desc
limit 1;

-- •	Cancellation rate by vehicle type
select Vehicle_Type, sum(Cancelled_Rides_by_Customer) as Cust_cancel, sum(Cancelled_rides_by_driver) as driver_cancel
from uber_ride_bookings
group by vehicle_type;