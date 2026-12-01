"""Read-only report of Play subscription base plans, offers and one-time products.

  python tools/play_monetization.py
Uses android/play-service-account.json (never printed). Changes nothing.
"""
import json
import sys
sys.path.insert(0, __import__('os').path.dirname(__file__))
from play_upload import session, API


def price_try(regional):
    for rc in regional or []:
        if rc.get('regionCode') == 'TR':
            p = rc.get('price', {})
            return f"{p.get('units','0')}.{int(p.get('nanos',0))//10_000_000:02d} {p.get('currencyCode')}"
    return '-'


def main():
    s = session()
    r = s.get(f'{API}/subscriptions/premium')
    print('subscription premium:', r.status_code)
    sub = r.json()
    for bp in sub.get('basePlans', []):
        kind = 'auto' if 'autoRenewingBasePlanType' in bp else 'prepaid'
        period = bp.get('autoRenewingBasePlanType', {}).get('billingPeriodDuration')
        print(f"  basePlan {bp['basePlanId']}: state={bp.get('state')} {kind} {period} TR={price_try(bp.get('regionalConfigs'))}")
        ro = s.get(f"{API}/subscriptions/premium/basePlans/{bp['basePlanId']}/offers")
        o = ro.json() if ro.content else {}
        offers = o.get('subscriptionOffers', [])
        if not offers:
            print('    (no offers)')
        for of in offers:
            print(f"    offer {of['offerId']}: state={of.get('state')}")
            print('      phases:', json.dumps(of.get('phases'), ensure_ascii=False)[:400])
            print('      targeting:', json.dumps(of.get('targeting'), ensure_ascii=False))
    r = s.get(f'{API}/oneTimeProducts/premium_lifetime')
    print('oneTimeProduct premium_lifetime:', r.status_code)
    for po in (r.json() if r.content else {}).get('purchaseOptions', []):
        tr = [c for c in po.get('regionalPricingAndAvailabilityConfigs', []) if c.get('regionCode') == 'TR']
        p = tr[0]['price'] if tr else {}
        print(f"  option {po.get('purchaseOptionId')}: state={po.get('state')} TR={p.get('units')}.{int(p.get('nanos', 0))//10_000_000:02d} {p.get('currencyCode')}")

if __name__ == '__main__':
    main()
