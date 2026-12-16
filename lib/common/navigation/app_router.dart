import 'package:go_router/go_router.dart';

import '../../features/publication/presentation/view/publication_list_screen.dart';
import '../../features/publication/presentation/view/publication_detail_screen.dart';

GoRouter createRouter() {
  GoRouter.optionURLReflectsImperativeAPIs = true;
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const PublicationListScreen(),
        routes: [
          GoRoute(
            path: 'publication/:id',
            builder: (context, state) =>
                PublicationDetailScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),
    ],
  );
}
