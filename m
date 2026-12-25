Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798225344;
	b=njjIwfQ6/Uh4O4RvGkpjKwO9neWT4SGGk3lkmwn171RJtfIBcCXjIHy0niKquBGe47Vc
	 MFcmSU6vTGk1cAc+kEr/CxODJbaeq+hXnORLpeIN96qTF8Dq3uiRsvjaX12mXH12dAl11
	 D339gkmxJlVM7jf18lESQGpjCOyyxZBCnudDeobyYOPxOC63mZlqX/PsBTPkLbA8XWLqu
	 jas57jqx7/3XR8dKlim9FwNkpNnkjdS/tprNbpPh+45SO4IdnYm42dSJg4Igho4VTUuh1
	 i7xkV+oSa6x+21fsuPTgOuS0YtSTJ1PXlUgmCsXm+XtqVP7DKIcH79tfi5UWLIx7oLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225344;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=k2sOzndAxdFqotHVChZDYyFpC2v94hJbQG7i7kkOVnM=;
	b=10yBLVSmxNqRlHed9tOVM0a+DU6FiNpNJRUOgTQ63F3prpFnMdTbpcADYJ2rq54QOkIs
	 nwKq9RBR0Eo7KbD5+iXGQrzmHezookz4xY3DOUphfC/MAN4IHdUT3gy4GLGIP5adVzn6L
	 OW1Du6xZ+VnkoaW7Sph7Jcz7x6mKpWkKo7eDTw7jsUjh1B3pYi6DyAW0TYWZtulxrN+nw
	 +FVQwNp+ZMyME2gyirk2dicjFwGWtqNN+JI0/QM+zUgHmqc2HydgDyzOSaM3wWfw9CtBT
	 F27Aowuw0g6WG1jjUx8fByAouml9ioY/OiJdGqDA6Y6rHyixAL5qYq0PBZ73LfeBlkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=R6zhG3HV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.61
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0061.outbound.protection.office365.us [23.103.208.61])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047E8606A31F;
	Fri, 25 Dec 2026 19:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=R6zhG3HV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=AnWUIoA47BEkEcIr2IlEL+8+QASxeOi1A5ztO5ZuRDo9FJcCFYoiDKC3CI3B0x0AGxgA+SCE5XpFlAhNOVSav9Q+CgFOfbcGsa4RMC5kGvnL7ObYKj4a/Ota7tstvn0ZHUkW6/3vVvjiEeufkGVSNsd3ZaQfM0+EK8MhnAPLQFgc4dLxTaTHvZYy7+NSlRofeul81/1PWFamcXpl4avQwhc0P8d1gIjxTFrBAh0faihlCTVclH/AG55oYXzkWIQwQPzVgLUpIbW7n/MSIsMu0jTyqt699iIJHOJG7dILKnG2p7ZuVz9XogjuSGH1PLM9PY/NKgM6xIo852mbZQ56TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k2sOzndAxdFqotHVChZDYyFpC2v94hJbQG7i7kkOVnM=;
 b=poxyull1nCI/WbcyklQO/lc5hIisgJPWlvJGcQJlRQlx9lsQ6BVniBNtwoH+KonjkTdMXRWpU2uZd+/EOAaNZvruR9LEr2AfP5GZIoPVd/DqK2zDj2mgEZS65Oe11jxrmsFXVLlVo03EaY1Ab22fIiDbmt7MBOow7aWSGXwGvMEbAkgVDRWkleMa5Jx4TbTRV6QEREsUoW2cdz1d5oGBW33WC9jWGeWnVaPDmNd7yhIGqmy0qiWRr7YowtguR34fCXb/lFrDGOjWo7F6VmGNYauKWQegqSFubBYgW57IlNJ61zQ6baCAWYiNXwhumYXyPjSB7gga2Oce6SJ6kDAfTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k2sOzndAxdFqotHVChZDYyFpC2v94hJbQG7i7kkOVnM=;
 b=R6zhG3HV7pL0hN/S25IehroV6CvOGDH5EE1GTY/Jn1/2bOy05dKOEXe+lD9773v3KmikojoKN8s+diSpqjbFUmI7zHow0dY1hsq1ka/GOpZKBeNU2bq1F3BOsvZnc6FVoDFCHWZaH3i2K8QTUmCJvuERclVAa8fRVVu49/CjWIrEyovfVboCG1bkc8NeDiC29uYIhxF8WmfTzalK3/bbOI9OK9vuIQO0TgRO75WUghlOR2G+uHiC5DnbBaTwIs3GzIFMNUWHzTRKR+SbjRwEHC0Z1/Ffyt9J5kg+cn0b8fP1eTMjo7PhvR9oCIaihWD6cdPXZm1qo8R4q3/TZu8LXg==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by BN8P110MB2516.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:4c0::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 19:02:10 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 19:02:10 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>
CC: "kbusch@kernel.org" <kbusch@kernel.org>, "hch@lst.de" <hch@lst.de>,
	"sagi@grimberg.me" <sagi@grimberg.me>, "hare@kernel.org" <hare@kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] nvme-auth: validate controller DH public value length and
 range
Thread-Topic: [PATCH] nvme-auth: validate controller DH public value length
 and range
Thread-Index: Ad2Uob+L2/D5QCQATlGWsqXsq4izEw==
Date: Fri, 25 Dec 2026 19:02:09 +0000
Message-ID:
 <PH1P110MB13636450853444008437E9C8DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|BN8P110MB2516:EE_
x-ms-office365-filtering-correlation-id: b1fa72bc-a952-4863-6933-08df62b993f9
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|41320700013|366016|23010399003|38070700021|18002099003|261102130727099003|261028144727099003|261022105027099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261009223027099003|6133799003|5023799004|56012099006;
x-microsoft-antispam-message-info:
 5OkhP/+HPCYtBGl69pWjx6EyMYXOkQyiT43whyNcgG+kZ6PQrVptLPTqqu4pBJRjnvEuvrH1RIw2ElFtONcGkJ+S9vTjrpff/jWVypdsdJ/teKfFN5Uf2QA/aW+AdfYUIzgYZhx+h/5TI39xjec1TcuaaQju54zWPV73sJmjSIyGytrZOQEnk9qBv/izBv1+0aIT+CFm4ULnpp5hC32ofK9A0Nh/cxscU7XTX4ICRYFXg9juA728qiS5JHArGqw6PpIztbXitwZ6pgEKztqf1iYmYpSZAlYr5GcveQeLPghr1zHGrckLICU8Rf0V8sqjmf4kVFZw5o1Cs0vq6TZMcUZ+UyuLI3aYNnUhGGxZ0qEEV9jB1Km2oxk80+xZD+Q2UVvIfQ9dh4UVASxUpgTMwaeeCBWGi0TiA8siGvS3eU3e7IY+C1VOffnZ1z5EGsjSZpqOt90//JxVbE2pQIpD1its3+QJgdzjPRriH7R4WbjvhBu9eNvEK1SjwvtaqK7hdi36/ETQURmDmTnQxweVUmZ8iZ9vk2wdR3Q2TxCoLDcnfbKv1Be/bF0Ybe2QATUMPeIdSCoXUz4dp+f79s41hvdC/dqMIDH4hITTeAr0NaYvTHv77FCF9smVBgGFCZs3kahyZBwueHk28wtme0BltpCrwhaBSV493gx58pRLXcw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(41320700013)(366016)(23010399003)(38070700021)(18002099003)(261102130727099003)(261028144727099003)(261022105027099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261009223027099003)(6133799003)(5023799004)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?T1Y2pLWbUXADd/x7c3flWILk5MCh71FEQjXN/Q3350y3IIUtwhOyq22ICL9C?=
 =?us-ascii?Q?g6rag6vFWiV9EIk8bOyaaGnSn3/qYDyvUX7YolydzODR2GHhORSCqqkDzaQV?=
 =?us-ascii?Q?gHvt6Owhv2iG3MwbbjQn5WZ6WjxoJfDpTkacK55JzHgAI4dQ7PH+kzB1x16u?=
 =?us-ascii?Q?E2LMFvcRMdVbkJd3B1LfkxFsyfAXdKphSAz0X6MpNPgzmlPNw+VLjhQWdtGO?=
 =?us-ascii?Q?p3QGo0nsul0KXykgrXyULnYTECFYhsa78BloLwSVMp2DYR2kryxIg6kBo621?=
 =?us-ascii?Q?6kiOHplvY1I6nNwK4oZBD42PN4figUsXb5DpKGkRFG6f4oxWY3MbK5jtgLM3?=
 =?us-ascii?Q?zNSc88Aloe0D1V+RMUYR7kv0BY/Lf9JF3uUOpOZoK9c0hq/VQb0jgD9XoboQ?=
 =?us-ascii?Q?gRDgHI+WPL9G2MfG+gMks2ulJt8wN6DcHhKil8YLbEImfPeVWtzKQR0moiiw?=
 =?us-ascii?Q?gObDB+NWwcE1FSxIkfC8l9HZkempyvemLpqs8NarXg3u7MX3RLkkQICIOJKs?=
 =?us-ascii?Q?Ux8Sii4PprnDzoL4/wNaH8GO8sxrsPYdoFyOiAKZhWiK5VwbGLHWlUp895Ih?=
 =?us-ascii?Q?mvzJP1C7xGUe3kxzWwsbcgr2QIedLZ/f52KY4LK6sieQUy/+Nlnao3qEvEqn?=
 =?us-ascii?Q?GMT8bOCJuS+UXDwKwlPWisjY19B8I5xKpO220/GKU271zdromw2xo2bhfJLL?=
 =?us-ascii?Q?5xqnsSSfcZvrZgkWLRV3SszhpbHo61bWCa2A9bQKRE7RQyK6/CNpWUVWclv+?=
 =?us-ascii?Q?wuTH6uCbIYoqILtW6TIu13EKoJHSY8alFkxQR3UMhJRMhxVc0Q4vGi/+uiKm?=
 =?us-ascii?Q?baSfrTz8FknBqSzKpbskUDINQCS3AiwlGY2STH7VOmzrV6YH+BOihtftykaR?=
 =?us-ascii?Q?dmKDofRBWaLJ7qSgKvEkRbMtdL16pJBDqNI+Ws+UwfPgToJsnImtj4uAFADz?=
 =?us-ascii?Q?RWyfLxG3/nrI1vmKm0p+7A8e8H+GXh70Vhz/I99VhlcMG5WzBIjusqUVtmt4?=
 =?us-ascii?Q?cLmAa1sCOXbv3HVEZ6whW291wxXTsSTsmwaYLXiXseshV9xgtBKZ3KuxXk55?=
 =?us-ascii?Q?AEMA+mQA28WN2O9rX+iqYH41jQdNTLrnYXM6ZNVtcakEfUyj9vPAxSd9vVm9?=
 =?us-ascii?Q?t5OJIlAzGkNZU/+XRxk6V0NIObzsl8AwooffC504g5SG6qAU56hvpmxTpYQl?=
 =?us-ascii?Q?v4m354JH5pKHrYihYnBFV4XYg5k8Q4bQMpKvx/lttBPRVoG7MlNQalzlhdXc?=
 =?us-ascii?Q?8J4PucBqIRtNlBbTLbPE6kPuQ2mI+F7UhyRSa8ZG44L8vfi1VQsmv6Mhlt5d?=
 =?us-ascii?Q?vtgjZDqBh71OhxOJ/xfORxwon38Lo01cV6qvbO/7nLK5oWI+R5EKmukUboEN?=
 =?us-ascii?Q?IP6cYX0p3eDDWGcsyvNzCS6FougAuR/1A0Fq6fX1AoDA0sP1Mh6zXQoV99J0?=
 =?us-ascii?Q?laetpe/x+3bxM0NS8ifhxHwNJ/6K5hH1GEZUmzwwmeeOhAgOouSTHrp11Psq?=
 =?us-ascii?Q?qyaGZJs7+4NjEVuxLOu/77Ukfpr6A5uZF21/vlvEHEK19jlV624+Px0zZ4Kn?=
 =?us-ascii?Q?elDagWXsfUoObjjfVxqD1DY0lTFGJ99h4+jCd8r+UBvBAe290BFf+kpiI2uy?=
 =?us-ascii?Q?DU3DdCOFZx5gLXThQs1kavn1iUkwcka14hjXDTXR+T/QbX6iTFy7cLBPfy/O?=
 =?us-ascii?Q?UCd69A=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b1fa72bc-a952-4863-6933-08df62b993f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 19:02:10.0818
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8P110MB2516

Per NVM Express Base Specification Revision 2.3, section 8.3.5.5.3, when
a non-null Diffie-Hellman (DH) group is selected during DH-HMAC-CHAP
authentication, the host must verify the controller-supplied DH public
value and reject the challenge with AUTH_Failure2 (incorrect payload) if
the value is invalid, including when it equals 0, 1, or p - 1.

Currently, drivers/nvme/host/auth.c only checks that the total payload
fits within CHAP_BUF_SIZE, without verifying that dhvlen matches the
negotiated DH group's exact key size. Furthermore,
nvme_auth_gen_session_key() passes the peer public value directly to
crypto_kpp_compute_shared_secret(), whose software DH implementation
(crypto/dh.c) only enforces public-key range checks when fips_enabled
is set.

On non-FIPS systems, a malicious or compromised controller can supply a
degenerate public value (such as 0, 1, or p - 1) and force the computed
shared secret and resulting session key to collapse to a fixed,
attacker-predictable constant regardless of the host's ephemeral private
key.

Fix this by:
1. Verifying in drivers/nvme/host/auth.c before session key derivation
   that chap->ctrl_key_len equals chap->host_key_len (the negotiated DH
   group byte length), rejecting mismatches with
   NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD.
2. Unconditionally validating in nvme_auth_gen_session_key() that
   public_key_len matches crypto_kpp_maxsize(dh_tfm) and rejecting
   degenerate public values (0, 1) and degenerate shared secrets
   (0, 1, or equal to the peer public value, which catches p - 1).

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Link: https://seclists.org/fulldisclosure/2026/Dec/58
Cc: stable@vger.kernel.org
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -11,6 +11,7 @@
 #include <linux/unaligned.h>
 #include <crypto/dh.h>
 #include <crypto/sha2.h>
+#include <crypto/utils.h>
 #include <linux/nvme.h>
 #include <linux/nvme-auth.h>
=20
@@ -414,6 +415,21 @@
 }
 EXPORT_SYMBOL_GPL(nvme_auth_gen_pubkey);
=20
+/*
+ * Return true if the big-endian value @val is 0 or 1, the two Diffie-Hell=
man
+ * values whose powers do not depend on the exponent at all.
+ */
+static bool nvme_auth_dh_degenerate(const u8 *val, size_t val_len)
+{
+	size_t i;
+
+	for (i =3D 0; i + 1 < val_len; i++)
+		if (val[i])
+			return false;
+
+	return val_len !=3D 0 && val[val_len - 1] <=3D 1;
+}
+
 /**
  * nvme_auth_gen_session_key() - Generate an ephemeral session key
  * @dh_tfm: Diffie-Hellman transform with local private key already set
@@ -453,6 +469,29 @@
 	}
=20
 	dh_secret_len =3D crypto_kpp_maxsize(dh_tfm);
+
+	/*
+	 * NIST SP 800-56A rev3, sec. 5.6.2.3.2 requires the peer's public value
+	 * to be validated to lie in the range 2 <=3D y <=3D p - 2, but the gener=
ic
+	 * Diffie-Hellman implementation only does so when fips_enabled is set.
+	 * Without it a peer can pick a degenerate public value and force the
+	 * session key, and with it the channel binding of the DH-HMAC-CHAP
+	 * exchange, to a value it can predict without knowing the local private
+	 * key.  The group prime is not reachable through the kpp API, so
+	 * enforce what can be enforced without it: the public value has to be
+	 * exactly as wide as the negotiated group and must not be 0 or 1.
+	 */
+	if (public_key_len !=3D dh_secret_len) {
+		pr_warn("%s: public key missized (%zu !=3D %zu)\n",
+			__func__, public_key_len, dh_secret_len);
+		return -EINVAL;
+	}
+
+	if (nvme_auth_dh_degenerate(public_key, public_key_len)) {
+		pr_warn("%s: degenerate public key\n", __func__);
+		return -EINVAL;
+	}
+
 	dh_secret =3D kzalloc(dh_secret_len, GFP_KERNEL);
 	if (!dh_secret)
 		return -ENOMEM;
@@ -476,6 +515,19 @@
=20
 	if (ret)
 		goto out_free_secret;
+
+	/*
+	 * Sec. 5.7.1.1 likewise requires the computed secret to be rejected
+	 * if it is 0, 1 or p - 1.  A secret identical to the peer's public
+	 * value is what the latter, the non-trivial element of the subgroup
+	 * of order two, yields for an odd private key.
+	 */
+	if (nvme_auth_dh_degenerate(dh_secret, dh_secret_len) ||
+	    !crypto_memneq(dh_secret, public_key, dh_secret_len)) {
+		pr_warn("%s: degenerate shared secret\n", __func__);
+		ret =3D -EINVAL;
+		goto out_free_secret;
+	}
=20
 	ret =3D nvme_auth_hash(hash_id, dh_secret, dh_secret_len, sess_key);
=20
diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -616,6 +616,20 @@
 	}
=20
 gen_sesskey:
+	/*
+	 * The controller's public value has to be exactly as wide as the
+	 * negotiated DH group.  This cannot be validated while parsing the
+	 * challenge itself, as crypto_kpp_maxsize() only returns the group
+	 * size once the private key has been set above.
+	 */
+	if (chap->ctrl_key_len !=3D chap->host_key_len) {
+		dev_warn(ctrl->device,
+			 "qid %d: invalid DH value length %d, expected %d\n",
+			 chap->qid, chap->ctrl_key_len, chap->host_key_len);
+		chap->status =3D NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
+		return -EPROTO;
+	}
+
 	chap->sess_key_len =3D chap->hash_len;
 	chap->sess_key =3D kmalloc(chap->sess_key_len, GFP_KERNEL);
 	if (!chap->sess_key) {
