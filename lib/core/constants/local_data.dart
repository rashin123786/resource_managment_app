const String resourceData = r'''
[
  {
    "id": 1,
    "name": "John Doe",
    "designation": "Flutter Developer",
    "department": "Mobile",
    "experience": 3,
    "skills": ["Flutter", "Dart", "Firebase"],
    "email": "john@example.com",
    "phone": "+91 9876543210",
    "status": "Available",
    "avatar": "https://i.pravatar.cc/150?img=1"
  },
  {
    "id": 2,
    "name": "Sarah Smith",
    "designation": "UI/UX Designer",
    "department": "Design",
    "experience": 4,
    "skills": ["Figma", "Adobe XD"],
    "email": "sarah@example.com",
    "phone": "+91 9876543211",
    "status": "Allocated",
    "avatar": "https://i.pravatar.cc/150?img=2"
  },
  {
    "id": 3,
    "name": "Rahul Kumar",
    "designation": "QA Engineer",
    "department": "Testing",
    "experience": 2,
    "skills": ["Manual Testing", "Selenium"],
    "email": "rahul@example.com",
    "phone": "+91 9876543212",
    "status": "Allocated",
    "avatar": "https://i.pravatar.cc/150?img=3"
  },
  {
    "id": 4,
    "name": "Priya Patel",
    "designation": "Project Manager",
    "department": "Management",
    "experience": 5,
    "skills": ["Agile", "Scrum", "Jira"],
    "email": "priya@example.com",
    "phone": "+91 9876543213",
    "status": "Available",
    "avatar": "https://i.pravatar.cc/150?img=4"
  },
  {
    "id": 5,
    "name": "Amit Verma",
    "designation": "Backend Developer",
    "department": "Backend",
    "experience": 4,
    "skills": ["Node.js", "Express", "MongoDB"],
    "email": "amit@example.com",
    "phone": "+91 9876543214",
    "status": "Available",
    "avatar": "https://i.pravatar.cc/150?img=5"
  }
]
''';

const String allocationData = r'''
[
  {
    "id": 1,
    "resourceId": 1,
    "projectId": 1,
    "allocation": 100,
    "startDate": "2026-01-10",
    "endDate": "2026-05-30"
  },
  {
    "id": 2,
    "resourceId": 2,
    "projectId": 1,
    "allocation": 50,
    "startDate": "2026-01-10",
    "endDate": "2026-05-30"
  },
  {
    "id": 3,
    "resourceId": 3,
    "projectId": 2,
    "allocation": 75,
    "startDate": "2026-02-01",
    "endDate": "2026-07-15"
  },
  {
    "id": 4,
    "resourceId": 4,
    "projectId": 3,
    "allocation": 100,
    "startDate": "2026-06-01",
    "endDate": "2026-10-30"
  }
]
''';
const String projectsData = r'''
[
  {
    "id": 1,
    "name": "E-Commerce App",
    "client": "ABC Pvt Ltd",
    "status": "Ongoing",
    "startDate": "2026-01-10",
    "endDate": "2026-05-30",
    "description": "Mobile shopping application."
  },
  {
    "id": 2,
    "name": "Banking App",
    "client": "XYZ Bank",
    "status": "Ongoing",
    "startDate": "2026-02-01",
    "endDate": "2026-07-15",
    "description": "Digital banking solution."
  },
  {
    "id": 3,
    "name": "CRM System",
    "client": "Tech Solutions",
    "status": "Planning",
    "startDate": "2026-06-01",
    "endDate": "2026-10-30",
    "description": "Customer management platform."
  }
]
''';
