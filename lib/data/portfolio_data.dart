import '../models/portfolio_model.dart';

class PortfolioDataProvider {
  static PortfolioData getPortfolioData() {
    return PortfolioData(
      personalInfo: PersonalInfo(
        name: "SABARINATHAN S",
        title: "FULL STACK DEVELOPER",
        phone: "+91 9345772036",
        email: "sabarivirat2@gmail.com",
        address: "Musiri, Trichy, Tamilnadu",
        linkedin: "sabarinathan-s-aaa86437b",
        github: "Sabari1689",
      ),
      profileSummary: "Passionate Full Stack Developer with 1.5 years of experience in building scalable mobile and web applications. Specialized in Flutter, React, and modern web technologies. Strong expertise in cross-platform development, API integration, and delivering high-performance solutions. Always eager to learn new technologies and solve complex problems.",
      homeSummary: "I transform ideas into powerful digital experiences. With expertise in Flutter, React, and modern web technologies, I build applications that are not just functional but delightful to use. My passion lies in creating solutions that make a real impact.",
      education: [
        Education(
          period: "2021-2024",
          institution: "GOVERNMENT COLLEGE OF ENGINEERING, SRIRANGAM",
          degree: "Computer Science And Engineering",
          score: "GPA: 7.8 / 10.0",
        ),
        Education(
          period: "2018-2021",
          institution: "GOVERNMENT POLYTECHNIC COLLEGE TRICHY",
          degree: "Computer Science",
          score: "PER: 83%",
        ),
      ],
      experience: [
        Experience(
          company: "Brewszila Technologies Pvt. Ltd.",
          position: "Mobile App Developer",
          period: "2025 - PRESENT",
          points: [
            "Led the end-to-end development and deployment of cross-platform mobile and web applications using Flutter, Go, React and GraphQL, enhancing overall performance and user experience.",
            "Implemented scalable architecture and efficient API integrations, streamlining data flow across multiple modules for smooth functionality.",
            "Collaborated with cross-functional teams to design and deliver intuitive, high-quality interfaces aligned with business goals and user needs.",
          ],
        ),
      ],
      skills: [
        "Flutter", "Go", "React", "Svelte", "TypeScript", "GraphQL",
        "REST API", "Node.js", "SQL", "Dart", "JavaScript",
      ],
      projects: [
        Project(
          name: "Brewszila App",
          description: "Cross-platform mobile application",
          points: [
            "Developed a cross-platform mobile application using Flutter, delivering a seamless and engaging user experience across Android and iOS.",
            "Integrated GraphQL APIs for dynamic data handling, improving responsiveness and real-time updates throughout the app.",
            "Designed and optimized modular UI components, enabling scalable development and consistent design across multiple features.",
          ],
          tools: ["Flutter", "Go", "GraphQL", "Dart"],
        ),
        Project(
          name: "Brewszila CMS",
          description: "Web-based content management system",
          points: [
            "Developed a React-based web dashboard to manage outlets, menus, documents, and user data through a clean and responsive interface.",
            "Implemented GraphQL integrations and modular services, ensuring secure and efficient data operations across multiple modules.",
            "Enhanced admin workflows with real-time validations, file uploads, and automated syncing, improving overall system usability and reliability.",
          ],
          tools: ["React", "Go", "GraphQL", "JavaScript"],
        ),
      ],
      tools: [
        "Postman/Bruno", "Hasura", "TablePlus", "PostgreSQL",
        "Keyclock", "Firebase",
      ],
    );
  }
}
