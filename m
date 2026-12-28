Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798447605;
	b=ehVrciAAqh+MqfsQ9ZFwzTwfmlMrjGl+3r7Rg0vWfessdzWaRZPi6bbpvN27WjJIja9n
	 NtuY3nuSrv/7ooqaM13ejjxb14qICQXK2xK1zdhNSaWcst+nJK+Dhh5JDfWbTm6QF+62l
	 pNPCeBk5wsdaBClsdHaGMvw5mhrxWC1znSrfU9O8KNt1ntCS35tJ1xeuwbLHpmOwld+d/
	 NJbcHvwSAbHsCuhI8xxLTz4rAwA0WVN+6T7EZ+CS+EBu9495SFecxACe5C/49oWLD3oh3
	 inMjnpC834OvCp4scazAemputwjzYA7sysCr5GgJ6wTKutl+pawT8OjQtOj7/M4tCRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447605;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zcrYLKI+LpHu4OY5qYS5kwYd0oaPUigno1taw0aID24=;
	b=gFvOdXFaP4EWwmr6eD3Qo9RI+TqYZZ5qht0iWjnyzOPdaZGQ5II6MzgaOFBNX0bEYnTx
	 C5BoggmKth1AmHU2cNIJKl1U13n8TIC4F7FB7hfgw/W+8dmrAkIkhXwgZ145wRUE/O9kP
	 2i4al7BXagMq8J1oTOdCFeJJbRWRNxJBh/nDDxj5yfO/6U4DGjdmnuzsGeaJt9KGAPFnH
	 y1Fx4YMtTw0KmzTTtED5hqVtBMqjtQmUVNMn+7x+NdCGzxF+r7jeoG48Mw8nE1W8CKJXX
	 6ixBmJoeW2VS/scHEPg1dlcJky3jl/PMq98PukQiC0hy/RWWle2stZlrJTH4ixejlWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fer.hr;
	spf=pass smtp.mailfrom=fer.hr;
	dkim=pass header.d=fer.hr header.i=@fer.hr header.a=rsa-sha256 header.s=selector1 header.b=AHFb3H3j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.99
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021099.outbound.protection.outlook.com [52.101.65.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358FF606A31F;
	Mon, 28 Dec 2026 08:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fer.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fer.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fer.hr header.i=@fer.hr header.a=rsa-sha256 header.s=selector1 header.b=AHFb3H3j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c/HbUtXYFjfNXwtiqACq26I1SvrxmLOt+yEs6g1IebRTSALzEVrJ99BBQtukxEEGIAw4cDiRHA7B476ey1hGzGzsZenIYg9dFpLpDMepZ9HWbWdZ+l5zy/UtGlkdcfTbgUw8tsyMb9xBY1RXJvDm6zvjTiYeHoOqkjQ4+dc+ePTtyR8tnA1mhwSx0OYYkQVnWYserDh/gPGTVmuxPMmAIHNYlRBu09Yw25o0tXLGW9XMj2TPoXdGsHXd5yr8uh0nyVTZ9rhlAwUvHtWYtM9MhwjAHPT+X0SEB+vGG+tCvassgwgvjwsQKNGA9PE57TFMPHH5oZ+ZuFX2rA4sOfRMUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zcrYLKI+LpHu4OY5qYS5kwYd0oaPUigno1taw0aID24=;
 b=IuKpFINdIjL45xD5tkKdmKSgBPGkb67zI0y3SETpcvuwWsa+Jlf0+PxW0NaLAr3X37J7NNxkFXi9U62jIAt/JXHGNtEv6dHbhLaewn5zfJvpzJolznvFVi41gC2GHgXosweSfPeaZ+U8ly9Ck6zZURcoenTOTvw9bg375+l4PfZQpJE5LBHMW6anunHxBc6cdU2TG5dsql9sl/lImBBrQyEOFsBUxxin1q33jham9PHaKEuA1Zy0NKGTm+3y11GoOSuQPUTB8gzsx87mKVihjmfiJ9FlYa3IDPSfGTZioyMFXim+emH0c5JQG1G13V2fueIvKjD1V6qXCyhHmVMvZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=fer.hr; dmarc=pass action=none header.from=fer.hr; dkim=pass
 header.d=fer.hr; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fer.hr; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zcrYLKI+LpHu4OY5qYS5kwYd0oaPUigno1taw0aID24=;
 b=AHFb3H3jQuInF8zfKegfzi31ZVzAuwlfqzubSJqXz8L3F+DTED7HrhcXY9ub/kTNeXjFY+/c0Q1Le+7UvmDHjvMIUokx9JpU2oK7rod22d+dq7PtpxJAE64lbtOc6QeG/yTmNI3m1LEHWyrV77vvGYEHJMyyoIZ68QkhZ4Qz3co=
Received: from AS8PR08MB6488.eurprd08.prod.outlook.com (2603:10a6:20b:33b::6)
 by DU0PR08MB9701.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 08:46:39 +0000
Received: from AS8PR08MB6488.eurprd08.prod.outlook.com
 ([fe80::94c7:59f6:d4b4:d33c]) by AS8PR08MB6488.eurprd08.prod.outlook.com
 ([fe80::94c7:59f6:d4b4:d33c%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 08:46:39 +0000
From: =?iso-8859-2?Q?Petar_Mesi=E6?= <Petar.Mesic@fer.hr>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "pkshih@realtek.com" <pkshih@realtek.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, =?iso-8859-2?Q?Petar_Mesi=E6?= <Petar.Mesic@fer.hr>
Subject: [PATCH wireless] wifi: rtw89: always sync bw/NSS to fw on RA refresh
Thread-Topic: [PATCH wireless] wifi: rtw89: always sync bw/NSS to fw on RA
 refresh
Thread-Index: AQHdlqf0s79PkZq2RE6knsI4Lh5T1g==
Date: Mon, 28 Dec 2026 08:46:38 +0000
Message-ID: <20261228084638.72670-1-petar.mesic@fer.hr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=fer.hr;
x-ms-traffictypediagnostic: AS8PR08MB6488:EE_|DU0PR08MB9701:EE_
x-ms-publictraffictype: Email
client-request-id: 0af3cb8d-bd1d-4b90-916a-996742cb1bd2
request-id: d5ffc53a-749e-49eb-d5f3-08df64bf169a
x-ms-office365-filtering-correlation-id: d5ffc53a-749e-49eb-d5f3-08df64bf169a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|19092799006|786006|376014|366016|261223233116899003|23010399003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|5023799004|11063799006|56012099006;
x-microsoft-antispam-message-info:
 QkalnY7QZgiqxbd6ON0LJkc0PLYqD+4GTj8juD00bpPC+zeQ0USzwGPPhNDq/oYrXFwOrk7yX4he20qhwOuvhCXmnhcvHIbCAbal8QE8NxngpcH26Czhfdgpx22u9IJeMYGjn/omyuTQNtIuiErAsI8a6StlfdvoKiAirTjBXKrXwAjAk5QOMssHCDhBFgzG9uGRihCyvm8RRkRrRdYdz3g65EM4diioFRqhmP4Dpsxdwqb0uk8QKUPBCpk3c6QTzu1bD75je7WPFwELtNzZwA5+qZC3X2TiCdZKaaetpNjAjfrJaTdoLHkffmwHE39F+kzin65CddV1AAymJxByliCY9ZCyAVBCKOufWRpl/3mjIfmCO4GTJp5h4OZYUMuPVZW970HjwTeuI3o1V5di5vuFowoasyK92xDBu4+u5lMLZUBt9rJhrwxP1t297nQGkUD4m+KJJtsiRjtWaeWsxq7EwSAXeY3o0WClF/O++9iAIVjm9FsOC6s3JS2nmKQ4kTdXVv+7+rHGJQbPQCozkgq9je2nRwPFXla/WEveCSimEgNzvT1vt82cvrJi8tL0qXxtM5FfkLHUhtDBOOVbEXpnJD6dodx8KZRnl7HnfK/n1UiA+ixhk2UtaQ6PEC7JiICwnyEs8AjiHyJhaUJB3ffBdBYLs3vgAqxtvsSwZa6dQ03b11rQUxqVihtWU5p/Rl2/1YGaonXH+aLfMb55/alL20m52VcGoXpxlLL65bo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(786006)(376014)(366016)(261223233116899003)(23010399003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?EBjm7WGGo0hzjCK3xVPQnd1E5RGVrIME/h3xof/2mAoPXhgeH/u+UnhSvu?=
 =?iso-8859-2?Q?J0z21glQo8I90dpiPlQdyeCDuE16jLUMnZLQqEpnR/NZQY9taNewwBq+va?=
 =?iso-8859-2?Q?pT1NY9/vC8Tzg/mNtlamJnnzteyejLDZBEGdfvrMbop+GiQNDv8s4sgu/J?=
 =?iso-8859-2?Q?2SBtOfEWAoR2mSaPnGYE5AHcJfoU5cA4KXLpgl7vgpS6J7sLw/OBo5gH37?=
 =?iso-8859-2?Q?/ACZseQVICp6dhZICJeyIL78GztV0E//DCOlosOjXoxjBwfXN4AqCMtxCK?=
 =?iso-8859-2?Q?eJtuXC9YPtR2lR3ctoB6FgMjqTUZjUUUUqknU1rvNmLk41K8lNGvTUP7it?=
 =?iso-8859-2?Q?XOLl75S7aXDxTwDWwnLxiuSNtKKSISX2eS8l4yPjtyB7Ci9UBwxnLHnsqL?=
 =?iso-8859-2?Q?l+3ETuCvK4iXbkzr89x+GIH1jxoCDbB05V9+MQjUKrdrwm6LI8+ol0MoAx?=
 =?iso-8859-2?Q?gR3mMNXr26zCQhPEJziIw6tjd1rXB3muEEd0JJKtB8+YbG2NrmXS3e4VHo?=
 =?iso-8859-2?Q?YRk7eHjeMmrb/SJRpNsI7NqnBOUZ8AMkMbQAcV73WnCSlJ/zk1FrcTltM1?=
 =?iso-8859-2?Q?iQ7sgzcMJsgt+5+BEGI5OtHlNEUOieTvP3kMy55QAChfIlwdoTHlkwIhk2?=
 =?iso-8859-2?Q?/QfbjC3O9XMUu0cnwm+ggRt1mQKrf2tHHpd4cUJgnG1YxKa1ifWMNJMTOE?=
 =?iso-8859-2?Q?ntLaK6gZfCb1LztUxQ7hfiLDCuyZeS4neijwbMUuzw/AtCsDiMUWwGiTcF?=
 =?iso-8859-2?Q?vHWVCRO0bwLXSE+bFFU+UC7ung99uC6DW6wEVe1nIR+829FZpOhc55ttQ6?=
 =?iso-8859-2?Q?1M0Di8XFYGGtQg+TOBbblwu90C4GbjIIlzZC//c0L6yzwRQYCUZWinb/SY?=
 =?iso-8859-2?Q?CnYt/nN+a+UriTLlqnryQybPHEBbFclM+cyjN2WbRdDZf8o8bf5lwl3xrC?=
 =?iso-8859-2?Q?XAZ+L+bGzc62Srt3YYCDEllVOmK1Nta1HwawojXiSt+8GpdIzVDv543OIq?=
 =?iso-8859-2?Q?stoMTVDS4XivGopHUAf0d18CLgLHnkJjc7ZSt2k0wOF1Gb9giSu9c+0XXu?=
 =?iso-8859-2?Q?ROPZcVSgEdxRvPgMnipFPOt9D/4VJfduAjsK+UJKZCKdGX0JYHZwj4ojmR?=
 =?iso-8859-2?Q?LPb1d9csdH8IDwcfkixmLVix9Cp28dikEe/22EjESFOxcka7mx3biOEBYO?=
 =?iso-8859-2?Q?AuG8Ownlp7YLFoRAwHIpEoV3Bv1hjawH0CdLOXW+1g4PvLvS2tPwCb6DfL?=
 =?iso-8859-2?Q?Ezzr2xKZ0poGlh0oNE6tkJsGZDmg27kgkJ224Ahtg578gkHPoS1lu2C+0S?=
 =?iso-8859-2?Q?LZVpQVOsdexCUWcyRXLvY0BywR4DvxQPzXE0qB6jQ05A5m0mTI5ejYGfRO?=
 =?iso-8859-2?Q?Fa+/o+Fv4pUukNLyL5cDhivRZH2p9/BCrRlghGTjkfhLl9Onl1blOHLJQS?=
 =?iso-8859-2?Q?TiQTqX9ht1WqkWfgl6Ldefn89MBnOA9TZ0NEjGKmSEMiXR7fkzFLfwbpZU?=
 =?iso-8859-2?Q?btKzsLyaxVcYfZaASlfQoE/jXs55nSpR3emQQTnOxkbNlcK3Gh/laLn1Pm?=
 =?iso-8859-2?Q?1CJDLowq+kuWeKs/bXa+3sKUGqSwPlG33cuDS5ckmTrps8tQTmlzo97icU?=
 =?iso-8859-2?Q?qsfNbpvmjhSvQosmobN66gA6pGezZtIS5BDXauFGg9nDgFNTdSKAM6hAZx?=
 =?iso-8859-2?Q?iBLul6Gnv8JmFNFJk5t+wQsVsuy1/VYy/pH3UiIg6s22N64vegBDS2o8Pk?=
 =?iso-8859-2?Q?u1f0JGjXcshl1IXmRCWr1Wb7BZa1m4599Yc6YLORtba85Q?=
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: fer.hr
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR08MB6488.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5ffc53a-749e-49eb-d5f3-08df64bf169a
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 08:46:39.0093
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca71eddc-cc7b-4e5b-95bd-55b658e696be
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: foUHCFcV2llYn24rzTfasqNlZjnVtfawX5EVBzh+wBNN/Vu9+7aT4hJvIN009L8N
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9701

The periodic rate-adaptation refresh, rtw89_phy_ra_update() as called
from rtw89_core_track(), passes IEEE80211_RC_SUPP_RATES_CHANGED only.
That sets ra->upd_mask but not ra->upd_bw_nss_mask, so every tick hands
ra->bw_cap to the firmware without telling it to apply the value.

Propagating bw_cap to the firmware therefore relies solely on mac80211
sending IEEE80211_RC_BW_CHANGED at least once.  If the link station's
bandwidth is finalised after the initial sta_rc_update() -- as observed
on RTL8922AE, where the AP's HE 160 MHz operation is parsed late -- the
firmware keeps the 20 MHz bw_cap received at association and nothing
ever corrects it.

The resulting link receives at the full channel width but transmits at
20 MHz:

  [Chanctx] band 1, ch 50, bw 3              (160 MHz chanctx)
  ra update: macid =3D 0, bw =3D 3, nss =3D 1      (driver value is correct=
)
  TX rate: HE-MCS 2, NSS 2, 20 MHz =3D 51.6 Mbit/s, constant across
           RSSI -37..-75 dBm, idle and under 12 MB of sustained
           upload, tx retries 0, tx failed 0
  RX rate: 160 MHz, MCS 0..8, 68..1633 Mbit/s
  iperf3 upstream 29.3 Mbit/s vs 138 Mbit/s downstream

With the firmware told to apply bw/NSS on each refresh, the same link
reports HE-MCS 6, NSS 2, 160 MHz =3D 1297.1 Mbit/s, expected throughput
1049 Mbit/s instead of a frozen 44.31 Mbit/s, and iperf3 upstream rises
to 201 Mbit/s.

Cc: stable@vger.kernel.org
Fixes: 9d9a9edcf8ed ("rtw89: add ieee80211::sta_rc_update ops")
Signed-off-by: Petar Mesic <petar.mesic@fer.hr>
---
 drivers/net/wireless/realtek/rtw89/phy.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wireles=
s/realtek/rtw89/phy.c
index 9d13d3177e40..26aea6109425 100644
--- a/drivers/net/wireless/realtek/rtw89/phy.c
+++ b/drivers/net/wireless/realtek/rtw89/phy.c
@@ -545,8 +545,15 @@ void rtw89_phy_ra_update_sta_link(struct rtw89_dev *rt=
wdev,
=20
 	if (changed & IEEE80211_RC_SUPP_RATES_CHANGED)
 		ra->upd_mask =3D 1;
-	if (changed & (IEEE80211_RC_BW_CHANGED | IEEE80211_RC_NSS_CHANGED))
-		ra->upd_bw_nss_mask =3D 1;
+	/* Always keep the firmware's view of bw/NSS in sync.  The periodic
+	 * RA refresh (rtw89_phy_ra_update() from rtw89_core_track()) only
+	 * passes IEEE80211_RC_SUPP_RATES_CHANGED, so if the station's
+	 * bandwidth is finalised after the initial sta_rc_update(),
+	 * upd_bw_nss_mask is never set and the firmware keeps the bw_cap
+	 * taken at association.  On 8922A that pins TX to 20 MHz on a
+	 * 160 MHz channel while RX uses the full width.
+	 */
+	ra->upd_bw_nss_mask =3D 1;
=20
 	rtw89_debug(rtwdev, RTW89_DBG_RA,
 		    "ra update: macid =3D %d, bw =3D %d, nss =3D %d, gi =3D %d %d",
--=20
2.98.0
