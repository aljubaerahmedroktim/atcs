<?php
    if(!$_COOKIE['userName']){
        header("location:index.php");
    }
    require_once('../connection.php');
    $file_path='../python/plate_text.txt';
    $value=file_get_contents($file_path);
    $Number = $value;
    $amount;
   $selectQuery = "SELECT * FROM details WHERE carNumber = '$Number' ";
   $runQuery = mysqli_query($conn,$selectQuery);
   $chack = mysqli_num_rows($runQuery);
   if($chack===1){
        while($myData = mysqli_fetch_array($runQuery)){
            $name = $myData['name'];
            $address = $myData['address'];
            $phone = $myData['phone'];
            $carNumber = $myData['carNumber'];
            $car_type = $myData['car_type'];
            $accountNumber = $myData['accountNumber'];
            $a = $myData['tollAmount'];

            $insartQuery = "INSERT INTO scanning_details(name,address,phone,reg,car_type,account_num,toll_amount) VALUES ('$name','$address','$phone','$carNumber','$car_type','$accountNumber','$a')";
            $run = mysqli_query($conn,$insartQuery);

            $selectQuery = "SELECT * FROM totalcollection";
            $tollRun = mysqli_query($conn,$selectQuery);
            if($tollRun == true){
                while($tollData = mysqli_fetch_array($tollRun)){
                    $amount = $a + $tollData['totalAmount'];
                    $updateQueary = "UPDATE totalcollection SET totalAmount = '$amount' ";
                    $runUpdate = mysqli_query($conn,$updateQueary);
                }
            }

            

        }
    }
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <title>Dashboard</title>
</head>
<body>
    <div class="dashboardBody">
        <a href="logout.php">Log out</a>
        <h1>Admin / Dashboard</h1>
        <h2>Total Toll Collection:
        <span style='color:green;font-size: 32px;'>
        <?php
            

            

            $selectQuery = "SELECT * FROM totalcollection ";
            $runQuery = mysqli_query($conn,$selectQuery);

            if($runQuery==true){
                while($mydata = mysqli_fetch_array($runQuery)){
                    echo $mydata['totalAmount']." Taka";
                }
            }

            
        ?>
        </span>
        </h2>
    </div>

    <div class="tollTable">
        <table class="content">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Address</th>
                    <th>Phone No</th>
                    <th>Reg. No </th>
                    <th>Car Type</th>
                    <th>Account No</th>
                    <th>Toll Amount</th>
                    <th>Date/Time</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                <?php
                    require_once("../connection.php");
                    $sereil = 0;
                    $selectQuery = "SELECT * FROM scanning_details";
                    $runQuery = mysqli_query($conn,$selectQuery);
                    if($runQuery==true){
                    while($myData = mysqli_fetch_array($runQuery)){?>
                    <td><?php echo $sereil = $sereil+1;  ?></td>
                    <td><?php echo $myData['name']; ?></td>
                    <td><?php echo $myData['address']; ?></td>
                    <td><?php echo $myData['phone']; ?></td>
                    <td><?php echo $myData['reg']; ?> </td>
                    <td><?php echo $myData['car_type']; ?></td>
                    <td><?php echo $myData['account_num']; ?></td>
                    <td><?php echo $myData['toll_amount']; ?></td>
                    <td><?php echo $myData['date&time']; ?></td>
                </tr>
            <?php }}?>
            </tbody>
        </table>
    </div>
    <script>
        // window.setTimeout( function() {
        // window.location.reload();
        // }, 100000);
    </script>
</body>
</html>