// Test script for PREC Loni admission portal
// Run this in browser console to test the form submission

async function testFormSubmission() {
  console.log('🧪 Testing form submission...');
  
  const testData = {
    name: 'Test Student',
    email: 'test@example.com',
    cetScore: 150,
    cetRank: 3000,
    program: 'cs'
  };
  
  try {
    const response = await fetch('/api/applications', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify(testData)
    });
    
    console.log('Response status:', response.status);
    console.log('Response headers:', response.headers);
    
    const contentType = response.headers.get('content-type');
    console.log('Content-Type:', contentType);
    
    if (!response.ok) {
      console.error('❌ Response not OK:', response.status, response.statusText);
      return;
    }
    
    if (!contentType || !contentType.includes('application/json')) {
      console.error('❌ Response is not JSON:', contentType);
      const text = await response.text();
      console.log('Response text:', text);
      return;
    }
    
    const result = await response.json();
    console.log('✅ Success:', result);
    
  } catch (error) {
    console.error('❌ Test failed:', error);
  }
}

// Test server connectivity
async function testServerConnection() {
  console.log('🔗 Testing server connection...');
  
  try {
    const response = await fetch('/api/prec-stats');
    
    if (response.ok) {
      const data = await response.json();
      console.log('✅ Server is running:', data);
    } else {
      console.error('❌ Server error:', response.status);
    }
  } catch (error) {
    console.error('❌ Cannot connect to server:', error.message);
    console.log('💡 Make sure your server is running with: node server.js');
  }
}

// Run tests
console.log('🚀 Starting PREC Loni Portal Tests...');
testServerConnection();
setTimeout(() => testFormSubmission(), 2000);