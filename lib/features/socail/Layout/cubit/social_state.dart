part of 'social_cubit.dart';

@immutable
abstract class SocialState {}

class SocialInitial extends SocialState {}
class ChangeHomeNavIndexState extends SocialState {}
class ImagePickedSuccessState extends SocialState {}
class ImagePickedErrorState extends SocialState {}
class RemovePostImageState extends SocialState {}
class AppChangeBottomSheetState extends SocialState {}


class CreatePostLoadingStates extends SocialState {}

class CreatePostSuccessStates extends SocialState {}

class CreatePostErrorStates extends SocialState {
  final String error;
  CreatePostErrorStates(this.error);
}

class GetPostsLoadingHomePageStates extends SocialState {}

class GetPostsSuccessHomePageStates extends SocialState {}

class GetPostsErrorHomePageStates extends SocialState {
  final String error;
  GetPostsErrorHomePageStates(this.error);
}
//comment
class InitialCommentPageStates extends SocialState{}
class CommentLoadingState extends SocialState{}
class CommentSuccessState extends SocialState{}
class CommentErrorState extends SocialState{}
class SuccessGetComment extends SocialState{}
class GetUserLoadingHomePageStates extends SocialState{}
class GetUserSuccessHomePageStates extends SocialState{}
class GetUserErrorHomePageStates extends SocialState{}



class ShowAnswerLoadingState extends SocialState{}
class ShowAnswerErrorState extends SocialState{}
class ShowAnswerSuccessState extends SocialState{}
class DeleteLoadingPostState extends SocialState{}
class DeletePostState extends SocialState{}
class PinPostState extends SocialState{}

class LikePostsSuccessHomePageStates extends SocialState{}
class LikePostsErrorHomePageStates extends SocialState{}



