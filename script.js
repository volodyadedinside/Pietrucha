let slides = document.querySelectorAll(".slide");
let index = 0;

if (slides.length > 0) { 
    function changeSlide(){
        slides[index].classList.remove("active");
        index = (index + 1) % slides.length; 
        slides[index].classList.add("active");
    }

    slides[0].classList.add("active");
    setInterval(changeSlide, 3000);
}


