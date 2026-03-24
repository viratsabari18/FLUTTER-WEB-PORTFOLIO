import 'package:flutter/material.dart';

class PersonalInfo {
  final String name;
  final String title;
  final String phone;
  final String email;
  final String address;
  final String linkedin;
  final String github;

  PersonalInfo({
    required this.name,
    required this.title,
    required this.phone,
    required this.email,
    required this.address,
    required this.linkedin,
    required this.github,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'title': title,
    'phone': phone,
    'email': email,
    'address': address,
    'linkedin': linkedin,
    'github': github,
  };
}

class Education {
  final String period;
  final String institution;
  final String degree;
  final String score;

  Education({
    required this.period,
    required this.institution,
    required this.degree,
    required this.score,
  });
}

class Experience {
  final String company;
  final String position;
  final String period;
  final List<String> points;

  Experience({
    required this.company,
    required this.position,
    required this.period,
    required this.points,
  });
}

class Project {
  final String name;
  final String description;
  final List<String> points;
  final List<String> tools;

  Project({
    required this.name,
    required this.description,
    required this.points,
    required this.tools,
  });
}

class PortfolioData {
  final PersonalInfo personalInfo;
  final String profileSummary;
  final String homeSummary;
  final List<Education> education;
  final List<Experience> experience;
  final List<String> skills;
  final List<Project> projects;
  final List<String> tools;

  PortfolioData({
    required this.personalInfo,
    required this.profileSummary,
    required this.homeSummary,
    required this.education,
    required this.experience,
    required this.skills,
    required this.projects,
    required this.tools,
  });
}
