import 'package:flutter/material.dart';
import '../../app/theme/tokens.dart';
import '../../app/ui/components.dart';
import '../../app/ui/google_sign_in_button.dart';
import '../../app/ui/page_navigation.dart';
import '../../core/auth/family_account_deletion_coordinator.dart';
import '../../core/auth/family_auth.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/scoped_localizations.dart';

/// Place only inside the parent-gated family route. The controller independently
/// checks authorization again when any account action is requested.
class FamilyAccountCard extends StatefulWidget {
  final FamilyAuth auth;
  final bool turkish;
  final bool reducedMotion;

  /// Show every part at once (upright, scrolling page) instead of paging.
  final bool flat;

  /// Deletes the account and its cloud data (Google Play account-deletion
  /// requirement). Null hides the action.
  final FamilyAccountDeletionCoordinator? deletion;
  const FamilyAccountCard({
    super.key,
    required this.auth,
    required this.turkish,
    this.reducedMotion = false,
    this.flat = false,
    this.deletion,
  });

  @override
  State<FamilyAccountCard> createState() => _FamilyAccountCardState();
}

class _FamilyAccountCardState extends State<FamilyAccountCard> {
  final PageController _pages = PageController();
  int _page = 0;

  String _issue(FamilyAuthIssue issue, AppLocalizations l10n) =>
      switch (issue) {
        FamilyAuthIssue.cancelled => l10n.familyAccountCancelled,
        FamilyAuthIssue.offline => l10n.familyAccountOffline,
        FamilyAuthIssue.configuration => l10n.familyAccountConfiguration,
        FamilyAuthIssue.timeout => l10n.familyAccountTimeout,
        FamilyAuthIssue.unavailable => l10n.familyAccountUnavailable,
        FamilyAuthIssue.wrongPassword => l10n.signInWrongPassword,
      };

  void _keepCurrentPageInRange(int pageCount) {
    final targetPage = _page.clamp(0, pageCount - 1);
    if (targetPage == _page) return;
    _page = targetPage;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _pages.hasClients) _pages.jumpToPage(targetPage);
    });
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  /// Signs in and stays on this page with a notice (no jump to the
  /// child's home).
  Future<void> _signIn(Future<void> Function() signIn) async {
    await signIn();
    if (!mounted || widget.auth.account == null) return;
    final l10n = scopedLocalizations(context, widget.turkish ? 'tr' : 'en');
    showNotice(context, l10n.familyAccountSignInDone);
  }

  Future<void> _delete(AppLocalizations l10n) async {
    final deletion = widget.deletion;
    if (deletion == null || deletion.busy) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.familyAccountDeleteTitle),
        content: Text(l10n.familyAccountDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.familyAccountDeleteCancel),
          ),
          TextButton(
            key: const ValueKey('family-account-delete-confirm'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              l10n.familyAccountDeleteConfirm,
              style: const TextStyle(color: Color(0xFFB3261E)),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final result = await deletion.delete(confirmed: true);
    final done = result.outcome == FamilyAccountDeletionOutcome.completed;
    // Firebase has already removed the user; also end the Google session.
    if (done) await widget.auth.signOut();
    if (!mounted) return;
    showNotice(
      context,
      done ? l10n.familyAccountDeleted : l10n.familyAccountDeleteFailed,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = scopedLocalizations(context, widget.turkish ? 'tr' : 'en');
    return ListenableBuilder(
      listenable: widget.auth,
      builder: (context, _) {
        final pages = <Widget>[
          _pageContent([
            Text(
              l10n.familyAccountTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (widget.auth.account != null) ...[
              const SizedBox(height: 8),
              Text(switch (widget.auth.account!.provider) {
                'apple.com' => l10n.familyAccountSignedInApple,
                'password' => l10n.familyAccountSignedInEmail,
                _ => l10n.familyAccountSignedIn,
              }),
            ],
          ]),
          _pageContent([
            if (widget.auth.account?.email != null)
              Text(widget.auth.account!.email!),
            Text(l10n.familyAccountLocalProgress),
          ]),
          if (widget.auth.issue case final issue?)
            _pageContent([
              Text(_issue(issue, l10n), semanticsLabel: _issue(issue, l10n)),
            ]),
          _pageContent([
            if (widget.auth.busy)
              const LinearProgressIndicator()
            else if (widget.auth.account == null) ...[
              // Same width and shape as on the sign-in page; iOS: Apple
              // first (App Store 4.8).
              if (widget.auth.appleAvailable) ...[
                SizedBox(
                  width: double.infinity,
                  child: AppleSignInButton(
                    key: const ValueKey('family-account-apple'),
                    label: l10n.appleSignIn,
                    onPressed: () => _signIn(widget.auth.signInWithApple),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              SizedBox(
                width: double.infinity,
                child: GoogleSignInButton(
                  key: const ValueKey('family-account-google'),
                  label: l10n.familyAccountSignIn,
                  onPressed: () => _signIn(widget.auth.signIn),
                ),
              ),
            ] else
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton.icon(
                  key: const ValueKey('family-account-sign-out'),
                  onPressed: widget.auth.signOut,
                  icon: const Icon(Icons.logout_rounded),
                  label: Text(l10n.familyAccountSignOut),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1F1F1F),
                    side: const BorderSide(color: Color(0xFF747775)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(SegRadius.pill),
                    ),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),
          ]),
          if (widget.auth.account != null && widget.deletion != null)
            _pageContent([
              TextButton.icon(
                key: const ValueKey('family-account-delete'),
                onPressed: widget.auth.busy ? null : () => _delete(l10n),
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(l10n.familyAccountDelete),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFB3261E),
                ),
              ),
            ]),
        ];
        if (widget.flat) {
          return SegCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final page in pages) ...[page, const SizedBox(height: 12)],
              ],
            ),
          );
        }
        _keepCurrentPageInRange(pages.length);
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pages,
                    itemCount: pages.length,
                    onPageChanged: (index) => setState(() => _page = index),
                    itemBuilder: (context, index) => pages[index],
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      tooltip: MaterialLocalizations.of(
                        context,
                      ).previousPageTooltip,
                      onPressed: _page == 0
                          ? null
                          : () => navigatePage(
                              context: context,
                              controller: _pages,
                              page: _page - 1,
                              reducedMotion: widget.reducedMotion,
                              duration: const Duration(milliseconds: 180),
                              curve: Curves.easeOut,
                            ),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    Expanded(
                      child: Center(
                        child: Text('${_page + 1} / ${pages.length}'),
                      ),
                    ),
                    IconButton(
                      tooltip: MaterialLocalizations.of(
                        context,
                      ).nextPageTooltip,
                      onPressed: _page == pages.length - 1
                          ? null
                          : () => navigatePage(
                              context: context,
                              controller: _pages,
                              page: _page + 1,
                              reducedMotion: widget.reducedMotion,
                              duration: const Duration(milliseconds: 180),
                              curve: Curves.easeOut,
                            ),
                      icon: const Icon(Icons.arrow_forward_rounded),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _pageContent(List<Widget> children) => Align(
    alignment: Alignment.topLeft,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    ),
  );
}
