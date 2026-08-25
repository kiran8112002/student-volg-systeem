const ctx = document.getElementById('lineChart');

// Fetch the data for the chart
const labels = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'June', 'July', 'Aug', 'Sept', 'Okt', 'Nov', 'Dec'];
const data = [12, 19, 3, 5, 2, 3]; // Replace with your actual data
const presentStudents = [10, 15, 2, 4, 1, 3]; // Replace with the number of present students for each month
const totalStudents = 20; // Replace with the total number of students for the class and subject

new Chart(ctx, {
  type: 'line',
  data: {
    labels: labels,
    datasets: [
      {
        label: '# of Votes',
        data: data,
        backgroundColor: ['#0DA75D'],
        borderWidth: 1
      },
      {
        label: '# of Present Students',
        data: presentStudents,
        backgroundColor: ['#FF0000'],
        borderWidth: 1
      }
    ]
  },
  options: {
    scales: {
      y: {
        beginAtZero: true,
        max: totalStudents // Set the maximum value of the y-axis to the total number of students
      }
    },
    plugins: {
      tooltip: {
        callbacks: {
          label: function (context) {
            let label = context.dataset.label || '';
            if (label) {
              label += ': ';
            }
            if (context.parsed.y !== null) {
              label += context.parsed.y;
              // Calculate and append the percentage
              const percentage = (context.parsed.y / totalStudents) * 100;
              label += ' (' + percentage.toFixed(2) + '%)';
            }
            return label;
          }
        }
      }
    }
  }
});
