import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_error.dart';
import '../../../../core/utils/open_link.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/promotion.dart';
import '../../data/venue_repository.dart';
import '../providers/venue_providers.dart';

/// Opens the payment page. A provider only so tests can see what was opened without leaving the app.
final paymentPageOpenerProvider = Provider<Future<void> Function(BuildContext, Uri)>((ref) => openLink);

/// How often the app asks the server whether the payment has ended while the owner is paying.
const paymentCheckEvery = Duration(seconds: 3);

/// Gives up asking after this many times (about five minutes); the owner can still tap "Check".
const _maxChecks = 100;

String formatDate(DateTime day) => '${day.day.toString().padLeft(2, '0')}.${day.month.toString().padLeft(2, '0')}.${day.year}';

String formatPrice(double price) => price.toStringAsFixed(price == price.roundToDouble() ? 0 : 2);

/// The owner pays to have the restaurant among the picks at the top of the app. The card is typed on the payment provider's own
/// page, which opens in the browser; this screen then waits for the answer and shows it.
class PromoteScreen extends ConsumerStatefulWidget {
  const PromoteScreen({super.key});

  @override
  ConsumerState<PromoteScreen> createState() => _PromoteScreenState();
}

class _PromoteScreenState extends ConsumerState<PromoteScreen> with WidgetsBindingObserver {
  String? _selectedPackage;
  bool _starting = false;
  String? _startError;

  /// The payment whose result is awaited (the owner is on the payment page).
  String? _waitingFor;
  PaymentState? _result;
  DateTime? _paidUntil;
  Timer? _timer;
  int _checks = 0;
  bool _asking = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from the payment page: ask at once instead of waiting for the next round.
    if (state == AppLifecycleState.resumed && _waitingFor != null) unawaited(_check());
  }

  Future<void> _pay() async {
    final packageId = _selectedPackage;
    if (packageId == null || _starting) return;

    setState(() {
      _starting = true;
      _startError = null;
      _result = null;
    });

    final language = Localizations.localeOf(context).languageCode;
    final opener = ref.read(paymentPageOpenerProvider);
    final l10n = AppLocalizations.of(context);

    try {
      final started = await ref.read(venueRepositoryProvider).startPayment(packageId: packageId, language: language);
      if (!mounted) return;

      setState(() {
        _waitingFor = started.paymentId;
        _checks = 0;
      });
      _timer?.cancel();
      _timer = Timer.periodic(paymentCheckEvery, (_) => unawaited(_check()));
      await opener(context, Uri.parse(started.url));
    } catch (error) {
      if (mounted) setState(() => _startError = apiErrorMessage(error, l10n));
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  Future<void> _check() async {
    final id = _waitingFor;
    if (id == null || _asking) return;

    _asking = true;
    try {
      _checks++;
      final payment = await ref.read(venueRepositoryProvider).getPayment(id);
      if (!mounted || _waitingFor != id) return;

      if (payment.state != PaymentState.pending) {
        _timer?.cancel();
        ref.invalidate(venuePromotionProvider);
        setState(() {
          _waitingFor = null;
          _result = payment.state;
          _paidUntil = payment.featuredUntil;
        });
      } else if (_checks >= _maxChecks) {
        _timer?.cancel();
      }
    } catch (_) {
      // A hiccup in the connection: the next round asks again.
    } finally {
      _asking = false;
    }
  }

  void _giveUpWaiting() {
    _timer?.cancel();
    setState(() => _waitingFor = null);
    ref.invalidate(venuePromotionProvider);
  }

  String _statusText(AppLocalizations l10n, PaymentState state) => switch (state) {
        PaymentState.paid => l10n.promoteStatusPaid,
        PaymentState.pending => l10n.promoteStatusPending,
        PaymentState.failed => l10n.promoteStatusFailed,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final promotion = ref.watch(venuePromotionProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.promoteTitle)),
      body: promotion.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(message: apiErrorMessage(error, l10n), onRetry: () => ref.invalidate(venuePromotionProvider)),
        data: (data) => RefreshIndicator(
          onRefresh: () => ref.refresh(venuePromotionProvider.future),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  key: const Key('promoteStatus'),
                  contentPadding: const EdgeInsets.all(16),
                  leading: Icon(data.isFeatured ? Icons.star_rounded : Icons.star_outline_rounded, size: 32, color: theme.colorScheme.primary),
                  title: Text(
                    data.isFeatured && data.featuredUntil != null ? l10n.promoteFeaturedUntil(formatDate(data.featuredUntil!)) : l10n.promoteNotFeatured,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              if (_result == PaymentState.paid)
                _Notice(
                  key: const Key('promotePaid'),
                  icon: Icons.check_circle_rounded,
                  text: l10n.promotePaid(_paidUntil == null ? '' : formatDate(_paidUntil!)),
                  color: theme.colorScheme.primaryContainer,
                  onColor: theme.colorScheme.onPrimaryContainer,
                ),
              if (_result == PaymentState.failed)
                _Notice(
                  key: const Key('promoteFailed'),
                  icon: Icons.error_outline_rounded,
                  text: l10n.promoteFailed,
                  color: theme.colorScheme.errorContainer,
                  onColor: theme.colorScheme.onErrorContainer,
                ),
              const SizedBox(height: 8),
              if (_waitingFor != null)
                Card(
                  key: const Key('promoteWaiting'),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 3)),
                        const SizedBox(height: 12),
                        Text(l10n.promoteWaiting, textAlign: TextAlign.center, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(l10n.promoteWaitingHint, textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: OutlinedButton(key: const Key('promoteCancel'), onPressed: _giveUpWaiting, child: Text(l10n.promoteStartOver))),
                            const SizedBox(width: 12),
                            Expanded(child: FilledButton(key: const Key('promoteCheck'), onPressed: _check, child: Text(l10n.promoteCheck))),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                Text(l10n.promoteIntro, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                if (!data.paymentsAvailable)
                  _Notice(
                    key: const Key('promoteUnavailable'),
                    icon: Icons.info_outline_rounded,
                    text: l10n.promoteUnavailable,
                    color: theme.colorScheme.secondaryContainer,
                    onColor: theme.colorScheme.onSecondaryContainer,
                  )
                else if (data.packages.isEmpty)
                  Padding(padding: const EdgeInsets.all(16), child: Text(l10n.promoteNoPackages, key: const Key('promoteNoPackages'), textAlign: TextAlign.center))
                else ...[
                  Text(l10n.promoteChoose, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  for (final package in data.packages)
                    Card(
                      key: Key('package-${package.id}'),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: _selectedPackage == package.id ? theme.colorScheme.primary : Colors.transparent, width: 2),
                      ),
                      child: ListTile(
                        onTap: () => setState(() => _selectedPackage = package.id),
                        leading: Icon(_selectedPackage == package.id ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: theme.colorScheme.primary),
                        title: Text(l10n.promotePackageDays(package.days), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                        trailing: Text(l10n.promotePrice(formatPrice(package.price)), style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w900)),
                      ),
                    ),
                  const SizedBox(height: 12),
                  if (_startError != null) Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(_startError!, key: const Key('promoteStartError'), style: TextStyle(color: theme.colorScheme.error))),
                  FilledButton.icon(
                    key: const Key('payButton'),
                    onPressed: _selectedPackage == null || _starting ? null : _pay,
                    icon: _starting ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.credit_card_rounded),
                    label: Text(l10n.promotePay),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.lock_outline_rounded, size: 16, color: theme.colorScheme.onSurfaceVariant),
                      const SizedBox(width: 6),
                      Expanded(child: Text(l10n.promoteSecureNote, key: const Key('promoteSecureNote'), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant))),
                    ],
                  ),
                ],
              ],
              if (data.payments.isNotEmpty) ...[
                const SizedBox(height: 24),
                Text(l10n.promoteHistory, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                for (final payment in data.payments)
                  Card(
                    key: Key('payment-${payment.id}'),
                    child: ListTile(
                      title: Text('${l10n.promotePackageDays(payment.days)} · ${l10n.promotePrice(formatPrice(payment.amount))}'),
                      subtitle: Text('${_statusText(l10n, payment.state)} · ${formatDate(payment.createdAt.toLocal())}'),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.text, required this.color, required this.onColor, super.key});

  final IconData icon;
  final String text;
  final Color color;
  final Color onColor;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Icon(icon, color: onColor),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: TextStyle(color: onColor, fontWeight: FontWeight.w600))),
          ],
        ),
      );
}
