import 'package:flutter_test/flutter_test.dart';
import 'package:refundia/data/models/quiz_question.dart';
import 'package:refundia/data/models/refund_tip.dart';
import 'package:refundia/data/models/refund_topic.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';

void main() {
  test('repository exposes topics, categories, tips, and lookups', () {
    const RefundiaRepository repo = RefundiaRepository(
      topics: <RefundTopic>[
        RefundTopic(
          id: 't-1',
          title: 'Damaged Items',
          category: 'Orders',
          summary: 'Steps for damaged items.',
          readMinutes: 3,
          keyPoints: <String>['Take photos immediately'],
          examples: [],
          redFlags: <String>['No written confirmation'],
          iconName: 'inventory',
        ),
        RefundTopic(
          id: 't-2',
          title: 'Billing Errors',
          category: 'Payments',
          summary: 'Handling duplicate charges.',
          readMinutes: 4,
          keyPoints: <String>['Check bank statement'],
          examples: [],
          redFlags: <String>['Delay past dispute window'],
          iconName: 'receipt',
        ),
      ],
      tips: <RefundTip>[
        RefundTip(
          id: 'tip-1',
          title: 'Keep receipts',
          body: 'Store digital invoices.',
          category: 'Evidence',
        ),
      ],
      quizQuestions: <QuizQuestion>[
        QuizQuestion(
          id: 'q-1',
          topicId: 't-1',
          prompt: 'First step?',
          options: <String>['Photo evidence', 'Discard box'],
          correctIndex: 0,
          explanation: 'Photos preserve condition.',
        ),
      ],
    );

    expect(repo.getTopicById('t-1')?.title, 'Damaged Items');
    expect(repo.getTopicById('missing'), isNull);
    expect(repo.getCategories(), <String>['Orders', 'Payments']);
    expect(repo.getFeaturedTip()?.id, 'tip-1');
    expect(repo.getQuestionsForTopic('t-1'), hasLength(1));
    expect(repo.getQuestionsForTopic('t-2'), isEmpty);
  });
}
