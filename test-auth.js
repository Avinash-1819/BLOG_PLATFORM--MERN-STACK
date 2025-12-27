const axios = require('axios');

const testBackend = async () => {
  try {
    // Test health endpoint
    const healthResponse = await axios.get('http://localhost:5000/api/health');
    console.log('✅ Backend is running:', healthResponse.data);

    // Test registration
    const registerData = {
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      role: 'user'
    };

    try {
      const registerResponse = await axios.post('http://localhost:5000/api/auth/register', registerData);
      console.log('✅ Registration works:', registerResponse.data);
    } catch (regError) {
      console.log('Registration response:', regError.response?.data);
    }

    // Test login
    const loginData = {
      email: 'paul123@gmail.com',
      password: 'Password123'
    };

    try {
      const loginResponse = await axios.post('http://localhost:5000/api/auth/login', loginData);
      console.log('✅ Login works:', loginResponse.data);
    } catch (loginError) {
      console.log('❌ Login failed:', loginError.response?.data);
    }

  } catch (error) {
    console.error('❌ Backend not responding:', error.message);
    console.log('Make sure backend is running on port 5000');
  }
};

testBackend();