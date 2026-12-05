import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _numOfLikes;
  bool _isLiked = false;
  final TextEditingController _commentController = TextEditingController();
  final List<String> _comments = [];

  @override
  void initState() {
    super.initState();
    _numOfLikes = widget.numOfLikes;
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: Text(
          'Post',
          style: TextStyle(
            color: fbDarkPrimary,
            fontSize: ScreenUtil().setSp(20),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (widget.imageUrl.isNotEmpty)
                Image.asset(
                  widget.imageUrl,
                  width: double.infinity,
                  height: ScreenUtil().setHeight(280),
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil().setSp(20),
                      backgroundColor: fbLightPrimary,
                      backgroundImage: widget.profileImageUrl.isEmpty
                          ? null
                          : AssetImage(widget.profileImageUrl),
                      child: widget.profileImageUrl.isEmpty
                          ? Icon(
                              Icons.person,
                              color: Colors.white,
                              size: ScreenUtil().setSp(20),
                            )
                          : null,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.userName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: ScreenUtil().setSp(20),
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'Posted: ${widget.postContent}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: ScreenUtil().setSp(13),
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              const Divider(height: 1, thickness: 1, color: Colors.grey),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                  vertical: ScreenUtil().setHeight(8),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil().setSp(10),
                      backgroundColor: fbPrimary,
                      child: Icon(
                        Icons.thumb_up,
                        color: Colors.white,
                        size: ScreenUtil().setSp(10),
                      ),
                    ),
                    SizedBox(width: ScreenUtil().setWidth(6)),
                    Text(
                      '$_numOfLikes',
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                  vertical: ScreenUtil().setHeight(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike,
                      icon: Icon(
                        Icons.thumb_up,
                        color: _isLiked ? fbPrimary : fbDarkPrimary,
                        size: ScreenUtil().setSp(18),
                      ),
                      label: Text(
                        '$_numOfLikes',
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.mode_comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(18),
                      ),
                      label: Text(
                        'Comment',
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(18),
                      ),
                      label: Text(
                        'Share',
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final comment in _comments)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: ScreenUtil().setHeight(8),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: ScreenUtil().setSp(13),
                              backgroundImage: const AssetImage(
                                'assets/images/prettiepic.jpg',
                              ),
                            ),
                            SizedBox(width: ScreenUtil().setWidth(8)),
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.all(ScreenUtil().setSp(8)),
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(
                                    ScreenUtil().setSp(10),
                                  ),
                                ),
                                child: Text(
                                  comment,
                                  style: TextStyle(
                                    fontSize: ScreenUtil().setSp(12),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setSp(13),
                          backgroundImage: const AssetImage(
                            'assets/images/prettiepic.jpg',
                          ),
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        Expanded(
                          child: TextField(
                            controller: _commentController,
                            decoration: InputDecoration(
                              hintText: 'Write a comment...',
                              isDense: true,
                              filled: true,
                              fillColor: Colors.grey[200],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  ScreenUtil().setSp(20),
                                ),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            onSubmitted: (_) => _addComment(),
                          ),
                        ),
                        IconButton(
                          onPressed: _addComment,
                          icon: const Icon(Icons.send, color: fbPrimary),
                        ),
                      ],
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

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _numOfLikes += _isLiked ? 1 : -1;
    });
  }

  void _addComment() {
    final comment = _commentController.text.trim();
    if (comment.isEmpty) return;

    setState(() {
      _comments.add(comment);
      _commentController.clear();
    });
  }
}
