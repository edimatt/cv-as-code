// typst compile --root . template/cv.typ
#import "@preview/nabcv:0.1.0": cv

#let cv-path = sys.inputs.at("cv-path", default: "cv.toml")
#let cd = toml(cv-path).cv // cv data

#show: cv.with(
  skill-icons: (
    "Data Platforms / Databases": "database",
    "Platform Engineering / Infrastructure": "server",
    "DevOps / Automation": "cog",
    "Cloud": "cloud"
  ),
  photo: image("assets/avatar.jpeg", width: 100%, height: 100%, fit: "cover"),
  name: cd.name,
  headline: cd.at("headline", default: none),
  location: cd.at("location", default: none),
  keywords: cd.at("keywords", default: none),
  email: cd.at("email", default: none),
  phone: cd.at("phone", default: none),
  address: cd.at("address", default: none),
  profiles: cd.at("profiles", default: none),
  summary: cd.at("summary", default: none),
  motivation: cd.at("motivation", default: none),
  experience: cd.at("experience", default: none),
  education: cd.at("education", default: none),
  awards: cd.at("awards", default: none),
  courses: cd.at("courses", default: none),
  skills: cd.at("skills", default: none),
  values: cd.at("values", default: none),
  hobbies: cd.at("hobbies", default: none),
  references: cd.at("references", default: none),
  publications: cd.at("publications", default: none),
  sidebar-sections: ("photo", "contact", "skills", "references"),
  main-sections: ("summary", "experience", "courses", "education"),
  // section-icons: (experience: "briefcase", awards: "medal"),
  // section-titles: (awards: "PRIZES & RECOGNITION"),
  section-titles: (
    courses: "SELECTED CERTIFICATIONS",
  ),
  section-icons: (
    courses: "stamp",
  ),
)
