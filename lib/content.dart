// All the text on the site lives here. Edit this file to update the portfolio.

const name = 'Sanaet Memusi';
const handle = 'SirNaet';
const location = 'Nairobi, Kenya';

// Fill these in. A button stays hidden while its value is empty.
const email = 'brian.smemusi@gmail.com';
const githubUrl = 'https://www.github.com/sirnaet';
const linkedInUrl = 'https://www.linkedin.com/in/sanaet-memusi-a491692ab';
const instagramUrl = 'https://www.instagram.com/sir_naet';
const xUrl = 'https://www.x.com/Sir__naet';
const whatsappUrl = 'https://wa.me/254798131855';

const roles = [
  'Software Engineer',
  'Informatics & Computer Science',
  'Web & Mobile App builder',
  'IoT & Security Enthusiast',
];

const about =
    'I\'m Sanaet Memusi, an Informatics and Computer Science student at Strathmore University with a keen interest in technology, engineering and the systems that keep our increasingly connected world running. '
    'I\'m particularly fascinated by the intersection of software, hardware and infrastructure. My interests span Software Development, Cybersecurity, Embedded Systems, the Internet of Things (IoT), Artificial Intelligence & Machine Learning and Aviation Technology. '
    'I enjoy exploring how technology can be applied to solve real-world problems. Whether it\'s developing software applications, experimenting with microcontrollers, exploring network infrastructure or working on IoT-based solutions. '
    'I\'m always looking for opportunities to learn, build and challenge myself. '
    'I\'m still early in my journey, and that\'s something I embrace. I\'m interested in gaining practical experience, learning from people in the industry and contributing to projects that make a meaningful difference.';

class Project {
  const Project(this.title, this.summary, this.tags,
      {this.status, this.url = ''});
  final String title;
  final String summary;
  final List<String> tags;
  final String? status;
  final String url; // repo or live demo link
}

class Experience {
  const Experience(this.title, this.organization, this.summary,
      {this.time, this.url = ''});
  final String title;
  final String organization;
  final String summary;
  final String? time;
  final String url; // optional link to organization or project
}

const projects = [
  Project(
      'FedhaSmart',
      'A web application for managing and tracking one\'s finances with a dashboard, and analytics. '
          'It allows the user to input their incomes, expenses, budgets and savings.',
      ['React', 'Supabase'],
      url: 'https://github.com/sirnaet/Fedha-Smart'),
  Project(
      'SchoolBloom',
      'School management system for Kenya\'s Competency-Based Curriculum, with separate '
          'access for super admins, administrators, teachers and parents. '
          'Co-authored third-year project.',
      ['React', 'Supabase', 'PostgreSQL', 'Row-level security'],
      url: 'https://github.com/SchoolBloom/cbc-sms'),
  Project(
      'Tendy',
      'A university attendance tracker that shows the percentage per unit and '
          'warns you as you near the absence limit.',
      ['Python', 'Firebase'],
      status: 'In progress',
      url: 'https://github.com/sirnaet/Tendy'),
  Project(
      'BaristaBot',
      'Suggests drinks from a 27-item menu using weighted-distance matching and '
          'k-means clustering, with a chat-style Android app planned.',
      ['Python', 'Machine learning', 'Kotlin'],
      url: 'https://github.com/sirnaet/baristabot'),
  Project(
      'SMShare',
      'A personal tap-to-share contact application making use of the phone\'s NFC chip to share my contacts with anyone by just a tap.',
      ['Kotlin'],
      url: 'https://github.com/sirnaet/tapcard'),
];

const experiences = [
  Experience('Student', 'Strathmore University',
      'Currently pursuing my Bachelor\'s degree in Informatics and Computer Science',
      time: '2024 - Present', 
      url: 'https://strathmore.edu'),
];

const skills = {
  'Languages': ['JavaScript', 'TypeScript', 'Python', 'C++', 'Kotlin', 'Dart'],
  'Web & Mobile': ['React', 'Flutter', 'Supabase', 'PostgreSQL', 'Firebase'],
  'Tools & platforms': ['Git', 'Linux', 'Docker(learning)'],
  'Hardware & More': [
    'Computer Graphics',
    'Arduino & ESP32',
    'Cybersecurity(learning)'
  ],
};

// Freelance offer: keep only what you are happy to be hired for.
const services = [
  ('Web applications', 'Dashboards and management systems with user roles.'),
  ('Databases & backends', 'Schema design, authentication and access rules.'),
  ('Photography & editing', 'Photos and edits for events and projects.'),
];

const beyondCode =
    'Beyond the technical side, I value collaboration, leadership and continuous learning. '
    'My involvement in university initiatives and student activities has given me opportunities to develop my '
    'communication, teamwork and problem-solving skills while engaging with people from different backgrounds.';
