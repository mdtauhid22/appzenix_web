// providers/app_provider.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../Models/project_model.dart';
import '../../Models/service_model.dart';
import '../../Models/team_model.dart';
import '../../Models/testimonial_model.dart';


class AppProvider extends ChangeNotifier {
  // Loading states
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Services Data
  List<ServiceModel> _services = [];
  List<ServiceModel> get services => _services;

  // Projects Data
  List<ProjectModel> _projects = [];
  List<ProjectModel> get projects => _projects;

  // Testimonials
  List<TestimonialModel> _testimonials = [];
  List<TestimonialModel> get testimonials => _testimonials;

  // Team Members
  List<TeamMember> _teamMembers = [];
  List<TeamMember> get teamMembers => _teamMembers;

  // Statistics
  Map<String, dynamic> _statistics = {};
  Map<String, dynamic> get statistics => _statistics;

  // Contact Form
  final Map<String, TextEditingController> contactControllers = {
    'name': TextEditingController(),
    'email': TextEditingController(),
    'phone': TextEditingController(),
    'message': TextEditingController(),
  };

  final GlobalKey<FormState> contactFormKey = GlobalKey<FormState>();

  // Quote Form
  final Map<String, TextEditingController> quoteControllers = {
    'name': TextEditingController(),
    'email': TextEditingController(),
    'company': TextEditingController(),
    'budget': TextEditingController(),
    'timeline': TextEditingController(),
    'requirements': TextEditingController(),
  };

  final GlobalKey<FormState> quoteFormKey = GlobalKey<FormState>();

  AppProvider() {
    loadData();
  }

  void loadData() {
    // Load Services
    _services = [
      ServiceModel(
        id: '1',
        icon: FontAwesomeIcons.mobileScreen,
        title: 'Mobile App Development',
        description: 'Native and cross-platform mobile apps for iOS and Android using Flutter and React Native.',
        features: ['Cross-platform', 'Native Performance', 'Offline Support', 'Push Notifications'],
        price: 'Starting at \$5,000',
        color: Colors.blue,
      ),
      ServiceModel(
        id: '2',
        icon: FontAwesomeIcons.laptopCode,
        title: 'Web Development',
        description: 'Modern, responsive websites and web applications with cutting-edge technologies.',
        features: ['Responsive Design', 'SEO Optimized', 'Fast Loading', 'CMS Integration'],
        price: 'Starting at \$3,000',
        color: Colors.green,
      ),
      ServiceModel(
        id: '3',
        icon: FontAwesomeIcons.cloud,
        title: 'Cloud Solutions',
        description: 'Scalable cloud infrastructure and DevOps solutions for modern applications.',
        features: ['AWS/Azure/GCP', 'CI/CD Pipeline', 'Auto-scaling', '24/7 Monitoring'],
        price: 'Starting at \$2,000/month',
        color: Colors.orange,
      ),
      ServiceModel(
        id: '4',
        icon: FontAwesomeIcons.microchip,
        title: 'AI & ML Solutions',
        description: 'Intelligent AI-powered solutions to automate and optimize your business.',
        features: ['Custom AI Models', 'Chatbots', 'Predictive Analytics', 'Computer Vision'],
        price: 'Custom Pricing',
        color: Colors.purple,
      ),
      ServiceModel(
        id: '5',
        icon: FontAwesomeIcons.penRuler,
        title: 'UI/UX Design',
        description: 'Beautiful, intuitive designs that delight users and drive engagement.',
        features: ['User Research', 'Wireframing', 'Prototyping', 'User Testing'],
        price: 'Starting at \$2,500',
        color: Colors.pink,
      ),
      ServiceModel(
        id: '6',
        icon: FontAwesomeIcons.chartLine,
        title: 'Digital Marketing',
        description: 'Grow your online presence with data-driven marketing strategies.',
        features: ['SEO', 'Social Media', 'Email Marketing', 'Analytics'],
        price: 'Starting at \$1,500/month',
        color: Colors.teal,
      ),
    ];

    // Load Projects
    _projects = [
      ProjectModel(
        id: '1',
        title: 'E-Commerce Platform',
        category: 'Web Development',
        imageUrl: 'assets/images/project1.jpg',
        description: 'Full-featured e-commerce platform with real-time inventory and payment integration.',
        technologies: ['Flutter', 'Node.js', 'MongoDB', 'Stripe'],
        liveUrl: 'https://example.com',
        githubUrl: 'https://github.com',
      ),
      ProjectModel(
        id: '2',
        title: 'Fitness Tracker App',
        category: 'Mobile App',
        imageUrl: 'assets/images/project2.jpg',
        description: 'Health and fitness tracking app with workout plans and nutrition guides.',
        technologies: ['Flutter', 'Firebase', 'Google Fit API'],
        liveUrl: 'https://example.com',
        githubUrl: 'https://github.com',
      ),
      ProjectModel(
        id: '3',
        title: 'AI Customer Support',
        category: 'AI Solution',
        imageUrl: 'assets/images/project3.jpg',
        description: 'Intelligent chatbot system for automated customer support.',
        technologies: ['Python', 'TensorFlow', 'DialogFlow', 'React'],
        liveUrl: 'https://example.com',
        githubUrl: 'https://github.com',
      ),
    ];

    // Load Testimonials
    _testimonials = [
      TestimonialModel(
        id: '1',
        name: 'Md Tauheed',
        position: 'CEO, TechStart Inc.',
        content: 'Appzenix transformed our digital presence completely. Their team is professional, innovative, and delivered beyond our expectations.',
        rating: 5,
        imageUrl: 'assets/images/apphhmm.png',
      ),
      TestimonialModel(
        id: '2',
        name: 'Anjali',
        position: 'CTO, InnovateCorp',
        content: 'The mobile app they built for us increased our user engagement by 200%. Outstanding work!',
        rating: 5,
        imageUrl: 'assets/images/avatar2.jpg',
      ),
      TestimonialModel(
        id: '3',
        name: 'Rakesh',
        position: 'Founder, StyleHub',
        content: 'Best development team we have worked with. They truly understand our vision and execute perfectly.',
        rating: 5,
        imageUrl: 'assets/images/Tauhid.png',
      ),
    ];

    // Load Team Members
    _teamMembers = [
      TeamMember(
        name: 'Md Tauheed',
        role: 'CEO & Founder',
        bio: '5+ years in software development and business strategy',
        imageUrl: 'assets/images/rakesh.png',
        socialLinks: {
          'linkedin': 'https://linkedin.com',
          'twitter': 'https://twitter.com',
          'github': 'https://github.com',
        },
      ),
      TeamMember(
        name: 'Md Tauheed',
        role: 'Lead Developer',
        bio: 'Full-stack expert specializing in Flutter and Cloud Architecture',
        imageUrl: 'assets/images/rakesh.png',
        socialLinks: {
          'linkedin': 'https://linkedin.com',
          'twitter': 'https://twitter.com',
          'github': 'https://github.com',
        },
      ),
      TeamMember(
        name: 'Anjali Anand',
        role: 'UI/UX Director',
        bio: 'Award-winning designer passionate about user-centric design',
        imageUrl: 'assets/images/anjli.png',
        socialLinks: {
          'linkedin': 'https://linkedin.com',
          'twitter': 'https://twitter.com',
          'dribbble': 'https://dribbble.com',
        },
      ),
    ];

    // Load Statistics
    _statistics = {
      'projects': 250,
      'clients': 180,
      'countries': 25,
      'experience': 10,
    };

    notifyListeners();
  }

  Future<bool> submitContactForm() async {
    if (!contactFormKey.currentState!.validate()) return false;

    setLoading(true);
    await Future.delayed(const Duration(seconds: 2)); // Simulate API call

    // Clear form
    contactControllers.forEach((key, controller) {
      controller.clear();
    });

    setLoading(false);
    return true;
  }

  Future<bool> submitQuoteForm() async {
    if (!quoteFormKey.currentState!.validate()) return false;

    setLoading(true);
    await Future.delayed(const Duration(seconds: 2)); // Simulate API call

    // Clear form
    quoteControllers.forEach((key, controller) {
      controller.clear();
    });

    setLoading(false);
    return true;
  }

  Future<void> sendNewsletterEmail(String email) async {
    if (email.isEmpty) return;
    setLoading(true);
    await Future.delayed(const Duration(seconds: 1));
    setLoading(false);
  }

  @override
  void dispose() {
    contactControllers.forEach((key, controller) => controller.dispose());
    quoteControllers.forEach((key, controller) => controller.dispose());
    super.dispose();
  }
}