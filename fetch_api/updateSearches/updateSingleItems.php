<?php

try{

    $searchVakOnID = "SELECT * FROM Vak WHERE ID = $id"; 
    $searchKlasOnID = "SELECT * FROM Klas WHERE ID = $id"; 
    $searchStatusOnID = "SELECT * FROM Status WHERE ID = $id"; 
    $searchRelationshipTypesOnID = "SELECT * FROM Relationshiptypes WHERE ID = $id";

    switch($qryType){
        case "Klas":
            $searchResults = mysqli_query($conn, $searchKlasOnID);
            break;
        
            case "Vak":
                $searchResults = mysqli_query($conn, $searchVakOnID);
                break;

                case "Status":
                    $searchResults = mysqli_query($conn, $searchStatusOnID);
                    break;

                    case "RelationshipType":
                        $searchResults = mysqli_query($conn, $searchRelationshipTypesOnID);
                        break;
    }
}

catch(Exception $err){
    echo "ya dingus".$err;
}