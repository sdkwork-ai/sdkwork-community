export interface CommunityMemberCreateCommand {
  userId: string;
  userName: string;
  role?: 'member' | 'admin';
}
