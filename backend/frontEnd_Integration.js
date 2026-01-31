// ============================================
// frontEnd_Integration.js
// Integration guide for connecting Frontend to Backend API
// ============================================

// ============================================
// API CONFIGURATION
// ============================================
const API_BASE_URL = 'http://localhost:8080/backend/api'; // Change to your server IP
const AUTH_ENDPOINT = 'http://localhost:8080/backend/auth';

let authToken = null;

// ============================================
// LOGIN REQUEST
// ============================================
async function loginToBackend(username, password) {
    try {
        const response = await fetch(AUTH_ENDPOINT + '/login.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                username: username,
                password: password
            })
        });

        const data = await response.json();

        if (data.success) {
            authToken = data.data.token;
            localStorage.setItem('authToken', authToken);
            localStorage.setItem('userId', data.data.userId);
            localStorage.setItem('username', data.data.username);
            return { success: true, message: data.message };
        } else {
            return { success: false, message: data.message };
        }
    } catch (error) {
        console.error('Login Error:', error);
        return { success: false, message: 'Connection Error: ' + error.message };
    }
}

// ============================================
// GET SENSORS DATA
// ============================================
async function getSensorReadings() {
    const token = localStorage.getItem('authToken');

    try {
        const response = await fetch(API_BASE_URL + '/getSensors.php', {
            method: 'GET',
            headers: {
                'Authorization': 'Bearer ' + token
            }
        });

        const data = await response.json();

        if (data.success) {
            return {
                success: true,
                soilMoisture: data.data.soil_moisture,
                rainSensor: data.data.rain_sensor,
                timestamp: data.data.created_at
            };
        } else {
            return { success: false, message: data.message };
        }
    } catch (error) {
        console.error('Sensor Error:', error);
        return { success: false, message: error.message };
    }
}

// ============================================
// GET PUMP & MOTOR STATUS
// ============================================
async function getDeviceStatus() {
    const token = localStorage.getItem('authToken');

    try {
        const response = await fetch(API_BASE_URL + '/getStatus.php', {
            method: 'GET',
            headers: {
                'Authorization': 'Bearer ' + token
            }
        });

        const data = await response.json();

        if (data.success) {
            return {
                success: true,
                pumpStatus: data.data.pump,
                motorStatus: data.data.motor
            };
        } else {
            return { success: false, message: data.message };
        }
    } catch (error) {
        console.error('Status Error:', error);
        return { success: false, message: error.message };
    }
}

// ============================================
// CONTROL PUMP
// ============================================
async function controlPump(status) {
    const token = localStorage.getItem('authToken');

    try {
        const response = await fetch(API_BASE_URL + '/pumpControl.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ' + token
            },
            body: JSON.stringify({
                status: status // 'ON' or 'OFF'
            })
        });

        const data = await response.json();
        return { success: data.success, message: data.message };
    } catch (error) {
        console.error('Pump Control Error:', error);
        return { success: false, message: error.message };
    }
}

// ============================================
// CONTROL MOTOR
// ============================================
async function controlMotor(status) {
    const token = localStorage.getItem('authToken');

    try {
        const response = await fetch(API_BASE_URL + '/motorControl.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ' + token
            },
            body: JSON.stringify({
                status: status // 'ON' or 'OFF'
            })
        });

        const data = await response.json();
        return { success: data.success, message: data.message };
    } catch (error) {
        console.error('Motor Control Error:', error);
        return { success: false, message: error.message };
    }
}

// ============================================
// LOGOUT
// ============================================
async function logoutFromBackend() {
    try {
        const response = await fetch(AUTH_ENDPOINT + '/logout.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ' + localStorage.getItem('authToken')
            }
        });

        const data = await response.json();

        // Clear localStorage
        localStorage.removeItem('authToken');
        localStorage.removeItem('userId');
        localStorage.removeItem('username');
        localStorage.removeItem('isLoggedIn');

        return { success: true };
    } catch (error) {
        console.error('Logout Error:', error);
        return { success: false };
    }
}

// ============================================
// REFRESH DASHBOARD DATA
// ============================================
async function refreshDashboardData() {
    // Get sensors
    const sensors = await getSensorReadings();
    if (sensors.success) {
        document.querySelector('.soil-moisture-value').textContent = sensors.soilMoisture.toFixed(1) + '%';
        document.querySelector('.rain-sensor-value').textContent = sensors.rainSensor === 1 ? 'Detected' : 'No Rain';
    }

    // Get status
    const status = await getDeviceStatus();
    if (status.success) {
        const pumpButton = document.querySelector('.pump-control');
        const motorButton = document.querySelector('.motor-control');

        pumpButton.classList.toggle('active', status.pumpStatus === 'ON');
        motorButton.classList.toggle('active', status.motorStatus === 'ON');
    }
}

// ============================================
// USAGE IN HTML/JAVASCRIPT
// ============================================
/*

// In your login form submit handler:
document.getElementById('loginForm').addEventListener('submit', async function(e) {
    e.preventDefault();
    
    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;
    
    const result = await loginToBackend(username, password);
    
    if (result.success) {
        localStorage.setItem('isLoggedIn', 'true');
        window.location.href = 'pages/dashboard.html';
    } else {
        Swal.fire('Error', result.message, 'error');
    }
});

// In your dashboard page, on DOMContentLoaded:
document.addEventListener('DOMContentLoaded', async function() {
    if (!localStorage.getItem('authToken')) {
        window.location.href = '../index.html';
        return;
    }
    
    // Refresh data on load
    await refreshDashboardData();
    
    // Refresh every 30 seconds
    setInterval(refreshDashboardData, 30000);
});

// Pump control button click:
document.querySelector('.pump-control').addEventListener('click', async function() {
    const newStatus = this.classList.contains('active') ? 'OFF' : 'ON';
    const result = await controlPump(newStatus);
    
    if (result.success) {
        this.classList.toggle('active');
        Swal.fire('Success', result.message, 'success');
    } else {
        Swal.fire('Error', result.message, 'error');
    }
});

// Motor control button click:
document.querySelector('.motor-control').addEventListener('click', async function() {
    const newStatus = this.classList.contains('active') ? 'OFF' : 'ON';
    const result = await controlMotor(newStatus);
    
    if (result.success) {
        this.classList.toggle('active');
        Swal.fire('Success', result.message, 'success');
    } else {
        Swal.fire('Error', result.message, 'error');
    }
});

// Logout button:
document.getElementById('logoutBtn').addEventListener('click', async function() {
    const result = await logoutFromBackend();
    if (result.success) {
        window.location.href = '../index.html';
    }
});

*/
