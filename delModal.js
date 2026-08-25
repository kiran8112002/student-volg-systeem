const delModal = (location, password) => {
  let pass = prompt("Permanitey Delete?\nEnter password", "");
  if (pass == null || pass == "") {
    alert("Cancelled Delete");
  } else if (pass == password) {
    window.location = location;

    alert("Deleted");
    window.location = location;
  } else if (pass != password) {
    alert("Wrong Password");
  }
};
