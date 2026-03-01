import 'package:flutter/material.dart';

class CareersTab extends StatelessWidget {
  const CareersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          JobCard(
            title: "البتراء",
            description: "المدينة الوردية وأحد عجائب الدنيا السبع.",
            color: const Color(0xFFD84315),
            icon: Icons.account_balance,
            details:
                "تُعد البتراء من أشهر المعالم السياحية في الأردن وتقع في محافظة معان. بُنيت على يد الأنباط وتتميز بواجهاتها المنحوتة في الصخور الوردية، وهي مدرجة ضمن قائمة التراث العالمي.",
            imagePath: "assets/images/petra.jpg",
          ),
          JobCard(
            title: "البحر الميت",
            description: "أخفض نقطة على سطح الأرض.",
            color: const Color(0xFF0277BD),
            icon: Icons.water,
            details:
                "يشتهر البحر الميت بملوحته العالية التي تتيح للزوار الطفو على سطحه بسهولة، كما يتميز بفوائده العلاجية ويعد وجهة سياحية صحية مهمة.",
            imagePath: "assets/images/dead sea.jpg",
          ),
          JobCard(
            title: "وادي رم",
            description: "صحراء ساحرة تُعرف بوادي القمر.",
            color: const Color(0xFF6D4C41),
            icon: Icons.landscape,
            details:
                "وادي رم منطقة صحراوية خلابة تتميز بتكويناتها الصخرية الفريدة ومناظرها الطبيعية، ويُعد مكانًا مميزًا للتخييم والمغامرات الصحراوية.",
            imagePath: "assets/images/Wadi Rum.jpg",
          ),
          JobCard(
            title: "المدرج الروماني",
            description: "معلم أثري بارز في قلب العاصمة عمان.",
            color: const Color(0xFF2E7D32),
            icon: Icons.theater_comedy,
            details:
                "يعود تاريخ المدرج الروماني إلى القرن الثاني الميلادي، ويُعتبر من أهم الآثار الرومانية في الأردن، حيث كان يستخدم لإقامة الفعاليات والعروض.",
            imagePath: "assets/images/Roman amphitheater.jpg",
          ),
          JobCard(
            title: "قلعة عمان",
            description: "موقع تاريخي يطل على مدينة عمان.",
            color: const Color(0xFF6A1B9A),
            icon: Icons.fort,
            details:
                "تقع قلعة عمان على أحد جبال العاصمة وتضم آثارًا تعود لعدة حضارات منها الرومانية والأموية، وتوفر إطلالة بانورامية رائعة على المدينة.",
            imagePath: "assets/images/amman.jpg",
          ),
        ],
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final String title;
  final String description;
  final Color color;
  final IconData icon;
  final String details;
  final String imagePath;

  const JobCard({
    super.key,
    required this.title,
    required this.description,
    required this.color,
    required this.icon,
    required this.details,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => JobDetailPage(
              title: title,
              details: details,
              color: color,
              icon: icon,
              imagePath: imagePath,
            ),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, size: 40, color: Colors.white),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class JobDetailPage extends StatelessWidget {
  final String title;
  final String details;
  final Color color;
  final IconData icon;
  final String imagePath;

  const JobDetailPage({
    super.key,
    required this.title,
    required this.details,
    required this.color,
    required this.icon,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    const double size = 200;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          backgroundColor: color,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 50, color: color),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 20),

              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Text(
                details,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}