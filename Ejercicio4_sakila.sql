use sakila;
/*•Calcularemos el porcentaje de comisión del mes de mayo del empleado
con id=2 aplicando un 10% al monto de las rentas*/
select payment_id,rental_id,amount*0.1 as comision, amount*1.1 as total
from payment 
where staff_id=2 and payment_date between"2005-05-01"and "2005-05-31";
/*• Calcularemos el porcentaje de comisión del mes de Junio del empleado
con id=1 aplicando un 10% al monto de las rentas*/
select payment_id,rental_id,amount*0.1 as comision, amount*1.1 as total
from payment 
where staff_id=2 and payment_date between"2005-06-01"and "2005-06-30";
/*• El día 30 de mayo se agrega 1 dólar a la comisión de todos los empleados
(que es del 10% del monto de la renta) muestre el listado de las rentas del
día calculando la comisión de forma que la comisión no sea mayor al 50%
del monto de la renta*/
select payment_id, rental_id,amount as monto, amount*0.10 + 1 as monto_total, amount*0.50 as comision
from payment 
where payment_date>="2025-05-30";
/*• A todos los clientes que rentaron los días 30 o 31 de cada mes se les da un
descuento del 20% sobre el monto de la renta , liste los id de los clientes,
el folio de la renta, el monto, el descuento y el nuevo valor a pagar*/
select customer_id, rental_id, amount as monto, amount * 0.20 as descuento, amount * 0.80 as nuevo_valor
from payment
where payment_date like "____-__-31%" and payment_date like "____-__-31%";
/*• A todos los clientes que rentan los lunes se les otorga un día mas para
regresarla , liste los id de los clientes, el folio de la renta, la fecha de pago
y la fecha de entrega 3 días después del pago*/ 
select customer_id, payment_id,rental_id, payment_date, payment_date + 3 as fecha_entrega 
from payment 
where DAYOFWEEK(payment_date)=2;
/*• En la tabla de rentas calcular para cada ID los días trascurridos entre la
fecha de regreso y la facha de la renta*/
select rental_id, DATEDIFF(return_date, rental_date) as dias_transcurridos
from rental;
/*• Lista el id de la renta, el id del cliente y la fecha de renta de todas las rentas
de los días domingo*/
select rental_id, customer_id, rental_date
from rental
where DAYOFWEEK(rental_date) = 1;
/*• Lista el id de la renta, el id del cliente y la fecha de renta de todas las rentas
de los días domingo del mes de mayo*/
select rental_id, customer_id, rental_date
from rental
where DAYOFWEEK(rental_date)=1 and month(rental_date)=5;
/*• Lista el id de la renta, el id del cliente, fecha de renta y fecha de devolución
de todas las rentas que se devuelven los días domingo del mes de junio*/
select rental_id, customer_id, rental_date, return_date
from rental
where DAYOFWEEK(return_date)=1 and month(return_date)=6;
