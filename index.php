<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <title>Automaded Toll Collection System </title>
</head>
<body>
    <div class="header">
        <img src="logo.png" alt="logo">
        <h1>Padma Bridge Toll Plaza</h1>
    </div>

    <?php

    require_once('connection.php');
    $file_path='plate_text.txt';
    $value=file_get_contents($file_path);


    $Number = $value;
    $a = 0;
    $amout;
   $selectQuery = "SELECT * FROM details WHERE carNumber = '$Number' ";
   $runQuery = mysqli_query($conn,$selectQuery);
   $check = mysqli_num_rows($runQuery);
   if($check===1){
    while($myData = mysqli_fetch_array($runQuery)){
        ?>
        <dib class="detailsBox">
        <table >
            <tbody>
                <tr>
                    <td><label for=""> Name :</label></td>
                    <td><input type="text" value='<?php echo $myData['name']; ?>'></td>
                    <td>Address :</td>
                    <td><input type="text" value='<?php echo $myData['address']; ?>'></td>
                    <td>Phone No :</td>
                    <td><input type="text" value='<?php echo $myData['phone']; ?>'></td>
                </tr>
                <tr>
                    <td>Reg. No :</td>
                    <td><input type="text" value='<?php echo $myData['carNumber']; ?>'></td>
                    <td>Car Type :</td>
                    <td><input type="text" value='<?php echo $myData['car_type']; ?>'></td>
                    <td>Account No :</td>
                    <td><input type="text" value='<?php echo $myData['accountNumber']; ?>'></td>
                </tr>
                <tr>
                    <td>Toll Amount  :</td>
                    <td><input type="text" value='<?php echo $myData['tollAmount']; ?>'></td>
                </tr>
            </tbody>
        </table>
    </dib>
<?php 
    }

    } else {
        echo '<h1 style="color:red;text-align:center;">Scanning please wait!</h1>';
    }

?>
<script>
    window.setTimeout( function() {
    window.location.reload();
    }, 1000);
</script>
</body>
</html>