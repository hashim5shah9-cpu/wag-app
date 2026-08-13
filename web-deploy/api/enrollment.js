module.exports = (req, res) => {
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'POST, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');

  if (req.method === 'OPTIONS') {
    return res.status(200).end();
  }

  if (req.method !== 'POST') {
    return res.status(405).json({ error: 'Method not allowed' });
  }

  const { name, fatherName, phone, email, course, timing, message } = req.body;

  if (!name || !fatherName || !phone || !course || !timing) {
    return res.status(400).json({ error: 'Missing required fields' });
  }

  const enrollment = {
    id: Date.now().toString(36) + Math.random().toString(36).substr(2, 5),
    name,
    fatherName,
    phone,
    email: email || '',
    course,
    timing,
    message: message || '',
    status: 'pending',
    createdAt: new Date().toISOString()
  };

  console.log('New enrollment:', JSON.stringify(enrollment, null, 2));

  return res.status(200).json({
    success: true,
    message: 'Enrollment submitted successfully',
    enrollmentId: enrollment.id,
    data: enrollment
  });
};
