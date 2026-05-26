// script.js - Client-side validation

document.addEventListener("DOMContentLoaded", function() {
    const dataForm = document.getElementById("dataForm");
    
    if (dataForm) {
        dataForm.addEventListener("submit", function(event) {
            let isValid = true;
            
            // Validate Name
            const name = document.getElementById("name").value.trim();
            const nameError = document.getElementById("nameError");
            if (name === "") {
                nameError.style.display = "block";
                nameError.textContent = "Name cannot be empty.";
                isValid = false;
            } else {
                nameError.style.display = "none";
            }
            
            // Validate Age
            const age = document.getElementById("age").value.trim();
            const ageError = document.getElementById("ageError");
            if (age === "" || isNaN(age) || parseInt(age) <= 0) {
                ageError.style.display = "block";
                ageError.textContent = "Age must be a numeric and positive value.";
                isValid = false;
            } else {
                ageError.style.display = "none";
            }
            
            // Validate Exam Date
            const examDate = document.getElementById("examDate").value.trim();
            const dateError = document.getElementById("dateError");
            if (examDate === "") {
                dateError.style.display = "block";
                dateError.textContent = "Exam date cannot be empty.";
                isValid = false;
            } else {
                dateError.style.display = "none";
            }
            
            if (!isValid) {
                event.preventDefault(); // Prevent form submission if validation fails
            }
        });
    }
});
