<?php require_once 'core/dbConfig.php'; ?>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Document</title>
	<style>
		table, th, td {
		  border:1px solid black;
		}
	</style>
</head>
<body>

    <?php  
        // 1. Fetch all records
        // Selecting all students from the table 
        //$stmt = $pdo->prepare("SELECT * FROM patients");

        // Display result as an array of arrays
        //if ($stmt->execute()) {
        //    echo "<pre>";
        //    print_r($stmt->fetchAll());
        //    echo "</pre>";
        //}


        // 2. Using fetch only
        //$stmt = $pdo->prepare("SELECT * FROM patients");

        //if ($stmt->execute()) {
        //    $stmt->execute();

        // Fetch one row only
        //    $row = $stmt->fetch(PDO::FETCH_ASSOC);

        // Display only a single row from the result set
        //    echo "<pre>";
        //    print_r($row);
        //    echo "</pre>";
        //}


        // 3. Join patients, doctors, departments, appointments
        //$sql = "SELECT 
        //            CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
        //            d.full_name AS doctor,
        //            dep.department_name,
        //            a.appointment_date,
        //            a.status
        //        FROM appointments a
        //        JOIN patients p ON a.patient_id = p.patient_id
        //        JOIN doctors d ON a.doctor_id = d.doctor_id
        //        JOIN departments dep ON d.department_id = dep.department_id;

        //$stmt = $pdo->prepare($sql);
        //$stmt->execute();

        //$data = $stmt->fetchAll();


        // 4. Joining tables with filter
        //$sql = "SELECT 
        //            CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
        //            d.full_name AS doctor,
        //            dep.department_name,
        //            a.appointment_date,
        //            a.status
        //        FROM appointments a
        //        JOIN patients p ON a.patient_id = p.patient_id
        //        JOIN doctors d ON a.doctor_id = d.doctor_id
        //        JOIN departments dep ON d.department_id = dep.department_id
        //        WHERE dep.department_name = :department";

        //$stmt = $pdo->prepare($sql);
        //$stmt->execute([
        //    'department' => 'Cardiology'
        //]);

        //$data = $stmt->fetchAll();


        // 5. Insertion of new records
        // $query = "INSERT INTO doctors (doctor_id, department_id, 
        // full_name, specialization, contact_number) 
        // 	VALUES (?,?,?,?,?)";

        // $stmt = $pdo->prepare($query);

        // $executeQuery = $stmt->execute(
        // 	[13, 4,'Dr. Analyn Santos','Dermatology','09166867180']
        // );

        // if ($executeQuery) {
        // 	echo "Query successful!";
        // }
        // else {
        // 	echo "Query failed";
        // }

        //$sql = "SELECT * FROM doctors";
        //$stmt = $pdo->prepare($sql);
        //$stmt->execute();

        //$doctors = $stmt->fetchAll();


        // 6. Deleting of records from the database 
        // $query = "DELETE FROM doctors 
        // WHERE doctor_id = 1";  //delete doctor with ID of 1

        // $stmt = $pdo->prepare($query); 

        // $executeQuery = $stmt->execute(); 
        // if ($executeQuery) { 
        //    echo "Deletion successful!"; 
        //    } 
        //    else { 
        //        echo "Query failed"; 
        //    } 
            
        //    $sql = "SELECT * FROM doctors"; 
        //    $stmt = $pdo->prepare($sql); 
        //    $stmt->execute();

        //    $doctors = $stmt->fetchAll();


        // 7. Updating a user from the database
        // $query = "UPDATE doctors 
        // 		  SET full_name = ?, contact_number = ?
        // 		  WHERE doctor_id = 2
        // 		  ";

        // $stmt = $pdo->prepare($query);

        // $executeQuery = $stmt->execute(
        // 	['Dr. Angela Estrella', '09177294210']
        // );

        // if ($executeQuery) {
        // 	echo "Update successful!";
        // }
        // else {
        // 	echo "Query failed";
        // }

        // 8. Showing query's result in HTML table
            $sql = "SELECT * FROM doctors"; 
            $stmt = $pdo->prepare($sql); 
            $stmt->execute();

            $doctors = $stmt->fetchAll();
    ?>

    <table>
        <tr>
            <th>ID</th>
            <th>Department ID</th>
            <th>Full Name</th>
            <th>Specialization</th>
            <th>Contact</th>
        </tr>

        <?php foreach ($doctors as $doc) { ?>
        <tr>
            <td><?php echo $doc['doctor_id']; ?></td>
            <td><?php echo $doc['department_id']; ?></td>
            <td><?php echo $doc['full_name']; ?></td>
            <td><?php echo $doc['specialization']; ?></td>
            <td><?php echo $doc['contact_number']; ?></td>
        </tr>
        <?php } ?>

    </table>

</body>
</html>