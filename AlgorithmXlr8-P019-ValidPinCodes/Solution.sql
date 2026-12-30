SELECT id
FROM Addresses
WHERE LENGTH(pincode) = 6
AND pincode NOT LIKE '0%'
AND pincode NOT GLOB '*[^0-9]*'
ORDER BY id ASC;