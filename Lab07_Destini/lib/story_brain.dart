import 'story.dart';

class StoryBrain {
  int _index = 0;
  static const _storyData = [
    Story(
      'Xe của bạn hỏng trên đường núi lúc trời tối. Một người lạ dừng xe và đề nghị giúp đỡ.',
      'Đi nhờ xe',
      2,
      'Ở lại gọi cứu hộ',
      1,
    ),
    Story(
      'Điện thoại chỉ còn một vạch sóng. Bạn thấy ánh đèn từ căn nhà phía xa.',
      'Đi đến căn nhà',
      3,
      'Chờ bên xe',
      4,
    ),
    Story(
      'Người lái xe hỏi bạn muốn đến thị trấn hay ghé trạm kiểm lâm gần đây.',
      'Đến thị trấn',
      5,
      'Ghé trạm kiểm lâm',
      3,
    ),
    Story(
      'Bạn gặp nhân viên kiểm lâm. Họ gọi cứu hộ và mời bạn nghỉ trong lúc chờ. Bạn đã an toàn.',
      'Bắt đầu lại',
      0,
    ),
    Story(
      'Bạn bật đèn cảnh báo và chờ ở vị trí an toàn. Đội cứu hộ tìm thấy bạn trước khi trời mưa.',
      'Bắt đầu lại',
      0,
    ),
    Story(
      'Bạn đến thị trấn, tìm được gara và quay lại sửa xe vào sáng hôm sau. Chuyến đi tiếp tục!',
      'Bắt đầu lại',
      0,
    ),
  ];
  Story get current => _storyData[_index];
  void choose(int choice) {
    _index = choice == 1 ? current.nextStory1 : current.nextStory2;
  }
}
