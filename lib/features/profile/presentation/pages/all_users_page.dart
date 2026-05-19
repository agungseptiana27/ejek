import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/profile.dart';
import '../bloc/profile_bloc.dart';

class AllUsersPage extends StatelessWidget {
  const AllUsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("All Users")),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        bloc: context.read<ProfileBloc>()..add(ProfileEventGetAllUsers()),
        builder: (context, state) {
          if (state is ProfileStateLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ProfileStateError) {
            return Center(child: Text(state.message));
          } else if (state is ProfileStateLoadedAllUsers) {
            List<Profile> allUsers = state.allUsers;
            return ListView.builder(
              itemCount: allUsers.length,
              itemBuilder: (context, index) {
                Profile profile = allUsers[index];
                return ListTile(
                  onTap: () {
                    context.pushNamed("detail_user", extra: profile.id);
                  },
                  title: Text(profile.fullName),
                );
              },
            );
          } else {
            // Empty
            return Center(child: Text("EMPTY USERS"));
          }
        },
      ),
    );
  }
}
