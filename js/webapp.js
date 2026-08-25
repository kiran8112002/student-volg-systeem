const sign_in_button = document.querySelector("#sign-in-button");
const sign_up_button = document.querySelector("#sign-up-button");
const container = document.querySelector(".container");

sign_up_button.addEventListener('click', () => {
    container.classList.add("sign-up-mode");
});


sign_in_button.addEventListener('click', () => {
    container.classList.remove("sign-up-mode");
});


// Navbar
document.addEventListener('DOMContentLoaded', function() {
    // Get references to the sidebar links
    const sidebarLinks = document.querySelectorAll('.sidebar a');
  
    // Add click event listeners to the links
    sidebarLinks.forEach((link) => {
      link.addEventListener('click', function(event) {
        event.preventDefault(); // Prevent default link behavior
  
        // Remove the 'active' class from all links
        sidebarLinks.forEach((link) => {
          link.classList.remove('active');
        });
  
        // Add the 'active' class to the clicked link
        this.classList.add('active');
      });
    });
  });



