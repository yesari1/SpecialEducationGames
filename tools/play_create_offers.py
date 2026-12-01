"""Creates the two 2.0.61 offers on premium/yearly as DRAFT (never activates them).

  python tools/play_create_offers.py
Activation stays with Yunus in Play Console.
"""
import json
import sys
sys.path.insert(0, __import__('os').path.dirname(__file__))
from play_upload import session, API

BASE = f'{API}/subscriptions/premium/basePlans/yearly/offers'


def offer(regions, offer_id, phase_cfg, other_cfg, duration, targeting):
    body = {
        'packageName': 'com.YeS.OzelEgitimOyunlari',
        'productId': 'premium',
        'basePlanId': 'yearly',
        'offerId': offer_id,
        'regionalConfigs': [{'regionCode': r, 'newSubscriberAvailability': True} for r in regions],
        'otherRegionsConfig': {'otherRegionsNewSubscriberAvailability': True},
        'phases': [{
            'recurrenceCount': 1,
            'duration': duration,
            'regionalConfigs': [dict(regionCode=r, **phase_cfg) for r in regions],
            'otherRegionsConfig': other_cfg,
        }],
    }
    if targeting:
        body['targeting'] = targeting
    return body


def main():
    s = session()
    sub = s.get(f'{API}/subscriptions/premium').json()
    yearly = next(b for b in sub['basePlans'] if b['basePlanId'] == 'yearly')
    regions = [c['regionCode'] for c in yearly['regionalConfigs']]
    wanted = [
        offer(regions, 'trial-7d', {'free': {}}, {'free': {}}, 'P7D',
              {'acquisitionRule': {'scope': {'thisSubscription': {}}}}),
        offer(regions, 'yearly-indirim', {'relativeDiscount': 0.4}, {'relativeDiscount': 0.4}, 'P1Y', None),
    ]
    for body in wanted:
        r = s.post(BASE, params={'offerId': body['offerId'], 'regionsVersion.version': '2026/01'}, json=body)
        print(body['offerId'], r.status_code)
        if r.ok:
            j = r.json()
            print('  state:', j.get('state'), 'phases:', json.dumps(j['phases'][0]['otherRegionsConfig']), j['phases'][0]['duration'])
        else:
            print('  ', r.text[:600])


if __name__ == '__main__':
    main()
