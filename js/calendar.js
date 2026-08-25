const date = new Date();

const renderCalendar = () => {
  date.setDate(1);

  const monthDays = document.querySelector(".days");

  const lastDay = new Date(
    date.getFullYear(),
    date.getMonth() + 1,
    0
  ).getDate();

  const prevLastDay = new Date(
    date.getFullYear(),
    date.getMonth(),
    0
  ).getDate();

  const firstDayIndex = date.getDay();

  const lastDayIndex = new Date(
    date.getFullYear(),
    date.getMonth() + 1,
    0
  ).getDay();

  const nextDays = 7 - lastDayIndex - 1;

  const months = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  const currentYear = date.getFullYear();
  const currentMonth = date.getMonth();

  document.querySelector(".date h1").innerHTML = `${months[currentMonth]} ${currentYear}`;

  let days = "";

  for (let x = firstDayIndex; x > 0; x--) {
    days += `<div class="prev-date">${prevLastDay - x + 1}</div>`;
  }

  for (let i = 1; i <= lastDay; i++) {
    if (
      i === new Date().getDate() &&
      currentMonth === new Date().getMonth() &&
      currentYear === new Date().getFullYear()
    ) {
      days += `<div class="calendar-day today" onclick="openGoogleCalendar(${i}, ${currentMonth}, ${currentYear})">${i}</div>`;
    } else {
      days += `<div class="calendar-day" onclick="openGoogleCalendar(${i}, ${currentMonth}, ${currentYear})">${i}</div>`;
    }
  }

  for (let j = 1; j <= nextDays; j++) {
    days += `<div class="next-date">${j}</div>`;
  }

  monthDays.innerHTML = days;
};

const openGoogleCalendar = (clickedDate, month, year) => {
  const url = `https://calendar.google.com/calendar/u/0/r/day/${year}/${month < 9 ? '0' + (month + 1) : (month + 1)}/${clickedDate < 10 ? '0' + clickedDate : clickedDate}`;
  window.open(url, '_blank');
};

document.querySelector(".prev").addEventListener("click", () => {
  const currentMonth = date.getMonth();
  const currentYear = date.getFullYear();
  if (currentMonth === 0) {
    date.setFullYear(currentYear - 1);
    date.setMonth(11);
  } else {
    date.setMonth(currentMonth - 1);
  }
  renderCalendar();
});

document.querySelector(".next").addEventListener("click", () => {
  const currentMonth = date.getMonth();
  const currentYear = date.getFullYear();
  if (currentMonth === 11) {
    date.setFullYear(currentYear + 1);
    date.setMonth(0);
  } else {
    date.setMonth(currentMonth + 1);
  }
  renderCalendar();
});

renderCalendar();


