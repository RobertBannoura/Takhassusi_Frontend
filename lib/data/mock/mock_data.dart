import '../../models/university.dart';
import '../../models/major.dart';
import '../../models/major_cutoff.dart';

class MockData {
  /// Mock list of Palestinian Universities
  static final List<University> universities = [
    University(
      id: '1',
      universityNameEn: 'Al-Quds University',
      universityNameAr: 'جامعة القدس',
      cityEn: 'Jerusalem / Abu Dis',
      cityAr: 'القدس / أبو ديس',
      officialWebsite: 'https://www.alquds.edu',
      descriptionEn:
          'One of the leading Palestinian universities, offering diverse academic programs across many disciplines.',
      descriptionAr:
          'واحدة من الجامعات الفلسطينية الرائدة، وتقدم برامج أكاديمية متنوعة في تخصصات عديدة.',
      logoPath: 'assets/images/alquds.jpg',
      contactEmail: 'info@alquds.edu',
      contactPhone: '+970-2-279-3500',
      universityType: 'public',
      foundedYear: 1984,
      studentCount: 15000,
      globalRanking: null,
      localRanking: 3,
      latitude: 31.7692,
      longitude: 35.2510,
      createdAt: '2026-03-07 10:00:00',
      updatedAt: '2026-03-07 10:00:00',
    ),
    University(
      id: '2',
      universityNameEn: 'Birzeit University',
      universityNameAr: 'جامعة بيرزيت',
      cityEn: 'Birzeit, Ramallah',
      cityAr: 'بيرزيت، رام الله',
      officialWebsite: 'https://www.birzeit.edu',
      descriptionEn:
          'A prestigious Palestinian university known for excellence in engineering, sciences, humanities, and business.',
      descriptionAr:
          'جامعة فلسطينية مرموقة تشتهر بالتميز في الهندسة والعلوم والآداب والأعمال.',
      logoPath: 'assets/images/birzeit.jpg',
      contactEmail: 'info@birzeit.edu',
      contactPhone: '+970-2-298-2000',
      universityType: 'private',
      foundedYear: 1924,
      studentCount: 12000,
      globalRanking: null,
      localRanking: 1,
      latitude: 31.9734,
      longitude: 35.1778,
      createdAt: '2026-03-07 10:00:00',
      updatedAt: '2026-03-07 10:00:00',
    ),
    University(
      id: '3',
      universityNameEn: 'An-Najah National University',
      universityNameAr: 'جامعة النجاح الوطنية',
      cityEn: 'Nablus',
      cityAr: 'نابلس',
      officialWebsite: 'https://www.najah.edu',
      descriptionEn:
          'One of the largest Palestinian universities with comprehensive academic and professional offerings.',
      descriptionAr:
          'واحدة من أكبر الجامعات الفلسطينية وتضم مجموعة واسعة من البرامج الأكاديمية والمهنية.',
      logoPath: 'assets/images/annajah.jpg',
      contactEmail: 'info@najah.edu',
      contactPhone: '+970-9-234-5113',
      universityType: 'public',
      foundedYear: 1977,
      studentCount: 25000,
      globalRanking: null,
      localRanking: 2,
      latitude: 32.2214,
      longitude: 35.2543,
      createdAt: '2026-03-07 10:00:00',
      updatedAt: '2026-03-07 10:00:00',
    ),
    University(
      id: '4',
      universityNameEn: 'Bethlehem University',
      universityNameAr: 'جامعة بيت لحم',
      cityEn: 'Bethlehem',
      cityAr: 'بيت لحم',
      officialWebsite: 'https://www.bethlehem.edu',
      descriptionEn:
          'A well-known university committed to academic quality and community service.',
      descriptionAr:
          'جامعة معروفة تلتزم بجودة التعليم وخدمة المجتمع.',
      logoPath: 'assets/images/bethlehem.jpg',
      contactEmail: 'info@bethlehem.edu',
      contactPhone: '+970-2-274-1241',
      universityType: 'private',
      foundedYear: 1973,
      studentCount: 3000,
      globalRanking: null,
      localRanking: 6,
      latitude: 31.7016,
      longitude: 35.1952,
      createdAt: '2026-03-07 10:00:00',
      updatedAt: '2026-03-07 10:00:00',
    ),
    University(
      id: '5',
      universityNameEn: 'Palestine Polytechnic University',
      universityNameAr: 'جامعة فلسطين التقنية',
      cityEn: 'Hebron',
      cityAr: 'الخليل',
      officialWebsite: 'https://www.ppu.edu',
      descriptionEn:
          'A technical university specializing in engineering and applied sciences programs.',
      descriptionAr:
          'جامعة تقنية متخصصة في برامج الهندسة والعلوم التطبيقية.',
      logoPath: 'assets/images/ppu.jpg',
      contactEmail: 'info@ppu.edu',
      contactPhone: '+970-2-222-9900',
      universityType: 'public',
      foundedYear: 1998,
      studentCount: 8500,
      globalRanking: null,
      localRanking: 5,
      latitude: 31.5313,
      longitude: 35.0953,
      createdAt: '2026-03-07 10:00:00',
      updatedAt: '2026-03-07 10:00:00',
    ),
    University(
      id: '6',
      universityNameEn: 'American University of Jenin',
      universityNameAr: 'الجامعة الأمريكية في جنين',
      cityEn: 'Jenin',
      cityAr: 'جنين',
      officialWebsite: 'https://www.auj.edu',
      descriptionEn:
          'A modern university offering international standard education with focus on computer science and engineering.',
      descriptionAr:
          'جامعة حديثة توفر تعليماً بمستويات عالمية مع التركيز على علوم الحاسوب والهندسة.',
      logoPath: 'assets/images/auj.jpg',
      contactEmail: 'info@auj.edu',
      contactPhone: '+970-4-250-6555',
      universityType: 'private',
      foundedYear: 2010,
      studentCount: 2000,
      globalRanking: null,
      localRanking: 8,
      latitude: 32.4611,
      longitude: 35.2941,
      createdAt: '2026-03-07 10:00:00',
      updatedAt: '2026-03-07 10:00:00',
    ),
    University(
      id: '7',
      universityNameEn: 'Arab American University',
      universityNameAr: 'الجامعة العربية الأمريكية',
      cityEn: 'Jenin',
      cityAr: 'جنين',
      officialWebsite: 'https://www.aauj.edu',
      descriptionEn:
          'An internationally accredited university providing quality education in various fields.',
      descriptionAr:
          'جامعة معتمدة دولياً توفر تعليماً عالي الجودة في مجالات متنوعة.',
      logoPath: 'assets/images/aauj.jpg',
      contactEmail: 'info@aauj.edu',
      contactPhone: '+970-4-230-0555',
      universityType: 'private',
      foundedYear: 1997,
      studentCount: 5500,
      globalRanking: null,
      localRanking: 7,
      latitude: 32.3430,
      longitude: 35.2090,
      createdAt: '2026-03-07 10:00:00',
      updatedAt: '2026-03-07 10:00:00',
    ),
  ];

  /// Mock list of Majors
  static final List<Major> majors = [
    Major(
      id: 'maj1',
      universityId: '1',
      facultyNameEn: 'Faculty of Engineering',
      facultyNameAr: 'كلية الهندسة',
      majorNameEn: 'Computer Science',
      majorNameAr: 'علم الحاسوب',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 4.0,
      languageOfStudy: 'english',
      totalHourCredits: 132.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'Study programming, algorithms, software development, databases, operating systems, and artificial intelligence.',
      majorDescriptionAr:
          'دراسة البرمجة والخوارزميات وتطوير البرمجيات وقواعد البيانات وأنظمة التشغيل والذكاء الاصطناعي.',
      careerOpportunitiesEn:
          'Software Developer, System Analyst, Database Administrator, Backend Developer, QA Engineer.',
      careerOpportunitiesAr:
          'مطور برمجيات، محلل نظم، مدير قواعد بيانات، مطور خلفية، مهندس ضمان جودة.',
      categoriesEn: const ['IT', 'Engineering', 'AI'],
      categoriesAr: const ['تكنولوجيا المعلومات', 'الهندسة', 'الذكاء الاصطناعي'],
      createdAt: '2026-03-07 10:05:00',
      updatedAt: '2026-03-07 10:05:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut1',
          majorId: 'maj1',
          tawjihiStreamEn: 'Scientific',
          tawjihiStreamAr: 'علمي',
          cutoffAverage: 85.0,
          regularCreditHourPrice: 45.0,
          firstSemesterYear1Tuition: 2250.0,
          parallelAdmissionCutoff: 80.0,
          parallelCreditHourPrice: 70.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:05:00',
          updatedAt: '2026-03-07 10:05:00',
        ),
      ],
    ),
    Major(
      id: 'maj2',
      universityId: '2',
      facultyNameEn: 'Department of Electrical and Computer Engineering',
      facultyNameAr: 'دائرة الهندسة الكهربائية وهندسة الحاسوب',
      majorNameEn: 'Computer Engineering',
      majorNameAr: 'هندسة الحاسوب',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 5.0,
      languageOfStudy: 'english',
      totalHourCredits: 160.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'A program focused on computer systems, digital design, embedded systems, electronics, computer architecture, and hardware-software integration.',
      majorDescriptionAr:
          'برنامج يركز على أنظمة الحاسوب والتصميم الرقمي والأنظمة المدمجة والإلكترونيات ومعمارية الحاسوب والتكامل بين العتاد والبرمجيات.',
      careerOpportunitiesEn:
          'Embedded Systems Engineer, Hardware Engineer, FPGA Engineer, Systems Engineer, IoT Engineer.',
      careerOpportunitiesAr:
          'مهندس أنظمة مدمجة، مهندس عتاد، مهندس FPGA، مهندس أنظمة، مهندس إنترنت الأشياء.',
      categoriesEn: const ['Engineering', 'IT', 'Electronics'],
      categoriesAr: const ['الهندسة', 'تكنولوجيا المعلومات', 'الإلكترونيات'],
      createdAt: '2026-03-07 10:10:00',
      updatedAt: '2026-03-07 10:10:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut2',
          majorId: 'maj2',
          tawjihiStreamEn: 'Scientific',
          tawjihiStreamAr: 'علمي',
          cutoffAverage: 93.0,
          regularCreditHourPrice: 50.0,
          firstSemesterYear1Tuition: 2850.0,
          parallelAdmissionCutoff: 90.0,
          parallelCreditHourPrice: 90.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:10:00',
          updatedAt: '2026-03-07 10:10:00',
        ),
        MajorCutoff(
          id: 'cut3',
          majorId: 'maj2',
          tawjihiStreamEn: 'Industrial',
          tawjihiStreamAr: 'صناعي',
          cutoffAverage: 91.0,
          regularCreditHourPrice: 50.0,
          firstSemesterYear1Tuition: 2850.0,
          parallelAdmissionCutoff: 88.0,
          parallelCreditHourPrice: 90.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:10:00',
          updatedAt: '2026-03-07 10:10:00',
        ),
      ],
    ),
    Major(
      id: 'maj3',
      universityId: '3',
      facultyNameEn: 'Faculty of Medicine and Health Sciences',
      facultyNameAr: 'كلية الطب وعلوم الصحة',
      majorNameEn: 'Medicine',
      majorNameAr: 'الطب البشري',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 6.0,
      languageOfStudy: 'english',
      totalHourCredits: 256.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'A comprehensive medical program covering basic sciences, clinical practice, diagnosis, and treatment.',
      majorDescriptionAr:
          'برنامج طبي شامل يغطي العلوم الأساسية والتدريب السريري والتشخيص والعلاج.',
      careerOpportunitiesEn:
          'Doctor, Physician, Medical Researcher, Clinical Practitioner.',
      careerOpportunitiesAr:
          'طبيب، باحث طبي، ممارس سريري.',
      categoriesEn: const ['Medical', 'Health Sciences'],
      categoriesAr: const ['الطب', 'العلوم الصحية'],
      createdAt: '2026-03-07 10:15:00',
      updatedAt: '2026-03-07 10:15:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut4',
          majorId: 'maj3',
          tawjihiStreamEn: 'Scientific',
          tawjihiStreamAr: 'علمي',
          cutoffAverage: 98.0,
          regularCreditHourPrice: 120.0,
          firstSemesterYear1Tuition: 7200.0,
          parallelAdmissionCutoff: 95.0,
          parallelCreditHourPrice: 180.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:15:00',
          updatedAt: '2026-03-07 10:15:00',
        ),
      ],
    ),
    Major(
      id: 'maj4',
      universityId: '1',
      facultyNameEn: 'Faculty of Business and Economics',
      facultyNameAr: 'كلية الأعمال والاقتصاد',
      majorNameEn: 'Business Administration',
      majorNameAr: 'إدارة الأعمال',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 4.0,
      languageOfStudy: 'arabic',
      totalHourCredits: 132.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'Study management, marketing, finance, economics, entrepreneurship, and organizational leadership.',
      majorDescriptionAr:
          'دراسة الإدارة والتسويق والتمويل والاقتصاد وريادة الأعمال والقيادة التنظيمية.',
      careerOpportunitiesEn:
          'Business Manager, Entrepreneur, Financial Analyst, Sales Manager, Operations Coordinator.',
      careerOpportunitiesAr:
          'مدير أعمال، رائد أعمال، محلل مالي، مدير مبيعات، منسق عمليات.',
      categoriesEn: const ['Business', 'Economics', 'Management'],
      categoriesAr: const ['الأعمال', 'الاقتصاد', 'الإدارة'],
      createdAt: '2026-03-07 10:20:00',
      updatedAt: '2026-03-07 10:20:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut5',
          majorId: 'maj4',
          tawjihiStreamEn: 'Literary',
          tawjihiStreamAr: 'أدبي',
          cutoffAverage: 78.0,
          regularCreditHourPrice: 35.0,
          firstSemesterYear1Tuition: 1750.0,
          parallelAdmissionCutoff: 72.0,
          parallelCreditHourPrice: 55.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:20:00',
          updatedAt: '2026-03-07 10:20:00',
        ),
        MajorCutoff(
          id: 'cut6',
          majorId: 'maj4',
          tawjihiStreamEn: 'Scientific',
          tawjihiStreamAr: 'علمي',
          cutoffAverage: 75.0,
          regularCreditHourPrice: 35.0,
          firstSemesterYear1Tuition: 1750.0,
          parallelAdmissionCutoff: 70.0,
          parallelCreditHourPrice: 55.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:20:00',
          updatedAt: '2026-03-07 10:20:00',
        ),
      ],
    ),
    Major(
      id: 'maj5',
      universityId: '4',
      facultyNameEn: 'Faculty of Arts',
      facultyNameAr: 'كلية الآداب',
      majorNameEn: 'Arabic Language and Literature',
      majorNameAr: 'اللغة العربية وآدابها',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 4.0,
      languageOfStudy: 'arabic',
      totalHourCredits: 132.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'A program focused on Arabic language, literature, criticism, writing, and cultural studies.',
      majorDescriptionAr:
          'برنامج يركز على اللغة العربية وآدابها والنقد والكتابة والدراسات الثقافية.',
      careerOpportunitiesEn:
          'Teacher, Editor, Writer, Researcher, Content Creator.',
      careerOpportunitiesAr:
          'معلم، محرر، كاتب، باحث، صانع محتوى.',
      categoriesEn: const ['Arts', 'Languages', 'Humanities'],
      categoriesAr: const ['الآداب', 'اللغات', 'العلوم الإنسانية'],
      createdAt: '2026-03-07 10:25:00',
      updatedAt: '2026-03-07 10:25:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut7',
          majorId: 'maj5',
          tawjihiStreamEn: 'Literary',
          tawjihiStreamAr: 'أدبي',
          cutoffAverage: 75.0,
          regularCreditHourPrice: 35.0,
          firstSemesterYear1Tuition: 1750.0,
          parallelAdmissionCutoff: null,
          parallelCreditHourPrice: null,
          currency: 'JOD',
          createdAt: '2026-03-07 10:25:00',
          updatedAt: '2026-03-07 10:25:00',
        ),
      ],
    ),
    Major(
      id: 'maj6',
      universityId: '3',
      facultyNameEn: 'Faculty of Nursing',
      facultyNameAr: 'كلية التمريض',
      majorNameEn: 'Nursing',
      majorNameAr: 'التمريض',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 4.0,
      languageOfStudy: 'english',
      totalHourCredits: 140.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'Training in patient care, medical procedures, clinical practice, and healthcare systems.',
      majorDescriptionAr:
          'تدريب في رعاية المرضى والإجراءات الطبية والتدريب السريري وأنظمة الرعاية الصحية.',
      careerOpportunitiesEn:
          'Registered Nurse, Hospital Administrator, Health Educator, Clinical Nurse.',
      careerOpportunitiesAr:
          'ممرض قانوني، إداري مستشفى، مثقف صحي، ممرض سريري.',
      categoriesEn: const ['Medical', 'Health Sciences', 'Clinical'],
      categoriesAr: const ['الطب', 'العلوم الصحية', 'السريري'],
      createdAt: '2026-03-07 10:30:00',
      updatedAt: '2026-03-07 10:30:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut8',
          majorId: 'maj6',
          tawjihiStreamEn: 'Scientific',
          tawjihiStreamAr: 'علمي',
          cutoffAverage: 88.0,
          regularCreditHourPrice: 55.0,
          firstSemesterYear1Tuition: 3150.0,
          parallelAdmissionCutoff: 82.0,
          parallelCreditHourPrice: 80.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:30:00',
          updatedAt: '2026-03-07 10:30:00',
        ),
      ],
    ),
    Major(
      id: 'maj7',
      universityId: '5',
      facultyNameEn: 'Faculty of Engineering and Technology',
      facultyNameAr: 'كلية الهندسة والتكنولوجيا',
      majorNameEn: 'Civil Engineering',
      majorNameAr: 'الهندسة المدنية',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 4.0,
      languageOfStudy: 'english',
      totalHourCredits: 135.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'Study structural design, construction, infrastructure, surveying, and project management.',
      majorDescriptionAr:
          'دراسة التصميم الإنشائي والبناء والبنية التحتية والمسح والإدارة المشاريع.',
      careerOpportunitiesEn:
          'Civil Engineer, Structural Engineer, Construction Manager, Site Engineer.',
      careerOpportunitiesAr:
          'مهندس مدني، مهندس إنشائي، مدير بناء، مهندس الموقع.',
      categoriesEn: const ['Engineering', 'Construction', 'Infrastructure'],
      categoriesAr: const ['الهندسة', 'البناء', 'البنية التحتية'],
      createdAt: '2026-03-07 10:35:00',
      updatedAt: '2026-03-07 10:35:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut9',
          majorId: 'maj7',
          tawjihiStreamEn: 'Scientific',
          tawjihiStreamAr: 'علمي',
          cutoffAverage: 82.0,
          regularCreditHourPrice: 42.0,
          firstSemesterYear1Tuition: 2275.0,
          parallelAdmissionCutoff: 78.0,
          parallelCreditHourPrice: 65.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:35:00',
          updatedAt: '2026-03-07 10:35:00',
        ),
      ],
    ),
    Major(
      id: 'maj8',
      universityId: '2',
      facultyNameEn: 'Faculty of Law',
      facultyNameAr: 'كلية الحقوق',
      majorNameEn: 'Law',
      majorNameAr: 'القانون',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 4.0,
      languageOfStudy: 'arabic',
      totalHourCredits: 128.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'Study constitutional law, criminal law, civil law, international law, and legal practice.',
      majorDescriptionAr:
          'دراسة القانون الدستوري والقانون الجنائي والقانون المدني والقانون الدولي والممارسة القانونية.',
      careerOpportunitiesEn:
          'Lawyer, Judge, Legal Consultant, Prosecutor, Attorney.',
      careerOpportunitiesAr:
          'محامي، قاضي، مستشار قانوني، مدعي عام، محامي.',
      categoriesEn: const ['Law', 'Humanities'],
      categoriesAr: const ['القانون', 'العلوم الإنسانية'],
      createdAt: '2026-03-07 10:40:00',
      updatedAt: '2026-03-07 10:40:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut10',
          majorId: 'maj8',
          tawjihiStreamEn: 'Literary',
          tawjihiStreamAr: 'أدبي',
          cutoffAverage: 80.0,
          regularCreditHourPrice: 38.0,
          firstSemesterYear1Tuition: 2080.0,
          parallelAdmissionCutoff: 75.0,
          parallelCreditHourPrice: 60.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:40:00',
          updatedAt: '2026-03-07 10:40:00',
        ),
      ],
    ),
    Major(
      id: 'maj9',
      universityId: '6',
      facultyNameEn: 'Faculty of Information Technology',
      facultyNameAr: 'كلية تكنولوجيا المعلومات',
      majorNameEn: 'Software Engineering',
      majorNameAr: 'هندسة البرمجيات',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 4.0,
      languageOfStudy: 'english',
      totalHourCredits: 130.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'Study software development lifecycle, design patterns, testing, and project management methodologies.',
      majorDescriptionAr:
          'دراسة دورة حياة تطوير البرمجيات وأنماط التصميم والاختبار وأساليب إدارة المشاريع.',
      careerOpportunitiesEn:
          'Software Engineer, Solutions Architect, DevOps Engineer, Technical Lead.',
      careerOpportunitiesAr:
          'مهندس برمجيات، معماري الحلول، مهندس DevOps، رائد تقني.',
      categoriesEn: const ['IT', 'Engineering', 'Software'],
      categoriesAr: const ['تكنولوجيا المعلومات', 'الهندسة', 'البرمجيات'],
      createdAt: '2026-03-07 10:45:00',
      updatedAt: '2026-03-07 10:45:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut11',
          majorId: 'maj9',
          tawjihiStreamEn: 'Scientific',
          tawjihiStreamAr: 'علمي',
          cutoffAverage: 84.0,
          regularCreditHourPrice: 46.0,
          firstSemesterYear1Tuition: 2415.0,
          parallelAdmissionCutoff: 79.0,
          parallelCreditHourPrice: 72.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:45:00',
          updatedAt: '2026-03-07 10:45:00',
        ),
      ],
    ),
    Major(
      id: 'maj10',
      universityId: '7',
      facultyNameEn: 'Faculty of Pharmacy and Medical Sciences',
      facultyNameAr: 'كلية الصيدلة والعلوم الطبية',
      majorNameEn: 'Pharmacy',
      majorNameAr: 'الصيدلة',
      degreeType: 'bachelor',
      programOptionType: 'major',
      programOptionTypeAr: 'تخصص رئيسي',
      durationYears: 5.0,
      languageOfStudy: 'english',
      totalHourCredits: 170.0,
      studyPlanLink: '',
      majorDescriptionEn:
          'Study pharmacology, pharmaceutical technology, drug preparation, and patient counseling.',
      majorDescriptionAr:
          'دراسة علم الأدوية والتكنولوجيا الصيدلانية وتحضير الأدوية والاستشارة الدوائية.',
      careerOpportunitiesEn:
          'Pharmacist, Clinical Pharmacist, Pharmaceutical Researcher, Hospital Pharmacist.',
      careerOpportunitiesAr:
          'صيدلاني، صيدلاني سريري، باحث صيدلاني، صيدلاني مستشفى.',
      categoriesEn: const ['Medical', 'Health Sciences', 'Pharmacy'],
      categoriesAr: const ['الطب', 'العلوم الصحية', 'الصيدلة'],
      createdAt: '2026-03-07 10:50:00',
      updatedAt: '2026-03-07 10:50:00',
      cutoffs: [
        MajorCutoff(
          id: 'cut12',
          majorId: 'maj10',
          tawjihiStreamEn: 'Scientific',
          tawjihiStreamAr: 'علمي',
          cutoffAverage: 96.0,
          regularCreditHourPrice: 110.0,
          firstSemesterYear1Tuition: 6490.0,
          parallelAdmissionCutoff: 92.0,
          parallelCreditHourPrice: 165.0,
          currency: 'JOD',
          createdAt: '2026-03-07 10:50:00',
          updatedAt: '2026-03-07 10:50:00',
        ),
      ],
    ),
  ];

  static List<University> getUniversities() {
    return universities;
  }

  static List<Major> getMajors() {
    return majors;
  }

  static List<Major> getMajorsByUniversity(String universityId) {
    return majors.where((major) => major.universityId == universityId).toList();
  }

  static Major? getMajorById(String majorId) {
    try {
      return majors.firstWhere((major) => major.id == majorId);
    } catch (_) {
      return null;
    }
  }

  static University? getUniversityById(String universityId) {
    try {
      return universities.firstWhere((uni) => uni.id == universityId);
    } catch (_) {
      return null;
    }
  }

  static List<University> searchUniversities(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return universities;

    return universities.where((uni) {
      return uni.universityNameEn.toLowerCase().contains(q) ||
          uni.universityNameAr.toLowerCase().contains(q) ||
          uni.cityEn.toLowerCase().contains(q) ||
          uni.cityAr.toLowerCase().contains(q) ||
          uni.universityType.toLowerCase().contains(q);
    }).toList();
  }

  static List<University> filterUniversities({
    String? city,
    String? type,
  }) {
    return universities.where((uni) {
      if (city != null && city.isNotEmpty) {
        final cityMatch = uni.cityEn.toLowerCase() == city.toLowerCase() ||
            uni.cityAr.toLowerCase() == city.toLowerCase();
        if (!cityMatch) return false;
      }
      if (type != null && type.isNotEmpty) {
        if (uni.universityType.toLowerCase() != type.toLowerCase()) return false;
      }
      return true;
    }).toList();
  }

  static List<Major> searchMajors(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return majors;

    return majors.where((major) {
      return major.majorNameEn.toLowerCase().contains(q) ||
          major.majorNameAr.toLowerCase().contains(q) ||
          major.facultyNameEn.toLowerCase().contains(q) ||
          major.facultyNameAr.toLowerCase().contains(q) ||
          major.degreeType.toLowerCase().contains(q) ||
          major.categoriesEn.any((c) => c.toLowerCase().contains(q)) ||
          major.categoriesAr.any((c) => c.toLowerCase().contains(q));
    }).toList();
  }

  static List<Major> filterMajors({
    String? degreeType,
    String? languageOfStudy,
    String? universityId,
  }) {
    return majors.where((major) {
      if (degreeType != null && degreeType.isNotEmpty) {
        if (major.degreeType.toLowerCase() != degreeType.toLowerCase()) return false;
      }
      if (languageOfStudy != null && languageOfStudy.isNotEmpty) {
        if (major.languageOfStudy.toLowerCase() != languageOfStudy.toLowerCase()) return false;
      }
      if (universityId != null && universityId.isNotEmpty) {
        if (major.universityId != universityId) return false;
      }
      return true;
    }).toList();
  }

  static List<Map<String, dynamic>> getUniversitiesAsMap() {
    return universities.map((uni) {
      return {
        'university_id': uni.id,
        'university_name_en': uni.universityNameEn,
        'university_name_ar': uni.universityNameAr,
        'city_en': uni.cityEn,
        'city_ar': uni.cityAr,
        'official_website': uni.officialWebsite,
        'description_en': uni.descriptionEn,
        'description_ar': uni.descriptionAr,
        'logo_path': uni.logoPath,
        'contact_email': uni.contactEmail,
        'contact_phone': uni.contactPhone,
        'university_type': uni.universityType,
        'founded_year': uni.foundedYear,
        'student_count': uni.studentCount,
        'global_ranking': uni.globalRanking,
        'local_ranking': uni.localRanking,
        'created_at': uni.createdAt,
        'updated_at': uni.updatedAt,
      };
    }).toList();
  }

  static List<Map<String, dynamic>> getMajorsAsMap() {
    return majors.map((major) {
      return {
        'major_id': major.id,
        'university_id': major.universityId,
        'faculty_name_en': major.facultyNameEn,
        'faculty_name_ar': major.facultyNameAr,
        'major_name_en': major.majorNameEn,
        'major_name_ar': major.majorNameAr,
        'degree_type': major.degreeType,
        'program_option_type': major.programOptionType,
        'program_option_type_ar': major.programOptionTypeAr,
        'duration_years': major.durationYears,
        'language_of_study': major.languageOfStudy,
        'total_hour_credits': major.totalHourCredits,
        'study_plan_link': major.studyPlanLink,
        'major_description_en': major.majorDescriptionEn,
        'major_description_ar': major.majorDescriptionAr,
        'career_opportunities_en': major.careerOpportunitiesEn,
        'career_opportunities_ar': major.careerOpportunitiesAr,
        'categories_en': major.categoriesEn,
        'categories_ar': major.categoriesAr,
        'created_at': major.createdAt,
        'updated_at': major.updatedAt,
        'cutoffs': major.cutoffs.map((cutoff) {
          return {
            'cutoff_id': cutoff.id,
            'major_id': cutoff.majorId,
            'tawjihi_stream_en': cutoff.tawjihiStreamEn,
            'tawjihi_stream_ar': cutoff.tawjihiStreamAr,
            'cutoff_average': cutoff.cutoffAverage,
            'regular_credit_hour_price': cutoff.regularCreditHourPrice,
            'first_semester_year1_tuition': cutoff.firstSemesterYear1Tuition,
            'parallel_admission_cutoff': cutoff.parallelAdmissionCutoff,
            'parallel_credit_hour_price': cutoff.parallelCreditHourPrice,
            'currency': cutoff.currency,
            'created_at': cutoff.createdAt,
            'updated_at': cutoff.updatedAt,
          };
        }).toList(),
      };
    }).toList();
  }

  /// Get list of all cities
  static List<String> getCities() {
    final cities = <String>{};
    for (var uni in universities) {
      cities.add(uni.cityEn);
    }
    return cities.toList()..sort();
  }

  /// Get list of all university types
  static List<String> getUniversityTypes() {
    final types = <String>{};
    for (var uni in universities) {
      types.add(uni.universityType);
    }
    return types.toList()..sort();
  }

  /// Get list of all degree types
  static List<String> getDegreeTypes() {
    final types = <String>{};
    for (var major in majors) {
      types.add(major.degreeType);
    }
    return types.toList()..sort();
  }

  /// Get list of all languages of study
  static List<String> getLanguagesOfStudy() {
    final languages = <String>{};
    for (var major in majors) {
      languages.add(major.languageOfStudy);
    }
    return languages.toList()..sort();
  }
}
