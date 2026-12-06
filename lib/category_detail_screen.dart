import 'package:flutter/material.dart';

enum JobCategoryId { cafe, convenience, restaurant, event, cinema, pcRoom }

enum SectionType { term, workflow, tip }

class GuideArticle {
  final String id;
  final JobCategoryId categoryId;
  final SectionType sectionType;
  final String title;
  final String summary;

  const GuideArticle({
    required this.id,
    required this.categoryId,
    required this.sectionType,
    required this.title,
    required this.summary,
  });
}

const List<GuideArticle> kCafeSeedArticles = [
  GuideArticle(
    id: 'cafe_term_001',
    categoryId: JobCategoryId.cafe,
    sectionType: SectionType.term,
    title: '아아',
    summary: '아이스 아메리카노의 줄임말',
  ),
  GuideArticle(
    id: 'cafe_term_002',
    categoryId: JobCategoryId.cafe,
    sectionType: SectionType.term,
    title: '린싱',
    summary: '추출 전 포터필터와 잔을 뜨거운 물로 헹구는 작업',
  ),
  GuideArticle(
    id: 'cafe_workflow_001',
    categoryId: JobCategoryId.cafe,
    sectionType: SectionType.workflow,
    title: '오픈 → 피크타임 응대 → 재고 보충 → 마감',
    summary: '시간대별 카페 표준 업무 프로세스',
  ),
  GuideArticle(
    id: 'cafe_tip_001',
    categoryId: JobCategoryId.cafe,
    sectionType: SectionType.tip,
    title: '샷 추출 시간 체크',
    summary: '25~30초 기준으로 맛의 일관성 유지',
  ),
];

class CategoryDetailScreen extends StatefulWidget {
  const CategoryDetailScreen({super.key});

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  SectionType _selectedSection = SectionType.term;

  @override
  Widget build(BuildContext context) {
    final filteredArticles = kCafeSeedArticles
        .where((article) =>
            article.categoryId == JobCategoryId.cafe &&
            article.sectionType == _selectedSection)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('카페 직무 가이드')),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTabButton('기초 용어', SectionType.term),
              _buildTabButton('업무 흐름', SectionType.workflow),
              _buildTabButton('실전 팁', SectionType.tip),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredArticles.length,
              itemBuilder: (context, index) {
                final item = filteredArticles[index];
                return ListTile(
                  title: Text(item.title),
                  subtitle: Text(item.summary),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String label, SectionType type) {
    final isSelected = _selectedSection == type;
    return TextButton(
      onPressed: () {
        setState(() {
          _selectedSection = type;
        });
      },
      child: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}