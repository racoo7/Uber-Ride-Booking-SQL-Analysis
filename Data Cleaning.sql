-- Data Cleaning & Preprocessing
select * 
from uber_ride_bookings;
desc uber_ride_bookings;

alter table uber_ride_bookings
modify column `date` date;

alter table uber_ride_bookings
modify column `time` time;

update uber_ride_bookings
set `Booking id` = replace(`booking id`, '"','');

update uber_ride_bookings
set `customer id` = replace(`customer id`, '"','');

alter table uber_ride_bookings
rename column `date` to Date,
rename column `time` to Time,
rename column `Booking ID` to Booking_ID,
rename column `Booking Status` to Booking_Status,
rename column `Customer ID` to Customer_ID,
rename column `Vehicle Type` to Vehicle_Type,
rename column `Pickup Location` to Pickup_Location,
rename column `Drop Location` to Drop_Location,
rename column `Avg VTAT` to Avg_VTAT,
rename column `Avg CTAT` to Avg_CTAT,
rename column `Cancelled Rides by Customer` to Cancelled_Rides_by_Customer,
rename column `Reason for cancelling by customer` to Customer_Cancellation_reason,
rename column `Cancelled Rides by Driver` to Cancelled_rides_by_driver,
rename column `Driver Cancellation Reason` to Driver_cancellation_reason,
rename column `Incomplete Rides` to Incomplete_rides,
rename column `Incomplete Rides Reason` to Incomplete_rides_reason,
rename column `Booking Value` to Booking_value,
rename column `Ride Distance` to Ride_distance,
rename column `Driver Ratings` to driver_ratings,
rename column `Customer Rating` to Customer_ratings,
rename column `Payment Method` to Payment_method;

alter table uber_ride_bookings
rename column avg_ctat to Trip_duration;

alter table uber_ride_bookings
rename column avg_vtat to Waiting_time;

update uber_ride_bookings
set waiting_time = 0
where waiting_time is null;

update uber_ride_bookings
set Incomplete_rides = 0
where Incomplete_rides is null;

update uber_ride_bookings
set Booking_value = 0
where Booking_value is null;

update uber_ride_bookings
set Ride_distance = 0
where Ride_distance is null;

update uber_ride_bookings
set driver_ratings = 0
where driver_ratings is null;

update uber_ride_bookings
set Customer_ratings = 0
where Customer_ratings is null;

update uber_ride_bookings
set Payment_method = 'NA'
where Payment_method is null;

update uber_ride_bookings
set Customer_Cancellation_reason = 'NA'
where Customer_Cancellation_reason is null;

update uber_ride_bookings
set Driver_cancellation_reason = 'NA'
where Driver_cancellation_reason is null;

update uber_ride_bookings
set Incomplete_rides_reason = 'NA'
where Incomplete_rides_reason is null;

select * 
from uber_ride_bookings;
desc uber_ride_bookings;

alter table uber_ride_bookings
modify column Waiting_time decimal(10,1);

alter table uber_ride_bookings
modify column Trip_duration decimal(5,2),
modify column Cancelled_Rides_by_Customer int,
modify column Cancelled_rides_by_driver int,
modify column Incomplete_rides int,
modify column Booking_value int,
modify column Ride_distance decimal(5,2),
modify column driver_ratings decimal(5,2),
modify column Customer_ratings decimal(5,2);

