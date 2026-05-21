#!/usr/bin/env node
const fs = require('fs');
const path = require('path');
const { execSync } = require('child_process');

// Read base data
const cvMd = fs.readFileSync('cv.md', 'utf-8');
const template = fs.readFileSync('templates/cv-template.html', 'utf-8');
const profile = require('./config/profile.yml');

// Parse profile for name
const nameMatch = cvMd.match(/^# CV -- (.+)$/m);
const name = nameMatch ? nameMatch[1] : 'Achyuth Yallambhotla';

const roles = [
  {
    company: 'Zencastr',
    slug: 'zencastr',
    reportNum: '005',
    keywords: ['distributed systems', 'microservices', 'high-throughput', 'backend', 'scalable']
  },
  {
    company: 'Cube',
    slug: 'cube-software',
    reportNum: '010',
    keywords: ['distributed systems', 'backend', 'scalable', 'cloud', 'microservices']
  },
  {
    company: 'Openly',
    slug: 'openly',
    reportNum: '021',
    keywords: ['backend engineer', 'distributed systems', 'Go', 'scalable']
  },
  {
    company: 'Samsara',
    slug: 'samsara',
    reportNum: '074',
    keywords: ['AI platform', 'backend', 'distributed systems', 'agentic']
  },
  {
    company: 'Remote.com',
    slug: 'remote',
    reportNum: '020',
    keywords: ['backend engineer', 'automation', 'distributed systems', 'agentic']
  },
  {
    company: 'Life360',
    slug: 'life360',
    reportNum: '087',
    keywords: ['backend', 'distributed systems', 'AI', 'scalable', 'microservices']
  }
];

let html = template
  .replace(/{{LANG}}/g, 'en')
  .replace(/{{NAME}}/g, name)
  .replace(/{{PAGE_WIDTH}}/g, '8.5in');

// Build sections from CV
const sections = {
  summary: extractSection('Professional Summary', cvMd),
  experience: extractSection('Work Experience', cvMd),
  education: extractSection('Education', cvMd),
  skills: extractSection('Skills', cvMd)
};

// Generate HTML file
const htmlPath = path.join('tmp', `cv-batch-${Date.now()}.html`);
fs.writeFileSync(htmlPath, html);

console.log(`Generated HTML template: ${htmlPath}`);
console.log(`\nTop 6 companies to generate CVs for:`);

for (const role of roles) {
  console.log(`- ${role.company} (${role.slug})`);
}

function extractSection(title, md) {
  const regex = new RegExp(`## ${title}([\\s\\S]*?)(?:## |$)`);
  const match = md.match(regex);
  return match ? match[1].trim() : '';
}
