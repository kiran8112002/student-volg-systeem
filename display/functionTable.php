<?php

function Table($Data,$PageTitle,$Title,$UpdateLink,$DeleteLink,$ColName, $Button){
    echo "<div>
    <button class='class_btn'><a href='$UpdateLink?id=''>$Button</a></button>";
    echo '</br></br> <p class="table"> '.$PageTitle.' : </p>';
    echo "<table>
            <tr class=\"header-row\">
                <th>".$Title."</th>
                <th>Actions</th>
            </tr>";
    
    while ($row = mysqli_fetch_assoc($Data)) {
        $id = $row["id"];
        echo "<tr>
                <td>".$row["$ColName"]."</td>
                <td>
                    <button class='edit_btn'><a href='$UpdateLink?id=".$id."'>Edit </a></button>
                    <button class='inactive' onclick='$DeleteLink?id=" . $id . "\",\"LVS12345\")'>Delete</button>
                </td>
              </tr>";
        };
    echo "</table>";
    
}

?>