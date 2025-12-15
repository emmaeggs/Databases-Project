async function loadAirports() {
    const tableBody = document.querySelector('#airportTable tbody');
    tableBody.innerHTML = '<tr><td colspan="5">Loading...</td></tr>';

    try {
        const response = await fetch('http://localhost:8080/airports');
        if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);

        const airports = await response.json();

        if (airports.length === 0) {
            tableBody.innerHTML = '<tr><td colspan="5">No airports found.</td></tr>';
            return;
        }

        tableBody.innerHTML = '';
        airports.forEach(airport => {
            const row = document.createElement('tr');
            row.innerHTML = `
                <td>${airport.airport_id}</td>
                <td>${airport.name}</td>
                <td>${airport.city}</td>
                <td>${airport.country}</td>
                <td>${airport.airport_code}</td>
            `;
            tableBody.appendChild(row);
        });
    } catch (error) {
        tableBody.innerHTML = `<tr><td colspan="5">Error fetching airports: ${error.message}</td></tr>`;
        console.error(error);
    }
}

// Load airports when page loads
window.onload = loadAirports;